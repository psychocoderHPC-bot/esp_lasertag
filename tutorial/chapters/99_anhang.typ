#import "../lib/components.typ": *

#chapter("Anhang", "A", [Schnellreferenz], goal: [
  Alle Pins, Bibliotheken und Sketches auf einer Seite zum Nachschlagen.
])[

  == Pins

  #tbl(
    ([Signal], [GPIO], [Ziel]),
    (
      ([Feuer S1], [25], [Taster gegen GND]),
      ([Nachladen S2], [32], [Taster gegen GND]),
      ([Neue Runde S3], [33], [Taster gegen GND]),
      ([IR senden], [26], [R2 1 kΩ → Basis Q1]),
      ([IR empfangen], [27], [TSOP OUT]),
      ([OLED SDA], [21], [Modul SDA]),
      ([OLED SCL], [22], [Modul SCL]),
      ([Versorgung], [3V3], [OLED, R1, R4]),
      ([Masse], [GND], [alle GND-Knoten]),
      ([Vin], [—], [bleibt frei]),
    ),
    columns: (1.2fr, auto, 1.6fr),
  )

  == Bibliotheken

  #tbl(
    ([Bibliothek], [Version]),
    (
      ([Adafruit SSD1306], [2.5.13]),
      ([Adafruit GFX Library], [1.11.11]),
      ([Adafruit BusIO], [1.16.2]),
      ([IRremote, Arduino-IRremote], [4.4.1]),
      ([ESP32-Boardpaket], [3.0.7]),
    ),
    columns: (1.5fr, auto),
  )

  == Alle Sketches

  #tbl(
    ([Schritt], [Ordner], [Thema]),
    (
      ([1], [`01_Hallo`], [Erste serielle Nachricht]),
      ([2], [`02_Zaehler`], [Variablen und Wiederholung]),
      ([3], [`03_Taster`], [Eingang lesen]),
      ([4], [`04_Klick`], [Flankenerkennung]),
      ([5], [`05_Entprellen`], [Zuverlässiger Tastendruck]),
      ([6], [`06_Zeit`], [Nicht blockierende Zeitprüfung]),
      ([7], [`07_I2C`], [OLED-Adresse finden]),
      ([8], [`08_Display`], [Text anzeigen]),
      ([9], [`09_Punkte`], [Knopf und Anzeige verbinden]),
      ([10], [`10_Empfang`], [NEC empfangen]),
      ([11], [`11_Senden`], [NEC senden]),
      ([12], [`12_Abzug`], [Tastenschuss]),
      ([13], [`13_Duell`], [Zwei Geräte, Leben]),
      ([14], [`14_Munition`], [Magazin und Nachladen]),
      ([15], [`15_Lasertag`], [Vollständiges Spiel]),
      ([16], [`16_WLAN`], [OTA-Bonus]),
    ),
    columns: (auto, auto, 1fr),
  )

  == Repository und Druck

  ```sh
  tools/setup.sh          # typst und Schriften installieren
  tools/render.sh         # PDF nach dist/ bauen
  tools/setup-arduino.sh  # optional: arduino-cli, Core und Bibliotheken
  tools/validate.sh       # optional: alle 16 Sketches kompilieren
  ```

  Das PDF ist A4 mit gespiegelten Rändern (innen 26 mm, außen 14 mm) für
  doppelseitigen Druck und Bindung links. Quellen: `tutorial/`, Sketches:
  `code/`, Ausgabe: `dist/ESP32-Lasertag-Tutorial.pdf`.

  #block(width: 100%, fill: surface, inset: 8pt, radius: 2pt)[
    #text(size: 8.5pt)[
      CC BY 4.0 · Copyright © 2026 René Widera ·
      #link("https://github.com/psychocoderHPC-bot/esp_lasertag")[github.com/psychocoderHPC-bot/esp_lasertag]
    ]
  ]
]
