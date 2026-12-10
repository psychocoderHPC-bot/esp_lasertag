#import "../lib/components.typ": *

#chapter("Schritt", "15", [Das vollständige Spiel], goal: [
  Den Spielstand ohne PC sehen.
])[

  *Aufbauen:* Vollständige Schaltung einschließlich OLED auf beiden Geräten.

  *So gehst du vor:* Öffne `code/15_Lasertag/15_Lasertag.ino`. Lies die Erklärung,
  überprüfe den Sketch, lade ihn hoch und teste das Ergebnis. Nimm erst danach
  die kleine Änderung vor.

  *Verstehen:* `dirty` merkt, ob sich etwas verändert hat. Das Display wird nur dann und möglichst zwischen Telegrammen aktualisiert. Leben gehören zum getroffenen Gerät: Der Sender erhält keine Trefferbestätigung.

  *Erfolgskontrolle:* OLED zeigt Spieler, Leben, Munition und Nachladen; Ausscheiden und Neustart funktionieren auf beiden Geräten.

  *Deine Mini-Aufgabe:* Ändere die Statuszeile. Erkläre anschließend die Reihenfolge in `loop()`: empfangen, Knöpfe lesen, Regeln, senden, anzeigen.


  #notespace(lines: 12)

  #listing("/code/15_Lasertag/15_Lasertag.ino", title: [Vollständiger Sketch `15_Lasertag`])
]
