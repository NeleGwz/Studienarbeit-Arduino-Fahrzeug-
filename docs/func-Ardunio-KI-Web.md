# Dokumentation der Gestenerkennung und Web-Anbindung

## 1. Weiterentwicklung des Gestenerkennungsmodells

Für die Gestenerkennung wurde zunächst ein eigenes Klassifikationsmodell in Edge Impulse trainiert. Ziel war es, die für die Fahrzeugsteuerung benötigten Gesten möglichst zuverlässig voneinander unterscheiden zu können. 

### 1.1 Erstes Training

Im ersten Trainingsdurchlauf wurden für jede definierte Geste jeweils **100 Bilder** aufgenommen und als Trainingsdaten verwendet. -> Siehe func-Training-KI-Modelle+1-Test.md

Die Gesten umfassten unter anderem:

- Forward
- Backward
- Left
- Right
- Stop
- Background

Nach dem ersten Training zeigte sich, dass die Anzahl und Variation der Trainingsdaten noch nicht ausreichend war, um alle Gesten zuverlässig voneinander zu unterscheiden.

---

## 2. Erweiterung des Datensatzes

Um die Erkennungsgenauigkeit zu verbessern, wurde der vorhandene Datensatz erweitert.

Dafür wurden für **jede Geste weitere 100 Bilder** aufgenommen. Somit standen anschließend ungefähr **200 Bilder pro Geste** zur Verfügung.

Durch den größeren Datensatz sollte das Modell unterschiedliche Handpositionen, Abstände und leichte Veränderungen innerhalb einer Geste besser kennenlernen.

---

## 3. Verwendung der Webcam

Nach der Erweiterung des Datensatzes wurde die **Webcam des Laptops** zur Aufnahme und später zur Live-Erkennung der Gesten verwendet.

Dadurch konnte das trainierte Modell direkt unter realistischen Bedingungen getestet werden. Das Kamerabild wird dabei kontinuierlich aufgenommen und an das Gestenerkennungsmodell weitergegeben.

Der grundlegende Ablauf ist:

1. Aufnahme des Kamerabildes
2. Übergabe des Bildes an das trainierte Modell
3. Klassifikation der erkannten Geste
4. Ausgabe der Wahrscheinlichkeit für die einzelnen Klassen
5. Auswahl der Geste mit der höchsten Wahrscheinlichkeit
6. Umsetzung der erkannten Geste in einen entsprechenden Steuerbefehl

---

## 4. Probleme bei der Unterscheidung einzelner Gesten

Während der Tests zeigte sich, dass insbesondere die Gesten

- **Left**
- **Right**
- **Stop**

nicht zuverlässig voneinander unterschieden werden konnten.

Aus diesem Grund wurde der Datensatz für diese drei Gesten erneut gezielt erweitert.

Für **Left, Right und Stop wurden jeweils weitere 100 Bilder aufgenommen**.

Damit standen für diese drei Klassen anschließend ungefähr **300 Bilder pro Geste** zur Verfügung.

Trotz der zusätzlichen Trainingsdaten konnte insbesondere die Abgrenzung zwischen **Stop, Left und Right** nicht ausreichend stabil verbessert werden.

---

## 5. Entfernung der Stop-Geste

Da die Stop-Geste weiterhin häufig mit Left oder Right verwechselt wurde, wurde entschieden, **Stop als eigenständige Geste aus dem Modell zu entfernen**.

Stattdessen wird für den Stillstand des Fahrzeugs nun die Klasse **Background** verwendet.

Das bedeutet:

- Wird **Forward** erkannt → Fahrzeug fährt vorwärts.
- Wird **Backward** erkannt → Fahrzeug fährt rückwärts.
- Wird **Left** erkannt → Fahrzeug lenkt nach links.
- Wird **Right** erkannt → Fahrzeug lenkt nach rechts.
- Wird **Background** erkannt → Fahrzeug stoppt.

Damit ist keine separate Stop-Handgeste mehr notwendig.

### Vorteil dieser Anpassung

Die Änderung vereinfacht die Klassifikationsaufgabe des Modells. Anstatt zwischen mehreren teilweise ähnlich aussehenden Gesten unterscheiden zu müssen, wird der sichere Grundzustand des Systems über die Background-Klasse realisiert.

Wird keine definierte Steuerungsgeste erkannt, befindet sich das Fahrzeug somit standardmäßig im Zustand **Stop**.

