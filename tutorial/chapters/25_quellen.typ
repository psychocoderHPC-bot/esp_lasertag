#import "../lib/components.typ": *

#chapter("Kapitel", "9", [Quellen], goal: [
  Du findest die Herstellerunterlagen und Bibliotheken zu jedem Bauteil wieder.
])[

  Herstellerunterlagen und Originalprojekte, abgerufen am 30.11.2026. Der
  konkrete Aufbau und die Lernsketches sind für diesen Kurs erstellt.

  - #link("https://joy-it.net/de/products/SBC-NodeMCU-ESP32-C")[Joy-IT ESP32-C, Produkt und Unterlagen] – Boardvariante, Logikpegel und Anschlussbezeichnungen.
  - #link("https://joy-it.net/files/files/Produkte/SBC-NodeMCU-ESP32-C/SBC-NodeMCU-ESP32-C_Manual-EN_2025-01-17.pdf")[Joy-IT ESP32-C Handbuch] – GPIO-Bezeichnungen; USB-/Vin-Unterscheidung.
  - #link("https://www.joy-it.net/files/files/Produkte/SBC-OLED01/SBC-OLED01_Datasheet_2022-01-06.pdf")[Joy-IT SBC-OLED01 Datenblatt] – SSD1306, 128×64, I²C, Versorgung.
  - #link("https://www.vishay.com/docs/81010/tsal6200.pdf")[Vishay TSAL6200] – IR-LED und Polung.
  - #link("https://www.vishay.com/docs/82491/tsop382.pdf")[Vishay TSOP382/384] – Anschlüsse, Versorgung, Filter und Modulation.
  - #link("https://static1.squarespace.com/static/5416a926e4b09de8832655bc/t/697c66dc1d523b420a9051b8/1769760476745/BC327_338.pdf")[CDIL BC327–BC338, Herstellerdatenblatt] – BC337, insbesondere Gehäuseansicht auf Seite 4.
  - #link("https://docs.espressif.com/projects/arduino-esp32/en/latest/installing.html")[Espressif: Arduino-ESP32 installieren].
  - #link("https://github.com/Arduino-IRremote/Arduino-IRremote/tree/v4.4.1")[Arduino-IRremote 4.4.1] – NEC-Senden und -Empfangen.
  - #link("https://github.com/adafruit/Adafruit_SSD1306")[Adafruit SSD1306] und #link("https://github.com/adafruit/Adafruit-GFX-Library")[Adafruit GFX] – Displaybibliotheken.
  - #link("https://github.com/espressif/arduino-esp32/tree/3.0.7/libraries/ArduinoOTA")[Espressif ArduinoOTA im geprüften Core] – OTA-Implementierung und Beispiele.

  #tipp[
    Prüfe vor dem Nachbau die Beschriftung deines konkreten Moduls. Ähnlich
    benannte Bauteile können anders nummeriert sein.
  ]
]
