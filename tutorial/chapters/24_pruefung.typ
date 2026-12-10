#import "../lib/components.typ": *

#chapter("Kapitel", "8", [Prüfung und Nachweise], goal: [
  Du unterscheidest, was automatisch geprüft wurde und was nur am echten
  Aufbau geprüft werden kann.
])[

  Die tatsächlichen Build-Ergebnisse der Quellfassung stehen im
  Buildbericht. Pro Sketch liegt dort ein Compilerprotokoll bei. Alle im Buch
  abgedruckten Sketches stammen aus denselben `.ino`-Dateien unter `code/`. Die
  vollständige Firmware wurde mit dem echten ESP32-Werkzeugpaket übersetzt und
  gelinkt, nicht nur mit einem Syntaxprüfer. Der Buildbericht trennt
  Compilerprüfung, simulierte Regeltests und fehlende Hardwaretests.

  #achtung[
    Die Zahlen unten sind die dokumentierten Ergebnisse des
    Abschlusslaufs aus der Quellfassung (30.11.2026). Sie wurden beim Anlegen
    dieses Repositories *nicht neu kompiliert*. Mit `tools/setup-arduino.sh`
    und `tools/validate.sh` lässt sich der Lauf wiederholen.
  ]

  *16 von 16 vollständigen Sketches erfolgreich für ESP32 übersetzt und
  gelinkt.* Ziel: `esp32:esp32:esp32`, ESP32 Core 3.0.7, Standardoptionen
  (4 MB, Default-Partition mit OTA). IRremote 4.4.1, Adafruit SSD1306 2.5.13,
  Adafruit GFX 1.11.11, BusIO 1.16.2. Linux x86-64, echter
  Xtensa-Crosscompiler.

  Befehl pro Ordner:
  `arduino-cli compile --fqbn esp32:esp32:esp32 --warnings all <Sketchordner>`.

  #tbl(
    ([Sketch], [Ergebnis], [Flash-Bytes], [Statisches RAM, Bytes]),
    (
      ([01_Hallo], [bestanden], [278433], [20232]),
      ([02_Zaehler], [bestanden], [278605], [20232]),
      ([03_Taster], [bestanden], [280233], [20232]),
      ([04_Klick], [bestanden], [280421], [20248]),
      ([05_Entprellen], [bestanden], [280509], [20256]),
      ([06_Zeit], [bestanden], [280373], [20256]),
      ([07_I2C], [bestanden], [297009], [20584]),
      ([08_Display], [bestanden], [312581], [20760]),
      ([09_Punkte], [bestanden], [312969], [20768]),
      ([10_Empfang], [bestanden], [296357], [21264]),
      ([11_Senden], [bestanden], [290593], [21240]),
      ([12_Abzug], [bestanden], [290833], [21248]),
      ([13_Duell], [bestanden], [297521], [21312]),
      ([14_Munition], [bestanden], [297693], [21312]),
      ([15_Lasertag], [bestanden], [331357], [21824]),
      ([16_WLAN], [bestanden], [1007081], [50808]),
    ),
    columns: (auto, auto, auto, auto),
  )

  IRremote gibt bei den IR-Sketches zwei Informationswarnungen über
  timerbasiertes Senden und fehlendes `LED_BUILTIN` aus. Sie sind im Log
  enthalten; es wird keine integrierte Feedback-LED vorausgesetzt. Warnungen
  wurden nicht versteckt. Kein Compilerfehler im Abschlusslauf.

  == Prüfung der Spielregeln

  Der mitgelieferte Hosttest `tools/regeltest/spielregeln.cpp` bindet *den
  tatsächlichen Sketch 14* ein und ersetzt nur Uhr, GPIO, serielle Ausgabe und
  IR-Bibliothek durch kontrollierbare Testobjekte. Geprüft wurden:

  - kurze Prellimpulse, einmaliger Druck und langes Halten;
  - eigene/fremde Kennungen, falscher Befehl, Wiederholungs- und Paritätsflags;
  - 800-ms-Treffersperre;
  - leeres Magazin, Nachladezeit, Treffer während Nachladen;
  - bei 0 Leben weder Schuss noch Nachladen, Leben nicht unter 0;
  - Neustart und vorzeichenlose Zeitrechnung beim millis-Überlauf.

  Ergebnis: bestanden; siehe `tools/regeltest/Ergebnis.txt`. Wiederholen im
  Repository-Wurzelverzeichnis:

  ```sh
  g++ -std=c++17 -Wall -Wextra -I tools/regeltest \
    tools/regeltest/spielregeln.cpp -o /tmp/lasertag-regeltest
  /tmp/lasertag-regeltest
  ```

  Der Test prüft die Spielregeln in der getesteten Reihenfolge; er emuliert
  weder reale IR-Modulation noch Interrupts, I²C oder WLAN. Die
  Firmware-Kompilierung oben benutzt dagegen die echten ESP32-/IR-/Display-
  bibliotheken. Sketch 15/16 enthalten dieselben Spielregeln plus Anzeige bzw.
  WLAN.

  == Nicht durchgeführt

  Keine physische Schaltung angeschlossen, kein Hardware-Upload,
  kein Reichweiten-/Augensicherheitstest, kein realer Zwei-Geräte-Lauf, kein
  realer Display-/OTA-Test. Ein erfolgreicher Build beweist keine korrekte
  Verdrahtung oder Funk-/IR-Funktion. Die Prüfungen am Ende des Tutorials
  müssen am echten Aufbau durchgeführt werden.

  == Reproduzieren

  `tools/setup-arduino.sh` installiert arduino-cli, den ESP32-Core 3.0.7 und
  die Bibliotheken. Danach kompiliert `tools/validate.sh` alle Sketches. Das
  Skript erwartet `arduino-cli` im PATH. Unter Linux benötigt esptool gegebenenfalls
  `python3 -m pip install pyserial`. Die Arduino IDE verwaltet ihre Werkzeuge
  separat.

  Die Prüfsummen der ausgelieferten Sketches stehen in `tools/SHA256.txt`;
  die Dateien unter `code/` wurden beim Anlegen dieses Repositories unverändert
  übernommen und gegen diese Prüfsummen geprüft. Die Compilerprotokolle liegen
  unter `tools/build-logs/`.

  == Spieler 2

  Auch die Schritte 13, 14, 15 und 16 wurden mit `PLAYER_ID = 2` erfolgreich für
  ESP32 gebaut. Die vier zusätzlichen Logs tragen den Zusatz `_Spieler2`.
  Insgesamt 20 erfolgreiche ESP32-Builds.

  == Steckplan

  Sechs konkrete Steckbilder und Koordinatentabellen ergänzt. Alle 16 Sketches
  sind per SHA256 unverändert gegenüber dem dokumentierten erfolgreichen
  Compilerlauf. Elektrische Netze und eindeutige Lochbelegung automatisch
  geprüft, siehe `tools/steckplan/Pruefergebnis.txt`. Mechanische Passung und
  physischer Aufbau nicht getestet.
]
