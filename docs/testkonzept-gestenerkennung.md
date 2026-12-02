# Testkonzept Gestenerkennung (FF1) – schlanke Version

> **Status:** geplant – noch nichts durchgeführt.
> Platzhalter: `[OFFEN]` = noch festzulegen, `[ERGÄNZEN]` = Information fehlt.

**Gegenstand:** Gestenerkennung von der Kamera bis zum ausgegebenen Steuerbefehl an der seriellen Schnittstelle.
**Nicht Gegenstand:** Reaktionszeit, BLE-Verbindung, Fahrzeugverhalten (→ FF2).

---

## 1. Versuchsplan

P1/P2 = Projektmitglieder (im Training enthalten), P3 = nicht im Training enthalten.

| Session | Reihe | Bedingung | Licht | Abstand | Personen |
|---|---|---|---|---|---|
| R0 | Referenz | – | normal | 60 cm | P1, P2 |
| A1 | Licht | schwach | schwach | 60 cm | P1, P2 |
| A2 | Licht | Gegenlicht | Gegenlicht | 60 cm | P1, P2 |
| B1 | Abstand | nah | normal | 30 cm | P1, P2 |
| B2 | Abstand | fern | normal | 90 cm | P1, P2 |
| C1 | Person | fremd | normal | 60 cm | P3 |

- Pro Session: 5 Gesten × 20 + „keine“ × 10 = **110 Versuche**, zufällige Reihenfolge (≈ 8–10 min).
- Gesamt: 11 Sessions ≈ 2 h reine Testzeit → ein Testtag.
- Reihe C: Vergleich R0 (P1/P2) mit C1 (P3).
- „keine“ = Hand entspannt im Bild oder beliebige andere Handbewegung. Prüft, ob ungewollt Fahrbefehle ausgegeben werden.
- Es wird jeweils nur ein Faktor gegenüber der Referenz verändert.

### Gesten und Befehle

| Befehl | Fahrfunktion | Handgeste |
|---|---|---|
| V | Vorwärtsfahrt | [ERGÄNZEN] |
| L | Linkskurve | [ERGÄNZEN] |
| R | Rechtskurve | [ERGÄNZEN] |
| G | Geradeausfahrt | [ERGÄNZEN] |
| S | Stopp | [ERGÄNZEN] |

[OFFEN: Befehlsliste final? Geradeausfahrt oder Rückwärtsfahrt?]

---

## 2. Herstellung der Bedingungen

| Größe | Herstellung | Dokumentation |
|---|---|---|
| Raum | immer derselbe Raum, Rollos zu | im Protokoll |
| Licht normal | Deckenlicht an | Foto vom Aufbau |
| Licht schwach | Deckenlicht aus, nur definierte Lampe an fester Stelle (von der Person weg gerichtet) | Foto vom Aufbau |
| Gegenlicht | dieselbe Lampe (oder Fenster) hinter der Person, Richtung Kamera | Foto vom Aufbau |
| Lux-Wert (optional) | Handy-App, immer dasselbe Handy, an der Handposition | nur als Relativwert angeben |
| Abstand | Klebeband-Markierungen bei 30 / 60 / 90 cm, gemessen Kameralinse → Handfläche (Zollstock) | im Protokoll |
| Kamera | Laptop an markierter Stelle, gleicher Bildschirmwinkel; Auflösung/Bildrate fest im Skript | [ERGÄNZEN: Webcam-Modell, Auflösung, Bildrate] |
| Hintergrund | ruhige Wand, unverändert | Foto |
| Kleidung | lange Ärmel, keine Uhr/kein Schmuck an der Gestenhand | im Protokoll |
| Gestenhand | immer dieselbe Hand [OFFEN: rechts/links] | im Protokoll |

Kein Luxmeter vorhanden → Reproduzierbarkeit über festen Aufbau + Fotos. Wird in der Arbeit als Einschränkung genannt.

---

## 3. Ablauf eines Einzelversuchs

**Rollen:** Testperson führt die Gesten aus, Versuchsleitung startet das Skript und notiert Auffälligkeiten.

