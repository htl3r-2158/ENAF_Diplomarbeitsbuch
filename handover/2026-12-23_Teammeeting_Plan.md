# ENAF – Teammeeting 23.12.2026

**Ziel:** Bis Meetingende weiß jeder, was er bis 06.01. fertig baut, wie der Live-Test im Labor (13.–15.01.) abläuft und bis wann er schreibt. **Das Buch ist am 31.01. fertig.**
**Dauer:** ca. 60 min · **Teilnehmer:** Laurin, Henry, Mattias, Theo, Nikola

---

## Agenda

| # | Punkt | Zeit | Ergebnis |
|---|---|---|---|
| 1 | Stand-Runde: jeder 2 min (was läuft, was fehlt, was blockiert) | 10 min | Überblick |
| 2 | ENAF: was wird noch gebaut, was wird eingefroren | 15 min | Liste „noch fertig“ / „nicht mehr“ |
| 3 | Diplomarbeitsbuch: Vorlage, Gliederung, Kapitelaufteilung | 20 min | Gliederung + Verantwortliche |
| 4 | Organisation: Zeitplan, Tools, Reviews, Betreuer-Termine | 10 min | Meilensteine im Kalender |
| 5 | To-dos zusammenfassen | 5 min | Aufgabenliste mit Namen + Datum |

---

## 2 · ENAF – offene Punkte (Vorschlag zur Entscheidung)

**Funktional noch offen** (aus `docs/Abhaengigkeiten_Team.md`):
- **Henry (H1/H2):** Topologie-YAMLs für Berlin/Paris, VLAN/RoaS, Linz/Graz/Salzburg, StarTrek. Außerdem am UCS-Client Standby aus und die Zeitzone korrigieren. Bei H1-Deploy einen Modus „remote“ vorsehen, damit die Remote-GNS3-VM nicht überschrieben wird.
- **Mattias (H3/H4):** Das MOTD-Banner wird beim Restore nicht wiederhergestellt. Die Kontrolle direkt nach dem Booten soll wiederholt werden. Für Backups mit Passwort-Hashes fehlt eine Löschfrist. Klären, ob wir eine gemeinsame Konsolen-Rolle machen.
- **Theo/Nikola (H8/O5):** Bewertungsschemata bzw. Musterlösungs-Configs für die restlichen Topologien. Übungspasswörter in jede Angabe schreiben und „4xF“ klären.
- **Laurin (H5–H7/O4):** offene PR #4 (NovaTech-Musterlösungen), live die Templates „Auswahllisten aktualisieren“ und „ENAF Semaphore einrichten“ und eine eindeutige Fehlermeldung bei unbekanntem `enaf_pcs`.
- **Server:** Semaphore-Update einspielen, Image-Version pinnen, Speicherplatz am Server freimachen (Details intern).

**Vorschlag:** **Feature-Freeze am 06.01.** Danach folgt **Mitte Jänner der Live-Test im Labor auf Echtgeräten**, und dabei werden nur noch gefundene Fehler behoben. **Am 16.01. ist Code-Schluss.** Das Buch ist am 31.01. fertig. Was bis dahin nicht fertig ist, kommt ins Buch unter „Ausblick“.

---

## 3 · Diplomarbeitsbuch – Entscheidungen fürs Meeting

1. **Vorlage:** Word-Vorlage der Schule oder Typst-Paket `htl3r-da`? Beide sind gleich aufgebaut, siehe Guide unten. Empfehlung: **Typst + Git-Repo**. Damit gibt es keine Merge-Konflikte wie in Word, das Autor-Feld pro Kapitel setzt die Vorlage automatisch, und es gibt Code-Highlighting für Cisco und PowerShell. Vorher kurz beim Betreuer abklären, ob Typst okay ist.
2. **Gliederung** festlegen (Entwurf unten).
3. **Kapitelaufteilung:** Jeder schreibt seine Ziele, und im Fußzeilenfeld „Autor:“ steht nur ein Name pro Kapitel. Gemeinsame Kapitel brauchen genau einen Hauptverantwortlichen.
4. **Umfang:** Richtwert und Vorgaben beim Betreuer erfragen. Auf jeden Fall ähnlich viel pro Person.
5. **Gemeinsame Regeln:** Zitierweise (Harvard, ist in der Vorlage), Begriffe einheitlich über das Glossar (`abbr.yml`), Abbildungen immer mit Quelle. Auf Screenshots keine Schülerdaten.

