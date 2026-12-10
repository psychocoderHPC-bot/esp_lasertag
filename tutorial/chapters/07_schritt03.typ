#import "../lib/components.typ": *

#chapter("Schritt", "3", [Ein Knopf antwortet], goal: [
  Einen Eingang auslesen und eine Bedingung benutzen.
])[

  *Aufbauen:* USB abziehen. S1 zwischen GPIO25 und GND anschließen, siehe Tasterbild. Dann USB wieder anstecken.

  *So gehst du vor:* Öffne `code/03_Taster/03_Taster.ino`. Lies die Erklärung,
  überprüfe den Sketch, lade ihn hoch und teste das Ergebnis. Nimm erst danach
  die kleine Änderung vor.

  *Verstehen:* `INPUT_PULLUP` schaltet einen Widerstand im ESP32 ein: offen = HIGH, gedrückt = LOW. `==` vergleicht, `=` weist einen Wert zu.

  *Erfolgskontrolle:* Offen erscheint frei; beim Drücken GEDRUECKT. Dauernd GEDRUECKT bedeutet meist falsches Taster-Beinpaar.

  *Deine Mini-Aufgabe:* Gib statt GEDRUECKT deinen Namen aus. Halte den Knopf länger: Warum kommen viele Meldungen?

  #notespace(lines: 8)

  #listing("/code/03_Taster/03_Taster.ino", title: [Vollständiger Sketch `03_Taster`])
]
