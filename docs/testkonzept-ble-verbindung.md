# Testkonzept 2: BLE-Fahrzeugkommunikation (FF2)

> **Status:** Testablauf in `Web/` implementiert; Messungen und Erfüllungskriterium
> müssen vor der Durchführung festgelegt bzw. dokumentiert werden.

## 1. Ziel und Abgrenzung

Untersucht wird, ob Steuerbefehle vom Browser über USB-Serial und den Sender-Arduino zuverlässig per Bluetooth Low Energy (BLE) an den Empfänger im Fahrzeug übertragen und dort ausgeführt werden. Eine Bestätigung (ACK) wird über BLE und USB-Serial an den Browser zurückgemeldet.

Der Test betrachtet Befehlsübertragung, Antwortzeit, Fehler und Verbindungsstatus.
Die Güte der Gestenerkennung ist nicht Teil dieses Tests (siehe
[Testkonzept Gestenerkennung](testkonzept-gestenerkennung.md)).

## 2. System und Befehle

Der Browser sendet an den Sender-Arduino. Dieser verbindet sich mit dem BLE-Gerät
`GestureCar`, leitet den Befehl weiter und empfängt die ACK-Benachrichtigung des
Fahrzeug-Arduinos. Der Sender gibt die Bestätigung über USB-Serial an den Browser
zurück.

| Befehl | Fahrzeugaktion |
|---|---|
| `F` | Vorwärtsfahrt |
| `B` | Rückwärtsfahrt |
| `L` | kurzer Lenkimpuls links |
| `R` | kurzer Lenkimpuls rechts |
| `S` | Fahrzeug stoppen |

`L` und `R` lenken kurz, ohne die aktuelle Fahrtrichtung zu ändern. Im automatischen Test wiederholt die Oberfläche die Folge `F, L, S, B, R, S` bis zur eingestellten Befehlsanzahl. Befehle können außerdem einzeln über die Schaltflächen gesendet werden.

### Kommunikationsprotokoll

Der Browser sendet eine zeilenbasierte Nachricht über USB-Serial:

```text
CMD;<sequence_id>;<F|B|L|R|S>;<browser_send_time_ms>
```

Der Sender prüft die Nachricht und überträgt an das Fahrzeug:

```text
CMD;<sequence_id>;<F|B|L|R|S>
```

Nach Ausführung meldet das Fahrzeug per BLE-Notify:

```text
A;<sequence_id>;<command>;<vehicle_processing_us>
```

Der Sender formt daraus die serielle Bestätigung:

```text
ACK;<sequence_id>;<command>;EXECUTED;<vehicle_processing_us>
```

Die `sequence_id` ordnet die Rückmeldung dem gesendeten Befehl zu. Die RTT wird im
Browser von der Sendezeit bis zum Empfang des ACK gemessen; die Arduino-
Verarbeitungszeit wird separat in Mikrosekunden erfasst.

## 3. Versuchsparameter

Vor jedem Lauf in der Oberfläche für Testkonzept 2 eintragen:

| Parameter | Bedeutung | Implementierter Standard |
|---|---|---|
| Test-ID | Kennzeichnung des Laufs | `T01` |
| Entfernung | Abstand in Metern | 1 m |
| Szenario | Umgebungs- oder Testbedingung | Freie Sicht |
| Befehlsanzahl | Zahl der zu sendenden Befehle | 6 |
| Intervall | Pause zwischen Befehlen in Millisekunden | 1000 ms |
| ACK-Timeout | Zeit bis ein unbeantworteter Befehl als Timeout zählt | 1000 ms |

Intervall und ACK-Timeout haben in der Oberfläche jeweils einen Mindestwert von
100 ms. Die Befehlsanzahl kann von 1 bis 10.000 eingestellt werden. Als Szenarien
stehen freie Sicht, Person als Hindernis, Wand/Tür, WLAN-Belastung, weitere
Bluetooth-Geräte, Fahrzeug in Bewegung, Wiederverbindung und Sicherheit/Fail-Safe
zur Auswahl.

