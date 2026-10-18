# Funktionstest der Motor- und Lenkungsansteuerung

## Ziel

Ziel des Tests war die Überprüfung der Anbindung des elektronischen Fahrtreglers mit dem Motor und des Lenkservos an den Arduino Nano 33 BLE Sense Lite. Zusätzlich sollten die erforderlichen Signalbereiche für Vorwärts-, Neutral- und Rückwärtsfahrt experimentell bestimmt werden.

---

# 1. Anbindung des Fahrtreglers

-> Testcode Test-Ardunio-Motor.cpp

## Verdrahtung

Der elektronische Fahrtregler wurde über seinen Empfängeranschluss mit dem Arduino verbunden.


```text

Fahrtregler (ESC)    Arduino Nano 33 BLE

----------------------------------------

Schwarz              GND

Gelb/Signal          D10

```

Die Stromversorgung des Motors erfolgte weiterhin über den Fahrakku.

## Funktionstest

Zunächst wurde die grundsätzliche Kommunikation zwischen Arduino und Fahrtregler überprüft. Dazu wurde ein PWM-Signal an den ESC ausgegeben und beobachtet, ob der Motor auf Änderungen des Signals reagiert. Das erfolgt mit dem Testcode Test-Ardunio-Motor.cpp. Anschließend wurden verschiedene Pulsweitenwerte getestet, um die Neutralstellung sowie die Fahrbereiche zu bestimmen.

---

# 2. Bestimmung der Fahrbereiche

## Versuchsaufbau

Die Pulsweite wurde schrittweise verändert und die Reaktion des Motors dokumentiert. Dafür wurde ein Testcode benutzt der iterativ den Pulsweitenwerten von 1450 von 1650 erhöht, um den Motorlauf zu beobachten und den Fahrtbereich zu bestimmen. 

## Ergebnisse

```text

1450 - 1470 µs  -> Vorwärtsfahrt

1471 - 1584 µs  -> Neutralbereich bzw. leichtes Ruckeln

1585 - 1600 µs  -> Zuverlässige Rückwärtsfahrt

```

### Beobachtungen

- Im Bereich von 1450 bis 1470 µs fuhr der Motor vorwärts.

- Zwischen 1471 und 1584 µs befand sich der Fahrtregler überwiegend im Neutralbereich.

- Teilweise trat in diesem Bereich ein leichtes Ruckeln auf.

- Ab 1585 µs reagierte der Motor zuverlässig mit Rückwärtsfahrt.

---

# 3. Gesamttest mit Servo und Fahrtregler mit Motor

-> Testcode Test-Gesamt-Servo-Fahrtregler.cpp

## Verdrahtung

Der Graupner C507 Servo wurde wie folgt angeschlossen:


```text

Servo               Arduino Nano 33 BLE

----------------------------------------

Braun               GND

Rot                 VUSB (5 V)

Orange              D9

```


## Funktionstest

Zur Überprüfung der Gesamtfunktion wurde ein Testprogramm mit dem Servo und dem Fahrtregler mit dem Motor getestet. Somit wurden die beiden Komponenten gleichzeitig angesteuert. Dafür wurde abwechselnd links, rechts, vorwärts, rückwärts und stopp getestet nach einer Reihenfolge. Der Servo wurde dabei auf verschiedene Winkelpositionen gefahren.

Getestet wurden:


```text

45°   -> Linksanschlag

90°   -> Mittelstellung

135°  -> Rechtsanschlag

```

Dabei konnte die korrekte Funktion des Servos und des Fahrtreglers mit der Motoranbindung bestätigt werden. Ein Test der Lenkung und Fortbewegung gleichzeitig wurden nicht getestet. 

---


## Testablauf

1. Lenkung auf Mittelstellung setzen.

2. Motor vorwärts fahren.

3. Motor stoppen.

4. Links lenken.

5. Vorwärts fahren.

6. Rechts lenken.

7. Vorwärts fahren.

8. Stopp und Rückkehr in die Mittelstellung.

## Ergebnis

Der Arduino konnte sowohl den Fahrtregler als auch den Lenkservo gleichzeitig ansteuern. Die Signalübertragung funktionierte zuverlässig und beide Komponenten reagierten erwartungsgemäß auf die ausgegebenen Steuerbefehle.

---

# Fazit

Die erfolgreiche Anbindung von Fahrtregler und Servo bildet die technische Grundlage für die weitere Entwicklung der Gestensteuerung. Neben der grundsätzlichen Funktionsfähigkeit konnten die relevanten Signalbereiche für Vorwärts-, Neutral- und Rückwärtsfahrt bestimmt werden. Damit steht eine vollständige Steuerung des Modellfahrzeugs über den Arduino zur Verfügung. Im nächsten Schritt kann dann die gleichzeitige Ansteuerung gestetet werden, um dann die Gestensteuerung zu etablieren. 