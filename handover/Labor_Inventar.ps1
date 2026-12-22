<#
  Labor_Inventar.ps1 - liest die Infos fuer den UCS-Nachbau aus (siehe Labor_Checkliste_fuer_UCS-Nachbau.md).
  NUR LESEND: aendert nichts am PC. Passwoerter in GNS3-Configs werden maskiert.
  Start (PowerShell, am besten "Als Administrator" fuer WinRM/Firewall/Hyper-V-Details):
    powershell -ExecutionPolicy Bypass -File .\Labor_Inventar.ps1
  Ergebnis: Labor_Inventar_<PC-Name>_<Datum>.txt im aktuellen Ordner.
  Vor dem Teilen kurz durchsehen; nicht ungeprueft ins oeffentliche Repo legen.
#>
$ErrorActionPreference = 'SilentlyContinue'
$out = Join-Path (Get-Location) ("Labor_Inventar_{0}_{1:yyyyMMdd_HHmm}.txt" -f $env:COMPUTERNAME, (Get-Date))
function Sec($t) { "`n==================== $t ====================" }
function Mask($lines) { $lines -replace '(?i)^(\s*(password|passwd|secret|token)\s*=\s*).*$', '$1***' }
$isAdmin = ([Security.Principal.WindowsPrincipal][Security.Principal.WindowsIdentity]::GetCurrent()).IsInRole('Administrators')

