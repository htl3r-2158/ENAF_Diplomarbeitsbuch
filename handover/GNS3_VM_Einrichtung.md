# GNS3 VM einrichten – Guide für H1 (Labor-PCs, lokal, remote)

**Für:** Henry (H1) – Grundlage, damit wir H1 im Labor auf den Echtgeräten testen können.
Gilt für GNS3 2.2.x. **Client, lokaler Server und GNS3 VM müssen exakt dieselbe Version haben** (z. B. 2.2.61).

---

## 0. Labor-Setup (Schüler-PCs im Labor) – so hat es funktioniert

### 0.1 VMware Workstation → Edit → Virtual Network Editor
| Netz | Einstellung |
|---|---|
| **VMnet0 (Bridged)** | „Bridged to“ **manuell auf den 10-GbE-Adapter** des PCs stellen (nicht „Automatic“ – sonst bridged VMware evtl. auf den falschen Adapter) |
| VMnet1 (Host-only) | vorhanden, DHCP an |

> Zum Ändern „Change Settings“ (Adminrechte) klicken.

### 0.2 Netzwerkadapter der GNS3 VM (VM → Settings)
| Adapter | Einstellung | Zweck |
|---|---|---|
| **Network Adapter 1** | **Bridged (VMnet0)** | VM bekommt eine IP im Labornetz → erreichbar von Lehrer-PC und Echtgeräten |
| **Network Adapter 2** | **Host-only (VMnet1)** | stabile Verbindung lokaler Server ↔ VM, unabhängig vom Labornetz |

> Reihenfolge wichtig: GNS3 liest die IP von **eth0 = Adapter 1**. Diese IP muss der Client erreichen.

### 0.3 GNS3 Client → Edit → Preferences → Server

![Server preferences im GNS3 Client](GNS3_VM_Einrichtung_Bilder/01_client_server_preferences.png)

| Feld (Bild) | Soll | Warum |
|---|---|---|
| Enable local server | an | lokaler Server steuert die GNS3 VM |
| Server path / Ubridge path | Standard (`C:\Program Files\GNS3\…`) | nicht ändern |
| **Host binding** | **IP des PCs im Labornetz** (Beispiel im Bild: `<PC-IP>`), **nicht 127.0.0.1** | VM und Echtgeräte müssen den lokalen Server erreichen (Konsolen, UDP-Tunnel) |
| Port | 3080 TCP | Standard |
| Protect server with password | an | Zugangsdaten nicht weitergeben/ins Repo schreiben |
| Allow console connections to any local IP address | aus (nur an, wenn Konsolen von einem anderen Rechner geöffnet werden sollen) | |
| Console port range | 5000–10000 TCP | in der Firewall freigeben |
| UDP tunneling port range | 10000–20000 UDP | in der Firewall freigeben (beide Richtungen) |

Danach **GNS3 VM**-Seite wie in 3.3 „lokal“ (Engine VMware, VM-Name) und GNS3 neu starten.

### 0.4 Für H1-Automatisierung festhalten
- VMnet0-Bridge auf den 10-GbE-Adapter, Adapter 1 bridged, Adapter 2 host-only → in den H1-Deploy übernehmen oder als Voraussetzung dokumentieren.
- Host binding = Labor-IP des PCs (pro PC verschieden → per Ansible aus dem Inventory setzen).
- `[GNS3VM] engine = vmware` passt im Labor (lokale VM).

---

## 1. Hypervisor

### Lokal (VMware Workstation am PC, ohne Labornetz)
| Einstellung | Soll |
|---|---|
| Netzwerkadapter 1 | **Host-only (VMnet1)** |
| Netzwerkadapter 2 | NAT (optional, für Internet in der VM) |
| VMnet1 im Virtual Network Editor | vorhanden, **DHCP an** |
| Windows-Adapter „VMware Network Adapter VMnet1“ | **aktiviert**, IP im VMnet1-Netz (z. B. 192.168.x.1) |
| CPU | „Virtualize Intel VT-x/EPT or AMD-V/RVI“ aktiviert |
| VM-Name | exakt gleich wie später im Client |

### Remote / nested (ESXi im UCS)
| Einstellung | Soll |
|---|---|
| Image | **GNS3-VM-OVA für ESXi**, gleiche Version wie Client |
| CPU | **„Expose hardware assisted virtualization to the guest OS“** an (`vhv.enable = TRUE`) – sonst kein KVM |
| Netzwerkadapter | Portgruppe, die vom Client-PC erreichbar ist |
| Portgruppe (nur bei Cloud/Bridge nach außen) | Promiscuous Mode, MAC Changes, Forged Transmits = **Accept** |

---

## 2. Auf der GNS3 VM

Alles über das blaue Konsolenmenü der VM.

### 2.1 „Network“ – IP-Adresse (Netplan unter `/etc/netplan/`)
- **Lokal:** DHCP auf eth0 lassen (passt zu VMnet1).
- **Remote:** statische IP, damit der Client-Eintrag stabil bleibt:

