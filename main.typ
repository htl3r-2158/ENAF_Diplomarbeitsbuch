#import "@preview/htl3r-da:2.0.0" as htl3r

#show: htl3r.diplomarbeit.with(
  title: "ENAF",
  subtitle: "Enterprise Network Automation Framework",
  department: "ITN",
  school-year: "2026/2027",
  // TODO: Betreuer pro Person eintragen
  authors: (
    (name: "Laurin Wolf", supervisor: "TODO Betreuer"),
    (name: "Henry Schöfer", supervisor: "TODO Betreuer"),
    (name: "Mattias Kasza", supervisor: "TODO Betreuer"),
    (name: "Theo Hubinger", supervisor: "TODO Betreuer"),
    (name: "Nikola Cajic", supervisor: "TODO Betreuer"),
  ),
  abstract-german: [#include "text/kurzfassung.typ"],
  abstract-english: [#include "text/abstract.typ"],
  // TODO: mit akademischem Titel, z. B. "Prof. Dipl.-Ing. Vorname Nachname"
  supervisor-incl-ac-degree: (
    "TODO Betreuer 1",
    "TODO Betreuer 2",
  ),
  // TODO: Kooperationspartner, falls vorhanden; sonst ()
  sponsors: (),
  date: datetime.today(),
  print-ref: true,
  // Pflicht: tatsächlich genutzte KI-Werkzeuge mit Version und Zweck angeben (siehe handover/Diplomarbeitsbuch_Guide.md).
  // none = Standardsatz "keine generative KI" -> nur lassen, wenn das stimmt.
  generative-ai-clause: none,
  abbreviation: yaml("abbr.yml"),
  bibliography-content: bibliography("refs.yml", title: [Literaturverzeichnis]),
)

// Reihenfolge folgt dem Ablauf einer Unterrichtsstunde, nicht den Personen.
#include "chapter/01_einleitung.typ"
#include "chapter/02_grundlagen_ansible_winrm.typ"
#include "chapter/03_grundlagen_gns3.typ"
#include "chapter/04_grundlagen_semaphore_git.typ"
#include "chapter/05_grundlagen_didaktik.typ"
#include "chapter/06_architektur.typ"
#include "chapter/07_h1_h2_gns3vm_topologien.typ"
#include "chapter/08_h3_h4_backup_recovery.typ"
#include "chapter/09_h8_uebungen_musterloesungen.typ"
#include "chapter/10_h5_h6_h7_verwaltung_auswertung.typ"
#include "chapter/11_o5_bewertung_erprobung.typ"
#include "chapter/12_sicherheit_datenschutz.typ"
#include "chapter/13_ergebnis_ausblick.typ"
