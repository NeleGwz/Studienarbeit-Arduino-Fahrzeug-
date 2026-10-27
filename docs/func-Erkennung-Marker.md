# Testdokumentation – Markererkennung

## Ziel

- Marker mit der OV7675-Kamera erkennen
- Vier Richtungen unterscheiden:
  - Oben
  - Unten
  - Links
  - Rechts
- Erkannten Befehl zunächst nur im seriellen Monitor ausgeben
- Markererkennung als eine Variante für den späteren Vergleich testen

## Versuchsaufbau

- Arduino Nano 33 BLE Sense
- OV7675-Kamera
- Vier Markerkarten
- Weißer Kartenhintergrund mit schwarzem Punkt
- Arduino IDE mit seriellem Monitor

## Funktionsweise

- Kamera nimmt fortlaufend Bilder auf.
- Kamerabild wird in vier Bereiche unterteilt:
  - oben
  - unten
  - links
  - rechts
- Software zählt dunkle Pixel in jedem Bereich.
- Bereich mit den meisten dunklen Pixeln bestimmt die erkannte Richtung.
- Bei keiner eindeutigen Erkennung wird kein Richtungsbefehl ausgegeben.

```text
Kamera → Bildauswertung → Markerposition → Richtungsbefehl
```

## Durchführung

- Kamera gestartet und Bildaufnahme geprüft.
- Markerkarten nacheinander vor die Kamera gehalten. 
- Werte der vier Bildbereiche im seriellen Monitor ausgegeben.
- Erkannte Richtung mit der verwendeten Karte verglichen.
- Karten leicht verschoben und aus unterschiedlichen Abständen getestet. (verschiedener Abstand -> Prüfung auf Erkennungsbereich)

Beispielausgabe:

```text
O: 180 | U: 22 | L: 34 | R: 28 | OBEN
```

## Ergebnis

- Schwarze Markierungen werden grundsätzlich erkannt. -> Schatten spielt bei der Erkennung eine Rolle und fehlnde Halterung
- Richtungszuordnung funktioniert teilweise.
- Erkennung ist aktuell nicht ausreichend zuverlässig.
- Ergebnisse verändern sich teilweise trotz gleicher Karte.

## Festgestellte Probleme

- Schatten beeinflussen die Messwerte.
- Änderung der Beleuchtung beeinflusst die Erkennung.
- Hintergrund kann als dunkler Bereich erkannt werden.
- Kartenposition und Abstand haben großen Einfluss.
- fehlende Halterung und keine feste Kamera hat einen großen Einfluss
- Schwarzer Punkt der ersten Karten ist relativ klein.

## Verbesserungen

- Schwarzen Punkt auf ca. 5-6 cm vergrößern.
- Kamera fest positionieren.
- Abstand zur Karte möglichst konstant halten.
- Gleichmäßige Beleuchtung verwenden.
- Erkennung nur bei eindeutigem Unterschied zwischen den Bereichen ausgeben.
- Mehrere gleiche Erkennungen hintereinander zur Bestätigung nutzen.

## Bewertung

- Einfache Umsetzung ohne Machine Learning
- Geringer Rechenaufwand
- Grundprinzip erfolgreich getestet
- Hohe Abhängigkeit von Position und Umgebungsbedingungen
- Aktuell noch zu unzuverlässig für die direkte Fahrzeugsteuerung
- Geeignet als Vergleichsvariante für die spätere Bewertungsmatrix
- Test der Aufnahme und Verabeitung der Kamera und des Ardunios

## Nächster Schritt

- Optimierte Halterung und Abstand mit den Markerkarten testen.
- Erkennungswerte erneut vergleichen.
- Grenzwerte anpassen.
- Zuverlässigkeit der vier Richtungen testen.
- Bei stabiler Erkennung Richtungsbefehl an den zweiten Arduino übertragen.
- Halterung bauen
- Gestenerkennung erstellen mit TinyML

```text
Marker → Kamera → Erkennung → Befehl → Übertragung → Fahrzeug
```