| Zeit ab Ansage | Was passiert | Gewertet? |
|---|---|---|
| 0 s | Skript zeigt Soll-Geste auf dem Bildschirm; Hand in Ruheposition außerhalb des Bildes | – |
| 0–1 s | Person bildet die Geste (Übergang) | nein |
| 1–2 s | Person hält die Geste (**Bewertungsfenster**) | ja |
| ab 2 s | Hand zurück in Ruheposition → nächster Versuch | – |

### Wertung (Mehrheitsentscheid über alle Bilder im Fenster)

- **korrekt:** Soll-Klasse in ≥ 60 % der Bilder
- **falsch:** Mehrheit ist eine andere gültige Geste
- **nicht erkannt:** Mehrheit „keine“ oder keine Klasse erreicht die Schwelle
- Bei Soll = „keine“: korrekt, wenn Mehrheit „keine“

Fenster (1–2 s) und Schwelle (60 %) sind Vorschläge → im Vorversuch prüfen, dann **vor dem Testtag festlegen**. [OFFEN]

**Wichtig:** Gewertet wird das **Roh-Ergebnis des Klassifikators**, nicht der ausgegebene Befehl. Da bei fehlender Erkennung ebenfalls „S“ ausgegeben wird, würde sonst jeder Fehlschlag bei Soll = S als korrekt zählen.

### Ground Truth

- Das Skript fordert die Geste an und schreibt Soll und Ist automatisch in die CSV.
- Die Versuchsleitung notiert nur Auffälligkeiten mit Versuchsnummer (z. B. falsche Geste gezeigt, Hand halb im Bild).

### Sonderfälle

| Fall | Umgang |
|---|---|
| Übergang zwischen Gesten | durch Vorlauf (0–1 s) und Ruheposition ausgeschlossen |
| Flackernde Ergebnisse | durch Mehrheitsentscheid abgefangen |
| Hand halb im Bild, falsche Geste gezeigt | in `bemerkung` markieren, **nicht löschen** |
| Technischer Fehler (Kamera hängt, Absturz) | einziger Ausschlussgrund; Anzahl ausgeschlossener Versuche angeben |

---

## 4. Datenformat und Ablage

### CSV – eine Zeile pro Versuch

| Spalte | Inhalt |
|---|---|
| `session_id` | z. B. `2026-12-10_A1_P1` |
| `trial_id` | laufende Nummer 1–110 |
| `zeitstempel` | ISO 8601 mit ms (Zeitpunkt der Ansage) |
| `reihe` | R0, A, B, C |
| `bedingung` | normal, schwach, gegenlicht, 30cm, 90cm, fremd |
| `person` | P1, P2, P3 |
| `soll` | V, L, R, G, S, keine |
| `ist_roh` | Mehrheitsklasse des Klassifikators (inkl. „keine“) |
| `ist_befehl` | tatsächlich ausgegebener Befehl |
| `anteil_mehrheit` | Anteil der Bilder mit der Mehrheitsklasse im Fenster |
| `status` | korrekt / falsch / nicht_erkannt |
| `bemerkung` | leer oder Auffälligkeit / `technik` |
| `git_commit` | Kurz-Hash des Softwarestands |

Beispielzeilen (nur Format, **keine Messwerte**):

```csv
session_id,trial_id,zeitstempel,reihe,bedingung,person,soll,ist_roh,ist_befehl,anteil_mehrheit,status,bemerkung,git_commit
2026-12-10_A1_P1,1,2026-12-10T14:02:11.250,A,schwach,P1,L,L,L,0.93,korrekt,,a1b2c3d
2026-12-10_A1_P1,2,2026-12-10T14:02:15.760,A,schwach,P1,S,keine,S,0.70,nicht_erkannt,,a1b2c3d
```

### Testtag-Protokoll (Markdown)

Einmalig: Datum, Raum, Webcam + Einstellungen, Git-Tag, Bewertungsfenster, Schwelle.

| Session | Uhrzeit | Lichtaufbau | Foto | Handy-Lux (optional) | Abstand | Hand | Auffälligkeiten |
|---|---|---|---|---|---|---|---|
| R0_P1 | | | | | | | |

