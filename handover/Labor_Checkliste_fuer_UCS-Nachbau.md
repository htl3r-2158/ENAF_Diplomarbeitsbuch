# Labor-Checkliste: was wir morgen nachschauen, um das Labor in der UCS nachzubauen

Ziel: Labor in der UCS möglichst 1:1 nachbauen und dort alles testen, bevor wir den Live-Test im Labor machen.
Bitte Werte direkt hier eintragen (keine Passwörter!), Screenshots in `GNS3_VM_Einrichtung_Bilder/`.

## Schüler-PC (mindestens einen genau ansehen)
- [ ] Windows-Version/Build: `winver` → ______
- [ ] CPU, RAM, freier Plattenplatz → ______
- [ ] Virtualisierung im BIOS an? (Task-Manager → Leistung → CPU → „Virtualisierung: Aktiviert“) → ______
- [ ] Hyper-V / VBS / Speicherintegrität aktiv? (`systeminfo`, ganz unten) – blockiert VT-x für VMware → ______
- [ ] Lokaler Benutzer vs. Domänenbenutzer, Adminrechte? → ______
- [ ] Zeitzone, Energiesparplan (Standby-Timeout) → ______
- [ ] Lösch-/Rücksetzsystem (z. B. Reset beim Neustart)? Bleiben Änderungen erhalten? → ______

## Software-Versionen
- [ ] GNS3 Client/Server-Version → ______
- [ ] GNS3-VM-Version (muss gleich sein) → ______
- [ ] VMware Workstation-Version → ______
- [ ] Wo liegt die GNS3 VM (Pfad), wie heißt sie in VMware? → ______
- [ ] Vorhandene Images (IOSv, IOSvL2, VPCS …) und Versionen → ______

## Netzwerk am PC
- [ ] Netzwerkadapter: Name des 10-GbE-Adapters, weitere Adapter → ______
- [ ] IP/Maske/Gateway/DNS des PCs im Labornetz (`ipconfig /all`) → ______
- [ ] DHCP im Labornetz vorhanden? (wichtig für bridged GNS3 VM) → ______
- [ ] VLAN/Netz, in dem Lehrer-PC und Schüler-PCs hängen, gleiches Netz? → ______
- [ ] Windows-Firewall-Profil (Domäne/Privat/Öffentlich), Regeln für 3080, 5000–10000, 10000–20000 → ______
- [ ] WinRM vorhanden/erlaubt (5985/5986)? → ______

## VMware / GNS3-Einstellungen
- [ ] Virtual Network Editor: VMnet0 → Adapter, VMnet1 Subnetz/DHCP (Screenshot) → ______
- [ ] GNS3 VM: Adapter 1 bridged, Adapter 2 host-only, vCPU/RAM (Screenshot) → ______
- [ ] IP der GNS3 VM im Labornetz, KVM support = True? → ______
- [ ] GNS3 Preferences → Server (Host binding, Port) und → GNS3 VM (Screenshot) → ______
- [ ] `%APPDATA%\GNS3\2.2\gns3_server.ini` und `gns3_gui.ini` (Inhalt ohne Passwörter notieren) → ______

## Echtgeräte
- [ ] Welche Router/Switches (Modell, IOS-Version: `show version`) → ______
- [ ] Wie kommt man auf die Konsole (Konsolenserver? IP/Port? USB/seriell am PC?) → ______
- [ ] Wie hängen Echtgeräte mit GNS3 zusammen (Cloud-Node, welcher Adapter/VLAN)? → ______
- [ ] Interface-Namen (Gi0/0 vs. Gi0/0/0 …) → ______
- [ ] Werden Geräte zurückgesetzt (Startup-Config gelöscht) – wie? → ______

## Lehrer-PC
- [ ] Windows-Version, Docker Desktop möglich (WSL2/Hyper-V)? → ______
- [ ] Erreicht er alle Schüler-PCs (Ping, Port 5986)? → ______
- [ ] Internet/GitHub-Zugriff (für Semaphore-Repo) → ______

## Organisatorisch
- [ ] Wer gibt den ansible-User/WinRM frei (Antwort Prof. Schöndorfer)? → ______
- [ ] Labor + Geräte für 13.–15.01. reserviert? → ______
- [ ] Wie viele PCs/Plätze für den Test? → ______

## Danach in der UCS nachbauen
- Windows-Client(s) mit gleicher Version, gleichen Adaptern (bridged + host-only), gleiches GNS3/VMware
- Netzsegment mit DHCP wie im Labor, Firewall-Regeln gleich
- Echtgeräte so gut wie möglich durch IOSv mit gleichen Interface-Namen ersetzen, Konsolenzugriff gleich simulieren
- H1 → H8 einmal komplett durchlaufen lassen, Abweichungen hier notieren
