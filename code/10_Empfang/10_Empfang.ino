#define DECODE_NEC
#include <IRremote.hpp>
void setup() { Serial.begin(115200); IrReceiver.begin(27, DISABLE_LED_FEEDBACK); }
void loop() {
  if (IrReceiver.decode()) {
    if (IrReceiver.decodedIRData.protocol == NEC) {
      Serial.printf("Adresse %u, Befehl %u, Flags %u\n",
        IrReceiver.decodedIRData.address, IrReceiver.decodedIRData.command,
        IrReceiver.decodedIRData.flags);
    }
    IrReceiver.resume();
  }
}
