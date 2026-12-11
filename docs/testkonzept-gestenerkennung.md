# Testkonzept Gestenerkennung (Teilforschungsfrage A)

> **Stand:** 11.12.2026 – Tests durchgeführt am 06.12. und 07.12.2026.
> Dieses Dokument beschreibt das **tatsächlich umgesetzte** Testkonzept. Abweichungen vom ursprünglichen Plan stehen in Abschnitt 7.
> Platzhalter: `[ERGÄNZEN]` = Information fehlt noch.

**Gegenstand:** Gestenerkennung von der Kamera bis zum ermittelten Steuerbefehl.
**Nicht Gegenstand:** Übertragung an den Arduino, BLE-Verbindung, Fahrzeugverhalten (→ Teilforschungsfrage B).

---

## 1. Untersuchtes System

| Komponente | Umsetzung |
|---|---|
| Kamera | Laptop-interne Webcam |
| Plattform | Browser-Anwendung (HTML/JavaScript), lokal gestartet über `server.py` |
| Klassifikation | Edge-Impulse-Bildklassifikator (WebAssembly), Eingabe 96 × 96 Pixel, ca. 150 ms pro Bild (≈ 6–7 Bilder/s) |
| Modellklassen | `forward`, `backward`, `left`, `right`, `background`, `unknown` |
| Training | Trainingsbilder ausschließlich von den beiden Projektmitgliedern (T1, T2) |
| Schwelle | Ein Ergebnis gilt als gültig ab Konfidenz ≥ 0,80 |
| Entprellung | Befehl wird erst nach 3 gleichen gültigen Ergebnissen gesendet |

### Gesten und Befehle

| Befehl | Fahrfunktion | Modellklasse | Handgeste |
|---|---|---|---|
| F | Vorwärts | `forward` | [ERGÄNZEN] |
| B | Rückwärts | `backward` | [ERGÄNZEN] |
| L | Links | `left` | [ERGÄNZEN] |
| R | Rechts | `right` | [ERGÄNZEN] |
| S | Stopp | `background` | keine Geste (leere Szene) |

Hinweis: Liegt die Konfidenz unter 0,80 oder wird `unknown` erkannt, sendet das System **keinen neuen Befehl**; der zuletzt gesendete Befehl bleibt aktiv.

---

## 2. Testumgebung

| Größe | Umsetzung |
|---|---|
| Ort | privat, an beiden Testtagen derselbe Aufbau |
| Licht normal | Raumbeleuchtung |
| Licht schwach | reduzierte Beleuchtung (kein Messwert, kein Luxmeter vorhanden) |
| Abstand | 30 cm (Referenz) und 60 cm, gemessen Kamera → Hand |
| Kamera | Laptop an fester Position |
| Gestenhand | rechts |
| Software | unverändert zwischen den Testtagen |

---

## 3. Versuchsplan (durchgeführt)

| Session | Bedingung | Licht | Abstand | Person | Gruppe | Bewertungsfenster | Versuche |
|---|---|---|---|---|---|---|---|
| R0 | Referenz | normal | 30 cm | T1 | im Training | 1 s | 50 |
| R0 | Referenz | normal | 30 cm | T2 | im Training | 2 s | 50 |
| A1 | Licht | schwach | 30 cm | T1 | im Training | 2 s | 50 |
| B2 | Abstand | normal | 60 cm | T2 | im Training | 2 s | 50 |
| R0 | Referenz | normal | 30 cm | E1 | extern | 1 s | 25 (unvollständig) |
| R0 | Referenz | normal | 30 cm | E2 | extern | 1 s | 21 (unvollständig) |
| | | | | | | **Summe** | **246** |

- Pro vollständiger Session: F, B, L, R und „keine Geste“ je 10-mal in zufälliger Reihenfolge.
- In der CSV ist Session B2 als `90cm` gespeichert; tatsächlich wurde bei **60 cm** getestet. Die Auswertung korrigiert das.

---

## 4. Ablauf eines Einzelversuchs

Das Testprogramm (Testkonzept A in der Weboberfläche) fordert die Gesten automatisch an.

| Phase | Dauer | Gewertet |
|---|---|---|
| Ansage der Soll-Geste, Geste bilden | 2 s | nein |
| Halten (Bewertungsfenster) | 1 s bzw. 2 s | ja |
| Hand runter, Ansage der nächsten Geste | 2 s | nein |

