> **Hinweis für dieses Repo:** Diese Datei war ursprünglich das Briefing für die interne Projektpräsentation
> (Stand Dezember 2026). Sie ist hier als **inhaltlicher Projektüberblick** abgelegt: Architektur, Teilziele, Ablauf,
> Auswertung, Sicherheit und Technik in einer Datei. Die erwähnten Screenshots liegen nicht in diesem Repo.
> Der Code liegt in https://github.com/htl3r-2158/ENAF_Ansible_Playbook

# Handover: Interne Projektpräsentation „ENAF“ (PowerPoint)

> **An den Claude, der diese Datei bekommt:** Erstelle daraus eine interne Projektpräsentation als
> PowerPoint-Datei (.pptx) auf Deutsch. Alle Fakten, die du brauchst, stehen unten. Erfinde keine Zahlen,
> Termine oder Funktionen dazu. Wenn etwas fehlt, setze einen sichtbaren Platzhalter wie `[TODO: …]`.

---

## 1. Auftrag für die Präsentation

| Punkt | Vorgabe |
|---|---|
| Art | Interne Projektpräsentation (Team, Betreuer:innen, Zwischenstand der Diplomarbeit) |
| Sprache | Deutsch, sachlich und technisch korrekt, keine Werbesprache |
| Umfang | ca. 14–18 Folien, ca. 15–20 Minuten Vortrag |
| Format | .pptx, 16:9, mit Sprechernotizen pro Folie (2–4 Sätze) |
| Stil | Klar und ruhig: wenig Text pro Folie (max. ca. 5 Punkte), Diagramme statt Textwände, eine Akzentfarbe |
| Verboten | Keine Passwörter, Tokens, IP-Adressen oder Server-Hostnamen, keine Schülernamen oder Noten echter Schüler:innen, kein Hinweis „mit KI erstellt“ |
| Vortragender | Laurin Wolf (Teil H5/H6/H7/O4). Die anderen Teile werden kurz gezeigt und den Teammitgliedern zugeordnet |
| Technischer Teil | **Pflicht:** Zusätzlich zum Überblick gibt es einen eigenen, eher technischen Block (siehe Abschnitt 15), der erklärt, *wie* ENAF intern funktioniert. Zielgruppe sind technisch versierte Zuhörer:innen (Betreuer:innen, Team) |

---

## 2. Projekt in einem Satz

**ENAF (Enterprise Network Automation Framework)** ist eine zentrale Lernplattform für Netzwerktechnik-Labore
mit GNS3: Eine Lehrkraft baut per Webbrowser auf allen Schüler-PCs eine Lerntopologie auf und lässt die
Lösungen automatisch auswerten (Punkte, Note, Feedback je Fehler), ganz ohne Kommandozeile.

Diplomarbeit an der HTL Rennweg, Schuljahr 2026/27.

---

## 3. Team und Aufteilung

| Ziel | Inhalt | Verantwortlich |
|---|---|---|
| H1 | GNS3-VM auf den Schüler-PCs bereitstellen und prüfen | Henry |
| H2 | Lerntopologie aus einer YAML-Datei automatisch in GNS3 aufbauen, prüfen, löschen | Henry |
| H3 | Router-/Switch-Konfigurationen aus GNS3 sichern (Backup) | Mattias |
| H4 | Konfigurationen zurückspielen (Config-Recovery) | Mattias |
| **H5** | **Zentrale Verwaltung**: alle Abläufe in einer Plattform (Semaphore), Workflows, „Semaphore als Code“ | **Laurin** |
| **H6 / O4** | **Zentrale, automatische Auswertung** mit Punkten, Note und Feedback | **Laurin** |
| **H7** | **Konsolidierung**: Aufgaben-Generator, Prüfwerkzeug, CI/Tests, Installer als Produkt | **Laurin** |
| H8 / O5 | Lerntopologien und Angaben (Aufgabenstellungen) | Theo, Nikola |

Vorschlag für Laurins Teil (für die Titelfolie oder „Mein Beitrag“):
> Konzeption und Umsetzung einer zentralen Plattform zur automatisierten Verwaltung, Bewertung und
> Qualitätssicherung von Netzwerk-Lerntopologien für mehrere Nutzer.

---

## 4. Problem / Ausgangslage (für die Motivationsfolie)

