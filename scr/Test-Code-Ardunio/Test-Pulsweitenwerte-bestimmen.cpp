#include <Servo.h>



Servo motor;



int startWert = 1450;

int endWert = 1650;



void setup() {

  Serial.begin(115200);



  while (!Serial);



  motor.attach(10);



  Serial.println("ESC-Test gestartet");

  Serial.println("Buggy aufbocken!");



  motor.writeMicroseconds(1500);

  delay(5000);

}



void loop() {



  for (int wert = startWert; wert <= endWert; wert++) {



    motor.writeMicroseconds(wert);



    Serial.print("Aktueller Wert: ");

    Serial.println(wert);



    delay(3000);

  }



  Serial.println("Test beendet");



  motor.writeMicroseconds(1500);



  while (true);

}