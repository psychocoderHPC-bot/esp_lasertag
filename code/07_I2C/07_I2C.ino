#include <Wire.h>
void setup() {
  Serial.begin(115200); Wire.begin(21, 22); delay(1000);
}
void loop() {
  Serial.println("Suche I2C:");
  for (uint8_t a = 1; a < 127; ++a) {
    Wire.beginTransmission(a);
    if (Wire.endTransmission() == 0) Serial.printf("Gefunden: 0x%02X\n", a);
  }
  delay(3000);
}