- In Netzwerktechnik-Übungen müssen Topologien auf jedem PC einzeln aufgebaut werden. Das kostet Unterrichtszeit.
- Die Korrektur erfolgt händisch Gerät für Gerät (Router, Switches, PCs). Sie ist langsam und fehleranfällig, und das Feedback kommt spät.
- Es gibt keine zentrale Stelle, an der alle Skripte gestartet werden. Bisher war dafür die Kommandozeile nötig.
- Ziel: **ein Browser, ein Klick pro Schritt, nachvollziehbares Feedback für jede Schülerin und jeden Schüler.**

---

## 5. Architektur (als Diagramm nachbauen)

```
Lehrkraft (Browser)
      │
      ▼
ENAF-Server  ── Semaphore UI (unverändertes Original, Version fest gepinnt) + Ansible im Docker-Container
      │                 └─ holt bei jedem Lauf Playbooks, Topologien, Bewertungsschemata aus dem Git-Repository (GitHub)
      │ WinRM
      ▼
Schüler-PCs (Windows, GNS3 geöffnet) ── GNS3-VM ── virtuelle Cisco-Router/Switches (IOSv, IOSvL2) und VPCS-Endgeräte
                  └─ Telnet auf die Gerätekonsolen (nur lesen: show-Befehle, ping)
```

Kernaussagen:
- **Semaphore** ist nur Oberfläche und Ausführer. Die Fachlogik liegt komplett im **Git-Repository**.
- Auf den Schüler-PCs wird **nichts installiert**, die Skripte laufen nur im Speicher.
- Neue Funktion oder Aufgabe = Commit ins Repository. Semaphore holt beim nächsten Lauf automatisch den neuen Stand.

Technologien: Ansible, Semaphore UI 2.19, Docker, GNS3, PowerShell (auf den PCs), Python (Auswertung als
Ansible-Filter-Plugin, nur Standardbibliothek), YAML + JSON-Schema, GitHub Actions (CI).

---

## 6. Ablauf einer Unterrichtsstunde (Kernfolie, gut als 3-Schritt-Grafik)

1. **Unterricht starten** → Lerntopologie aus Auswahlliste wählen → Run.
   ENAF prüft PCs und GNS3, baut die Topologie auf allen PCs auf und startet die Geräte.
   Ausgeschaltete PCs werden gemeldet, der Rest läuft weiter. Bestehende Schülerarbeit bleibt erhalten.
2. **Schüler:innen lösen die Aufgabe** in GNS3.
3. **Abgabe & Auswertung** → Run → pro PC Punkte, Note und Feedback, am Ende eine **Klassenübersicht**.

Beispiel-Ausgabe im Log (für eine Folie mit Code-/Terminal-Optik geeignet, Werte sind Testdaten):
```
ERGEBNIS: 77.5 / 95 Punkte (81.6 %) -> Gut (2)
3. Router-Schnittstellen  [20/24 P]
  [FEHL] R-ZENTRALE Gi0/1
      erwartet: Gi0/1 172.31.5.34 255.255.255.252 aktiv
      gefunden: Gi0/1 172.31.5.33 255.255.255.252
      Diagnose: richtiges Netz, aber falsche Hostadresse (erwartet .34)
      Warum:    Im /30-Transfernetz gibt es nur die Hosts .33 und .34 …
```
`[OK]` erfüllt · `[TEIL]` teilweise erfüllt · `[FEHL]` nicht erfüllt.
Der Lauf wird nur dann **rot**, wenn ein PC nicht ausgewertet werden konnte, nie wegen schlechter Punkte.

Zusätzlich: **Selbstkontrolle (ohne Punkte)** für Übungsstunden. Sie zeigt nur „erfüllt / nicht erfüllt“ und legt optional
eine HTML-Feedback-Seite am Schüler-PC ab.

---

## 7. H6/O4: Wie die Auswertung funktioniert

- Am PC liest ein PowerShell-Skript über die GNS3-API Projekt, Geräte und Kabel aus. Danach fragt es **alle Gerätekonsolen
  parallel** ab: `show running-config`, `show ip interface brief`, weitere show-Befehle, VPCS `show ip`.
- Danach folgen Pings für Funktionstests („Konfiguration sieht richtig aus“ heißt noch nicht „Netz funktioniert“).
- Die Bewertung selbst läuft am Server in Python: Sie erkennt Parameter, füllt das Schema, führt die Checks aus und berechnet Punkte und Note.
- **Bewertungsschema** pro Aufgabe (YAML): Kategorien = Aufgaben der Angabe. Jeder Check hat einen Typ, die Geräte,
  Punkte pro Gerät und eine Begründung („warum“).
