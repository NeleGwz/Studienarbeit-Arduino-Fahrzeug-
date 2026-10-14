#include <Servo.h>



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