Für vergleichbare Ergebnisse pro Test-ID die Entfernung, das Szenario, die
Befehlsanzahl, das Intervall, den ACK-Timeout sowie Firmware- und Softwarestand
dokumentieren. Bedingungen einzeln variieren und die übrigen Parameter konstant
halten. Eine endgültige Versuchsmatrix und Wiederholungszahl sind noch festzulegen.

## 4. Voraussetzungen und Aufbau

- Sender- und Fahrzeug-Arduino mit den Sketches
  [`Sender-Auto-Arduino1.cpp`](../Web/Sender-Auto-Arduino1.cpp) und
  [`Empfaenger-Auto-Arduino2.cpp`](../Web/Empfaenger-Auto-Arduino2.cpp)
- Sender über USB mit dem Computer verbunden -> beide Arduinos mit den benötigten
  Bibliotheken programmiert
- Python 3 und Chrome oder Edge (Web Serial wird benötigt)
- Fahrzeug stabil und in einem freien, beaufsichtigten Testbereich aufgestellt
- Für Auswertungen mit dem Python-Skript zusätzlich `numpy`, `pandas` und
  `matplotlib`

Die Dateien der Weboberfläche müssen an ihrem vorgesehenen Ort bleiben (Repro nur zur Übersicht). Im Ordner `Web/` den lokalen Server starten:

```bash
python server.py
```

Anschließend `http://localhost:8082` in Chrome oder Edge öffnen. In der Oberfläche
**Arduino verbinden** auswählen und den Sender-Port freigeben. Der Sender sucht
beim Start nach `GestureCar` und prüft den Verbindungsstatus in der Oberfläche bzw. im seriellen Protokoll, bevor Fahrbefehle gesendet werden.

## 5. Ablauf

1. Fahrzeug sichern und Testbereich freimachen. Während der gesamten Messung eine
   Aufsichtsperson bereithalten.
2. Weboberfläche starten, Sender verbinden und den Status `CONNECTED` prüfen.
3. Test-ID und Versuchsparameter eintragen. Für jeden Lauf eine eindeutige Test-ID
   verwenden oder die Messdaten vor dem nächsten Lauf exportieren und löschen.
4. Bei Bedarf zunächst einzelne Befehle senden und prüfen, ob Richtung, Lenkung
   und Stopp wie erwartet ausgeführt werden.
5. Für die Messreihe **Test starten** drücken. Die Oberfläche wiederholt die
   Befehlsfolge `F, L, S, B, R, S`, bis die eingestellte Anzahl erreicht ist.
   Antworten und Zeitüberschreitungen werden automatisch erfasst. Für gezielte
   Einzeltests lassen sich Befehle auch manuell senden.
6. Einen Lauf bei Bedarf mit **Test stoppen** abbrechen. Ein Abbruch beendet den
   automatischen Ablauf und bereits erfasste Messwerte bleiben erhalten.
7. Mit **Messdaten CSV** die Einzelmessungen und mit **Auswertung CSV** die
   Kennzahlen herunterladen. Dateien eindeutig der Test-ID und den Bedingungen
   zuordnen. Danach Messdaten für einen neuen unabhängigen Lauf löschen.
8. Geplante Sicherheitsversuche (z. B. Verbindungsverlust oder ausbleibende
   Befehle) separat und kontrolliert durchführen und das tatsächliche Verhalten des
   Fahrzeugs zusätzlich protokollieren.

## 6. Erfasste Daten und Status

Die Einzelmessungs-CSV enthält:

| Spalte | Inhalt |
|---|---|
| `test_id`, `timestamp` | Testkennung und Zeitstempel |
| `sequence_id`, `command` | Befehlskennung und gesendeter Befehl |
| `distance_m`, `scenario` | dokumentierte Versuchsbedingung |
| `send_time_ms`, `ack_time_ms` | Sende- und ACK-Zeitpunkt im Browser |
| `rtt_ms` | Zeit zwischen Senden und ACK |
| `processing_us` | vom Fahrzeug gemeldete Verarbeitungszeit |
| `status`, `passed` | Ergebnis des einzelnen Befehls |