- Check-Typen: hostname, config, abschnitt, interface, route / keine_route, default_gateway, vpcs, ping, ausgabe.
- Geprüft werden u. a.: Grundkonfiguration, Interface-Adressen (inkl. Subinterfaces/SVIs), Routen, Routing-Protokolle,
  DHCP, ACLs, NAT, VLANs, EtherChannel, VTP, Endgeräte und eine Ping-Matrix.
- **Topologie-Kontrolle automatisch**: Sind alle Geräte vorhanden und gestartet, und steckt jedes Kabel am richtigen Port?
- **Katalognummer x** (individuelle Adressen je Schüler:in) wird automatisch aus der Konfiguration erkannt
  (Mehrheitsentscheid, Warnung bei uneinheitlichen Werten).
- **Punkte und Note:** Punkte gibt es pro Gerät, dadurch entstehen automatisch Teilpunkte. Österreichischer Notenschlüssel als Standard
  (≥ 89 % Sehr gut, ≥ 76 % Gut, ≥ 63 % Befriedigend, ≥ 50 % Genügend). „Voraussetzungen“ verhindern Gratispunkte
  in einem unkonfigurierten Netz.

**Designentscheidung (eigene Folie möglich): Warum Konsole statt SSH/API?**

| Variante | Ergebnis |
|---|---|
| Telnet über GNS3-Konsole | **gewählt**: funktioniert unabhängig davon, was Schüler:innen konfiguriert haben |
| SSH | verworfen: braucht genau die Konfiguration, die geprüft werden soll |
| GNS3-API (Config-Dateien) | nur für Topologie-Kontrolle, da IOSv die Config nicht über die API liefert |
| RESTCONF/NETCONF | verworfen: IOSv 15.9 unterstützt es nicht |

---

## 8. H5: Zentrale Verwaltung

- **Workflows als Playbooks**: „Unterricht starten“ (PCs prüfen → Topologie prüfen → aufbauen und starten) und
  „Abgabe & Auswertung“ (optional Sicherung über H3 → Auswertung über H6). Diese verbinden die Bausteine aller Teammitglieder.
  Workflows sind in Semaphore eine kostenpflichtige Pro-Funktion, deshalb wurden sie als Playbooks gelöst.
- **Semaphore als Code** (`semaphore/enaf_projekt.yml`): Reiter, alle **21 Templates** des Teams, Formularfelder,
  Auswahllisten und Variable Groups sind in einer Datei beschrieben. Das Template „ENAF Semaphore einrichten“
  zeigt zuerst eine **Vorschau** (NEU / GEÄNDERT / OK) und wendet die Änderungen erst danach an. Es ist idempotent.
- Neue Topologie oder neue Aufgabe committen: Sie erscheint automatisch in den Auswahllisten.
- Reiter in der Oberfläche: Unterricht · Auswertung · Aufgaben · Server · H1_GNS3VM · H2_Topologie.

---

## 9. H7: Konsolidierung und Produkt

**Neue Aufgabe ohne Programmieren („Neue Aufgabe aus Musterlösung“):**
1. Die Lehrkraft baut die Topologie in GNS3 und löst die Aufgabe einmal selbst.
2. Das Template liest die Lösung aus und erzeugt daraus automatisch das Bewertungsschema.
   Es prüft dabei selbst: **Die eigene Musterlösung muss 100 % ergeben**, sonst wird nichts abgelegt.
3. Die Aufgabe steht danach sofort in den Auswahllisten. Die Musterlösung kann über Mattias' Config-Recovery auf jedem PC
   eingespielt werden.
   Beispiel aus dem Test: Schema mit 114 Prüfpunkten automatisch erzeugt, Selbsttest 100 %.

**Machbarkeitsanalyse „Eigener Semaphore-Fork?“ (Nutzwertanalyse, gut als Balkendiagramm):**

| Variante | Nutzwert |
|---|---|
| A: Code-Fork (eigene Version von Semaphore) | 38 % |
| **B: Konfiguration als Code + ENAF-Edition** | **92 % → gewählt** |
| C: eigenes Begleit-Portal über die API | 65 % (sinnvolle Ausbaustufe) |
| D: Beitrag zum Original-Projekt (Upstream) | 79 % (zeitlich nicht planbar) |

Gewichtete Kriterien: Betrieb ohne Wartung nach Projektende (25 %), Sicherheitsupdates (20 %), Passgenauigkeit
(20 %), Aufwand (15 %), Ressourcen (10 %), Upgradefähigkeit (10 %).
Begründung: Ein Fork würde ohne laufende Betreuung schnell veralten und zum Sicherheitsrisiko im Schulnetz werden.

