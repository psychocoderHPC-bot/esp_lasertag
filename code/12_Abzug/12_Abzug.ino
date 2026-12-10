#define DECODE_NEC
#include <IRremote.hpp>
const uint8_t FIRE = 25;
bool rawBefore = HIGH;
bool stable = HIGH;
uint32_t changedAt = 0;

// Liefert nur beim neuen, entprellten Druecken true.
bool pressed() {
  bool raw = digitalRead(FIRE);
  uint32_t now = millis();
  if (raw != rawBefore) { rawBefore = raw; changedAt = now; }
  if (raw != stable && uint32_t(now - changedAt) >= 30) {
    stable = raw;
    return stable == LOW;
  }
  return false;
}
uint32_t lastShot = 0;
void setup() {
  Serial.begin(115200); pinMode(FIRE, INPUT_PULLUP); IrSender.begin(26);
  lastShot = millis() - 400;
}
void loop() {
  bool click = pressed();
  if (click && uint32_t(millis() - lastShot) >= 400) {
    IrSender.sendNEC(1, 42, 0); lastShot = millis();
    Serial.println("Schuss");
  }
}
