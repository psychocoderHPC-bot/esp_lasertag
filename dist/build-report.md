# Buildbericht – ESP32

**Herkunft:** Dies ist der dokumentierte Abschlusslauf der Quellfassung vom
30.11.2026. Die Sketches unter `code/` wurden beim Anlegen dieses Repositories
unverändert übernommen und gegen `tools/SHA256.txt` geprüft. Der Lauf wurde
hier **nicht neu ausgeführt**; `tools/setup-arduino.sh` und
`tools/validate.sh` wiederholen ihn.

**16 von 16 vollständigen Sketches erfolgreich für ESP32 übersetzt und
gelinkt.**

Ziel: `esp32:esp32:esp32`, ESP32 Core 3.0.7, Standardoptionen (4 MB,
Default-Partition mit OTA). IRremote 4.4.1, Adafruit SSD1306 2.5.13,
Adafruit GFX 1.11.11, BusIO 1.16.2. Linux x86-64, echter
Xtensa-Crosscompiler. CLI-Version: `tools/VERSIONS.txt`.

Befehl pro Ordner:
`arduino-cli compile --fqbn esp32:esp32:esp32 --warnings all <Sketchordner>`.

| Sketch | Ergebnis | Flash-Bytes | Statisches RAM, Bytes |
|---|---|---:|---:|
| 01_Hallo | bestanden | 278433 | 20232 |
| 02_Zaehler | bestanden | 278605 | 20232 |
| 03_Taster | bestanden | 280233 | 20232 |
| 04_Klick | bestanden | 280421 | 20248 |
| 05_Entprellen | bestanden | 280509 | 20256 |
| 06_Zeit | bestanden | 280373 | 20256 |
| 07_I2C | bestanden | 297009 | 20584 |
| 08_Display | bestanden | 312581 | 20760 |
| 09_Punkte | bestanden | 312969 | 20768 |
| 10_Empfang | bestanden | 296357 | 21264 |
| 11_Senden | bestanden | 290593 | 21240 |
| 12_Abzug | bestanden | 290833 | 21248 |
| 13_Duell | bestanden | 297521 | 21312 |
| 14_Munition | bestanden | 297693 | 21312 |
| 15_Lasertag | bestanden | 331357 | 21824 |
| 16_WLAN | bestanden | 1007081 | 50808 |

IRremote gibt bei den IR-Sketches zwei Informationswarnungen über
timerbasiertes Senden und fehlendes `LED_BUILTIN` aus. Die vollständigen
Compilerprotokolle liegen unter `tools/build-logs/`.

## Spieler 2

Auch die Schritte 13, 14, 15 und 16 wurden mit `PLAYER_ID = 2` erfolgreich für
ESP32 gebaut. Die vier zusätzlichen Logs tragen den Zusatz `_Spieler2`.
Insgesamt 20 erfolgreiche ESP32-Builds.

## Regeltest und Steckplan

Der Hosttest bindet den echten Sketch 14 ein und prüft Tasten, Kennungen,
Flags, Treffersperre, Munition, Nachladen, Ausscheiden, Neustart und
Zeitüberlauf. Ergebnis: bestanden (`tools/regeltest/Ergebnis.txt`).

Die Steckkoordinaten sind gegen die elektrische Schaltung geprüft; Ergebnis:
`tools/steckplan/Pruefergebnis.txt`.

## Nicht durchgeführt

Keine physische Schaltung, kein Hardware-Upload, kein Reichweiten- oder
Augensicherheitstest, kein realer Zwei-Geräte-Lauf, kein realer Display-/OTA-
Test. Ein erfolgreicher Build beweist keine korrekte Verdrahtung oder
Funk-/IR-Funktion.
