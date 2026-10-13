#include <Arduino_OV767X.h>



void setup() {

  Serial.begin(115200);



  while (!Serial);



  Serial.println("Starte Kamera...");



  if (!Camera.begin(QQVGA, GRAYSCALE, 1)) {

    Serial.println("Kamera nicht gefunden!");

    while (1);

  }



  Serial.println("Kamera erkannt!");

  Serial.print("Breite: ");

  Serial.println(Camera.width());



  Serial.print("Hoehe: ");

  Serial.println(Camera.height());

}



void loop() {

}