**ENAF-Server als installierbares Produkt:**
- Linux: Debian-Paket `enaf-server` (`apt install …`, dann `enaf setup`). Befehle `status`, `setup`, `update`,
  `backup` und `logs`. Getestet auf Ubuntu 24.04.
- Windows: `Install-ENAF.ps1` mit Docker Desktop. Ansible läuft auch hier im Linux-Container.
- Der Installer richtet Semaphore in einer festen Version ein und erzeugt das komplette ENAF-Projekt automatisch.
  Zufallspasswörter werden dabei generiert.

---

## 10. Qualitätssicherung

- **Branch-Workflow**: Jede Änderung entsteht auf einem eigenen Feature-Branch und kommt per Pull Request nach `main`. Die CI muss
  grün sein. Versionierung nach SemVer mit CHANGELOG.
- **GitHub Actions „ENAF CI“** prüft automatisch:
  - Unit-Tests (56 Testfälle),
  - alle Bewertungsschemata,
  - die Syntax aller Playbooks,
  - einen Integrationstest gegen einen selbst geschriebenen **GNS3-/Cisco-Simulator**,
  - einen kompletten Auswertungslauf mit simulierten PCs,
  - einen Ende-zu-Ende-Test des Linux-Installers.
- **Ende-zu-Ende-Test auf echten Geräten** (IOSv 15.9, IOSvL2, VPCS):
  - Topologie aufbauen, leeres Netz auswerten: **0/95**.
  - Musterlösung einspielen und auswerten: **95/95 → Sehr gut**, Katalognummer automatisch erkannt.
  - Fehler gezielt einbauen: **81,5/95 → Gut**. Alle eingebauten Fehler wurden mit Diagnose erkannt, die Summe der Abzüge stimmt.
  - Danach wurde die Testumgebung wieder sauber entfernt.
- Im Test gefunden und behoben: 18 Fehler, z. B. Gratispunkte durch eine Werkseinstellung von IOSv und abgeschnittene
  Daten bei der Rückgabe von Windows.
- Changelog, Testmatrix und ein laufendes Arbeitsprotokoll dokumentieren jede Entscheidung.

---

## 11. Sicherheit und Datenschutz (eigene Folie)

- Keine Passwörter im Repository. Secrets liegen nur verschlüsselt in Semaphore.
- Die Auswertung arbeitet **nur lesend** an den Geräten (show, ping). Hat ENAF selbst etwas umgestellt, etwa durch `enable`, wird der vorgefundene Zustand
  danach wiederhergestellt.
- Passwörter und Hashes aus den Konfigurationen werden vor jeder Ausgabe **maskiert**.
- **Keine Ergebnisdateien am Server**: Ergebnisse stehen nur im Log des Laufs, optional als HTML-Seite am jeweiligen Schüler-PC.
- Identifikation nur über PC-Namen, keine Schülernamen.
- Schüler:innen bekommen keinen eigenen Semaphore-Zugang, weil Semaphore keine Rechte pro PC kennt.

---

## 12. Grenzen und Ausblick (ehrlich bleiben)

- Unterstützt werden Cisco IOS/IOSv/IOSvL2 und VPCS. Andere Hersteller sind laut Antrag bewusst kein Ziel.
- Die Geräte müssen laufen, und das GNS3-Projekt muss am PC geöffnet sein.
- Windows-Installer: Er ist gebaut, wird aber im Team-Labor noch getestet. Rückmeldungen von Mattias' Labortest sind teilweise
  eingearbeitet, der Rest ist offen.
- Ausbaustufe: ein kleines Portal (Variante C) für die Selbstkontrolle durch Schüler:innen mit eigenem Login.
- Idee: eine gemeinsame Konsolen-Komponente für H3/H4/H6, weil ähnlicher Code an zwei Stellen liegt. Das erfordert Absprache im Team.

Aktueller Stand: Version 0.1.0 (noch nicht als Release getaggt), rund 80 Commits und knapp 20 Pull Requests.
Fünf Lerntopologien im Repository: NovaTech, Berlin/Paris, VLAN/RoaS/EtherChannel, Linz/Graz/Salzburg, Föderationsnetz.
Drei davon haben schon ein fertiges Bewertungsschema.

---

## 13. Vorschlag Foliengliederung

