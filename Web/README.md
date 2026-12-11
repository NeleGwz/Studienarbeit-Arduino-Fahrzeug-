# Gestensteuerung und BLE-Fahrzeugtest

Dieses Projekt stellt eine Browseroberfläche bereit, mit der Gesten erkannt und ein
BLE-gesteuertes Fahrzeug getestet werden kann. Der Browser kommuniziert per USB-Serial
mit dem Sender-Arduino, welcher sich per Bluetooth Low Energy (BLE) mit dem
Empfänger-Arduino im Fahrzeug verbindet.

## Projektdateien

| Datei | Zweck |
|---|---|
| [index.html](./index.html) | Webseite, Auswahl der Testmodi und Bedienelemente |
| [app.js](./app.js) | Gemeinsame Kamera-, Modell-, Gestenerkennungs- und Serial-Funktionen |
| [test1.js](./test1.js) | Test 1: zufällige Gestenversuche, Erfassung, CSV und lokale Zwischenspeicherung |
| [test2.js](./test2.js) | Test 2: BLE-Befehle, ACK-/Timeout-Erfassung, Live-Auswertung und CSV-Export |
| [run-impulse.js](./run-impulse.js) | JavaScript-Schnittstelle zum Edge-Impulse-Modell |
| [edge-impulse-standalone.js](./edge-impulse-standalone.js) | Generierter Edge-Impulse-Klassifikator |
| [edge-impulse-standalone.wasm](./edge-impulse-standalone.wasm) | WebAssembly-Modell für die Klassifikation |
| [Sender-Auto-Arduino1.cpp](./Sender-Auto-Arduino1.cpp) | Sender-Sketch: USB-Serial, BLE-Verbindung und Weiterleitung der ACKs |
| [Empfaenger-Auto-Arduino2.cpp](./Empfaenger-Auto-Arduino2.cpp) | Fahrzeug-Sketch: BLE-Befehle, Motor, Lenkung und Sicherheitsstopp |
| [server.py](./server.py) | Lokaler Webserver auf Port 8082 |
| [auswertung_gesten.py](./auswertung_gesten.py) | Zusammengefasste Auswertung der Test-1-CSV-Dateien |
| [auswertung_testkonzept_2.py](./auswertung_testkonzept_2.py) | Kennzahlen und Fehlerauswertung für Test-2-Messdaten |

Die HTML-, JavaScript-, Arduino- und Modell-Dateien müssen in ihren vorgesehenen
Projektpfaden bleiben, damit die Verweise und Includes funktionieren.

## Voraussetzungen

- Python 3
- Google Chrome oder Microsoft Edge für Kamera und Web Serial
- Programm Ardunio IDE
- Sender-Arduino mit `ArduinoBLE`
- Fahrzeug-Arduino mit `ArduinoBLE` und `Servo`
- Für die Python-Auswertungen: `numpy`, `pandas` und `matplotlib`

## Webseite starten

Im Projektordner den lokalen Server starten:

```bash
python server.py
```

Dann in Chrome oder Edge <http://localhost:8082> öffnen. Die Seite muss über `localhost`
aufgerufen werden, damit Kamera und Web Serial verfügbar sind. Der Sender-Arduino wird
über **Arduino verbinden** ausgewählt. Der Sender sucht beim Start nach dem BLE-Fahrzeug
mit dem Namen `GestureCar`. Bei korrekter Verbindung zwischen den Ardunions wird im seriellen Monitor mit **STATUS;CONNECTED** bestätigt. 

## Testmodi

### Gestenerkennung

**Gestenerkennung** zeigt das Kamerabild, die erkannte Klasse, Confidence und den daraus
abgeleiteten Befehl. Die Erkennung verwendet das Edge-Impulse-Modell und sendet einzelne
Befehlszeichen an den Sender-Arduino.

### Testkonzept 1: Gestenerkennungs-Auswertung

1. **Kamera starten** auswählen.
2. Testkonzept 1 wählen und Session, Person sowie weitere Parameter einstellen.
3. **Test starten** drücken. Die Gesten werden in reproduzierbar zufälliger Reihenfolge
   präsentiert.
4. Vorlauf, Bewertungsfenster, Pause und optionale Blockpause bestimmen den zeitlichen
   Ablauf. Die Standardwerte der Wiederholungen hängen von der Session ab.
