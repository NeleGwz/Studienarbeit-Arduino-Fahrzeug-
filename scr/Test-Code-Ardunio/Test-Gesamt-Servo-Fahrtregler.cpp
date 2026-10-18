#include <Servo.h>



Servo lenkung;

Servo motor;



void setup() {



  lenkung.attach(9);    // Servo

  motor.attach(10);     // ESC



  // Startpositionen

  lenkung.write(90);

  motor.writeMicroseconds(1500);



  delay(3000);

}



void loop() {



  // Vorwärts geradeaus

  lenkung.write(90);

  motor.writeMicroseconds(1585);

  delay(2000);



  // Stop

  motor.writeMicroseconds(1500);

  delay(1000);



  // Links lenken

  lenkung.write(60);

  delay(1000);



  // Vorwärts links

  motor.writeMicroseconds(1585);

  delay(2000);



  // Stop

  motor.writeMicroseconds(1500);

  delay(1000);



  // Mitte

  lenkung.write(90);

  delay(1000);



  // Rechts lenken

  lenkung.write(120);

  delay(1000);



  // Vorwärts rechts

  motor.writeMicroseconds(1585);

  delay(2000);



  // Stop

  motor.writeMicroseconds(1500);

  delay(2000);



  // Mittelstellung herstellen

  lenkung.write(90);

}

