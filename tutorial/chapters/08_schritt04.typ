#import "../lib/components.typ": *

#chapter("Schritt", "4", [Ein Druck, ein Punkt], goal: [
  Den Wechsel von losgelassen zu gedrückt erkennen.
])[

  *Aufbauen:* S1 bleibt angeschlossen.

  *So gehst du vor:* Öffne `code/04_Klick/04_Klick.ino`. Lies die Erklärung,
  überprüfe den Sketch, lade ihn hoch und teste das Ergebnis. Nimm erst danach
  die kleine Änderung vor.

  *Verstehen:* `before` merkt den vorherigen Zustand. `&&` verlangt, dass beide Bedingungen stimmen. Der Wechsel heißt Flanke. Das ist noch keine zuverlässige Entprellung.

  *Erfolgskontrolle:* Normalerweise ein Punkt pro Druck; gelegentliche Zusatzpunkte durch Kontaktprellen sind der Anlass für Schritt 5.

  *Deine Mini-Aufgabe:* Halte den Taster 3 Sekunden: Es soll nur ein Punkt hinzukommen. Drücke dann zehnmal.

  #notespace(lines: 8)

  #listing("/code/04_Klick/04_Klick.ino", title: [Vollständiger Sketch `04_Klick`])
]