Wichtige Statuswerte sind `EXECUTED`, `TIMEOUT`, `NOT_CONNECTED`,
`WRONG_COMMAND` und `DUPLICATE_ACK`. Der Browser weist außerdem doppelte,
veraltete oder ungeordnete Antworten als Fehler aus, wenn solche Statusmeldungen
empfangen werden.

Die Live-Oberfläche zeigt gesendete Befehle, Erfolgsquote, RTT-Mittelwert und P95,
Timeouts, Verbindungsabbrüche, Fehlbefehle und ein vorläufiges Gesamturteil an.
Ein Verbindungsstatus allein weist nicht nach, dass das Fahrzeug einen Befehl
physisch korrekt ausgeführt hat. Bei Bedarf ein Fahrzeug-Log führen und mit den
Messdaten über `sequence_id` abgleichen.

## 7. Auswertung und Kriterien

Die in der Weboberfläche und im Auswertungsskript hinterlegten Kriterien für
**BESTANDEN** sind:

- Erfolgsrate von mindestens 95 % (`EXECUTED`-Antworten geteilt durch alle
  Messungen)
- RTT-P95 von höchstens 100 ms
- keine falschen, doppelten oder ungeordneten Befehle
- im Python-Auswertungsskript zusätzlich keine doppelten Sequence-IDs und keine
  ungültigen Befehle

Das P95 der RTT wird aus den erfolgreich bestätigten Befehlen berechnet. Sind keine
erfolgreichen Antworten vorhanden, ist kein P95 verfügbar und der Test gilt nicht
als bestanden. Diese Werte sind die im aktuellen Code verwendeten Grenzwerte und vor der Messung ist zu bestätigen, dass sie den Anforderungen der Arbeit entsprechen. Die Standard-Befehlsanzahl von sechs ist lediglich ein Oberflächenstandard und ersetzt keine begründete Festlegung der Stichprobengröße.

Für die detaillierte Auswertung:

```bash
python auswertung_testkonzept_2.py <messdaten.csv> <ausgabe-ordner>
```

Optional kann ein Fahrzeug-Log mit `sequence_id` und `executed_command` ergänzt
werden:

```bash
python auswertung_testkonzept_2.py <messdaten.csv> <ausgabe-ordner> <fahrzeug_log.csv>
```

Das Skript erzeugt Gesamtkennzahlen, Auswertungen nach Befehl, Entfernung und
Szenario, eine Statusverteilung, eine Liste fehlgeschlagener Befehle und eine
Datei für Sicherheitsversuche. Mit Fahrzeug-Log erstellt es zusätzlich einen
Abgleich zwischen Sender- und Fahrzeugbefehlen.

## 8. Sicherheitsverhalten

Der Fahrzeug-Sketch stoppt Motor und Lenkung bei BLE-Verbindungsverlust sowie nach
fünf Sekunden ohne gültigen BLE-Befehl. Vor Bewegungstests das Fahrzeug aufbocken
oder anderweitig sichern. `F` und `B` bewegen den Motor und `L` und `R` lösen
Lenkimpulse aus. Der Software-Stopp ersetzt keinen Hardware-Not-Aus. Tests nur
beaufsichtigt durchführen.

## 9. Offene Punkte vor der Messung

- [ ] Versuchsmatrix mit Entfernungen und Szenarien festlegen
- [ ] Befehlsanzahl und Wiederholungen pro Bedingung festlegen
- [ ] Intervall und ACK-Timeout für alle Bedingungen festlegen
- [ ] Grenzwerte (95 % Erfolgsrate, 100 ms RTT-P95, null Fehlbefehle) mit den
  Anforderungen der Arbeit abgleichen
- [ ] Sicherheitsversuche und deren Beobachtung bzw. Protokollierung festlegen
- [ ] Test-IDs, Dateinamen und Ablageort der Rohdaten festlegen
- [ ] Software- und Firmwarestände (Commit oder Tag) vor der Messreihe dokumentieren
