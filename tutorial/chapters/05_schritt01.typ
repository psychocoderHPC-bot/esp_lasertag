#import "../lib/components.typ": *

#chapter("Schritt", "1", [Dein ESP32 spricht], goal: [
  Die erste eigene Nachricht am PC sehen.
])[

  *Aufbauen:* Nur ESP32 per USB-Datenkabel anschließen.

  *So gehst du vor:* Öffne `code/01_Hallo/01_Hallo.ino`. Lies die Erklärung,
  überprüfe den Sketch, lade ihn hoch und teste das Ergebnis. Nimm erst danach
  die kleine Änderung vor.

  *Verstehen:* `setup()` läuft einmal nach dem Start; `loop()` danach immer wieder. `Serial` ist die Textverbindung zum PC. Ein Semikolon beendet eine Anweisung.

  *Erfolgskontrolle:* Serieller Monitor bei 115200 Baud: einmal „Hallo“. Öffne den Monitor, drücke dann EN.

  *Deine Mini-Aufgabe:* Ändere den Namen. Lade erneut hoch. Warum erscheint die Nachricht nach EN/Reset wieder?

  #notespace(lines: 10)

  #listing("/code/01_Hallo/01_Hallo.ino", title: [Vollständiger Sketch `01_Hallo`])
]
