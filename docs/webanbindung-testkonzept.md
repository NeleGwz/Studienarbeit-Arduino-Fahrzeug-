# Web-Anbindung mit Testkonzepten 

## 1. Ausgangspunkt

Die vorherige Dokumentation beschreibt das Training des Gestenerkennungsmodells,
seine Ausführung im Browser über WebAssembly und die Anzeige der erkannten Geste.
Als nächster Schritt war vorgesehen, Steuerbefehle an die Arduinos zu senden, ihre
Ausgabe zu protokollieren und das Verhalten am Fahrzeug zu prüfen.

## 2. Umsetzung

### Browserbasierte Erkennung und Befehlsausgabe

Die Browseroberfläche bindet das Edge-Impulse-Modell über die bereitgestellten
JavaScript- und WebAssembly-Dateien ein. Sie erfasst Kamerabilder, zeigt die
erkannte Klasse und deren Confidence an und ordnet die Modellklassen Befehlen zu:

| Modellklasse | Gesendeter Befehl |
|---|---|
| `forward` | `F` |
| `backward` | `B` |
| `left` | `L` |
| `right` | `R` |
| `background` | `S` |

Ein Steuerbefehl wird erst bei mindestens 80 % Confidence und nach drei
aufeinanderfolgenden Klassifikationen derselben Klasse ausgegeben. Die Erkennung
läuft in Intervallen von ungefähr 150 ms. In der normalen Gestensteuerung sendet
die Webseite einzelne Befehlszeichen mit Zeilenumbruch über USB-Serial.

### Verbindung zu den Arduinos

Die Webseite verbindet sich über Web Serial mit dem Sender-Arduino bei 115200
Baud. Der Sender sucht das BLE-Fahrzeug `GestureCar`, verbindet sich mit dessen
BLE-Dienst und leitet Steuerbefehle an den Empfänger im Fahrzeug weiter. Die
Verbindungsstatusmeldungen werden an die Webseite zurückgegeben.

Der Empfänger setzt `F` und `B` als Fahrtrichtung um, `L` und `R` als Lenkimpulse
und `S` als Stopp. Im Testmodus werden Befehle mit einer Sequence-ID übertragen
und durch eine Bestätigung (ACK) zurückgemeldet. Dadurch kann eine Messung einem
konkreten gesendeten Befehl zugeordnet werden.

Die beteiligten Dateien sind [`app.js`](../Web/app.js),
[`Sender-Auto-Arduino1.cpp`](../Web/Sender-Auto-Arduino1.cpp) und
[`Empfaenger-Auto-Arduino2.cpp`](../Web/Empfaenger-Auto-Arduino2.cpp).

### Test- und Auswertungsfunktionen

Die Oberfläche enthält neben der Live-Gestenerkennung zwei Testmodi:

- **Testkonzept 1** erfasst die Erkennung in zufälliger Reihenfolge, bewertet
  Versuche anhand eines Zeitfensters und speichert Messwerte als CSV. Sessions
  können im Browser zwischengespeichert und erneut heruntergeladen werden.
- **Testkonzept 2** sendet BLE-Fahrzeugbefehle und erfasst ACKs, Antwortzeiten,
  Timeouts und Verbindungsstatus. Einzelmessungen und Kennzahlen lassen sich als
  CSV exportieren.

Für beide Testkonzepte sind Python-Skripte zur Auswertung vorhanden. Einrichtung
und Bedienung der Weboberfläche stehen in [`Web/README.md`](../Web/README.md).
Das Versuchsdesign und die Kriterien für Testkonzept 2 sind in
[Testkonzept 2: BLE-Fahrzeugkommunikation](testkonzept-ble-verbindung.md)
beschrieben.

## 3. Sicherheitsverhalten und Einschränkungen

Die Webseite stellt einen **SOFORT-STOPP** bereit, der `S` an den Sender sendet.
Zusätzlich stoppt der Fahrzeug-Sketch bei BLE-Verbindungsverlust oder nach fünf
Sekunden ohne gültigen BLE-Befehl.

Dabei ist zwischen einer erkannten Background-Klasse und einer unsicheren oder
fehlenden Klassifikation zu unterscheiden. Nur wenn `background` die
Confidence-Schwelle erreicht und dreimal bestätigt wird, sendet die
Gestenerkennung `S`. Bei einer unsicheren Klassifikation wird nicht automatisch
ein neuer Befehl gesendet. Der Sender wiederholt den zuletzt empfangenen
Gestenbefehl als Heartbeat alle 200 ms. Deshalb darf aus einer fehlenden neuen
Erkennung allein nicht auf einen Fahrzeugstopp geschlossen werden. Dieses
Verhalten muss bei der weiteren Sicherheitsbewertung berücksichtigt und am
Fahrzeug geprüft werden.

Der Browser-Stopp ersetzt keinen Hardware-Not-Aus. Bewegungstests müssen
beaufsichtigt und mit gesichertem Fahrzeug durchgeführt werden.

## 4. Testversuche

Im Repro liegen jetzt die Browseroberfläche, das Modell für die Browserausführung,
die beiden Arduino-Sketches, die Testabläufe und die Auswertungsskripte unter
`Web/`.

Damit ist die technische Grundlage für Gestenerkennung, serielle Kommunikation,
BLE-Steuerung und strukturierte Messungen vorhanden. Im weiteren werden die Test durchgeführt und die Ergebnisse ausgewertet. Die konkreten werden in der Studienarbeit festgelegt und dokumentiert werden.
