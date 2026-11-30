#include <ArduinoBLE.h>

const char TARGET_NAME[]  = "GestureCar";
const char SERVICE_UUID[] = "19B10000-E8F2-537E-4F6C-D104768A1214";
const char COMMAND_UUID[] = "19B10001-E8F2-537E-4F6C-D104768A1214";
const char ACK_UUID[]     = "19B10002-E8F2-537E-4F6C-D104768A1214";

const unsigned long HEARTBEAT_MS = 200;
const unsigned long RESCAN_DELAY_MS = 1000;

BLEDevice vehicle;
BLECharacteristic commandCharacteristic;
BLECharacteristic ackCharacteristic;
bool connectedToVehicle = false;
unsigned long lastHeartbeatMs = 0;
unsigned long lastScanStartMs = 0;
char activeCommand = 'S';
bool heartbeatActive = false;
String serialLine;

bool validCommand(char cmd) { return cmd=='F'||cmd=='B'||cmd=='L'||cmd=='R'||cmd=='S'; }
void status(const char *v) { Serial.print("STATUS;"); Serial.println(v); }
void logMessage(const String &v) { Serial.print("LOG;"); Serial.println(v); }

void resetConnectionState() {
  connectedToVehicle=false; heartbeatActive=false; activeCommand='S';
  commandCharacteristic=BLECharacteristic(); ackCharacteristic=BLECharacteristic();
}

bool sendToVehicle(const String &msg) {
  if (!connectedToVehicle || !vehicle.connected()) { status("DISCONNECTED"); return false; }
  bool ok=commandCharacteristic.writeValue((const uint8_t*)msg.c_str(), msg.length(), false);
  if (!ok) { logMessage("BLE_WRITE_FAILED"); vehicle.disconnect(); resetConnectionState(); status("DISCONNECTED"); }
  return ok;
}

bool connectVehicle(BLEDevice candidate) {
  BLE.stopScan();
  logMessage("VEHICLE_FOUND;"+candidate.address()+";"+candidate.localName());
  if (!candidate.connect()) { logMessage("CONNECT_FAILED"); return false; }
  if (!candidate.discoverAttributes()) { logMessage("DISCOVER_ATTRIBUTES_FAILED"); candidate.disconnect(); return false; }
  BLECharacteristic cmd=candidate.characteristic(COMMAND_UUID);
  BLECharacteristic ack=candidate.characteristic(ACK_UUID);
  if (!cmd) { logMessage("COMMAND_CHARACTERISTIC_NOT_FOUND"); candidate.disconnect(); return false; }
  if (!ack) { logMessage("ACK_CHARACTERISTIC_NOT_FOUND"); candidate.disconnect(); return false; }
  if (!cmd.canWrite()) { logMessage("COMMAND_CHARACTERISTIC_NOT_WRITABLE"); candidate.disconnect(); return false; }
  if (!ack.canSubscribe() || !ack.subscribe()) { logMessage("ACK_SUBSCRIBE_FAILED"); candidate.disconnect(); return false; }
  vehicle=candidate; commandCharacteristic=cmd; ackCharacteristic=ack;
  connectedToVehicle=true; heartbeatActive=false; activeCommand='S'; lastHeartbeatMs=millis();
  status("CONNECTED"); logMessage("BLE_LINK_READY"); return true;
}

void scanAndConnect() {
  status("SCANNING"); BLE.scanForUuid(SERVICE_UUID); lastScanStartMs=millis();
  while (!connectedToVehicle && millis()-lastScanStartMs<5000) {
    BLE.poll(); BLEDevice candidate=BLE.available();
    if (candidate) {
      String n=candidate.localName(); String u=candidate.advertisedServiceUuid();
      logMessage("FOUND;"+candidate.address()+";"+n+";"+u);
      if (u.equalsIgnoreCase(SERVICE_UUID) || n==TARGET_NAME) { if (connectVehicle(candidate)) return; break; }
    }
  }
  BLE.stopScan(); if (!connectedToVehicle) status("DISCONNECTED");
}

void handleBrowserMessage(String message) {
  message.trim(); if (!message.length()) return;
  if (message.length()==1 && validCommand(message.charAt(0))) {
    activeCommand=message.charAt(0); heartbeatActive=true;
    if (sendToVehicle(message)) lastHeartbeatMs=millis(); return;
  }
  if (message.startsWith("CMD;")) { heartbeatActive=false; sendToVehicle(message); return; }
  if (message=="GET_STATUS") { status(connectedToVehicle && vehicle.connected() ? "CONNECTED" : "DISCONNECTED"); return; }
  if (message=="CONNECT") { if (!connectedToVehicle) scanAndConnect(); else status("CONNECTED"); return; }
  if (message=="DISCONNECT") { if (connectedToVehicle) sendToVehicle("S"); if (vehicle) vehicle.disconnect(); resetConnectionState(); status("DISCONNECTED"); return; }
  if (message=="PING") { logMessage("PONG"); return; }
  logMessage("UNKNOWN_SERIAL_MESSAGE;"+message);
}

void readBrowserSerial() {
  while (Serial.available()) {
    char c=(char)Serial.read();
    if (c=='\n') { handleBrowserMessage(serialLine); serialLine=""; }
    else if (c!='\r') { if (serialLine.length()<120) serialLine+=c; else { serialLine=""; logMessage("SERIAL_LINE_TOO_LONG"); } }
  }
}

void forwardAcknowledgements() {
  if (!connectedToVehicle || !ackCharacteristic) return;
  if (ackCharacteristic.valueUpdated()) {
    uint8_t buf[101]; int len=ackCharacteristic.valueLength(); if (len>100) len=100;
    int n=ackCharacteristic.readValue(buf,len); if (n>0) { buf[n]='\0'; Serial.println((char*)buf); }
  }
}

void sendHeartbeat() {
  if (connectedToVehicle && heartbeatActive && millis()-lastHeartbeatMs>=HEARTBEAT_MS) {
    if (sendToVehicle(String(activeCommand))) lastHeartbeatMs=millis();
  }
}

void maintainBleConnection() {
  if (connectedToVehicle && !vehicle.connected()) { resetConnectionState(); status("DISCONNECTED"); logMessage("BLE_LINK_LOST"); }
  if (!connectedToVehicle && millis()-lastScanStartMs>=RESCAN_DELAY_MS) scanAndConnect();
}

void setup() {
  Serial.begin(115200); serialLine.reserve(128);
  if (!BLE.begin()) { status("BLE_ERROR"); while(true) delay(1000); }
  logMessage("SENDER_STARTED"); status("DISCONNECTED"); scanAndConnect();
}

void loop() { BLE.poll(); readBrowserSerial(); maintainBleConnection(); forwardAcknowledgements(); sendHeartbeat(); }
