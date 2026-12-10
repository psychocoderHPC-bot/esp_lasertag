#import "../lib/components.typ": *

#chapter("Kapitel", "7", [Kleine Lösungen und Begriffe], goal: [
  Du kannst die Mini-Aufgaben einordnen und die wichtigsten Begriffe erklären.
])[

  == Kleine Lösungen

  - *Schritt 1:* Der ESP32 führt `setup()` nach jedem Reset erneut aus.
  - *Schritt 2:* `runde = runde + 2;` ergibt 0, 2, 4, 6 …
  - *Schritt 3:* Die Schleife fragt immer wieder ab, solange der Knopf gedrückt
    bleibt.
  - *Schritt 4:* Eine Flanke ist ein Zustandswechsel; langes Halten erzeugt
    keine neue Flanke.
  - *Schritt 5:* Ein größeres Entprellintervall ignoriert sehr kurze Drücke und
    fühlt sich träger an.
  - *Schritt 6:* `millis()` erlaubt Zeitprüfungen, ohne eine ganze Sekunde zu
    warten.
  - *Schritt 8:* Ohne `display.display()` bleibt die Änderung nur im Speicher.
  - *Schritt 14:* Während `delay(2000)` würden Taster/Spielregeln nicht weiter
    abgearbeitet; deshalb speichern wir die Startzeit.

  == Begriffe

  #tbl(
    ([Begriff], [Bedeutung]),
    (
      ([GPIO], [Programmierbarer Ein- oder Ausgang des ESP32]),
      ([GND], [Gemeinsamer Bezugspunkt für Spannungen]),
      ([const], [Dieser Wert soll im Programm unverändert bleiben]),
      ([bool], [Entweder true oder false]),
      ([if], [Führe etwas nur aus, wenn die Bedingung stimmt]),
      ([Funktion], [Benannter Programmabschnitt, den du aufrufen kannst]),
      ([struct], [Mehrere zusammengehörige Werte/Funktionen in einem eigenen Typ]),
      ([Pull-up], [Widerstand, der einen offenen Eingang auf HIGH zieht]),
      ([Entprellen], [Mechanische Mehrfachkontakte zu einem Tastendruck zusammenfassen]),
      ([Protokoll], [Gemeinsame Regeln für Form und Bedeutung einer Nachricht]),
      ([Kompilieren], [Quelltext in ein Programm für den ESP32 übersetzen]),
      ([Hochladen], [Das übersetzte Programm in den ESP32 übertragen]),
    ),
    columns: (auto, 1fr),
  )

  #merken[
    Ein Begriff ist gelernt, wenn du ihn ohne Nachlesen in einem eigenen Satz
    erklären kannst.
  ]
]
