#include <ArduinoBLE.h>
#include <Servo.h>

// BLE-Konfiguration
const char SERVICE_UUID[] = "19B10000-E8F2-537E-4F6C-D104768A1214";
const char COMMAND_UUID[] = "19B10001-E8F2-537E-4F6C-D104768A1214";
const char ACK_UUID[]     = "19B10002-E8F2-537E-4F6C-D104768A1214";

BLEService vehicleService(SERVICE_UUID);
BLECharacteristic commandCharacteristic(COMMAND_UUID, BLEWrite | BLEWriteWithoutResponse, 64);
BLECharacteristic ackCharacteristic(ACK_UUID, BLENotify, 64);

// Motor und Lenkung
Servo motor;
Servo lenkung;

const int LENKUNG_PIN = 9;
const int MOTOR_PIN = 10;

const int LENKUNG_MITTE = 80;
const int LENKUNG_LINKS = 60;
const int LENKUNG_RECHTS = 120;
const unsigned long LENKIMPULS_MS = 250;

const int MOTOR_STOP = 1500;
const int MOTOR_VORWAERTS = 1630;
const int MOTOR_RUECKWAERTS = 1450;

unsigned long lenkStartMs = 0;
unsigned long letzterBefehlMs = 0;
char aktuelleFahrtrichtung = 'S';
bool lenkImpulsAktiv = false;
bool timeoutAktiv = false;

const unsigned long SIGNAL_TIMEOUT_MS = 5000;

// Fahrzeug stoppen
void stopp() {
  motor.writeMicroseconds(MOTOR_STOP);
  lenkung.write(LENKUNG_MITTE);
}

// Lenkimpuls beenden
void lenkImpulsPruefen() {
  if (lenkImpulsAktiv && millis() - lenkStartMs >= LENKIMPULS_MS) {
    lenkung.write(LENKUNG_MITTE);
    lenkImpulsAktiv = false;
  }
}

// Fahrbefehl ausführen
void befehlAusfuehren(char befehl) {
  switch (befehl) {
    case 'F':
      aktuelleFahrtrichtung = 'F';
      motor.writeMicroseconds(MOTOR_VORWAERTS);
      lenkung.write(LENKUNG_MITTE);
      lenkImpulsAktiv = false;
      break;

    case 'B':
      aktuelleFahrtrichtung = 'B';
      motor.writeMicroseconds(MOTOR_RUECKWAERTS);
      lenkung.write(LENKUNG_MITTE);
      lenkImpulsAktiv = false;
      break;

    case 'L':
      lenkung.write(LENKUNG_LINKS);
      lenkStartMs = millis();
      lenkImpulsAktiv = true;
      break;

    case 'R':
      lenkung.write(LENKUNG_RECHTS);
      lenkStartMs = millis();
      lenkImpulsAktiv = true;
      break;

    case 'S':
    default:
      aktuelleFahrtrichtung = 'S';
      stopp();
      lenkImpulsAktiv = false;
      break;
  }
}

// Befehle validieren
bool istBefehl(char befehl) {
  return befehl == 'F' || befehl == 'B' || befehl == 'L' ||
         befehl == 'R' || befehl == 'S';
}

bool nurZiffern(const String &wert) {
  if (!wert.length()) return false;
  for (unsigned int i = 0; i < wert.length(); i++) {
    if (!isDigit(wert[i])) return false;
  }
  return true;
}

// Befehl bestätigen
bool bestaetigeBefehl(const String &nachricht) {
  if (nachricht.length() == 1 && istBefehl(nachricht[0])) {
    befehlAusfuehren(nachricht[0]);
    Serial.print("EMPFANGEN;");
    Serial.println(nachricht[0]);
    return true;
  }

  if (!nachricht.startsWith("CMD;")) return false;

  int idEnd = nachricht.indexOf(';', 4);
  if (idEnd <= 4 || idEnd + 2 != nachricht.length()) return false;

  String id = nachricht.substring(4, idEnd);
  char befehl = nachricht[idEnd + 1];
  if (!nurZiffern(id) || !istBefehl(befehl)) return false;

  unsigned long startUs = micros();
  befehlAusfuehren(befehl);
  unsigned long dauerUs = micros() - startUs;

  Serial.print("EMPFANGEN;");
  Serial.println(befehl);

  String antwort = "A;";
  antwort += id;
  antwort += ';';
  antwort += befehl;
  antwort += ';';
  antwort += String(dauerUs);
  ackCharacteristic.writeValue((const uint8_t *)antwort.c_str(), antwort.length());
  return true;
}

// Arduino initialisieren
void setup() {
  Serial.begin(115200);
  lenkung.attach(LENKUNG_PIN);
  motor.attach(MOTOR_PIN);
  stopp();
  delay(2000);

  if (!BLE.begin()) {
    Serial.println("BLE_START_FEHLER");
    while (true) {
      stopp();
      delay(1000);
    }
  }

  BLE.setLocalName("GestureCar");
  BLE.setDeviceName("GestureCar");
  BLE.setAdvertisedService(vehicleService);
  vehicleService.addCharacteristic(commandCharacteristic);
  vehicleService.addCharacteristic(ackCharacteristic);
  BLE.addService(vehicleService);
  BLE.advertise();

  Serial.println("BLE_BEREIT");
  Serial.println("WARTE_AUF_SENDER");
}

// BLE-Hauptschleife
void loop() {
  BLE.poll();
  BLEDevice central = BLE.central();

  if (!central) {
    stopp();
    aktuelleFahrtrichtung = 'S';
    lenkImpulsAktiv = false;
    return;
  }

  Serial.println("SENDER_VERBUNDEN");
  letzterBefehlMs = millis();
  timeoutAktiv = false;

  while (central.connected()) {
    BLE.poll();
    lenkImpulsPruefen();

    if (commandCharacteristic.written()) {
      uint8_t daten[65];
      int gelesen = commandCharacteristic.readValue(daten, sizeof(daten) - 1);

      if (gelesen > 0) {
        daten[gelesen] = '\0';
        String nachricht = (char *)daten;

        if (bestaetigeBefehl(nachricht)) {
          letzterBefehlMs = millis();
          timeoutAktiv = false;
        }
      }
    }

    if (!timeoutAktiv && millis() - letzterBefehlMs >= SIGNAL_TIMEOUT_MS) {
      stopp();
      aktuelleFahrtrichtung = 'S';
      lenkImpulsAktiv = false;
      timeoutAktiv = true;
      Serial.println("SICHERHEITS_STOP;SIGNAL_TIMEOUT");
    }
  }

  stopp();
  aktuelleFahrtrichtung = 'S';
  lenkImpulsAktiv = false;
  Serial.println("SICHERHEITS_STOP;BLE_GETRENNT");
}