Die Gliederung und Seitenaufteilung pro Person steht im Abschnitt **3a** gleich darunter. Die Kapiteldateien in `chapter/` sind danach angelegt.

Als Rohmaterial gibt es schon viel: `docs/ENAF_Handbuch.md`, `H5-H7_Arbeitsprotokoll.md`, `H7_Semaphore_Fork_Analyse.md`, `Testmatrix.md`, `H1_GNS3VM.md`, `H2_Topologien.md` sowie die Präsentations-Screenshots.

---

## 3a · Wer schreibt was und wie viel

### Wie es die zwei Rennweg-Bücher gemacht haben (aus der Fußzeile „Autor:“ gezählt)

| Buch | Seiten gesamt | ohne Autor (Vorspann, Verzeichnisse) | pro Person |
|---|---|---|---|
| DiagNet (4 Personen) | 188 | 49 | 52 / 34 / 27 / 26 |
| 3BB (4 Personen) | 232 | 43 | 59 / 58 / 37 / 35 |

Daraus folgt:
- **Jede Seite im Hauptteil gehört genau einer Person.** Auch die Einleitung bzw. das Vorwort hat einen Autor, es gibt keine Kapitel ohne Autor.
- Die Kapitel sind **nicht strikt pro Person gebündelt.** Bei DiagNet wechseln die Autoren mehrmals: Grundlagen, dann Umsetzung, dann Tests vom selben Autor an verschiedenen Stellen. Der Aufbau folgt dem Inhalt, nicht der Person.
- **Die Seitenzahlen waren ungleich**, 26 bis 59 Seiten pro Person. Wichtig ist, dass jeder einen klar abgegrenzten, technisch substanziellen Teil hat. Die Seitenzahl allein entscheidet nicht.
- **Unser Richtwert:** 35–50 Seiten pro Person, inklusive Abbildungen, Tabellen und Code. Bei 5 Personen wird das Buch insgesamt etwa 220–280 Seiten lang.

### Pflicht für jeden (Vorschlag als Teamregel)

1. **Eigene Kapitel mit `#htl3r.author("Name")`.** Die individuelle Leistung muss im Buch erkennbar sein, und daran wird jeder einzeln beurteilt.
2. **In jedem eigenen Fachteil:** Ziel bzw. Anforderung → nötige Grundlagen → Varianten und Entscheidung mit Begründung → Umsetzung → **Test und Ergebnis** → Probleme und Lösungen. Jeder schreibt seine Tests selbst, es gibt kein eigenes Testkapitel.
3. **Mindestens eine eigene Grafik** (Ablauf, Architektur oder Topologie), dazu Screenshots aus dem eigenen Teil.
4. **Quellen und Abkürzungen** pflegt jeder selbst in `refs.yml` und `abbr.yml`.
5. **Mindestens ein Abschnitt Grundlagen** zur eigenen Technologie, damit sich die Grundlagen nicht doppeln (Aufteilung siehe unten).
6. **Begleitprotokoll laufend führen**, mit Datum, Tätigkeit und Stunden.
7. **Ein Kapitel einer anderen Person gegenlesen**, Partner siehe unten.
8. **KI-Nutzung selbst angeben**, mit Werkzeug, Version und Zweck, für die Ehrenwörtliche Erklärung.
9. Ein Absatz für **Kurzfassung und Abstract** und ein Absatz für **Ergebnis und Ausblick** zum eigenen Teil. Eine Person fügt das am Ende zusammen.