& {
  Sec "ALLGEMEIN"
  "Zeit: $(Get-Date)   PC: $env:COMPUTERNAME   Benutzer: $env:USERDOMAIN\$env:USERNAME   Admin-Shell: $isAdmin"
  $os = Get-CimInstance Win32_OperatingSystem
  "Windows: $($os.Caption) $($os.Version) Build $($os.BuildNumber)"
  $cs = Get-CimInstance Win32_ComputerSystem
  "Hersteller/Modell: $($cs.Manufacturer) $($cs.Model)   Domaene: $($cs.Domain) (PartOfDomain=$($cs.PartOfDomain))"
  "RAM: {0:N1} GB" -f ($cs.TotalPhysicalMemory/1GB)
  Get-CimInstance Win32_Processor | ForEach-Object { "CPU: $($_.Name)  Kerne=$($_.NumberOfCores) Threads=$($_.NumberOfLogicalProcessors)  VT-Firmware=$($_.VirtualizationFirmwareEnabled)" }
  Get-CimInstance Win32_LogicalDisk -Filter "DriveType=3" | ForEach-Object { "Laufwerk {0} frei {1:N0} / {2:N0} GB" -f $_.DeviceID, ($_.FreeSpace/1GB), ($_.Size/1GB) }
  "Zeitzone: $((Get-TimeZone).Id)"
  "Lokale Admins:"; $(Get-LocalGroupMember -Group 'Administratoren'; Get-LocalGroupMember -Group 'Administrators') | ForEach-Object { "  $($_.Name)" }

  Sec "VIRTUALISIERUNG / HYPER-V / VBS"
  "Hypervisor laeuft bereits: $($cs.HypervisorPresent)  (True = Hyper-V/VBS aktiv -> kann VMware-VT-x/KVM in der GNS3 VM bremsen)"
  $dg = Get-CimInstance -Namespace root\Microsoft\Windows\DeviceGuard -ClassName Win32_DeviceGuard
  if ($dg) { "VBS-Status: $($dg.VirtualizationBasedSecurityStatus) (0=aus,2=laeuft)  Dienste aktiv: $($dg.SecurityServicesRunning -join ',')" }
  if ($isAdmin) { Get-WindowsOptionalFeature -Online | Where-Object FeatureName -match 'Hyper-V|VirtualMachinePlatform|Subsystem-Linux' | ForEach-Object { "  $($_.FeatureName): $($_.State)" } }

  Sec "ENERGIE"
  powercfg /getactivescheme
  powercfg /query SCHEME_CURRENT SUB_SLEEP STANDBYIDLE | Select-String 'Wechselstrom|AC Power|Aktuelle|Current'

  Sec "SOFTWARE-VERSIONEN"
  $keys = 'HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Uninstall\*','HKLM:\SOFTWARE\WOW6432Node\Microsoft\Windows\CurrentVersion\Uninstall\*'
  Get-ItemProperty $keys | Where-Object DisplayName -match 'GNS3|VMware|VirtualBox|Wireshark|Docker|PuTTY|SecureCRT|Solar' |
    Sort-Object DisplayName | ForEach-Object { "  $($_.DisplayName)  $($_.DisplayVersion)" }
  $gs = 'C:\Program Files\GNS3\gns3server.exe'; if (Test-Path $gs) { "gns3server: $((Get-Item $gs).VersionInfo.ProductVersion)" }

  Sec "NETZWERK-ADAPTER"
  Get-NetAdapter | Sort-Object Name | Format-Table -AutoSize Name, InterfaceDescription, Status, LinkSpeed, MacAddress | Out-String -Width 200
  Sec "IP-KONFIGURATION"
  Get-NetIPConfiguration | ForEach-Object {
    "{0,-35} IP={1}  GW={2}  DNS={3}  DHCP={4}" -f $_.InterfaceAlias, (($_.IPv4Address.IPAddress, $_.IPv4Address.PrefixLength) -join '/'),
      $_.IPv4DefaultGateway.NextHop, (($_.DNSServer | Where-Object AddressFamily -eq 2).ServerAddresses -join ","), $_.NetIPv4Interface.Dhcp }
  "Gateway-Ping:"; Get-NetIPConfiguration | Where-Object IPv4DefaultGateway | ForEach-Object { "  $($_.IPv4DefaultGateway.NextHop): $(Test-Connection $_.IPv4DefaultGateway.NextHop -Count 1 -Quiet)" }

  Sec "VMWARE VIRTUAL NETWORK EDITOR (VMnet)"
  $vmn = 'HKLM:\SOFTWARE\WOW6432Node\VMware, Inc.\VMnetLib\VMnetConfig'
  Get-ChildItem $vmn | ForEach-Object {
    $p = Get-ItemProperty $_.PSPath
    "  $($_.PSChildName): " + (($p.PSObject.Properties | Where-Object Name -notmatch '^PS' | ForEach-Object { "$($_.Name)=$($_.Value)" }) -join '; ')
  }
  $bridge = 'HKLM:\SYSTEM\CurrentControlSet\Services\VMnetBridge\Parameters'
  if (Test-Path $bridge) { "VMnetBridge:"; Get-ItemProperty $bridge | Format-List | Out-String }
  Get-Content "$env:ProgramData\VMware\vmnetdhcp.conf" | Select-String 'subnet|range|option routers' | ForEach-Object { "  dhcp: $($_.Line.Trim())" }

  Sec "GNS3 VM (VMX-Dateien)"
  $roots = @("$env:USERPROFILE\Documents\Virtual Machines", "$env:USERPROFILE\Documents", "$env:USERPROFILE\GNS3", 'C:\VMs')
  $vmx = foreach ($r in $roots) { Get-ChildItem $r -Recurse -Depth 3 -Filter *.vmx -ErrorAction SilentlyContinue }
  $vmx | Sort-Object FullName -Unique | ForEach-Object {
    "--- $($_.FullName)"
    Get-Content $_.FullName | Select-String '^(displayName|numvcpus|memsize|vhv\.enable|ethernet\d+\.(present|connectionType|vnet|virtualDev)|guestOS)\s*=' | ForEach-Object { "  $($_.Line)" }
  }
  $vmrun = 'C:\Program Files (x86)\VMware\VMware Workstation\vmrun.exe'
  if (Test-Path $vmrun) { "Laufende VMs:"; & $vmrun list
    & $vmrun list | Select-Object -Skip 1 | ForEach-Object { "  IP von $_ : $(& $vmrun getGuestIPAddress "$_" 2>&1)" } }

  Sec "GNS3-KONFIGURATION (Passwoerter maskiert)"
  foreach ($f in "$env:APPDATA\GNS3\2.2\gns3_server.ini", "$env:APPDATA\GNS3\2.2\gns3_gui.ini") {
    "--- $f"; if (Test-Path $f) { Mask (Get-Content $f | Where-Object { $_ -notmatch '^\s*(geometry|state|recent_|splitter)' }) } else { "  (nicht vorhanden)" }
  }
  "--- Images:"
  Get-ChildItem "$env:USERPROFILE\GNS3\images" -Recurse -File | ForEach-Object { "  {0}  ({1:N0} MB)" -f $_.FullName.Replace("$env:USERPROFILE\GNS3\images\", ''), ($_.Length/1MB) }
  "Lokaler GNS3-Server erreichbar (3080): $((Test-NetConnection 127.0.0.1 -Port 3080 -WarningAction SilentlyContinue).TcpTestSucceeded)"

  Sec "FIREWALL"
  Get-NetFirewallProfile | ForEach-Object { "  Profil $($_.Name): Enabled=$($_.Enabled)  In=$($_.DefaultInboundAction)" }
  "Aktives Netzprofil:"; Get-NetConnectionProfile | ForEach-Object { "  $($_.InterfaceAlias): $($_.NetworkCategory)" }
  "Regeln zu GNS3/VMware/WinRM:"
  Get-NetFirewallRule -Enabled True | Where-Object DisplayName -match 'GNS3|ubridge|VMware|WinRM|Windows-Remoteverwaltung|Remote Management|dynamips|qemu|vpcs' |
    ForEach-Object { "  $($_.Direction) $($_.Action) $($_.Profile)  $($_.DisplayName)" }

  Sec "WINRM"
  $svc = Get-Service WinRM; "Dienst: $($svc.Status) / $($svc.StartType)"
  if ($isAdmin) { winrm enumerate winrm/config/listener 2>&1 } else { "  (Listener nur als Admin lesbar)" }
  "Port 5985 lokal: $((Test-NetConnection 127.0.0.1 -Port 5985 -WarningAction SilentlyContinue).TcpTestSucceeded)   5986: $((Test-NetConnection 127.0.0.1 -Port 5986 -WarningAction SilentlyContinue).TcpTestSucceeded)"

  Sec "KONSOLE ZU ECHTGERAETEN"
  "Serielle Ports:"; Get-CimInstance Win32_SerialPort | ForEach-Object { "  $($_.DeviceID) $($_.Description)" }
  Get-PnpDevice -PresentOnly | Where-Object FriendlyName -match 'COM\d|USB.?Serial|Prolific|FTDI|Cisco' | ForEach-Object { "  $($_.FriendlyName) [$($_.Status)]" }

  Sec "RUECKSETZSYSTEM / SCHUTZ"
  Get-Service | Where-Object { $_.DisplayName -match 'Reborn|Deep ?Freeze|Faronics|Shadow ?Defender|Rescue|Drive ?Vaccine|HDGuard|Dr\.?Kaiser' } | ForEach-Object { "  $($_.DisplayName): $($_.Status)" }
  Get-ItemProperty $keys | Where-Object DisplayName -match 'Freeze|Reborn|Kaiser|HDGuard|Shadow' | ForEach-Object { "  installiert: $($_.DisplayName) $($_.DisplayVersion)" }
} *>&1 | Out-File -FilePath $out -Encoding utf8 -Width 250

Write-Host "Fertig: $out" -ForegroundColor Green
