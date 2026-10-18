#include <Motor.h>

Motor esc;

void setup() {

  esc.attach(10);

  // Neutralstellung

  esc.writeMicroseconds(1500);

  delay(5000);

}

void loop() {

}