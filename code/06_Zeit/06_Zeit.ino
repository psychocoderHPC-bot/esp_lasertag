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
uint32_t lastTick = 0;
void setup() { Serial.begin(115200); pinMode(FIRE, INPUT_PULLUP); }
void loop() {
  if (pressed()) Serial.println("Klick!");
  if (uint32_t(millis() - lastTick) >= 1000) {
    lastTick = millis(); Serial.println("tick");
  }
}
