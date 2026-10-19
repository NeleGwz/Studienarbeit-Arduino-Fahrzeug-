#include <Servo.h>



Servo lenkung;

Servo motor;



const int LENK_MITTE = 90;

const int LENK_LINKS = 60;

const int LENK_RECHTS = 120;



const int MOTOR_STOP = 1500;

const int MOTOR_VORWAERTS = 1490;



void setup() {



  lenkung.attach(9);

  motor.attach(10);



  // Neutralstellungen

  lenkung.write(LENK_MITTE);

  motor.writeMicroseconds(MOTOR_STOP);



  delay(3000);

}



void loop() {



  // Vorwärts geradeaus

  lenkung.write(LENK_MITTE);

  motor.writeMicroseconds(MOTOR_VORWAERTS);

  delay(2000);



  // Linksfahrt

  lenkung.write(LENK_LINKS);

  delay(1000);



  // Wieder geradeaus

  lenkung.write(LENK_MITTE);

  delay(2000);



  // Rechtsfahrt

  lenkung.write(LENK_RECHTS);

  delay(1000);



  // Stop

  lenkung.write(LENK_MITTE);

  motor.writeMicroseconds(MOTOR_STOP);

  delay(5000);

}

