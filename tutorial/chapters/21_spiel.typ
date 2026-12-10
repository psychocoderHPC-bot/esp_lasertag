#import "../lib/components.typ": *

#chapter("Kapitel", "5", [Vor dem ersten Spiel], goal: [
  Du hältst die wichtigsten Sicherheits- und Spielfehler vor dem Start fest und
  kennst die Grenzen des Aufbaus.
])[

  == Gemeinsam abhaken

  #checklist((
    [Jede neue Verdrahtung wurde bei abgezogenem USB geprüft.],
    [Plus liegt an 3V3; Vin ist frei. Alle GND-Verbindungen sind vorhanden.],
    [BC337, TSOP, LED und Elko sind richtig herum eingesetzt.],
    [Die Taster verbinden erst beim Drücken GPIO und GND.],
    [Schritt 7 erkennt das Display; `OLED_ADDRESS` stimmt auf beiden Geräten.],
    [Schritt 10/11 funktioniert in beiden Richtungen auf dem Tisch.],
    [Die finale Software ist auf beiden Geräten; Spieler-IDs sind verschieden.],
    [S1 schießt einmal pro Druck; Halten erzeugt kein Dauerfeuer.],
    [Nach zehn Schüssen ist das Magazin leer.],
    [S2 braucht zwei Sekunden, in denen man trotzdem getroffen werden kann.],
    [Fünf Treffer mit Abstand führen zu 0 Leben; danach kein Schießen/Nachladen.],
    [S3 setzt lokal Leben und Munition zurück; beide starten gemeinsam.],
  ))

  == Grenzen kennen – ein wichtiges Lernergebnis

  Während des eigenen NEC-Telegramms ist der Empfänger bewusst ausgeschaltet.
  Deshalb können zwei genau gleichzeitige Schüsse verloren gehen. Auch
  Displayübertragung, WLAN und Störlicht können Timing bzw. Empfang
  beeinflussen. Das ist ein Lernprototyp, kein fairer Wettkampfcontroller.
  Zuerst abwechselnd schießen; später kann man Übertragungsbestätigungen und
  ein robusteres Protokoll als eigenes Projekt entwickeln.

  Es gibt *keine Trefferbestätigung zum Schützen*: Munition sinkt, wenn gesendet
  wurde; das beweist keinen Treffer. Leben sinken auf dem getroffenen Gerät.
  Die 800-ms-Treffersperre ist eine Spielregel. Ein schneller weiterer gültiger
  Schuss innerhalb dieser Zeit wird absichtlich nicht gezählt. Unmittelbar nach
  einem Spielneustart ist wieder ein Treffer möglich.

  Die Reichweite muss am echten Aufbau ermittelt werden. Sonnenlicht, Winkel,
  Gehäuse, Batterie/USB-Versorgung und Reflexionen ändern sie. Keine Reichweite
  aus dem erfolgreichen Kompilieren ableiten. Für diesen Aufbau keine Linse
  montieren und die LED-Leistung nicht erhöhen.

  == WLAN-Bonus: praktische Reihenfolge

  + Im Sketch 16 auf *jedem* Gerät die richtige `PLAYER_ID`, WLAN-Name,
    WLAN-Passwort und ein eigenes OTA-Passwort eintragen. WLAN- und OTA-Passwort
    sind zwei verschiedene Dinge.
  + Zuerst über USB hochladen. Der serielle Monitor zeigt bei erfolgreicher
    Verbindung die IP-Adresse. Bleibt sie aus, laufen die Spielregeln trotzdem.
  + PC und ESP32 müssen sich im lokalen Netz erreichen können. Der ESP32 nutzt
    2,4 GHz; der PC kann am selben Router auch per Kabel oder 5 GHz verbunden
    sein.
  + Im Portmenü den Netzwerkport `lasertag-1` oder `lasertag-2` wählen. Erscheint
    er nicht, erst USB-Funktion prüfen, dann Netz-Isolation, lokale Firewall und
    mDNS-Erkennung. Kein Router-Portforwarding einrichten.
  + Nur einen Anzeigetext ändern, hochladen, OTA-Passwort eingeben. Während des
    Updates nicht spielen oder ausschalten. Bei Fehlern bleibt USB der
    Wiederherstellungsweg.
  + Im nächsten Sketch muss OTA weiterhin enthalten sein, sonst geht der nächste
    Upload wieder nur per USB. Das Standard-Partitionsschema mit zwei App-Slots
    beibehalten; keine „No OTA“-Partition wählen.

  #achtung[
    ArduinoOTA ist für das eigene vertrauenswürdige WLAN gedacht. Passwörter
    nicht zusammen mit dem Sketch veröffentlichen. Der dokumentierte
    Compile-Test nutzt Platzhalter und prüft weder euer WLAN noch einen realen
    Funk-Upload.
  ]
]
