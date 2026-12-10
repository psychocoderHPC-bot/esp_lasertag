#include <cassert>
#include <algorithm>
#include "../../code/14_Munition/14_Munition.ino"
void tick(uint32_t ms=40){clockMs+=ms;loop();}
void press(uint8_t p){pins[p]=LOW;loop();tick();pins[p]=HIGH;loop();tick();}
void packet(uint16_t address,uint8_t command=42,uint8_t flags=0){
 IrReceiver.decodedIRData={NEC,address,command,flags};IrReceiver.pending=true;loop();
}
int main(){
 std::fill(pins,pins+40,HIGH);setup();
 assert(lives==5&&ammo==10);
 // Holding does not auto-fire; <30 ms glitches do not fire.
 press(FIRE);assert(ammo==9&&IrSender.sent==1);
 tick(500);pins[FIRE]=LOW;loop();tick(10);pins[FIRE]=HIGH;loop();tick();
 assert(IrSender.sent==1);
 pins[FIRE]=LOW;loop();tick();auto held=IrSender.sent;tick(1000);assert(IrSender.sent==held);
 pins[FIRE]=HIGH;loop();tick();
 // Own identity, foreign ID, wrong command, repeats and parity failures ignored.
 packet(ADDRESS_BASE+1);packet(0x1234);packet(ADDRESS_BASE+2,41);
 packet(ADDRESS_BASE+2,42,IRDATA_FLAGS_IS_REPEAT);
 packet(ADDRESS_BASE+2,42,IRDATA_FLAGS_PARITY_FAILED);assert(lives==5);
 packet(ADDRESS_BASE+2);assert(lives==4);
 packet(ADDRESS_BASE+2);assert(lives==4);
 tick(800);packet(ADDRESS_BASE+2);assert(lives==3);
 // Empty magazine and nonblocking reload; hits remain possible while reloading.
 while(ammo>0){tick(500);press(FIRE);}auto sent=IrSender.sent;
 tick(500);press(FIRE);assert(ammo==0&&IrSender.sent==sent);
 press(RELOAD);assert(reloading);press(FIRE);assert(IrSender.sent==sent);
 tick(800);packet(ADDRESS_BASE+2);assert(lives==2&&reloading);
 tick(2000);assert(ammo==10&&!reloading);
 tick(800);packet(ADDRESS_BASE+2);tick(800);packet(ADDRESS_BASE+2);assert(lives==0);
 tick(800);packet(ADDRESS_BASE+2);assert(lives==0);
 press(FIRE);press(RELOAD);assert(IrSender.sent==sent&&!reloading);
 press(NEW_GAME);assert(lives==5&&ammo==10);
 // Unsigned elapsed-time checks across the millis wraparound.
 clockMs=0xfffffff0u;shotAt=clockMs-500;press(FIRE);assert(ammo==9);
 press(RELOAD);assert(reloading);tick(2000);assert(ammo==10&&!reloading);
 puts("PASS: debounce, hold, identity, flags, hit cooldown, ammo, reload, elimination, reset, timer wrap");
}