### Ablage im Repository

```
tests/gesten/
  testplan.md            ← Plan + Erfüllungskriterium, VOR dem Test committen
  testskript.py
  protokoll_JJJJ-MM-TT.md
  daten/JJJJ-MM-TT_<Session>_<Person>.csv
  fotos/
auswertung/
  auswertung_gesten.py
  ergebnisse/            ← Tabellen + PDFs für Typst
```

- Vor dem Testtag Git-Tag setzen (z. B. `testversion-1.0`), danach Code nicht mehr ändern.
- Rohdaten nie von Hand bearbeiten.
- Zuordnung Pseudonym → Person nicht ins Repo.

---

## 5. Auswertung

### Kennzahlen

| Kennzahl | Berechnung | Hinweis |
|---|---|---|
| Genauigkeit gesamt / je Bedingung / je Person | korrekt ÷ alle Versuche | Hauptkennzahl, mit 95-%-Konfidenzintervall (Wilson) |
| Genauigkeit je Geste | korrekt ÷ Versuche dieser Geste | nur Tendenz (n = 20 je Bedingung) |
| Fehlklassifikationsrate | falsch ÷ alle | |
| Rate nicht erkannt | nicht_erkannt ÷ alle | |
| Precision je Klasse | korrekt als X ÷ alle als X erkannten | v. a. für V relevant |
| Gefährliche Fehlausgaben | Soll S/keine, aber Befehl V/L/R/G | sicherheitsrelevant |

### Darstellung

- Kennzahlentabelle je Bedingung
- Balkendiagramm Genauigkeit je Bedingung mit Fehlerbalken und Linie bei 85 %
- Konfusionsmatrix (Soll × Ist, inkl. „keine“)

Erzeugt durch `auswertung/auswertung_gesten.py`.

### Erfüllungskriterium (vor dem Test festlegen)

Bewertet wird die Gesamtgenauigkeit über R0, A1, A2, B1, B2 (P1/P2):

- **erfüllt:** untere Grenze des 95-%-Konfidenzintervalls ≥ 85 %
- **tendenziell erfüllt:** Mittelwert ≥ 85 %, Konfidenzintervall reicht darunter
- **nicht erfüllt:** Mittelwert < 85 %

Zusätzlich: jede einzelne Bedingung < 85 % benennen. P3 getrennt berichten. 95 % = Zielwert, keine Obergrenze. [OFFEN: mit Anforderungskapitel abgleichen]

### Einschränkungen

- nur drei Personen, zwei davon im Training
- Licht nicht absolut gemessen, nur über festen Aufbau beschrieben
- ein Raum, eine Kamera, ein Hintergrund
- nur ein Faktor je Reihe variiert → Wechselwirkungen unbekannt
- statisch gehaltene Gesten, nicht Bedienung während der Fahrt

### Abgrenzung zu FF2

FF1 endet beim Schreiben des Befehls auf die serielle Schnittstelle. Alles danach (BLE, Fahrzeug, Gesamtreaktionszeit) gehört zu FF2.

---

## 6. Offene Punkte vor dem Testtag

- [ ] Gestenzuordnung und Befehlsliste festlegen (Geradeaus oder Rückwärts?)
- [ ] Klassifikator dokumentieren: Wie wird „keine Geste“ ausgegeben? Gibt es eine Konfidenz?
- [ ] Webcam-Modell, Auflösung, Bildrate ergänzen
- [ ] Gestenhand festlegen
- [ ] Fremdperson P3 anfragen
- [ ] Testskript schreiben
- [ ] Vorversuch (20–30 Versuche, nicht auswerten) → Fenster und Schwelle festlegen
- [ ] `testplan.md` mit Erfüllungskriterium committen, Git-Tag setzen

## Zeitplan

| Zeitraum | Aufgabe |
|---|---|
| Woche 1 | Gesten festlegen, Testskript, Vorversuch |
| Woche 2 | Testtag, Auswertung |
| danach | Schreiben |