1. **Titel**: ENAF – Enterprise Network Automation Framework · Diplomarbeit HTL Rennweg 2026/27 · Team
2. **Ausgangslage / Problem**
3. **Ziel und Lösung in einem Satz** (+ kleines Architekturbild)
4. **Team und Aufteilung** (Tabelle H1–H8, Laurins Teil hervorgehoben)
5. **Architektur** (Diagramm aus Abschnitt 5)
6. **Ablauf einer Unterrichtsstunde** (3 Schritte)
7. **H5 Zentrale Verwaltung**: Workflows und Semaphore als Code
8. **H6 Auswertung**: wie es funktioniert (Ablaufdiagramm)
9. **Beispiel-Feedback** (Log-Ausschnitt in Terminal-Optik)
10. **Designentscheidung**: Konsole statt SSH/API
11. **H7 Neue Aufgabe aus Musterlösung** (3 Schritte, „Selbsttest 100 %“)
12. **Fork-Analyse** (Balkendiagramm Nutzwert A/B/C/D)
13. **Produkt: ENAF-Server Installer** (Linux / Windows)
14. **Qualitätssicherung**: CI-Pipeline und Ende-zu-Ende-Ergebnisse (0 → 95 → 81,5 Punkte)

*Technischer Block (zusätzlich 5–7 Folien, Inhalt aus Abschnitt 15, kann vor „Sicherheit“ oder als zweiter Teil kommen):*

- T1 **Repository-Aufbau**: Ordner und wofür sie da sind
- T2 **Ablauf eines Laufs**: von Klick bis Log (Sequenzdiagramm)
- T3 **Auswertung im Detail**: Sammler am PC → JSON → Python-Bewertung
- T4 **Bewertungsschema**: YAML-Beispiel mit Check, Punkten, Begründung
- T5 **Semaphore als Code**: Soll/Ist-Vergleich über die REST-API (Plan → Vorschau → Anwenden)
- T6 **CI-Pipeline und Simulator**
- T7 **Produkt**: Paketaufbau (Debian-Paket, systemd, Docker Compose, Bootstrap)
15. **Sicherheit und Datenschutz**
16. **Grenzen und Ausblick**
17. **Demo / Fragen**

Screenshots: siehe Abschnitt 16 (fertige Bilder). Wo keins passt, Platzhalter `[Screenshot: …]` setzen, z. B. für:
- die Semaphore-Oberfläche mit den Reitern Unterricht/Auswertung,
- das Startformular mit der Auswahlliste „Lerntopologie“,
- das Log mit ERGEBNIS und Klassenübersicht,
- eine GNS3-Topologie (NovaTech),
- grüne GitHub-Actions-Läufe.

---

## 14. Begriffe (für eine Backup-Folie oder die Sprechernotizen)

| Begriff | Bedeutung |
|---|---|
| Semaphore UI | Weboberfläche zum Starten von Ansible-Playbooks |
| Template | gespeicherter Startknopf für ein Playbook mit Formular |
| Survey | Formularfelder beim Start (Auswahllisten etc.) |
| Variable Group | Variablen und Secrets für Templates |
| Inventory | Liste der PCs (Gruppen = Räume) |
| Playbook / Rolle | Ansible-Ablauf / wiederverwendbarer Baustein |
| Topologie (H2) | YAML-Bauplan eines GNS3-Projekts |
| Bewertungsschema | YAML mit Checks, Punkten und Begründungen |
| Musterlösung | von der Lehrkraft gelöste Topologie, Grundlage für das automatisch erzeugte Schema |
| CI | automatische Tests bei jeder Änderung (GitHub Actions) |

---

## 15. Technische Beschreibung und Erklärung (eigener Block in der Präsentation)

Dieser Teil richtet sich an technisch versierte Zuhörer:innen. Er soll erklären, **wie** ENAF intern arbeitet,
nicht nur **was** es kann. Gerne mit Diagrammen, kurzen Code-/YAML-Ausschnitten und Pfeilen statt Fließtext.

### 15.1 Repository-Aufbau (ein Git-Repository für alles)

| Ordner | Inhalt |
|---|---|
| `playbooks/` | Einstiegspunkte, je ein Playbook pro Semaphore-Template (H1–H7) |
| `roles/` | wiederverwendbare Bausteine: `gns3vm_v4/v6` (H1), `gns3topo` (H2), `enaf_eval` (H6/H7), `enaf_semaphore` (H5/H7), `docker`, `stacks` (Server) |
| `topologies/` | H2-Baupläne der Lerntopologien (YAML), nach Klassen geordnet |
| `evaluation/` | Bewertungsschemata, gleicher relativer Pfad wie die Topologie |
| `schemas/` | JSON-Schema für die Bewertungsschemata (Autovervollständigung und Prüfung in VS Code) |
| `semaphore/enaf_projekt.yml` | Soll-Zustand des Semaphore-Projekts (Reiter, 21 Templates, Formulare, Variable Groups) |
| `inventory/` | PC-Listen (Gruppen = Räume), Verbindungseinstellungen für WinRM |
| `tools/` | Kommandozeilenwerkzeuge (`gns3_to_yaml.py`, `enaf_aufgabe.py`) |
| `product/` | Installer: Debian-Paket, Windows-Skript, Docker-Compose-Stack, Bootstrap |
| `tests/` | Unit-Tests, Integrationstests, GNS3-/Cisco-Simulator |
| `.github/workflows/` | CI (`enaf-ci.yml`) und Release (`enaf-release.yml`) |

