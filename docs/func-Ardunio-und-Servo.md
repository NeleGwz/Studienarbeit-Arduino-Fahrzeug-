# Inbetriebnahme Arduino Nano, Servo und Kamera



## Ziel



Ziel dieses ersten Tests ist die schrittweise Überprüfung aller grundlegenden Komponenten:



1. Arduino Nano wird vom PC erkannt.

2. Programme lassen sich auf den Arduino übertragen.

3. Ein Servo kann angesteuert werden.

4. Die Kamera wird erkannt.

5. Ein Bild kann aufgenommen werden.



---



# 1. Arduino Nano Funktionstest



## Benötigte Hardware



- Arduino Nano

- USB-Kabel (Mini-USB oder USB-C je nach Modell)

- PC mit installierter Arduino IDE



## Arduino IDE installieren



1. Arduino IDE herunterladen und installieren.

2. Arduino Nano per USB anschließen.

3. In der Arduino IDE:

   - **Werkzeuge → Board → Arduino Nano**

   - **Werkzeuge → Port → COM-Port des Nano auswählen**



## Testprogramm "Blink"



Datei → Beispiele → Basics → Blink



```cpp

void setup() {

  pinMode(LED_BUILTIN, OUTPUT);

}



void loop() {

  digitalWrite(LED_BUILTIN, HIGH);

  delay(1000);



  digitalWrite(LED_BUILTIN, LOW);

  delay(1000);

}

```



## Erfolgsprüfung



✅ Programm lässt sich hochladen



✅ In der IDE erscheint „Upload abgeschlossen“



✅ Die eingebaute LED blinkt im Sekundentakt



---



# 2. Servo Funktionstest



## Ziel



Überprüfung, ob der Arduino ein Servo ansteuern kann.



## Benötigte Hardware



- Arduino Nano

- Standard-Servo (C 507)

- Jumper-Kabel

- USB-Verbindung zum PC



## Anschluss



Typische Kabelfarben:



| Servokabel | Anschluss |

|------------|-----------|

| Braun/Schwarz | GND |

| Rot | 5V |

| Orange/Gelb/Weiß | D9 |



### Verdrahtung



```text

Arduino Nano           Servo



VUSB    ---------------> Rot

GND   ---------------> Braun/Schwarz

D9    ---------------> Orange/Gelb

```



## Testprogramm



```cpp

#include 



Servo lenkung;



void setup() {

  lenkung.attach(9);

}



void loop() {



  lenkung.write(45);

  delay(1000);



  lenkung.write(135);

  delay(1000);



  lenkung.write(90);

  delay(1000);

}

```



## Erfolgsprüfung



✅ Servo bewegt sich nach links



✅ Servo bewegt sich nach rechts



✅ Servo fährt in Mittelstellung zurück



## Hinweise



- Für kleine Testservos reicht die USB-Stromversorgung meist aus.

- Später im Fahrzeug sollte das Lenkservo über die Fahrzeugstromversorgung bzw. den ESC versorgt werden.

- GND von Servo und Arduino muss immer verbunden sein.



---



# 3. Kamera Funktionstest



## Ziel



Überprüfung, ob die Kamera erkannt wird und Bilder aufnehmen kann.



## Verwendete Kamera



OV7670



---



# 4. Kameraerkennung



## Benötigte Hardware



- Arduino Nano

- OV7670 Kamera

- Tiny Machine Learning Board



## Wichtiger Hinweis



Der Arduino Nano besitzt:



- 32 kB Flash

- 2 kB RAM



Dadurch kann die OV7670 zwar angeschlossen werden, die Bildverarbeitung direkt auf dem Nano ist jedoch stark eingeschränkt. Somit kann kein Bild angezeigt werden. 
Der erste Test dient nur der grundsätzlichen Kommunikation mit der Kamera.



## Prüfpunkte



✅ Kamera korrekt verdrahtet



✅ Kamera wird vom Programm erkannt



✅ Keine Fehlermeldung beim Start



---



# 5. Bildaufnahme testen



## Ziel



Nachweis, dass die Kamera Bilddaten liefert.



## Vorgehen



1. Testprogramm starten.

2. Bilddaten über die serielle Schnittstelle ausgeben.

3. Prüfen, ob Daten empfangen werden.



## Erfolgsprüfung



✅ Kamera liefert Bilddaten



✅ Daten ändern sich bei Bewegung vor der Kamera



✅ Kommunikation bleibt stabil



---



# 6. Nächste Schritte



Nach erfolgreichem Abschluss aller Tests:



1. Servo des Madbull ansteuern.

2. ESC des Fahrzeugs ansteuern.

3. Fahrzeug vorwärts/rückwärts fahren lassen.

4. Funkverbindung zwischen zwei Mikrocontrollern aufbauen.

5. Gestenerkennung integrieren.

6. Gesamtsystem testen.



## Ergebnis



Nach Abschluss dieses Kapitels ist nachgewiesen, dass:



- der Arduino Nano funktionsfähig ist,

- Programme hochgeladen werden können,

- ein Servo angesteuert werden kann,

- die Kamera erkannt wird,

- Bilddaten erfasst werden können.
