#pragma once
#include <cstdint>
#include <cstdio>
#include <cstdarg>
constexpr int HIGH=1, LOW=0, INPUT_PULLUP=2, DISABLE_LED_FEEDBACK=0;
constexpr int NEC=1, IRDATA_FLAGS_IS_REPEAT=1, IRDATA_FLAGS_PARITY_FAILED=4;
inline uint32_t clockMs=0;
inline int pins[40];
inline uint32_t millis(){return clockMs;}
inline int digitalRead(uint8_t p){return pins[p];}
inline void pinMode(uint8_t,int){}
struct Console {
 void begin(int){} template<class T> void println(T){}
 void printf(const char*,...){}
};
inline Console Serial;
struct Packet { int protocol=NEC; uint16_t address=0; uint8_t command=42,flags=0; };
struct Receiver {
 Packet decodedIRData; bool pending=false;
 void begin(int,int){} bool decode(){return pending;}
 void resume(){pending=false;} void stop(){} void start(){}
};
inline Receiver IrReceiver;
struct Sender {
 unsigned sent=0; uint16_t address=0;
 void begin(int){} void sendNEC(uint16_t a,int,int){++sent;address=a;}
};
inline Sender IrSender;