### 15.2 Ablauf eines Laufs (Sequenzdiagramm)

1. Die Lehrkraft klickt in Semaphore auf *Run* und füllt das Formular aus (Survey mit Auswahllisten).
2. Semaphore klont den aktuellen Stand des Repositorys (`main`) und startet `ansible-playbook` im Container.
3. Ansible verbindet sich per **WinRM** mit allen PCs des Inventorys, parallel.
4. Auf jedem PC wird ein PowerShell-Skript **im Speicher** ausgeführt. Es wird nichts installiert.
5. Die Ergebnisse kommen als strukturierte Daten zurück. Ansible bewertet sie und schreibt das Ergebnis ins Log.
6. Fehler bei einzelnen PCs (aus, nicht erreichbar) brechen den Lauf nicht ab. Sie erscheinen in der Klassenübersicht
   (`ignore_unreachable` + `block/rescue`).

Workflows wie „Unterricht starten“ verketten die Playbooks der Teammitglieder mit `import_playbook` bzw. rufen
deren Rollen mit festen Variablen auf (z. B. `gns3topo_action: check|build`). Dadurch bleiben die Bausteine der
anderen unverändert und werden nur wiederverwendet.

### 15.3 Auswertung im Detail (H6/O4)

```
Schüler-PC (PowerShell, Get-EnafDeviceState.ps1, nur lesend)
  1. GNS3-Zugang aus gns3_server.ini des angemeldeten Benutzers lesen (Passwort verlässt den PC nicht)
  2. GNS3-REST-API: Projekt, Geräte, Kabel, Status
  3. Telnet auf alle Gerätekonsolen parallel (bis zu 6 gleichzeitig):
     enable · terminal length 0 · show running-config · show ip interface brief · weitere show-Befehle · VPCS: show ip
  4. Konsole in den vorgefundenen Zustand zurücksetzen
        │  JSON (Ist-Stand, nur im Speicher, no_log)
        ▼
Ansible-Controller (Python-Filter-Plugin enaf_eval.py, nur Standardbibliothek)
  5. Parameter erkennen (Katalognummer x per Mehrheitsentscheid)
  6. Schema mit Jinja füllen ({{ x }} → 5)
  7. zweiter Aufruf am PC: Pings laut Schema
  8. Checks ausführen → Punkte pro Gerät → Kategorie → Gesamt → Note
  9. Passwörter/Hashes maskieren → Text ins Log (+ optional HTML am PC)
```

Technische Punkte, die sich gut erklären lassen:
- **Warum Python am Controller?** Die Bewertung ist so mit Unit-Tests prüfbar und braucht keine zusätzlichen Pakete im
  Semaphore-Container. Der Server sollte nicht verändert werden.
- **Diagnosen statt nur „falsch“**: Der Vergleich erkennt typische Fehlerbilder, z. B. „richtiges Netz, falsche
  Hostadresse“, „Maske /24 statt /26“, „shutdown“, „falscher Next-Hop“ und „enable password statt enable secret“.
- **Voraussetzungen**: Ein Check zählt erst, wenn ein anderer erfüllt ist. So verhindert ENAF Gratispunkte durch
  Werkseinstellungen (gefunden am echten IOSv: `no ip domain lookup` ist ab Werk gesetzt).
- **Robustheit**: Die Rückgabetiefe von `win_powershell` war standardmäßig zu klein (Tiefe 2) und hat die Daten abgeschnitten.
  Der Fehler wurde im Test an echten Geräten gefunden. Behoben ist er mit `depth: 10` und einer Strukturprüfung samt klarer Meldung.

### 15.4 Bewertungsschema (Beispiel für eine Folie, vereinfacht)

