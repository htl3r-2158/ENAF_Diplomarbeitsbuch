# Hinweise für Claude in diesem Repo

Dieses Repo ist das **Diplomarbeitsbuch** zu ENAF (Typst, Vorlage `htl3r-da` der HTL Rennweg). Der Projektcode liegt in
https://github.com/htl3r-2158/ENAF_Ansible_Playbook. Fakten über das Projekt kommen von dort oder aus `handover/`, nicht aus Vermutungen.

## Vor jeder Arbeit lesen
1. `handover/README.md`: wie die Handover-Dateien funktionieren
2. `handover/2026-12-23_Teammeeting_Plan.md`: Zeitplan, Aufteilung, Regeln
3. `handover/Diplomarbeitsbuch_Guide.md`: Aufbau und Schreibregeln
4. `handover/ENAF_Projektueberblick.md`: was ENAF ist und wie es funktioniert
5. die neueste Datei in `handover/` mit Datum im Namen

## Regeln
- **Jedes Kapitel gehört genau einer Person** (`#htl3r.author("Name")`). Text nur im Kapitel der Person schreiben, die dich gerade beauftragt. Fremde Kapitel nur nach ausdrücklicher Bitte ändern, sonst Hinweise als Kommentar im PR oder in einer Handover-Datei.
- Keine Zahlen, Ergebnisse oder Funktionen erfinden. Unklares markierst du mit `#htl3r.todo[...]`.
- Quellen in `refs.yml`, Abkürzungen in `abbr.yml`. Harvard-Zitierweise der Vorlage verwenden.
- Bauen mit **Typst 0.13.1**: `typst compile main.typ`. Vor jedem PR muss der Build fehlerfrei laufen.
- Das Repo ist **öffentlich**: keine Passwörter, Tokens, IP-Adressen oder Hostnamen interner Server, keine Schülerdaten.
- Arbeiten auf einem Branch und per Pull Request, nie direkt auf `main`.
- Am Ende einer Sitzung eine Handover-Datei nach `handover/_VORLAGE_Handover.md` anlegen oder aktualisieren.
