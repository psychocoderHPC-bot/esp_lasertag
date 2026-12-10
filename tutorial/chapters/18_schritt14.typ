#import "../lib/components.typ": *

#chapter("Schritt", "14", [Munition und Nachladen], goal: [
  Ein Magazin und eine Nachladezeit ergänzen.
])[

  *Aufbauen:* S2 zwischen GPIO32 und GND ergänzen; beide Geräte aktualisieren.

  *So gehst du vor:* Öffne `code/14_Munition/14_Munition.ino`. Lies die Erklärung,
  überprüfe den Sketch, lade ihn hoch und teste das Ergebnis. Nimm erst danach
  die kleine Änderung vor.

  *Verstehen:* `reloading` ist ein Zustand. Während der zwei Sekunden kann das Gerät weiter getroffen werden. Erst danach wird `ammo` auf 10 gesetzt. Bei 0 Leben darf man auch nicht nachladen.

  *Erfolgskontrolle:* Nach zehn Schüssen bleibt das Magazin leer. S2 startet zwei Sekunden Nachladen. Währenddessen kein Schuss, Treffer funktionieren weiterhin.

  *Deine Mini-Aufgabe:* Ändere zuerst die Nachladezeit von 2000 auf 3000. Stelle sie danach zurück. Warum ist `delay()` hier ungünstig?


  #notespace(lines: 12)

  #listing("/code/14_Munition/14_Munition.ino", title: [Vollständiger Sketch `14_Munition`])
]
