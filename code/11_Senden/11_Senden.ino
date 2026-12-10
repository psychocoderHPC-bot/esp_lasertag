#define DECODE_NEC
#include <IRremote.hpp>
void setup() { Serial.begin(115200); IrSender.begin(26); }
void loop() {
  IrSender.sendNEC(1, 42, 0);
  Serial.println("Gesendet"); delay(1000);
}
