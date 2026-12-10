#import "../lib/components.typ": *

#chapter("Schritt", "16", [Bonus: drahtlos programmieren], goal: [
  Einen späteren Sketch per WLAN übertragen.
])[

  *Aufbauen:* Zuerst diesen Sketch mit eigenen WLAN-Daten per USB hochladen. 2,4-GHz-WLAN, PC im selben Netz; keine Gastnetz-Isolation.

  *So gehst du vor:* Öffne `code/16_WLAN/16_WLAN.ino`. Lies die Erklärung,
  überprüfe den Sketch, lade ihn hoch und teste das Ergebnis. Nimm erst danach
  die kleine Änderung vor.

  *Verstehen:* ArduinoOTA ist Teil des ESP32-Pakets. `handleWifi()` wartet nicht blockierend auf WLAN. Die Spielfunktion bleibt ohne WLAN nutzbar. Die IDE kompiliert weiterhin für ESP32, nur der Uploadweg ändert sich.

  *Erfolgskontrolle:* Monitor zeigt OTA bereit und IP. Im IDE-Portmenü `lasertag-1` bzw. `lasertag-2` wählen, OTA-Passwort eingeben. Nach Upload erscheint der geänderte Text.

  *Deine Mini-Aufgabe:* Ändere nach dem USB-Erstupload einen OLED-Text und lade über den Netzwerkport hoch. Behalte den OTA-Code in späteren WLAN-Versionen bei.


  #notespace(lines: 12)

  #listing("/code/16_WLAN/16_WLAN.ino", title: [Vollständiger Sketch `16_WLAN`])
]
