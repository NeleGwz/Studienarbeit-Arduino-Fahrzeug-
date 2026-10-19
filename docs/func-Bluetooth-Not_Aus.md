# Testdokumentation Fahrzeugsteuerung und Bluetooth-Kommunikation

## Ziel

Nach der erfolgreichen Ansteuerung von Servo und Fahrtregler als Einzelkomponenten erfolgte die schrittweise Integration der Fahrzeugsteuerung. Ziel war die Überprüfung der gleichzeitigen Steuerung mehrerer Aktoren, der Bluetooth-Kommunikation sowie eines Not-Aus-Mechanismus.

---

# 1. Funktionstest der gleichzeitigen Steuerung

-> Testcode Test-gleichzeitge-Fahr-Steuerung.cpp

## Ziel

Nachweis, dass der Arduino Nano 33 BLE Sense Lite den Fahrtregler und das Lenkservo parallel ansteuern kann.

## Testablauf

Der Test führte nacheinander folgende Aktionen aus:

1. Lenkung in Mittelstellung.

2. Vorwärtsfahrt.

3. Stopp.

4. Lenkung nach links.

5. Vorwärtsfahrt.

6. Lenkung nach rechts.

7. Vorwärtsfahrt.

8. Stopp und Rückkehr in die Mittelstellung.

## Ergebnis

- Das Servo reagierte zuverlässig auf die übertragenen Lenkbefehle.

- Der Fahrtregler setzte die Fahrbefehle korrekt um.

- Beide Komponenten konnten gleichzeitig betrieben werden.

- Es traten keine Kommunikations- oder Stabilitätsprobleme auf.

---

# 2. Funktionstest der Bluetooth-Verbindung

-> Testcode Test-Ardunio-Fahrzeug.cpp
-> Testcode Test-Ardunio-Kommunikation.cpp

## Ziel

Überprüfung der drahtlosen Kommunikation zwischen Sender-Arduino und Fahrzeug-Arduino mittels Bluetooth Low Energy (BLE). Dient zur Überprüfung für die spätere Verbindung der Gestenerkennung. 

## Testablauf

1. Start des Bluetooth-Scans.

2. Suche nach dem Fahrzeug.

3. Aufbau der BLE-Verbindung.

4. Übertragung von Fahrbefehlen.

5. Ausgabe der gesendeten Befehle im seriellen Monitor. Umsetzung der Fahrbefehle. 

Getestete Befehle:

```text

w = Vorwärts

x = Rückwärts

a = Links

d = Rechts

m = Lenkung mittig

s = Stopp

```

## Ergebnis

- Das Fahrzeug wurde erfolgreich erkannt.

- Die Verbindung konnte zuverlässig aufgebaut werden.

- Fahrbefehle wurden korrekt übertragen.

- Das Fahrzeug setzte die empfangenen Befehle fehlerfrei um.

---

# 3. Funktionstest Bluetooth-Kommunikation mit Not-Aus

-> Testcode Test-Ardunio-Kommunikation+Not_aus.cpp

## Ziel

Überprüfung einer zusätzlichen Sicherheitsfunktion zur sofortigen Fahrzeugstillsetzung. Dabei stoppt ein Watchdog nach 5 sek. das Auto durch einen Stopp-Befehl und ein Not_Aus Taster sendet sofort ein Stopp-Befehl. 

## Schnittstellen des Not-Aus-Tasters

```text

Not-Aus-Taster      Arduino Nano 33 BLE

----------------------------------------

Pin 1               D2

Pin 2               GND

```

Der Eingang wurde als `INPUT_PULLUP` konfiguriert.

## Testablauf

### Manueller Not-Aus

1. Bluetooth-Verbindung herstellen.

2. Fahrzeug in Bewegung setzen.

3. Not-Aus-Taster betätigen.

4. Automatisches Senden des Befehls:


```text

s

```


### Automatischer Sicherheits-Stopp

Zusätzlich wurde ein Zeitüberwachungsmechanismus implementiert.

Ablauf:

1. Fahrzeug erhält Fahrbefehle.

2. Für 5 Sekunden erfolgt keine weitere Eingabe.

3. Automatische Übertragung des Befehls:

```text

s

```

4. Das Fahrzeug stoppt selbstständig.


## Ergebnis

- Der Not-Aus-Taster löste sofort einen Stoppbefehl aus.

- Der Stoppbefehl wurde zuverlässig über Bluetooth übertragen.

- Das Fahrzeug reagierte unmittelbar mit dem Anhalten des Motors.

- Der automatische Sicherheits-Stopp funktionierte nach 5 Sekunden ohne weitere Benutzereingabe.

- Die Sicherheitsfunktion erhöhte die Betriebssicherheit während der Testphase erheblich.

---

# Fazit

Die Tests bestätigen die erfolgreiche Integration der Fahrzeugsteuerung, der Bluetooth-Kommunikation sowie eines Not-Aus-Mechanismus. Das Fahrzeug kann sowohl lokal als auch drahtlos gesteuert werden. Zusätzlich stellt der Not-Aus-Taster in Kombination mit dem automatischen Sicherheits-Stopp eine zuverlässige Sicherheitsfunktion für den weiteren Projektverlauf dar.