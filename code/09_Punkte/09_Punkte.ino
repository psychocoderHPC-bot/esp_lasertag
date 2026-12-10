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
int punkte = 0;
void draw() {
  display.clearDisplay(); display.setCursor(0, 0);
  display.println("Punkte:"); display.println(punkte); display.display();
}
void setup() {
  Serial.begin(115200); pinMode(FIRE, INPUT_PULLUP); startDisplay(); draw();
}
void loop() { if (pressed()) { ++punkte; draw(); } }
