const uint8_t FIRE = 25;
bool before = HIGH;
int punkte = 0;
void setup() { Serial.begin(115200); pinMode(FIRE, INPUT_PULLUP); }
void loop() {
  bool now = digitalRead(FIRE);
  if (before == HIGH && now == LOW) Serial.println(++punkte);
  before = now;
  delay(5);
}
