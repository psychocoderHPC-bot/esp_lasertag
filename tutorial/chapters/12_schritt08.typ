#import "../lib/components.typ": *

#chapter("Schritt", "8", [Dein erster Bildschirm], goal: [
  Text anzeigen und blinken lassen.
])[

  *Aufbauen:* OLED wie in Schritt 7; Bibliotheken jetzt installieren, siehe Kapitel 3.

  *So gehst du vor:* Öffne `code/08_Display/08_Display.ino`. Lies die Erklärung,
  überprüfe den Sketch, lade ihn hoch und teste das Ergebnis. Nimm erst danach
  die kleine Änderung vor.

  *Verstehen:* `clearDisplay()` verändert zunächst nur einen Bildpuffer. Erst `display()` überträgt das Bild zum OLED. Die Bibliothek meldet nicht jeden Verdrahtungsfehler; deshalb war der Scanner wichtig.

  *Erfolgskontrolle:* HALLO erscheint und verschwindet im Sekundentakt.

  *Deine Mini-Aufgabe:* Ersetze HALLO durch deinen Namen (kurz genug für 128 Pixel). Ändere die Blinkzeit.

  #notespace(lines: 4)

  #listing("/code/08_Display/08_Display.ino", title: [Vollständiger Sketch `08_Display`])
]