### Aufteilung ENAF (Entwurf, im Meeting anpassen)

| Person | Kapitel / Abschnitte | Seiten ca. | liest gegen |
|---|---|---|---|
| **Laurin** (H5/H6/H7, O4) | Einleitung und Projektziele · Gesamtarchitektur und Ablauf einer Stunde · Grundlagen Semaphore und Git/CI · H5 zentrale Verwaltung, Semaphore als Code, CI · H6/O4 Auswertung und Bewertung · H7 Fork-Analyse und Produkt · Sicherheit und Datenschutz (übergreifend) | 45–50 | Mattias |
| **Henry** (H1/H2) | Grundlagen GNS3, IOSv und Virtualisierung · Labor- und Client-Umgebung (UCS, Remote-GNS3-VM) · H1 Bereitstellung der GNS3-VM · H2 Topologien als Code (YAML, Aufbau, Kontrolle) · Tests | 40–45 | Theo |
| **Mattias** (H3/H4) | Grundlagen Ansible und WinRM · Zugriff auf die Gerätekonsolen (Telnet) · H3 Config-Backup · H4 Config-Recovery · Tests und Datenschutz der Sicherungen | 40–45 | Laurin |
| **Theo** (H8) | Grundlagen Netzwerk-Lerninhalte und Didaktik · Übungskonzept und Angaben · Musterlösungen für seine Übungen · Tests im Unterricht | 35–45 | Nikola |
| **Nikola** (H8/O5) | Bewertungsschemata zu den Übungen · Musterlösungen für seine Übungen · O5 · Erprobung bzw. Auswertung mit Klassen | 35–45 | Henry |

> Die Aufteilung zwischen Theo und Nikola ist geraten. Bitte an euren tatsächlichen Teilzielen H8a/b/c und O5 ausrichten.

**Gemeinsam, aber mit einem Verantwortlichen:** Laurin fügt Kurzfassung, Abstract und Ergebnis/Ausblick zusammen. Einer übernimmt Vorspann, Präambel, Erklärung und Formatierung. Einer pflegt das Glossar und vereinheitlicht die Begriffe.

**Mögliche Buchreihenfolge:** Einleitung → Grundlagen (Ansible, GNS3, Semaphore, Didaktik) → Architektur → H1/H2 → H3/H4 → Übungen und Musterlösungen (H8) → H5/H6/H7 → Bewertungsschemata und Erprobung (O5) → Sicherheit → Ergebnis und Ausblick. Damit folgt das Buch dem Ablauf einer Stunde und nicht den Personen.

---

## 4 · Organisation – Vorschlag Zeitplan

> Die Termine sind Vorschläge. **Abgabetermin, Upload und Präsentationstermin beim Betreuer bzw. in der Abteilung bestätigen.**

| Bis | Meilenstein |
|---|---|
| 23.12. | Gliederung und Kapitelzuteilung fix, Buch-Repo mit Vorlage angelegt |
| 28.12. | **Kapitelgerüst** je Person: Überschriften bis Ebene 3 und Stichpunkte, als PR |
| 06.01. | **ENAF Feature-Freeze** (letzter Ferientag): Ab jetzt keine neuen Funktionen, nur Bugfixes. **Testplan für den Live-Test** steht (was, welche Geräte, wer, Erfolgskriterien). Etwa die Hälfte der eigenen Seiten geschrieben |
| 07.–12.01. | Live-Test vorbereiten: Labor und Geräte reservieren, Ablauf einmal in GNS3 durchspielen. Weiterschreiben |
| **13.–15.01.** | **Live-Test im Labor auf Echtgeräten.** Fehler, die dabei auftauchen, werden noch behoben, sonst nichts. Ergebnisse, Fotos, Logs und Messwerte fürs Buch sichern |
| 16.01. | **Code-Schluss:** letzter Merge in ENAF, Release-Tag (z. B. `v1.0.0`). Danach keine Änderungen mehr am Projekt |
| 18.01. | **Rohfassung komplett** inklusive der Testergebnisse aus dem Live-Test |
| 19.–22.01. | Gegenlesen über Kreuz und **Korrekturexemplar an die Betreuer** (Feedback-Termin vorher fix ausmachen!) |
| 28.01. | Feedback eingearbeitet. Kurzfassung, Abstract, Einleitung, Ergebnis/Ausblick, Erklärung und Verzeichnisse fertig |
| 31.01. | **Buch fertig**, Release `v1.0` im Repo. Danach nur noch Puffer bis zur offiziellen Abgabe (Druck, Bindung, ABA-Portal) |