**Bewertung (Mehrheitsentscheid über alle Bilder im Bewertungsfenster):**

- Jedes Bild wird einer Klasse zugeordnet: F, B, L, R, keine (`background`) oder **unsicher** (Konfidenz < 0,80 oder `unknown`).
- **korrekt:** Die Soll-Klasse erreicht mindestens 60 % der Bilder.
- **falsch:** Die Mehrheit ist eine andere Fahrgeste.
- **nicht erkannt:** Mehrheit „unsicher“, keine Klasse erreicht 60 %, oder bei gezeigter Fahrgeste wird „keine“ erkannt.

---

## 5. Protokollierung

- Eine CSV-Datei pro Session, automatisch erzeugt vom Testprogramm.
- Wichtige Spalten: `soll`, `ist_roh` (Mehrheitsklasse), `ist_befehl` (aktiver Befehl am Ende des Fensters), `anteil_mehrheit`, `konfidenz_mittel`, `bilder_im_fenster`, `status`, `zeiten_ms`.
- Auffälligkeiten: keine markiert.
- Personen pseudonymisiert: T1, T2 (im Training), E1, E2 (extern).

---

## 6. Auswertung

Skript: `auswertung/auswertung_ff1.py` → Tabellen (CSV) und Abbildungen (PDF/PNG) in `auswertung/ergebnisse/`.

| Kennzahl | Beschreibung |
|---|---|
| Erkennungsgenauigkeit | korrekt ÷ alle Versuche, mit 95-%-Konfidenzintervall (Wilson) |
| Genauigkeit ohne „keine Geste“ | nur Fahrgesten F, B, L, R |
| Genauigkeit je Geste | je Session, nur als Tendenz (n = 10) |
| Fehlklassifikationen / nicht erkannt | Aufteilung der Fehler |
| Konfusionsmatrix | Soll × Ist inkl. „unsicher“ |
| Gefährliche Fehlausgaben | „keine Geste“ gezeigt, aber am Ende des Fensters Fahrbefehl aktiv |

**Erfüllungskriterium Anforderung (85 %):** Gesamtgenauigkeit der Trainingspersonen über alle ihre Sessions (R0, A1, B2; n = 200). Erfüllt, wenn die untere Grenze des Konfidenzintervalls ≥ 85 % liegt. Externe Personen werden getrennt berichtet.

---

## 7. Abweichungen vom ursprünglichen Plan

| Geplant | Durchgeführt | Folge |
|---|---|---|
| Python + MediaPipe | Browser + Edge Impulse | Forschungsfrage und Systembeschreibung anpassen |
| Befehle V, L, R, G, S | F, B, L, R, S (Rückwärts statt Geradeaus) | Befehlsliste anpassen |
| Referenzabstand 60 cm | 30 cm, Vergleich mit 60 cm | 90 cm entfällt |
| Gegenlicht | nicht getestet | Lichteinfluss nur über „schwach“ |
| jede Bedingung mit beiden Projektmitgliedern | je Bedingung eine Person | Einfluss von Bedingung und Person nicht trennbar |
| einheitliches Bewertungsfenster | 1 s (T1 Referenz, E1, E2), 2 s (übrige) | Fenstereinfluss nicht trennbar |
| externe Person je 50 Versuche | E1: 25, E2: 21 Versuche (Grund unbekannt) | breitere Konfidenzintervalle |
| Luxmeter / Fotos | keine Messwerte | Licht nur qualitativ beschrieben |
| Verarbeitungszeit pro Bild | nicht gemessen | entfällt; Modell rechnet nominell alle 150 ms |

---

## 8. Einschränkungen

- Wenige Personen, nur zwei externe mit unvollständigen Läufen.
- Je Bedingung nur eine Person; Fensterlänge unterschiedlich.
- Lichtverhältnisse nicht messtechnisch erfasst.
- Ein Ort, eine Kamera, ein Hintergrund.
- Statisch gehaltene Gesten, keine Bedienung während der Fahrt.
- „unsicher“ fasst Konfidenz < 0,80 und `unknown` zusammen; beide sind in den Daten nicht trennbar.