```yaml
kategorien:
  - titel: "3. Router-Schnittstellen"
    checks:
      - typ: interface
        geraete: [R-ZENTRALE]
        interface: Gi0/1
        ip: "172.31.{{ x }}.34"
        maske: 255.255.255.252
        punkte: 1
        warum: "Im /30-Transfernetz gibt es nur zwei Hosts; R-ZENTRALE bekommt laut Plan die höchste Adresse."
```
Hinweis: Das Beispiel zeigt den Aufbau sinngemäß. Die genauen Feldnamen stehen in `evaluation/README.md`. Auf der Folie als
„vereinfacht“ kennzeichnen.

**Schema aus Musterlösung** (`tools/enaf_aufgabe.py aus-loesung` bzw. Template „Neue Aufgabe aus Musterlösung“):
Der Generator liest die gelöste Topologie aus und erzeugt dafür Checks: je Interface, Route, VLAN und so weiter sowie eine Ping-Matrix.
Werte, die von der Katalognummer abhängen, ersetzt er durch `{{ x }}`. Danach bewertet er die eigene Lösung, und nur bei 100 % wird
das Schema gespeichert.

### 15.5 Semaphore als Code (H5/H7)

```
enaf_projekt.yml (Soll)      Semaphore REST-API (Ist)
        └──────────┬──────────────────┘
                   ▼
   Filter-Plugin enaf_semaphore.py: Vergleich → Plan
                   ▼
   Vorschau: NEU / GEÄNDERT / OK pro Reiter, Template, Variable Group
                   ▼  (nur wenn „Anwenden“ gewählt)
   POST/PUT an die API → erneut ausführen ändert nichts mehr (idempotent)
```
- Auswahllisten werden dynamisch aus dem Repository erzeugt (Platzhalter `@topologien`, `@lerntopologien`,
  `@auswertungen`): Eine neue Datei in `topologies/` erscheint dadurch automatisch im Dropdown.
- Variable Groups: Fehlende Gruppen werden angelegt, bestehende nie verändert. Deshalb landen keine Secrets im Repository.
- Testmodus: Mit einem Namenspräfix und einem eigenen Repository-Eintrag lassen sich Kopien der Templates gegen einen Feature-Branch
  testen, während der Unterricht weiter auf `main` läuft.
- Grund für die Lösung über Playbooks: Workflows sind in Semaphore eine Pro-Funktion (in der Community-Edition nur ein Stub in der API).

### 15.6 CI-Pipeline und Simulator

```
git push / Pull Request
  └─ GitHub Actions „ENAF CI“
       ├─ Job test:    Unit-Tests (Python) · Schemaprüfung aller Bewertungen · Syntax aller Playbooks
       │               · Integrationstest: PowerShell 7 gegen selbstgeschriebenen GNS3-/Cisco-Simulator (Python, Telnet)
       │               · kompletter H6-Lauf mit simulierten PCs · „Aufgabe erfassen“ mit simulierten PCs
       └─ Job produkt: .deb bauen → auf frischem Ubuntu 24.04 installieren → enaf setup (2×, idempotent) → Backup → Deinstallation
Tag vX.Y.Z  └─ Release-Workflow: .deb + Windows-ZIP
```
- Der **Simulator** spielt GNS3-API und Cisco-Konsolen nach, auch mit Passwortschutz und fehlerhaften Konfigurationen.
  Er protokolliert jeden empfangenen Befehl. Damit ist nachgewiesen, dass die Auswertung nur lesende Befehle sendet.
- Branch → Pull Request → grüne CI → Merge. Versionierung nach SemVer.

### 15.7 Produkt (ENAF-Server)

| Baustein | Aufgabe |
|---|---|
| `docker-compose.yml` | Semaphore-Container in fester Version, Daten in Docker-Volumes |
| `bootstrap.yml` | legt beim ersten Start Projekt, Repository, Inventories, Variable Groups und das Einrichtungs-Template an |
| systemd-Dienst `enaf-server` | startet den Stack beim Booten |
| CLI `enaf` | `status`, `setup`, `update <version>` (mit Backup vorher), `backup`, `logs`, `passwort` |
| `Install-ENAF.ps1` | Windows-Variante mit Docker Desktop, Ansible läuft auch dort im Linux-Container |

Sicherheit im Installer: Passwort und Verschlüsselungsschlüssel werden zufällig erzeugt, die Konfigurationsdatei ist nur für
root lesbar (0600), und das Repository-Token wird verschlüsselt in Semaphore abgelegt.

---

## 16. Fertige Screenshots (Ordner `ENAF_Praesentation_Screenshots/`)

