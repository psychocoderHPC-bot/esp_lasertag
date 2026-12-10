#import "../lib/components.typ": *

#chapter("Schritt", "10", [Unsichtbare Nachrichten lesen], goal: [
  Ein NEC-Infrarotsignal erkennen.
])[

  *Aufbauen:* TSOP38238 nach Schaltplan anschließen: OUT→27, GND→GND, VS über 180 Ω an 3V3; 100 nF und 100 µF direkt zwischen VS und GND. Für sicheren Test sendet das zweite Board Schritt 11.

  *So gehst du vor:* Öffne `code/10_Empfang/10_Empfang.ino`. Lies die Erklärung,
  überprüfe den Sketch, lade ihn hoch und teste das Ergebnis. Nimm erst danach
  die kleine Änderung vor.

  *Verstehen:* Der TSOP entfernt den 38-kHz-Träger. IRremote liest daraus Adresse und Befehl. `decode()` meldet ein fertiges Telegramm; `resume()` macht den Empfänger wieder bereit. Hier wird bewusst nur NEC decodiert.

  *Erfolgskontrolle:* Vom zweiten Board kommt etwa einmal pro Sekunde Adresse 1, Befehl 42. Ohne Sender muss nichts erscheinen.

  *Deine Mini-Aufgabe:* Schicke erst Adresse 1, dann Adresse 2. Vergleiche die Ausgabe. Eine TV-Fernbedienung funktioniert nur, wenn sie NEC sendet.

  #notespace(lines: 4)

  #listing("/code/10_Empfang/10_Empfang.ino", title: [Vollständiger Sketch `10_Empfang`])
]
