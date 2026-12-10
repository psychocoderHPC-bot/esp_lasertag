#import "../lib/components.typ": *

#chapter("Schritt", "9", [Ein eigener Klickzähler], goal: [
  Knopf und Anzeige verbinden.
])[

  *Aufbauen:* OLED und S1.

  *So gehst du vor:* Öffne `code/09_Punkte/09_Punkte.ino`. Lies die Erklärung,
  überprüfe den Sketch, lade ihn hoch und teste das Ergebnis. Nimm erst danach
  die kleine Änderung vor.

  *Verstehen:* Eine Funktion zeichnet den Bildschirm neu. Sie wird beim Start und nach einem Klick aufgerufen, nicht ununterbrochen. So bleibt Zeit für andere Arbeit.

  *Erfolgskontrolle:* Jeder Druck erhöht die Zahl auf dem OLED um genau eins.

  *Deine Mini-Aufgabe:* Zeige zusätzlich deinen Namen in Schriftgröße 1. Verändere pro Klick den Zähler um 2.

  #notespace(lines: 12)

  #listing("/code/09_Punkte/09_Punkte.ino", title: [Vollständiger Sketch `09_Punkte`])
]
