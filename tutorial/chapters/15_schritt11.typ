#import "../lib/components.typ": *

#chapter("Schritt", "11", [Dein erster IR-Sender], goal: [
  Vom zweiten ESP32 zum ersten senden.
])[

  *Aufbauen:* Senderzweig mit BC337-40, 1 kΩ, 10 kΩ, 180 Ω und TSAL6200 nach Bild aufbauen. Noch keine Linse. Board A: Schritt 10, Board B: dieser Sketch.

  *So gehst du vor:* Öffne `code/11_Senden/11_Senden.ino`. Lies die Erklärung,
  überprüfe den Sketch, lade ihn hoch und teste das Ergebnis. Nimm erst danach
  die kleine Änderung vor.

  *Verstehen:* `sendNEC(1,42,0)` sendet Adresse 1 und Befehl 42 ohne Wiederholung. Die Bibliothek erzeugt die schnellen 38-kHz-Impulse. Ein einfacher HIGH-Pegel ist kein gültiges Telegramm.

  *Erfolgskontrolle:* Zunächst 20–50 cm Abstand, LEDs auf den Empfänger richten: jede Sekunde eine Nachricht. Erfolgreicher Versand im Monitor allein beweist keinen Empfang.

  *Deine Mini-Aufgabe:* Ändere Adresse 1 in 2. Prüfe die Ausgabe am Empfänger. Tausche anschließend Sender und Empfänger.

  #notespace(lines: 8)

  #listing("/code/11_Senden/11_Senden.ino", title: [Vollständiger Sketch `11_Senden`])
]
