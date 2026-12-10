#import "../lib/components.typ": *

#chapter("Schritt", "6", [Zwei Dinge gleichzeitig], goal: [
  Einen Herzschlag ausgeben und trotzdem den Knopf lesen.
])[

  *Aufbauen:* Keine neue Hardware.

  *So gehst du vor:* Öffne `code/06_Zeit/06_Zeit.ino`. Lies die Erklärung,
  überprüfe den Sketch, lade ihn hoch und teste das Ergebnis. Nimm erst danach
  die kleine Änderung vor.

  *Verstehen:* Mit einer Zeitprüfung läuft `loop()` weiter. Bei `delay(1000)` würde ein kurzer Tastendruck leicht verloren gehen. `uint32_t` ist eine vorzeichenlose 32-Bit-Zahl.

  *Erfolgskontrolle:* tick erscheint regelmäßig; Klick wird sofort erkannt, unabhängig vom tick.

  *Deine Mini-Aufgabe:* Ändere die Herzschlagzeit auf 250 ms. Drücke zwischen zwei Meldungen kurz den Taster.


  #listing("/code/06_Zeit/06_Zeit.ino", title: [Vollständiger Sketch `06_Zeit`])
]
