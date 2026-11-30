
#include <ArduinoBLE.h>
#include <Servo.h>

// =============================================================
// Fahrzeug-Empfaenger
// F/B = Dauerhafte Fahrtrichtung
// L/R = Kurzer Lenkimpuls
// S   = Stopp
// 5 Sekunden ohne neuen BLE-Befehl = Sicherheitsstopp
// =============================================================

const char SERVICE_UUID[] = "19B10000-E8F2-537E-4F6C-D104768A1214";
const char COMMAND_UUID[] = "19B10001-E8F2-537E-4F6C-D104768A1214";

BLEService vehicleService(SERVICE_UUID);

BLECharacteristic commandCharacteristic(
  COMMAND_UUID,
  BLEWrite | BLEWriteWithoutResponse,
  1
);

// =============================================================
// Aktorik
// =============================================================

Servo motor;
Servo lenkung;

const int LENKUNG_PIN = 9;
const int MOTOR_PIN = 10;

// =============================================================
// Lenkung
// =============================================================

const int LENKUNG_MITTE = 80;
const int LENKUNG_LINKS = 60;
const int LENKUNG_RECHTS = 120;

// Dauer des Lenkimpulses
const unsigned long LENKIMPULS_MS = 250;

unsigned long lenkStartMs = 0;

bool lenkImpulsAktiv = false;

// =============================================================
// Motor / TEU-101BK
// =============================================================

const int MOTOR_STOP = 1500;
const int MOTOR_VORWAERTS = 1630;
const int MOTOR_RUECKWAERTS = 1450;

// Aktuelle Fahrtrichtung
char aktuelleFahrtrichtung = 'S';

// =============================================================
// Sicherheitsstopp
// =============================================================

const unsigned long SIGNAL_TIMEOUT_MS = 5000;

unsigned long letzterBefehlMs = 0;

bool timeoutAktiv = false;

// =============================================================
// Fahrzeug stoppen
// =============================================================

void stopp() {

  motor.writeMicroseconds(MOTOR_STOP);

  lenkung.write(LENKUNG_MITTE);

}

// =============================================================
// Lenkimpuls automatisch beenden
// =============================================================

void lenkImpulsPruefen() {

  if (lenkImpulsAktiv &&
      millis() - lenkStartMs >= LENKIMPULS_MS) {

    lenkung.write(LENKUNG_MITTE);

    lenkImpulsAktiv = false;

  }

}

// =============================================================
// Befehl ausfuehren
// =============================================================

void befehlAusfuehren(char befehl) {

  switch (befehl) {

    // ---------------------------------------------------------
    // Vorwaerts fahren
    // ---------------------------------------------------------

    case 'F':

      aktuelleFahrtrichtung = 'F';

      motor.writeMicroseconds(MOTOR_VORWAERTS);

      lenkung.write(LENKUNG_MITTE);

      lenkImpulsAktiv = false;

      break;

    // ---------------------------------------------------------
    // Rueckwaerts fahren
    // ---------------------------------------------------------

    case 'B':

      aktuelleFahrtrichtung = 'B';

      motor.writeMicroseconds(MOTOR_RUECKWAERTS);

      lenkung.write(LENKUNG_MITTE);

      lenkImpulsAktiv = false;

      break;

    // ---------------------------------------------------------
    // Kurzer Lenkimpuls links
    // Fahrtrichtung bleibt erhalten
    // ---------------------------------------------------------

    case 'L':

      lenkung.write(LENKUNG_LINKS);

      lenkStartMs = millis();

      lenkImpulsAktiv = true;

      break;

    // ---------------------------------------------------------
    // Kurzer Lenkimpuls rechts
    // Fahrtrichtung bleibt erhalten
    // ---------------------------------------------------------

    case 'R':

      lenkung.write(LENKUNG_RECHTS);

      lenkStartMs = millis();

      lenkImpulsAktiv = true;

      break;

    // ---------------------------------------------------------
    // Fahrzeug stoppen
    // ---------------------------------------------------------

    case 'S':

    default:

      aktuelleFahrtrichtung = 'S';

      stopp();

      lenkImpulsAktiv = false;

      break;

  }

}

// =============================================================
// Setup
// =============================================================

void setup() {

  Serial.begin(115200);

  lenkung.attach(LENKUNG_PIN);

  motor.attach(MOTOR_PIN);

  // Sicher starten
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

  BLE.addService(vehicleService);

  BLE.advertise();

  Serial.println("BLE_BEREIT");

  Serial.println("WARTE_AUF_SENDER");

}

// =============================================================
// Loop
// =============================================================

void loop() {

  BLE.poll();

  BLEDevice central = BLE.central();

  // Kein Sender verbunden
  if (!central) {

    stopp();

    aktuelleFahrtrichtung = 'S';

    lenkImpulsAktiv = false;

    return;

  }

  Serial.println("SENDER_VERBUNDEN");

  // Timeout startet ab Verbindungsaufbau
  letzterBefehlMs = millis();

  timeoutAktiv = false;

  while (central.connected()) {

    BLE.poll();

    // ---------------------------------------------------------
    // Lenkimpuls pruefen
    // ---------------------------------------------------------

    lenkImpulsPruefen();

    // ---------------------------------------------------------
    // Neuer BLE-Befehl
    // ---------------------------------------------------------

    if (commandCharacteristic.written()) {

      uint8_t wert = 0;

      int gelesen = commandCharacteristic.readValue(wert);

      if (gelesen > 0) {

        char befehl = (char)wert;

        if (befehl == 'F' ||
            befehl == 'B' ||
            befehl == 'L' ||
            befehl == 'R' ||
            befehl == 'S') {

          Serial.print("EMPFANGEN;");

          Serial.println(befehl);

          // Befehl ausfuehren
          befehlAusfuehren(befehl);

          // 5-Sekunden-Timer neu starten
          letzterBefehlMs = millis();

          timeoutAktiv = false;

        }

      }

    }

    // ---------------------------------------------------------
    // Sicherheitsstopp nach 5 Sekunden ohne neuen BLE-Befehl
    // ---------------------------------------------------------

    if (!timeoutAktiv &&
        millis() - letzterBefehlMs >= SIGNAL_TIMEOUT_MS) {

      stopp();

      aktuelleFahrtrichtung = 'S';

      lenkImpulsAktiv = false;

      timeoutAktiv = true;

      Serial.println("SICHERHEITS_STOP;SIGNAL_TIMEOUT");

    }

  }

  // -----------------------------------------------------------
  // BLE-Verbindung wurde getrennt
  // -----------------------------------------------------------

  stopp();

  aktuelleFahrtrichtung = 'S';

  lenkImpulsAktiv = false;

  Serial.println("SICHERHEITS_STOP;BLE_GETRENNT");

}
