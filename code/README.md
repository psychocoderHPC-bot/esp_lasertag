# Sketches

Die sechzehn Arduino-Sketches des Kurses. Jeder Ordner enthält genau eine
`.ino`-Datei mit demselben Namen. Öffne sie in der Arduino IDE 2 und wähle
*ESP32 Dev Module*.

| Schritt | Ordner | Thema |
|---:|---|---|
| 1 | `01_Hallo` | Erste serielle Nachricht |
| 2 | `02_Zaehler` | Variablen und Wiederholung |
| 3 | `03_Taster` | Eingang lesen |
| 4 | `04_Klick` | Flankenerkennung |
| 5 | `05_Entprellen` | Zuverlässiger Tastendruck |
| 6 | `06_Zeit` | Nicht blockierende Zeitprüfung |
| 7 | `07_I2C` | OLED-Adresse finden |
| 8 | `08_Display` | Text anzeigen |
| 9 | `09_Punkte` | Knopf und Anzeige verbinden |
| 10 | `10_Empfang` | NEC empfangen |
| 11 | `11_Senden` | NEC senden |
| 12 | `12_Abzug` | Tastenschuss |
| 13 | `13_Duell` | Zwei Geräte, Leben |
| 14 | `14_Munition` | Magazin und Nachladen |
| 15 | `15_Lasertag` | Vollständiges Spiel |
| 16 | `16_WLAN` | OTA-Bonus |

Die Dateien sind unverändert aus der Quellfassung übernommen. Vor dem
Hochladen auf beiden Geräten dieselbe Schrittnummer verwenden; nur
`PLAYER_ID` unterscheidet die Spieler.

Alle Sketches lassen sich mit `tools/validate.sh` für den ESP32 kompilieren.
