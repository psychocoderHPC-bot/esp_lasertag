#define DECODE_NEC
#include <IRremote.hpp>
#include <Wire.h>
#include <Adafruit_GFX.h>
#include <Adafruit_SSD1306.h>
Adafruit_SSD1306 display(128, 64, &Wire, -1);
const uint8_t OLED_ADDRESS = 0x3C; // Ergebnis aus Schritt 7
void startDisplay() {
  Wire.begin(21, 22);
  if (!display.begin(SSD1306_SWITCHCAPVCC, OLED_ADDRESS)) {
    Serial.println("Display-Speicher fehlt"); while (true) delay(100);
  }
  display.clearDisplay(); display.setTextColor(SSD1306_WHITE);
  display.setTextSize(2); display.setCursor(0, 0);
}


const uint8_t PLAYER_ID = 1; // Zweites Board: 2 einstellen!
const uint8_t FIRE = 25, RELOAD = 32, NEW_GAME = 33;
const uint8_t IR_TX = 26, IR_RX = 27;
const uint16_t ADDRESS_BASE = 0x4A00;
const uint8_t SHOT = 42;
// Drei unabhaengige Taster brauchen je einen eigenen Zustand.
struct Button {
  uint8_t pin;
  bool rawBefore = HIGH, stable = HIGH;
  uint32_t changedAt = 0;
  bool pressed() {
    bool raw = digitalRead(pin);
    uint32_t now = millis();
    if (raw != rawBefore) { rawBefore = raw; changedAt = now; }
    if (raw != stable && uint32_t(now - changedAt) >= 30) {
      stable = raw;
      return stable == LOW;
    }
    return false;
  }
};
Button fireButton{FIRE}, reloadButton{RELOAD}, resetButton{NEW_GAME};
#include <WiFi.h>
#include <ArduinoOTA.h>
// Nur im eigenen WLAN benutzen; eigene Werte einsetzen.
const char* WIFI_SSID = "DEIN_WLAN";
const char* WIFI_PASSWORD = "DEIN_WLAN_PASSWORT";
const char* OTA_PASSWORD = "AENDERE_DIESES_OTA_PASSWORT";
bool otaReady = false;
void startWifi() {
  WiFi.mode(WIFI_STA);
  WiFi.begin(WIFI_SSID, WIFI_PASSWORD); // Kein Warten auf Verbindung.
}
void handleWifi() {
  if (WiFi.status() != WL_CONNECTED) return;
  if (!otaReady) {
    ArduinoOTA.setHostname(PLAYER_ID == 1 ? "lasertag-1" : "lasertag-2");
    ArduinoOTA.setPassword(OTA_PASSWORD);
    ArduinoOTA.onStart([]() {
      IrReceiver.stop(); digitalWrite(IR_TX, LOW);
      Serial.println("Update laeuft: nicht ausschalten!");
    });
    ArduinoOTA.onError([](ota_error_t) { ESP.restart(); });
    ArduinoOTA.begin(); otaReady = true;
    Serial.print("OTA bereit: "); Serial.println(WiFi.localIP());
  }
  ArduinoOTA.handle();
}

int lives = 5;
int ammo = 10;
bool reloading = false;
uint32_t reloadAt = 0, shotAt = 0, hitAt = 0;
bool hitBefore = false;
bool dirty = true;
void drawGame() {
  display.clearDisplay(); display.setCursor(0, 0); display.setTextSize(1);
  display.print("Spieler "); display.println(PLAYER_ID);
  display.setTextSize(2); display.print("Leben:"); display.println(lives);
  display.print("Ammo: "); display.println(ammo);
  display.setTextSize(1);
  if (lives == 0) display.println("AUS! S3: neue Runde");
  else if (reloading) display.println("Nachladen ...");
  else if (ammo == 0) display.println("Leer! S2: nachladen");
  else display.println("S1: Feuer  S2: Laden");
  display.display(); dirty = false;
}

void restartGame() {
  lives = 5; ammo = 10; reloading = false; hitBefore = false;
  shotAt = millis() - 400; dirty = true;
  Serial.println("Neue Runde: 5 Leben");
}
void receiveShot() {
  if (!IrReceiver.decode()) return;
  // Daten kopieren, bevor der Empfang wieder freigegeben wird.
  auto data = IrReceiver.decodedIRData;
  IrReceiver.resume();
  bool opponent = data.address == ADDRESS_BASE + (PLAYER_ID == 1 ? 2 : 1);
  bool valid = data.protocol == NEC && opponent && data.command == SHOT
    && !(data.flags & (IRDATA_FLAGS_IS_REPEAT | IRDATA_FLAGS_PARITY_FAILED));
  uint32_t now = millis();
  if (valid && lives > 0 && (!hitBefore || uint32_t(now - hitAt) >= 800)) {
    --lives; hitAt = now; hitBefore = true; dirty = true;
    Serial.printf("Treffer! Leben: %d\n", lives);
    if (lives == 0) { reloading = false; Serial.println("Ausgeschieden"); }
  }
}
void setup() {
  Serial.begin(115200);
  pinMode(FIRE, INPUT_PULLUP); pinMode(RELOAD, INPUT_PULLUP);
  pinMode(NEW_GAME, INPUT_PULLUP);
  IrSender.begin(IR_TX); IrReceiver.begin(IR_RX, DISABLE_LED_FEEDBACK);
  startDisplay();
  restartGame();
  startWifi();
}
void loop() {
  handleWifi();
  receiveShot();
  bool fire = fireButton.pressed();
  bool reload = reloadButton.pressed();
  bool reset = resetButton.pressed();
  if (reset) { restartGame(); return; }
  if (reload && lives > 0 && ammo < 10 && !reloading) {
    reloading = true; reloadAt = millis(); dirty = true;
    Serial.println("Nachladen ...");
  }
  if (reloading && uint32_t(millis() - reloadAt) >= 2000) {
    ammo = 10; reloading = false; dirty = true;
    Serial.println("Magazin voll");
  }
  if (fire && lives > 0 && ammo > 0 && !reloading && uint32_t(millis() - shotAt) >= 400) {
    // Eigenes Licht nicht als Treffer auswerten; beim Senden sind wir kurz taub.
    IrReceiver.stop();
    IrSender.sendNEC(ADDRESS_BASE + PLAYER_ID, SHOT, 0);
    IrReceiver.start();
    shotAt = millis(); --ammo; dirty = true;
    Serial.println("Schuss");
  }
  if (dirty && IrReceiver.isIdle()) drawGame();
}
