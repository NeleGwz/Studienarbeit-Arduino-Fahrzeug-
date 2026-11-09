# Dokumentation der Gestenerkennung

## 1. Ausgangspunkt

Nachdem die Markererkennung erfolgreich umgesetzt worden war, wurde mit der Entwicklung einer Gestensteuerung begonnen. Ziel war es, verschiedene Handgesten mithilfe eines trainierten Bildklassifikationsmodells zu erkennen und später zur Steuerung des Modellfahrzeugs zu verwenden.

## 2. Erstellung des Bilddatensatzes

Für den Datensatz wurden die Bilder zunächst mit einer Handykamera aufgenommen. Pro Geste wurden von zwei Personen jeweils 50 Bilder erstellt.

Die Aufnahmen wurden bewusst variiert:

- unterschiedliche Winkel der Hand
- unterschiedliche Positionen im Bild
- Verschiedene Lichtverhältnisse
- verschiedene Abstände zur Kamera
- unterschiedliche Kleidung bzw. Pullover
- überwiegend Hand und ein Teil des Unterarms im Bild

Es wurden sieben Kategorien verwendet:

1. `Stop` – Faust
2. `Forward` - Fläche Hand
3. `Backward` - Hand Seite
4. `Left` - Hand mit Daumen nach Links
5. `Right` - Hand mit Daumen nach rechts
6. `Background` - verschiedne Hintergünde
7. `Unknown` - Handbewegung mit keiner definierten Geste

Damit entstanden insgesamt **700 Bilder**, also etwa **100 Bilder pro Kategorie**.

## 3. Daten in Edge Impulse einpflegen

Anschließend wurde in Edge Impulse ein neues Projekt für die Gestenerkennung angelegt.

Der Ablauf war:

1. Bilder nach den jeweiligen Gesten kategorisieren. (Ordnerstruktur) -> Rechts und Links sind auf den Bildern Spiegelverkehrt.
2. Bilder in das Edge-Impulse-Projekt hochladen.
3. Den Bildern die passenden Labels wie `Forward`, `Backward`, `Left`, `Right`, `Stop` , `Unknown` und `Background` zuweisen.
4. Die Bilddaten für Training und Test des Modells vorbereiten.
5. Einen Image-Impulse für die Bildklassifikation konfigurieren.

Damit konnte Edge Impulse die aufgenommenen Bilder direkt als Trainingsdaten für die Gestenerkennung verwenden.

## 4. Training des Modells

Für die Bilderkennung wurde in Edge Impulse **Transfer Learning** verwendet. Dabei wird ein bereits vortrainiertes neuronales Netz als Grundlage genutzt und anschließend mit den eigenen Gestenbildern weitertrainiert.

Nach dem Training wurde überprüft, wie zuverlässig das Modell die verschiedenen Gesten unterscheiden kann. Anschließend wurde das trainierte Modell als Arduino-Library exportiert, damit die Klassifikation direkt im Arduino-Code verwendet werden konnte.

## 5. Erster Test mit Arduino und OV7675

Im ersten Ansatz sollte die Gestenerkennung vollständig auf dem Arduino Nano 33 BLE Sense ausgeführt werden. Als Kamera wurde eine **OV7675/OV767X-Kamera** verwendet.

Der entwickelte Arduino-Code führte grundsätzlich folgende Schritte aus:

1. Kamera starten.
2. Kamerabild einlesen.
3. Bild auf die Eingabegröße des Edge-Impulse-Modells anpassen.
4. Bilddaten an das trainierte Modell übergeben.
5. Wahrscheinlichkeiten der einzelnen Gesten ausgeben.
6. Eine Geste erst ab einer festgelegten Wahrscheinlichkeit als erkannt bewerten.

Während der Umsetzung mussten mehrere Compiler-Probleme angepasst werden, unter anderem bei der Übergabe der Bilddaten und beim Einlesen der Kamerabilder.

## 6. Ergebnis des OV7675-Tests

Die Gestenerkennung mit der OV7675-Kamera funktionierte technisch grundsätzlich, die Gesten wurden jedoch **nicht zuverlässig genug erkannt**.

Ein wesentliches Problem war außerdem, dass sich der tatsächliche Bildausschnitt der Kamera während der Benutzung nur schwer beurteilen ließ. Dadurch war nicht immer klar, ob sich Hand und Unterarm ähnlich wie in den Trainingsbildern im relevanten Bildbereich befanden.

Aus diesem Grund wurde entschieden, die OV7675-Kamera für die weitere Entwicklung zunächst nicht zu verwenden.

## 7. Geplanter weiterer Ansatz

Als nächster Ansatz soll die Gestenerkennung über eine Kamera mit sichtbarer Live-Vorschau erfolgen, zunächst über die **Laptop-Webcam**.

Der geplante Ablauf ist:

```text
Laptop-Kamera
      ↓
Live-Kamerabild
      ↓
Gestenerkennungsmodell
      ↓
erkannte Geste
      ↓
später: Übertragung an das Modellfahrzeug
```

Dadurch kann während der Aufnahme direkt gesehen werden, welcher Bildbereich vom Modell ausgewertet wird. Die Hand kann damit gezielter innerhalb des relevanten Bereichs positioniert werden.

Perspektivisch wäre auch eine kleine Anwendung oder Weboberfläche denkbar, die beispielsweise auf einem Laptop oder iPad verwendet werden kann und das Kamerabild sowie den relevanten Bildbereich und die erkannte Geste direkt anzeigt.

## 8. Fazit

Der Bilddatensatz mit insgesamt **700 Bildern und sieben Kategorien** wurde erfolgreich erstellt und in Edge Impulse zum Training eines Transfer-Learning-Modells verwendet (80,2 % Accurancy). Der erste Versuch, das Modell zusammen mit dem Arduino Nano 33 BLE Sense und einer OV7675-Kamera einzusetzen, führte jedoch noch nicht zu einer ausreichend zuverlässigen Gestenerkennung.

Daher wird die weitere Entwicklung zunächst mit einer Laptop-Kamera und sichtbarer Live-Vorschau durchgeführt. Dadurch sollen Bildausschnitt, Position der Hand und Modellvorhersage besser kontrolliert werden können. Sobald die Erkennung zuverlässig funktioniert, kann die erkannte Geste anschließend zur eigentlichen Steuerung des Fahrzeugs weiterverwendet werden und als bessere Ipad Funktion erweitert werden.