#import "../lib/components.typ": *

#chapter("Schritt", "5", [Ein zuverlässiger Knopf], goal: [
  Ein Signal erst nach 30 ms unverändertem Zustand akzeptieren.
])[

  *Aufbauen:* Keine neue Hardware.

  *So gehst du vor:* Öffne `code/05_Entprellen/05_Entprellen.ino`. Lies die Erklärung,
  überprüfe den Sketch, lade ihn hoch und teste das Ergebnis. Nimm erst danach
  die kleine Änderung vor.

  *Verstehen:* Kontakte federn mechanisch. `rawBefore` ist der zuletzt gelesene Rohwert, `stable` der bestätigte Zustand. `millis()` liefert die Zeit seit Start. Die unsigned Differenz bleibt auch beim Zeitüberlauf korrekt. `return` gibt ein Ergebnis zurück.

  *Erfolgskontrolle:* 20 normale Drücke ergeben 20 Punkte; Halten erzeugt keine weiteren.

  *Deine Mini-Aufgabe:* Teste 20 einzelne Drücke und langes Halten. Ändere 30 auf 200: Was fühlt sich anders an? Danach wieder 30.

  #notespace(lines: 4)

  #listing("/code/05_Entprellen/05_Entprellen.ino", title: [Vollständiger Sketch `05_Entprellen`])
]