5. **Test stoppen** beendet den Lauf. Die bis dahin erfassten Versuche werden als CSV
   heruntergeladen und zusätzlich lokal im Browser gespeichert.

Während des Tests kann mit der Leertaste pausiert bzw. fortgesetzt werden. Die Tasten
`1` bis `5` setzen die im Interface gezeigten Versuchsmarkierungen. Gespeicherte Sessions
können über die Backup-Auswahl erneut heruntergeladen werden.

### Testkonzept 2: BLE-Fahrzeugkommunikation

Test 2 erfasst Befehle und Fahrzeugantworten. Die Eingaben umfassen Test-ID, Entfernung,
Szenario, Befehlsanzahl, Intervall und ACK-Timeout.

Die manuellen Tasten senden:

| Befehl | Fahrzeugaktion |
|---|---|
| `F` | Vorwärts fahren |
| `B` | Rückwärts fahren |
| `L` | Kurzer Lenkimpuls links |
| `R` | Kurzer Lenkimpuls rechts |
| `S` | Fahrzeug stoppen |

Der automatische Test durchläuft `F, L, S, B, R, S`. Die Oberfläche zeigt Erfolgsquote,
RTT-Mittelwert und P95, Timeouts, Verbindungsabbrüche und Fehlbefehle. **Auswertung CSV**
exportiert die Kennzahlen und **Messdaten CSV** exportiert alle Einzelmessungen.

## Test-2-Kommunikationsprotokoll

Der Browser sendet per USB-Serial eine Zeile mit Zeilenumbruch:

```text
CMD;<sequence_id>;<F|B|L|R|S>;<browser_send_time_ms>
```

Der Sender prüft die Nachricht und kürzt sie für BLE auf:

```text
CMD;<sequence_id>;<F|B|L|R|S>
```

Der Empfänger führt den Befehl aus und meldet per BLE-Notify:

```text
A;<sequence_id>;<command>;<vehicle_processing_us>
```

Der Sender leitet die Bestätigung über USB-Serial an die Webseite weiter:

```text
ACK;<sequence_id>;<command>;EXECUTED;<vehicle_processing_us>
```

Die normale Gestenerkennung und der **SOFORT-STOPP** verwenden weiterhin einzelne
Befehlszeichen wie `F` oder `S` mit Zeilenumbruch. Der Empfänger führt `F` und `B` als
Fahrtrichtung aus und `L` und `R` lenken kurz, ohne die Fahrtrichtung zu ändern. Nach fünf
Sekunden ohne gültigen BLE-Befehl oder bei Verbindungsverlust stoppt der Empfänger.

## CSV-Auswertungen

### Gestentest

Test 1 erzeugt eine CSV pro Session mit einer Zeile pro Versuch. Für die aggregierte
Auswertung:

```bash
python auswertung_gesten.py <csv-ordner> <ausgabe-ordner>
```

Das Skript filtert Vorversuche und als Technikfehler markierte Versuche, berechnet
Genauigkeit und weitere Kennzahlen, Konfidenzintervalle, Precision/Recall und
Konfusionsmatrizen. Tabellen und Diagramme werden im Ausgabeordner gespeichert.

### BLE-Test

Die Messdaten-CSV aus Test 2 kann so ausgewertet werden:

```bash
python auswertung_testkonzept_2.py <eingabe.csv> <ausgabe-ordner>
```

Optional kann ein Fahrzeug-Log übergeben werden:

```bash
python auswertung_testkonzept_2.py <eingabe.csv> <ausgabe-ordner> <fahrzeug_log.csv>
```

Die Auswertung erstellt Gesamtkennzahlen, Auswertungen nach Befehl, Entfernung und
Szenario, eine Statusverteilung sowie eine Liste fehlgeschlagener Befehle. Mit einem
Fahrzeug-Log wird außerdem ein Befehlsabgleich erzeugt.

## Sicherheit

Vor Bewegungstests das Fahrzeug aufbocken oder anderweitig sichern. `L` und `R` lösen
Lenkimpulse aus und `F` und `B` setzen den Motor in Bewegung. Der Browser-Stopp ersetzt
keinen Hardware-Not-Aus. Testläufe nur beaufsichtigt durchführen.
