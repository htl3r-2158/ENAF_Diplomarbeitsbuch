# ENAF – Diplomarbeitsbuch

Diplomarbeitsbuch zu **ENAF (Enterprise Network Automation Framework)**, HTL Rennweg, Abteilung ITN, Schuljahr 2026/27.
Team: Laurin Wolf, Henry Schöfer, Mattias Kasza, Theo Hubinger, Nikola Cajic.

- Code des Projekts: https://github.com/htl3r-2158/ENAF_Ansible_Playbook
- Vorlage: Typst-Paket [`htl3r-da`](https://typst.app/universe/package/htl3r-da) (Nachbau der Word-Vorlage der HTL Rennweg)
- **Zuerst lesen:** [`handover/`](handover/): Zeitplan, Aufteilung, Guide, Projektüberblick

## Ordner

| Pfad | Inhalt |
|---|---|
| `main.typ` | Titel, Autoren, Betreuer, Reihenfolge der Kapitel |
| `chapter/` | ein File pro Kapitel. Erste Zeile `#htl3r.author("Name")` legt den Autor in der Fußzeile fest |
| `text/` | Kurzfassung (DE) und Abstract (EN) |
| `abbr.yml` | Abkürzungen und Glossar |
| `refs.yml` | Quellen (Literaturverzeichnis, Harvard-Stil) |
| `assets/` | Bilder und Grafiken, ein Unterordner pro Kapitel |
| `handover/` | Übergabe- und Kontextdateien für das Team und für Claude |
| `vorlage/htl3r-da-2.0.0/` | unveränderte Kopie der Typst-Vorlage zum Nachlesen (Lizenz siehe dort) |
| `vorlage/Vorlage_Beispiel.pdf` | so sieht die Vorlage mit Beispielinhalt aus (Code-Schrift ersetzt durch Consolas) |

## Bauen

Voraussetzungen:
1. **Typst 0.13.1.** Neuere Versionen (0.15) können die Vorlage derzeit nicht kompilieren, weil das Paket `codly 1.2.0` damit nicht mehr funktioniert.
   Download: https://github.com/typst/typst/releases/tag/v0.13.1 (Windows: `typst-x86_64-pc-windows-msvc.zip`)
2. **Schriften** müssen installiert sein: *Cambria* ist unter Windows schon dabei, *Source Code Pro* gibt es bei Google Fonts. Fehlt eine Schrift, bricht der Build mit einem Hinweis ab.

```powershell
typst compile main.typ ENAF_Diplomarbeitsbuch.pdf
```

Zum laufenden Schreiben: `typst watch main.typ`. Das PDF wird bei jedem Speichern neu gebaut. PDFs werden nicht eingecheckt.

## Zusammenarbeit

- Pro Kapitel bzw. Aufgabe ein **Branch** (`kapitel/h3-backup`, `fix/abbildungen` …) und Merge per **Pull Request**. Jeder PR wird von einer zweiten Person gelesen, Partner siehe Plan.
- Fertige Stände kommen als **Release**: `v0.9` Korrekturexemplar, `v1.0` fertiges Buch.
- Abbildungen unter `assets/<kapitel>/`. Jede Abbildung bekommt eine Beschriftung und eine Quelle („eigene Darstellung“).
- Offene Stellen markiert ihr mit `#htl3r.todo[...]`.
- **Keine Passwörter, Tokens, Schülernamen oder Noten** und keine internen Server-Details in Text, Bildern oder Handover-Dateien. Das Repo ist öffentlich.

## Termine (Kurzfassung)

| Datum | Meilenstein |
|---|---|
| 28.12. | Kapitelgerüst |
| 06.01. | ENAF Feature-Freeze |
| 13.–15.01. | Live-Test im Labor auf Echtgeräten |
| 16.01. | Code-Schluss |
| 18.01. | Rohfassung komplett |
| 19.–22.01. | Gegenlesen und Korrekturexemplar an die Betreuer |
| **31.01.** | **Buch fertig (`v1.0`)** |

Details: [`handover/2026-12-23_Teammeeting_Plan.md`](handover/2026-12-23_Teammeeting_Plan.md)