Dies ist zusätzlich für die Steuerungslogik sinnvoll, da eine fehlende oder nicht eindeutig erkannte Geste nicht zu einer unbeabsichtigten Fahrzeugbewegung führt.

---

## 6. Aktueller Stand der Gestenerkennung

Der aktuelle Ablauf der Steuerung ist damit:

**Kamerabild → Gestenerkennungsmodell → Klassifikation → Fahrbefehl**

Die aktuell verwendete Zuordnung lautet:

| Erkannte Klasse | Fahrbefehl |
|---|---|
| Forward | Vorwärts fahren |
| Backward | Rückwärts fahren |
| Left | Nach links lenken |
| Right | Nach rechts lenken |
| Background | Stop |

Das Modell wurde durch mehrere Trainingsdurchläufe schrittweise verbessert. Dabei wurde nicht nur die Anzahl der Trainingsbilder erhöht, sondern auf Grundlage der praktischen Tests auch die Klassenstruktur angepasst.

---

# 7. Web-Anbindung des Modells

Neben dem Training wurde eine **webbasierte Anwendung** zur Nutzung des Gestenerkennungsmodells umgesetzt.

Das trainierte Modell wird dafür in einer Form bereitgestellt, die direkt innerhalb einer Webanwendung ausgeführt werden kann. Die Anwendung greift auf die **Kamera des verwendeten Endgeräts** zu und stellt das Kamerabild als Livebild im Browser dar.

Dadurch kann die Gestenerkennung beispielsweise mit der Webcam eines Laptops oder später mit der Kamera eines mobilen Endgeräts genutzt werden.

Der Ablauf innerhalb der Webanwendung ist grundsätzlich:

1. Zugriff auf die Kamera des Endgeräts
2. Darstellung des Live-Kamerabildes
3. Übergabe der Kamerabilder an das trainierte Modell
4. Ausführung der Klassifikation
5. Anzeige der aktuell erkannten Geste
6. Zuordnung der Geste zu einem Fahrbefehl

Die Verarbeitung erfolgt dabei direkt über die Webanwendung, wodurch für die Gestenerkennung keine separate Desktop-Anwendung notwendig ist.

---

## 8. WebAssembly

Für die Ausführung des trainierten Modells innerhalb des Browsers wird **WebAssembly (WASM)** eingesetzt.

WebAssembly ermöglicht es, das Modell performant direkt im Browser auszuführen. Dadurch können die aufgenommenen Kamerabilder lokal verarbeitet und klassifiziert werden.

Die vereinfachte Verarbeitungskette lautet:

**Kamera → Webanwendung → WebAssembly-Modell → Gestenerkennung → Fahrbefehl**

Die Weboberfläche dient dabei als Schnittstelle zwischen Benutzer, Kamera und Gestenerkennungsmodell. Neben dem Livebild kann dort zusätzlich die aktuell erkannte Geste angezeigt werden.

---

## 9. Aktueller Entwicklungsstand

Der bisherige Entwicklungsprozess lässt sich wie folgt zusammenfassen:

1. Aufnahme von **100 Bildern pro Geste**
2. Erstes Training des Gestenerkennungsmodells
3. Erweiterung um weitere **100 Bilder pro Geste**
4. Erneutes Training des Modells
5. Test der Gestenerkennung über die **Webcam**
6. Feststellung von Problemen bei **Left, Right und Stop**
7. Aufnahme von weiteren **100 Bildern für Left, Right und Stop**
8. Erneutes Training und Testen
9. Weiterhin unzureichende Unterscheidung zwischen diesen Klassen
10. Entfernung der eigenständigen **Stop-Geste**
11. Verwendung von **Background als Stop-Zustand**
12. Einbindung des Modells in eine **Webanwendung**
13. Ausführung der Gestenerkennung im Browser über **WebAssembly**
14. Ausgabe der erkannten Geste als Grundlage für den entsprechenden Fahrbefehl

Damit steht eine funktionsfähige Grundlage für die weitere Integration der Gestenerkennung in die Steuerung des Modellfahrzeugs zur Verfügung.

## 10. Weitere Ansätze 

Im weiteren wird das Modell mit der Verbindung an den Ardunios getestet und durch den seriellen Monitor die Ausgabe der Steuerungsbefehle überprüft. Gleichzeitig wird ein Log der Befehle implementiert und es anschließend am Fahrzeug getestet. 