Die Bilder kommen aus dem echten Schul-Semaphore (PNG, ca. 1200 × 1250 px, hochkant). Lade sie zusammen mit dieser Datei
hoch und setze sie auf die passenden Folien. Am besten passen sie neben den Text (Bild rechts, 2–3 Stichpunkte links) oder
auf eigene Vollbild-Folien mit kurzer Bildunterschrift. Die Logs sind auf Englisch und Deutsch gemischt, weil Semaphore
englisch ist. Das darf so bleiben.

| Datei | Zeigt | Passende Folie |
|---|---|---|
| `01_semaphore_reiter_unterricht.png` | Reiter „Unterricht“ mit den zwei Templates „Unterricht starten“ und „Abgabe & Auswertung“ | 6 Ablauf Unterrichtsstunde, 7 H5 |
| `02_semaphore_alle_templates.png` | alle Templates des Teams in einer Liste mit Status „Success“ | 4 Team, 7 H5 (Semaphore als Code) |
| `03_semaphore_reiter_auswertung.png` | Reiter „Auswertung“ (H6 Auswertung, Selbstkontrolle) | 8 H6 |
| `04_semaphore_reiter_aufgaben.png` | Reiter „Aufgaben“ (Neue Aufgabe aus Musterlösung, Aufgaben prüfen) | 11 H7 |
| `05_semaphore_startformular.png` | Startformular von „Unterricht starten“: nur Auswahllisten/Felder, keine Kommandozeile | 6 Ablauf |
| `06_semaphore_auswahlliste_lerntopologie.png` | geöffnete Auswahlliste „Lerntopologie“ | 6 Ablauf, T5 |
| `07_semaphore_log_ergebnis_feedback.png` | **Kernbild**: ERGEBNIS 81,5/95 → Gut (2), x automatisch erkannt, [OK]/[TEIL]/[FEHL] mit erwartet/gefunden/Diagnose/Warum/Tipp | 9 Beispiel-Feedback |
| `08_semaphore_log_diagnosen.png` | weitere Diagnosen: falsches Endgeräte-Netz, Route mit falscher Maske, Provider-Route ins private Netz | 9 oder T3 |
| `09_semaphore_log_klassenuebersicht.png` | Klassenübersicht am Ende des Laufs (PC, Projekt, Punkte, %, Note) | 6 Ablauf, 8 H6 |
| `10_semaphore_verlauf.png` | Verlauf aller Läufe (History) | 14 Qualitätssicherung |
| `11_semaphore_aufgabe_aus_musterloesung_selbsttest.png` | „Neue Aufgabe aus Musterlösung“: 49 Prüfpunkte, 34 Punkte, „Selbsttest: OK – Musterlösung ergibt 100 %“, darunter Beginn des erzeugten Schemas | 11 H7 |
| `12_semaphore_generiertes_bewertungsschema.png` | automatisch erzeugtes Bewertungsschema (echtes YAML mit Checks, Punkten, „warum“) | T4 Bewertungsschema |
| `13_semaphore_reiter_h2_topologie.png` | Reiter „H2_Topologie“ (Henrys Templates) | 4 Team |
| `20_github_repository.png` | GitHub-Repository: Ordnerstruktur, 81 Commits, 19 Branches, Sprachen (Python 76 %, PowerShell 21 %) | T1 Repository-Aufbau |
| `21_github_actions_ci.png` | Liste der CI-Läufe (96 Läufe, fast alle grün, Feature-Branches und `main`) | 14 Qualitätssicherung, T6 |
| `22_github_pull_requests.png` | Liste der Pull Requests | 14 Qualitätssicherung (Branch-Workflow) |
| `23_github_ci_lauf_jobs.png` | ein CI-Lauf mit den Jobs `test` → `produkt`, beide grün, 3 min 38 s | T6 CI-Pipeline |
| `24_github_pull_request_17.png` | ein gemergter Pull Request (H5/H7 Variable Groups) mit Beschreibung | 14 Qualitätssicherung |

Hinweise:
- Die Läufe stammen aus Tests am Test-Client (PC-Name „win-client“), es sind **keine Schülerdaten** darin.
  Die IP-Adressen im Log sind Übungsadressen der Aufgabe, keine Adressen des Schulnetzes.
- Benutzernamen der Teammitglieder („laurin“, „henry“, GitHub-Konten „htl3r-…“) sind sichtbar. Für eine interne Präsentation ist das in Ordnung.
- `20_github_repository.png` zeigt oben den GitHub-Hinweis „Your main branch isn't protected“. Begründung, falls jemand fragt:
  Branch-Schutz ist für private Repositories im kostenlosen Plan nicht verfügbar, deshalb Absicherung über Pull Requests + CI.
  Wenn der Hinweis stört, das Bild oben beschneiden.
