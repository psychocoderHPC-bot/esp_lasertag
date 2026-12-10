#import "../lib/components.typ": *

#chapter("Kapitel", "3", [Die Arduino IDE vorbereiten], goal: [
  Du installierst Boardpaket und Bibliotheken in den geprüften Versionen und
  lädst den ersten Sketch hoch.
])[

  + Installiere die Arduino IDE 2 von
    #link("https://www.arduino.cc/en/software")[arduino.cc]. Schließe zunächst
    *nur ein* Board an.
  + Öffne Einstellungen/Voreinstellungen. Unter *Zusätzliche
    Boardverwalter-URLs* ergänze:
    `https://espressif.github.io/arduino-esp32/package_esp32_index.json`
  + Öffne den Boardverwalter, suche *esp32 by Espressif Systems* und installiere
    für diesen Kurs *3.0.7*. Dies ist die gezielt geprüfte Version, keine
    Behauptung über die aktuell neueste.
  + Wähle *ESP32 Dev Module*, Flash 4 MB, das Standard-Partitionsschema mit OTA,
    Uploadgeschwindigkeit zunächst *115200*. Kein C3/S3-Board auswählen. Der
    CLI-Bezeichner lautet `esp32:esp32:esp32`.
  + Wähle unter Port den neuen USB-/seriellen Port. Ein Ladekabel ohne
    Datenleitungen erzeugt keinen Port.
  + Öffne Schritt 1. Häkchen = kompilieren, Pfeil = kompilieren und auf das
    Board übertragen. Warte auf erfolgreiche Übertragung.
  + Öffne den seriellen Monitor und stelle *115200 Baud* ein. Drücke kurz *EN*,
    wenn du eine Startmeldung verpasst hast.
  + Falls der Upload bei „Connecting…“ hängt: BOOT gedrückt halten, Upload
    starten, BOOT loslassen, sobald die Übertragung beginnt. Nach erfolgreichem
    Upload gegebenenfalls EN drücken.

  Spätestens vor Schritt 8 im Bibliotheksverwalter installieren:

  #tbl(
    ([Bibliothek], [Geprüfte Version], [Benötigt ab]),
    (
      ([Adafruit SSD1306], [2.5.13], [Schritt 8]),
      ([Adafruit GFX Library], [1.11.11], [Schritt 8]),
      ([Adafruit BusIO], [1.16.2], [Schritt 8]),
      ([IRremote, Arduino-IRremote], [4.4.1], [Schritt 10]),
    ),
    columns: (1.6fr, auto, auto),
  )

  Abhängigkeiten mitinstallieren, danach die angegebenen Versionen
  gegebenenfalls ausdrücklich auswählen. Nicht mit `IRremoteESP8266`
  verwechseln. `Wire`, `WiFi` und `ArduinoOTA` gehören zum ESP32-Boardpaket.
  Installiert sie nicht separat. Neuere Versionen können funktionieren, gehören
  aber nicht zur hier getesteten Kombination.

  #tipp[
    Ein Ladekabel ohne Datenleitungen ist die häufigste Ursache für einen
    fehlenden Port. Probiere zuerst ein anderes USB-Kabel, bevor du Treiber
    installierst.
  ]

  #achtung[
    Der Aufbau hängt während des Hochladens am USB-Kabel. Lege das Kabel so,
    dass niemand darüber stolpert. Vor jedem Umbau USB abziehen.
  ]
]
