#import "lib.typ": *
#import "../Bibliotheken/acronyms.typ": acronyms
#import "../Bibliotheken/glossary.typ": glossary

#let arial-font = ("../Arial/arial.ttf", "Arial", "Liberation Sans", "DejaVu Sans")

#show: supercharged-dhbw.with(
  title: "Entwicklung verschiedner Varianten zur kamerabasierten Gestensteuerung für ein Arduino-basiertes Modellfahrzeug unter Einsatz von TinyML",
  authors: (
    (name: "Audrey Mas", student-id: "5521958", course: "TEIT24AT1", course-of-studies: "Elektro- und Informationtechnik", company: (
      (name: "ABB AG", post-code: "68309", city: "Mannheim")
    )),
    (name: "Nele Ganzweitz", student-id: "2827514", course: "TEIT24AT1", course-of-studies: "Elektro- und Informationtechnik", company: (
      (name: "ABB AG", post-code: "40472", city: "Ratingen")
    )),
  ),
  acronyms: acronyms,
  at-university: false,
  bibliography: bibliography("../Source-Zotero.bib"),
  date: datetime.today(),
  glossary: glossary,
  language: "de",
  logo-right: image("../Bilder/Logos/ABB-Logo.webp"),
  header: (
    display: true,
    show-left-logo: false,
    show-right-logo: true,
    show-divider: true,
  ),
  header-logo-height: 0.8cm,
  page-numbering: (preface: "I", main: "1", appendix: "a"),
  supervisor: (university: "Frau Prof. Dr. Lameck-Creutz"),
  university: "Duale Hochschule Baden-Württemberg",
  university-location: "Mannheim",
  university-short: "DHBW",
)

#show: it => {
  set text(font: arial-font)
  show heading: set text(font: arial-font, weight: "semibold")
  it
}

// Edit this content to your liking

#include "../Kapitel/01-Einleitung.typ"
#include "../Kapitel/02-StandDerTechnik.typ"
#include "../Kapitel/03-MethodeundKonzeption.typ"
#include "../Kapitel/04-Umsetzung.typ"
#include "../Kapitel/05-Ergebnisse.typ"
#include "../Kapitel/06-Fazit.typ"