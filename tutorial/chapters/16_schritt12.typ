#import "../lib/components.typ": *

#chapter("Schritt", "12", [Ein Knopf löst einen Schuss aus], goal: [
  Entprellten Knopf und IR-Sender verbinden.
])[

  *Aufbauen:* Senderboard mit S1; anderes Board bleibt auf Schritt 10.

  *So gehst du vor:* Öffne `code/12_Abzug/12_Abzug.ino`. Lies die Erklärung,
  überprüfe den Sketch, lade ihn hoch und teste das Ergebnis. Nimm erst danach
  die kleine Änderung vor.

  *Verstehen:* Die Funktion `pressed()` löst nur eine Sendung je Tastendruck aus. Die zusätzliche Pause von 400 ms begrenzt die Schussrate. IR-Senden selbst blockiert kurz für das Telegramm.

  *Erfolgskontrolle:* Der Empfänger zeigt genau die zulässigen Schüsse; kein Dauerfeuer beim Halten.

  *Deine Mini-Aufgabe:* Halte den Knopf: nur ein Telegramm. Drücke sehr schnell: die Schusspause begrenzt die Rate.


  #listing("/code/12_Abzug/12_Abzug.ino", title: [Vollständiger Sketch `12_Abzug`])
]
