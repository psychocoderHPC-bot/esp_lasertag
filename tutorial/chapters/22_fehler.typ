#import "../lib/components.typ": *

#chapter("Kapitel", "6", [Wenn etwas nicht klappt], goal: [
  Du findest den ersten Fehler, statt wahllos Kabel zu ziehen.
])[

  #fehler((
    ([Kein serieller Port], [Datenkabel statt Ladekabel, anderer USB-Port; USB-Bridge/Treiber anhand des tatsächlich gelieferten Boards bestimmen]),
    ([Upload wartet endlos], [Board/Port prüfen, dann BOOT beim Verbindungsaufbau halten]),
    ([Unleserlicher Text], [Monitor auf 115200 Baud; Startmeldungen vom Bootloader sind normal]),
    ([Meldung nur kurz beim Start], [Monitor öffnen und EN drücken]),
    ([Taster immer gedrückt], [Falsches Kontaktpaar oder versehentlich GPIO an GND]),
    ([Punkte springen mehrfach], [Schritt 5 verwenden; lose Leitungen und Kontaktpaare prüfen]),
    ([I²C-Scanner findet nichts], [3V3/GND und SDA21/SCL22 kontrollieren; Pins nach Aufdruck verbinden]),
    ([OLED bleibt leer], [Adresse aus Schritt 7 übernehmen, SSD1306 128×64 prüfen, `display()` nicht vergessen]),
    ([IR-Empfang bleibt leer], [Erst 10/11 auf getrennten Geräten; Polung/Transistor/TSOP-Pins, Ausrichtung und 20–50 cm Abstand prüfen]),
    ([Fernbedienung bleibt stumm], [Nur NEC ist freigeschaltet; zweites ESP32 ist die eindeutige Testquelle]),
    ([Empfänger reagiert sehr unzuverlässig], [Tageslicht reduzieren, C1/C2 nahe TSOP, Leitungen kurz, Versorgung messen]),
    ([Keine Treffer im Spiel], [Verschiedene IDs, richtiger Schritt auf beiden Geräten, >800 ms Abstand, noch Leben vorhanden]),
    ([Senden wird gemeldet, nichts empfangen], [Das bestätigt nur den Softwareaufruf; Senderzweig und Empfänger separat prüfen]),
    ([Board startet dauernd neu], [USB sofort trennen; Kurzschluss, verpolten Elko, Stromschienen und Versorgung prüfen]),
    ([`IRremote.hpp` fehlt], [Richtige Bibliothek IRremote 4.4.1 installieren]),
    ([LEDC-/Timer-Compilerfehler], [Boardpaket und Bibliotheksversionen mit der geprüften Kombination vergleichen]),
    ([WLAN-Upload fehlt], [Zuerst Sketch 16 per USB, gleiche Netzfreigabe, IP-Ausgabe und Netzwerkport prüfen]),
  ))

  Eine Smartphone-Kamera kann bei manchen Modellen IR-Licht sichtbar machen,
  bei anderen filtert sie es heraus. Ein dunkles Kamerabild beweist deshalb
  keinen defekten Sender. Nicht in die LED schauen.

  #tipp[
    Ändere immer nur eine Sache und teste danach erneut. Ein zweiter
    gleichzeitiger Umbau macht die Ursache unsichtbar.
  ]
]
