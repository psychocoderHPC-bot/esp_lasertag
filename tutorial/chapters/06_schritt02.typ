#import "../lib/components.typ": *

#chapter("Schritt", "2", [Der Computer zählt], goal: [
  Variablen und Wiederholungen verstehen.
])[

  *Aufbauen:* Weiter nur USB.

  *So gehst du vor:* Öffne `code/02_Zaehler/02_Zaehler.ino`. Lies die Erklärung,
  überprüfe den Sketch, lade ihn hoch und teste das Ergebnis. Nimm erst danach
  die kleine Änderung vor.

  *Verstehen:* `int` speichert eine ganze Zahl. `++` erhöht sie um eins. `delay(1000)` wartet 1000 Millisekunden und hält dabei den Ablauf an.

  *Erfolgskontrolle:* Im Monitor erscheinen 0, 1, 2, 3 … im Sekundentakt.

  *Deine Mini-Aufgabe:* Zähle in Zweierschritten: ersetze `runde++` durch `runde = runde + 2`. Sage die nächsten fünf Ausgaben vorher.

  #notespace(lines: 10)

  #listing("/code/02_Zaehler/02_Zaehler.ino", title: [Vollständiger Sketch `02_Zaehler`])
]
