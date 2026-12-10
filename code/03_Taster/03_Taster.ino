const uint8_t FIRE = 25;
void setup() {
  Serial.begin(115200);
  pinMode(FIRE, INPUT_PULLUP);
}
void loop() {
  if (digitalRead(FIRE) == LOW) Serial.println("GEDRUECKT");
  else Serial.println("frei");
  delay(200);
}
