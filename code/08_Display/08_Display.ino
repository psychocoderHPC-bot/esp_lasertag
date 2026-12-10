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
void setup() { Serial.begin(115200); startDisplay(); }
void loop() {
  display.clearDisplay(); display.setCursor(0, 0);
  display.println("HALLO"); display.display(); delay(1000);
  display.clearDisplay(); display.display(); delay(1000);
}
