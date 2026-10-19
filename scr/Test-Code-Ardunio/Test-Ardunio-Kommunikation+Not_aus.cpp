#include <ArduinoBLE.h>



// Dieselben Kennungen wie beim Fahrzeug-Arduino

const char* SERVICE_UUID =

  "19B10000-E8F2-537E-4F6C-D104768A1214";



const char* COMMAND_UUID =

  "19B10001-E8F2-537E-4F6C-D104768A1214";

const int NOTAUS_PIN = 2; 

unsigned long letzterBefehl = 0; 
bool timeoutGesendet = false; 

BLEDevice fahrzeug;

BLECharacteristic befehlCharacteristic;



void setup() {

  Serial.begin(115200);
  pinMode(NOTAUS_PIN, INPUT_PULLUP);
  letzterBefehl = millis();


  if (!BLE.begin()) {

    Serial.println("Bluetooth konnte nicht gestartet werden.");

    while (true);

  }



  Serial.println("Suche nach dem Madbull ...");



  BLE.scanForUuid(SERVICE_UUID);

}



void loop() {



  // Solange keine Verbindung besteht, Madbull suchen

  if (!fahrzeug || !fahrzeug.connected()) {

    sucheFahrzeug();

    return;

  }



  BLE.poll();



  // NOT-AUS Taster

  if (digitalRead(NOTAUS_PIN) == LOW) {



    befehlCharacteristic.writeValue((byte)'s');



    Serial.println("NOT-AUS aktiviert");



    delay(300); // Entprellen



    return;

  }



  // Eingabe aus dem Seriellen Monitor lesen

  if (Serial.available() > 0) {



    char befehl = Serial.read();



    // Zeilenumbruch ignorieren

    if (befehl == '\n' || befehl == '\r') {

      return;

    }



    // Nur gültige Befehle weiterleiten

    if (befehl == 'w' ||

        befehl == 'x' ||

        befehl == 'a' ||

        befehl == 'd' ||

        befehl == 'm' ||

        befehl == 's') {



      befehlCharacteristic.writeValue((byte)befehl);



      letzterBefehl = millis();

      timeoutGesendet = false;



      Serial.print("Gesendet: ");

      Serial.println(befehl);

    }

  }



  // Automatischer Sicherheits-Stop nach 5 Sekunden

  if (!timeoutGesendet &&

      millis() - letzterBefehl > 5000) {



    befehlCharacteristic.writeValue((byte)'s');



    timeoutGesendet = true;



    Serial.println("Sicherheits-Stop nach 5 Sekunden");

  }

}



void sucheFahrzeug() {

  BLEDevice gefundenesGeraet = BLE.available();



  if (!gefundenesGeraet) {

    return;

  }



  Serial.print("Gefunden: ");

  Serial.println(gefundenesGeraet.localName());



  BLE.stopScan();



  if (!gefundenesGeraet.connect()) {

    Serial.println("Verbindung fehlgeschlagen");

    BLE.scanForUuid(SERVICE_UUID);

    return;

  }



  Serial.println("Bluetooth verbunden");



  if (!gefundenesGeraet.discoverAttributes()) {

    Serial.println("Bluetooth-Dienste nicht gefunden");

    gefundenesGeraet.disconnect();

    BLE.scanForUuid(SERVICE_UUID);

    return;

  }



  BLECharacteristic characteristic =

    gefundenesGeraet.characteristic(COMMAND_UUID);



  if (!characteristic) {

    Serial.println("Befehls-Characteristic nicht gefunden");

    gefundenesGeraet.disconnect();

    BLE.scanForUuid(SERVICE_UUID);

    return;

  }



  fahrzeug = gefundenesGeraet;

  befehlCharacteristic = characteristic;



  Serial.println("Madbull bereit");

  Serial.println("w = vorwaerts");

  Serial.println("x = rueckwaerts");

  Serial.println("a = links");

  Serial.println("d = rechts");

  Serial.println("m = Lenkung mittig");

  Serial.println("s = stoppen");

}