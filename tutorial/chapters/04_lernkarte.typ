#import "../lib/components.typ": *

#chapter("Kapitel", "4", [Lernkarte], goal: [
  Du weißt, was du nach jeder Etappe kannst, und erkennst, wann du eine Pause
  machen darfst.
])[

  #tbl(
    ([Etappen], [Dein Erfolg]),
    (
      ([1–2], [Du sendest Text zum PC und lässt den ESP32 zählen.]),
      ([3–6], [Du erkennst einen Tastendruck zuverlässig, während die Zeit weiterläuft.]),
      ([7–9], [Du findest das Display, lässt Text blinken und zeigst Punkte an.]),
      ([10–12], [Du empfängst IR-Nachrichten und sendest einen Schuss per Knopf.]),
      ([13], [Zwei Geräte erkennen einander, zählen Treffer und scheiden aus.]),
      ([14–15], [Munition, Nachladen und Bildschirm machen daraus ein kleines Spiel.]),
      ([16], [Optional überträgst du Änderungen per WLAN.]),
    ),
    columns: (auto, 1fr),
  )

  Bei den späteren Schritten liest du nicht jedes Mal alle bekannten Zeilen neu.
  Suche die neue Funktion und erkläre ihre Wirkung. Die vollständigen Dateien
  bleiben als funktionierender Ausgangspunkt enthalten.

  #merken[
    Ein Schritt ist geschafft, wenn die Erfolgskontrolle stimmt – nicht, wenn
    der Sketch nur kompiliert. Nach einem Erfolg darf Schluss sein.
  ]

  #probiere[
    Lege nach jeder Etappe den Sketch beiseite und erkläre in einem Satz, was
    das Gerät jetzt kann. Wer es erklären kann, hat es verstanden.
  ]
]
