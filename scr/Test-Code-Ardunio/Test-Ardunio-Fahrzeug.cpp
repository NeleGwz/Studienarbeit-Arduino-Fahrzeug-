#include <ArduinoBLE.h>

#include <Servo.h>

//Ardunio Fahrzeug Steuerung

// Bluetooth-Kennungen

const char* SERVICE_UUID =

  "19B10000-E8F2-537E-4F6C-D104768A1214";



const char* COMMAND_UUID =

  "19B10001-E8F2-537E-4F6C-D104768A1214";



// Anschlüsse

const int SERVO_PIN = 9;

const int MOTOR_PIN = 10;



// Lenkungswerte an eure Messwerte anpassen

const int LENK_LINKS  = 60;

const int LENK_MITTE  = 90;

const int LENK_RECHTS = 120;



// Motorwerte nach euren bisherigen Tests

const int MOTOR_VORWAERTS   = 1490;

const int MOTOR_STOPP       = 1500;

const int MOTOR_RUECKWAERTS = 1600;



Servo lenkung;

Servo motor;



// Bluetooth-Service und ein einzelner Buchstabe als Befehl

BLEService fahrzeugService(SERVICE_UUID);



BLECharCharacteristic befehlCharacteristic(

  COMMAND_UUID,

  BLERead | BLEWrite

);



void setup() {

  Serial.begin(115200);



  // Servo und Fahrtregler anschließen

  lenkung.attach(SERVO_PIN);

  motor.attach(MOTOR_PIN);



  // Ausgangsposition

  lenkung.write(LENK_MITTE);

  motor.writeMicroseconds(MOTOR_STOPP);



  // Bluetooth starten

  if (!BLE.begin()) {

    Serial.println("Bluetooth konnte nicht gestartet werden.");

    while (true);

  }



  BLE.setLocalName("Madbull");

  BLE.setAdvertisedService(fahrzeugService);



  fahrzeugService.addCharacteristic(befehlCharacteristic);

  BLE.addService(fahrzeugService);



  befehlCharacteristic.writeValue('s');



  BLE.advertise();



  Serial.println("Fahrzeug-Arduino bereit");

  Serial.println("Warte auf Steuer-Arduino ...");

}



void loop() {

  // Prüfen, ob sich der Steuer-Arduino verbindet

  BLEDevice steuerArduino = BLE.central();



  if (steuerArduino) {

    Serial.println("Bluetooth verbunden");



    while (steuerArduino.connected()) {

      BLE.poll();



      // Neuer Befehl wurde empfangen

      if (befehlCharacteristic.written()) {

        char befehl = befehlCharacteristic.value();



        Serial.print("Empfangen: ");

        Serial.println(befehl);



        steuereFahrzeug(befehl);

      }

    }



    // Bei Verbindungsverlust automatisch stoppen

    motor.writeMicroseconds(MOTOR_STOPP);

    lenkung.write(LENK_MITTE);



    Serial.println("Bluetooth getrennt");

  }

}



void steuereFahrzeug(char befehl) {

  switch (befehl) {

    case 'w':

      motor.writeMicroseconds(MOTOR_VORWAERTS);

      Serial.println("Vorwaerts");

      break;



    case 'x':

      motor.writeMicroseconds(MOTOR_RUECKWAERTS);

      Serial.println("Rueckwaerts");

      break;



    case 'a':

      lenkung.write(LENK_LINKS);

      Serial.println("Links");

      break;



    case 'd':

      lenkung.write(LENK_RECHTS);

      Serial.println("Rechts");

      break;



    case 'm':

      lenkung.write(LENK_MITTE);

      Serial.println("Mitte");

      break;



    case 's':

      motor.writeMicroseconds(MOTOR_STOPP);

      Serial.println("Stopp");

      break;

  }

}