**Was das heißt:** Pro Person sind es etwa 40 Seiten in rund 3 Wochen Schreibzeit, also **ca. 2 Seiten pro Tag**. Die Weihnachtsferien sind die Hauptschreibzeit. Im Jänner kommen Tests und Schularbeiten dazu.

**Damit es klappt:**
- Feature-Freeze am **06.01.**, Code-Schluss nach dem Live-Test am **16.01.** Was bis dahin nicht fertig ist, kommt in den „Ausblick“.
- Den Live-Test so planen, dass er nur noch prüft und nichts mehr entwickelt. Jeder schreibt seine Kapitel schon vorher fertig und lässt nur den Abschnitt „Test auf Echtgeräten“ offen.
- Echtgeräte verhalten sich anders als IOSv in GNS3, zum Beispiel beim Konsolenzugang (Konsolenserver statt GNS3-Telnet), bei IOS-Versionen, Interface-Namen und Bootzeiten. Schon der Test am UCS-Client hat Dinge gezeigt, die der Simulator nicht zeigte. Deshalb 1–2 Tage Puffer für Bugfixes nach dem Test einplanen und vorher klären, wie Ansible die Echtgeräte überhaupt erreicht.
- Vorhandenes Material nutzen: Handbuch, Arbeitsprotokolle, Fork-Analyse und Testmatrix sind schon zur Hälfte Buchtext.
- Erst Inhalt, dann Feinschliff. Für offene Stellen `#htl3r.todo[...]` setzen statt hängen zu bleiben.
- Bis 18.01. jeden Freitag ein Stand-up von 15 min, in dem jeder seinen Seitenstand sagt. Wer mehr als 3 Seiten hinten ist, sagt es sofort.
- **Mit den Betreuern sofort klären**, ob sie in der Woche 19.–22.01. Zeit für das Korrekturexemplar haben. Davon hängt der Termin 31.01. ab.

**Arbeitsweise:**
- Ein eigenes Repo `ENAF_Diplomarbeitsbuch`, pro Kapitel ein Branch und Merge per PR. Jede PR wird von einer zweiten Person gelesen.
- Pro Woche ein Stand-up von 15 min mit fixem Wochentag.
- Ein Betreuer-Termin pro Monat. Das Protokoll kommt ins Repo.
- Jeder führt laufend sein **Arbeits- bzw. Begleitprotokoll** (Datum, Tätigkeit, Stunden). Ob es Pflicht ist und in welcher Form, beim Betreuer bestätigen.

---

## 5 · To-dos aus dem Meeting (im Meeting ausfüllen)

| Aufgabe | Wer | Bis |
|---|---|---|
| Betreuer fragen: Vorlage (Typst ok?), Umfang, Abgabetermin, Begleitprotokoll | | |
| Buch-Repo + Vorlage aufsetzen | | |
| Kapitelgerüst | alle | 28.12. |
| Testplan Live-Test + Labor/Geräte reservieren | | 06.01. |
| Live-Test im Labor | alle | 13.–15.01. |
| Rohfassung | alle | 18.01. |
| ENAF-Restpunkte (Liste oben) | je Owner | 06.01. |
| Feedback-Termin Mitte Jänner mit Betreuern fixieren | | |
| | | |