```yaml
network:
  version: 2
  ethernets:
    eth0:
      dhcp4: no
      addresses: [<VM-IP>/24]
      gateway4: <Gateway-IP>
      nameservers:
        addresses: [<Gateway-IP>]
```
Danach `sudo netplan apply` oder Neustart.

### 2.2 „Configure“ – `/home/gns3/.config/GNS3/2.2/gns3_server.conf`

```ini
[Server]
host = 0.0.0.0              ; Bind-Adresse – so lassen
port = 80                   ; Port, den der Client verwendet
images_path = /opt/gns3/images
projects_path = /opt/gns3/projects
appliances_path = /opt/gns3/appliances
auth = False                ; True -> user/password im Client nötig
user = <user>
password = <passwort>

[Qemu]
enable_kvm = True
require_kvm = True
```

| Schlüssel | Bedeutung / Prüfen |
|---|---|
| `host` | **Auf welcher IP der Server lauscht.** `0.0.0.0` = alle Interfaces (empfohlen). `127.0.0.1` = nur intern → VM wird nie grün, Konsolen gehen nicht. Eine feste IP muss auf der VM existieren und statisch sein, sonst startet der Server nicht. Auch Gerätekonsolen und UDP-Tunnel nutzen diese Adresse. |
| `port` | Muss mit dem Port im Client übereinstimmen (Standard VM: **80**). |
| `auth` / `user` / `password` | Müssen mit dem Client übereinstimmen, sonst „401 unauthorized“. Passwort nicht im Klartext weitergeben oder ins Repo schreiben. |
| `require_kvm` | Ohne KVM starten Qemu-Geräte (IOSv) nicht. Ursache beheben (Nested-Virtualisierung), nicht auf `False` stellen – außer kurz zum Testen. |

Nach Änderungen: VM neu starten (`sudo reboot`).

### 2.3 Kontrolle im Hauptmenü der VM
- IP-Adresse und Port werden angezeigt
- GNS3-Version = Client-Version
- **„KVM support available: True“**

---

## 3. In der GNS3-Client-App (Edit → Preferences)

### 3.1 Server → Main server (lokaler Server am PC)
| Einstellung | Soll |
|---|---|
| Host binding | **nicht 127.0.0.1** – VMnet1-IP (lokal) bzw. eine IP, die der Remote-Server erreicht, oder 0.0.0.0 |
| Port | 3080 (Standard) |

Gespeichert in `%APPDATA%\GNS3\2.2\gns3_server.ini`, Abschnitt `[Server]`.

### 3.2 VMware (nur lokal)
- Pfad zu `vmrun.exe` korrekt.

### 3.3 GNS3 VM

**Variante lokal:**
| Einstellung | Soll |
|---|---|
| Enable the GNS3 VM | an |
| Virtualization engine | VMware Workstation / Player |
| VM name | exakt der VMware-Name |
| vCPUs / RAM | z. B. 2 / 4096 MB |
| Action when closing GNS3 | stop (oder suspend) |

**Variante remote (VM auf ESXi):**
1. Zuerst unter **Server → Remote servers → Add**: Host `<VM-IP>`, **Port 80**, ggf. User/Passwort aus `gns3_server.conf`.
2. Dann entweder
   - **A (einfacher):** Geräte direkt auf diesem Remote-Server anlegen, oder
   - **B:** unter **GNS3 VM** Engine **„Remote“** wählen und den Remote-Server auswählen – der lokale Server startet/stoppt dann nichts, er verbindet nur.

Gespeichert in `%APPDATA%\GNS3\2.2\gns3_server.ini`:
```ini
[GNS3VM]
enable = True
engine = vmware          ; lokal  |  remote
vmname = GNS3 VM
when_exit = stop
vcpus = 2
ram = 4096
port = 80
```
> ENAF-Hinweis: H1-Deploy setzt fest `engine = vmware`. Bei Remote-Setup würde das die Remote-Einstellung überschreiben.

---

## 4. Firewall (Host und Netz dazwischen)
| Verbindung | Port |
|---|---|
| Client → GNS3 VM | TCP 80 |
| Client → lokaler Server | TCP 3080 |
| Client → Gerätekonsolen | TCP 5000–10000 (Telnet/VNC) |
| Lokaler Server ↔ GNS3 VM (Links zwischen Servern) | UDP 10000–20000, beide Richtungen |

---

## 5. Checkliste: VM wird nicht grün
1. `Invoke-RestMethod http://<VM-IP>/v2/version` am PC → kommt die Version zurück?
   - **Nein:** Netzwerk (Adapter, VMnet1, statische IP, Firewall) oder `host`/`port` in `gns3_server.conf`.
   - **Ja:** weiter.
2. Version VM = Client?
3. `auth`/User/Passwort gleich wie im Client?
4. Host binding des lokalen Servers ≠ 127.0.0.1?
5. Lokal: VM-Name und `vmrun`-Pfad korrekt, Adapter 1 = Host-only?
6. Geräte starten nicht, obwohl grün → „KVM support available“ prüfen (Nested-Virtualisierung).
