# Guide: Diplomarbeitsbuch an der HTL Rennweg

## Was ist verbindlich?

Maßgeblich ist die **Word-Vorlage der Schule** (Stand 2024/25) und das, was Betreuer bzw. Abteilung vorgeben. Schüler der HTL Rennweg haben die Vorlage in das Typst-Paket **`htl3r-da`** nachgebaut. Das Layout ist identisch, nur die Schriften weichen absichtlich ab. Der Aufbau unten stammt aus dem Code dieses Pakets.

## Aufbau des Buchs (Reihenfolge)

| # | Teil | Inhalt / Hinweis |
|---|---|---|
| 1 | **Deckblatt** | Titel, Untertitel, Abteilung (ITN), Schuljahr, Autoren |
| 2 | **Kurzfassung (DE) + Abstract (EN)** | je etwa ½ Seite: Problem, Lösung, Ergebnis. Zuletzt schreiben! |
| 3 | **Vorwort / Betreuer und Partner** | Betreuer mit akademischem Titel, Projektpartner bzw. Sponsoren |
| 4 | **Eidesstattliche Erklärung** | Alle Autoren unterschreiben. Enthält eine **Klausel zu generativer KI**, die zur tatsächlichen Nutzung passen muss (mit dem Betreuer klären) |
| 5 | **Verzeichnisse** | Inhaltsverzeichnis (Abbildungen etc.) |
| 6 | **Hauptteil** | Kapitel. **Jede Seite zeigt in der Fußzeile „Autor: Name“**, weil jedes Kapitel eindeutig einem Autor gehört |
| 7 | **Abkürzungsverzeichnis + Glossar** | aus `abbr.yml` |
| 8 | **Literaturverzeichnis** | Harvard-Stil „(Autor Jahr)“, Paraphrase mit „vgl.“ |
| 9 | **Anhang** (optional) | Configs, Playbook-Auszüge, Protokolle |

Formales aus der Vorlage: Die Vorlage ist für Bindung ausgelegt, mit Leerseiten zwischen den Teilen. Der Vorspann hat römische Seitenzahlen, der Hauptteil arabische ab 1. Abbildungen, Tabellen und Code werden pro Kapitel nummeriert (1.1, 1.2 …). Der Text steht im Blocksatz und auf Deutsch.

## Wie man so ein Buch schreibt

1. **Gliederung zuerst.** Bevor jemand Text schreibt, bekommt jedes Kapitel Überschriften bis Ebene 3 und Stichpunkte.
2. **Für ein Fachpublikum schreiben.** Ein Techniker, der ENAF nicht kennt, muss jedes Kapitel verstehen können. Begriffe beim ersten Auftreten erklären oder ins Glossar aufnehmen.
3. **Aufbau eines Fachkapitels:** Anforderung bzw. Ziel → Grundlagen, nur so viel wie nötig → Varianten und Entscheidung mit Begründung → Umsetzung → Test bzw. Ergebnis → Probleme und Lösungen. Die Begründungen der Entscheidungen bringen die meisten Punkte, nicht das Beschreiben von Code.
4. **Belege.** Jede Aussage, die nicht von uns stammt, bekommt eine Quelle. Bevorzugt sind offizielle Dokus wie die Ansible-, Semaphore- oder Cisco-Dokumentation. Wikipedia und Foren höchstens ergänzend. Es gibt eine Plagiatsprüfung.
5. **Bilder.** Jede Abbildung hat eine Beschriftung, wird im Text erwähnt („siehe Abbildung 4.2“) und hat eine Quelle oder „eigene Darstellung“. Auf Screenshots keine Passwörter, Tokens oder Schülernamen.
6. **Code sparsam.** Im Text nur kurze, relevante Ausschnitte, komplette Dateien in den Anhang oder per Verweis aufs Repo.
7. **Konsistenz.** Gleiche Begriffe (z. B. immer „Bewertungsschema“, nicht abwechselnd „Rubric“), gleiche Zeitform, unpersönlicher Stil.
8. **Kurzfassung, Abstract, Einleitung und Fazit kommen zum Schluss**, wenn der Inhalt feststeht.
9. **Gegenlesen** über Kreuz, danach eine Endkorrektur auf Rechtschreibung, Verweise und Verzeichnisse.

## Typst-Vorlage starten (falls wir sie nehmen)

Für dieses Repo schon erledigt, siehe `README.md`.

- `main.typ`: Titel, `department: "ITN"`, Schuljahr, Autoren mit Betreuer, Sponsoren, Datum, KI-Klausel
- `chapter/*.typ`: ein File pro Kapitel, erste Zeile `#htl3r.author("Name")`
- `text/kurzfassung.typ`, `text/abstract.typ`, `abbr.yml` (Abkürzungen), `refs.yml` (Quellen)
- Hilfsfunktionen: `#htl3r.short[...]` bzw. `#htl3r.long[...]` für Abkürzungen, `#htl3r.code-file(...)` und Syntax-Highlighting für Cisco und PowerShell, `#htl3r.todo[...]` für offene Stellen
- Voraussetzung: Typst ≥ 0.13 und die in der Vorlage verwendeten Schriften. Ohne die Schriften bricht der Build mit einem Hinweis ab.

## Was die zwei fertigen Bücher zeigen (HTL Rennweg, ITN)

Beide Bücher sind als PDF in den Releases ihrer Repos verlinkt:
- **DiagNet: Test-Driven-Networking leicht gemacht** (2025/26, 4 Personen, 188 Seiten, [Repo](https://github.com/DiagNet/Buch)). Eine Web-App zur automatisierten Netzwerkdiagnose mit Django und pyATS. Thematisch das nächste Beispiel zu ENAF.
- **3BB: Sicherheit im Bahnnetz** (2024/25, 4 Personen, 232 Seiten, [Repo](https://github.com/DA-3BB/buch)). Absicherung zwischen IT und OT.

Daraus abgelesen:
- **Abgabe Ende April.** Das Datum am Deckblatt ist 24.04.2026 bzw. 30.04.2025. 3BB hatte davor am 04.04. ein **Korrekturexemplar** für den Betreuer.
- Das **Bibliotheksexemplar** wurde laut § 10 Abs. 1 PrüfOrd. BMHS im **ABA-Portal** eingereicht, digital signiert.
- Die Präambel verweist auf § 7(1) und § 24 PrüfOrd. BMHS, dazu Betreuer und Kooperationspartner.
- **Ehrenwörtliche Erklärung:** Benutzte KI-Werkzeuge müssen **mit Produktversion und Zweck** angegeben werden. Bei DiagNet ist zum Beispiel LanguageTool für die Rechtschreibung aufgeführt. Die Standardzeile „keine generative KI“ also nur behalten, wenn sie stimmt.
- Umfang etwa **45–60 Seiten pro Person**, inklusive Bildern.
- Beide Teams haben mit **Typst + GitHub** gearbeitet, mit Kapitel-PRs und Releases als Korrektur- und Endfassung.

**Quellen:** [htl3r-da auf Typst Universe](https://typst.app/universe/package/htl3r-da) · [GitHub HTL3R-Typst/htl3r-da](https://github.com/HTL3R-Typst/htl3r-da)
**Beim Betreuer bestätigen:** Abgabetermin, Seitenumfang, ob Typst statt Word erlaubt ist, Form des Begleitprotokolls, Upload in die Diplomarbeitsdatenbank, KI-Klausel.
