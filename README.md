# Lasertag selber bauen – dein Kurs in 16 kleinen Schritten

Ein deutsches Lernbuch (Typst) für Kinder ab etwa 13 Jahren. Zwei ESP32-Geräte
schicken sich unsichtbare Infrarot-Nachrichten; ein Treffer kostet ein Leben,
die Displays zeigen Leben und Munition. Drei Taster steuern Feuer, Nachladen
und eine neue Runde.

**Fertiges PDF:**
[`dist/ESP32-Lasertag-Tutorial.pdf`](dist/ESP32-Lasertag-Tutorial.pdf)

Das PDF ist für den doppelseitigen Druck auf A4 gesetzt. Die Ränder sind
gespiegelt (innen 26 mm, außen 14 mm). Drucke beidseitig, wende an der langen
Kante und binde die linke Kante.

## Was das Buch enthält

- Sicherheit, Teileliste und Grenzen des Aufbaus
- vollständiger Schaltplan mit Anschlussliste
- konkreter Steckplan für BB-408P und BREADBOARD1 830 mit sechs Steckbildern
- Arduino-IDE-Vorbereitung in geprüften Versionen
- 16 Schritte vom ersten „Hallo“ bis zum fertigen Spiel
- Fehlertabelle, Lösungen, Begriffe, Prüfnachweise, Quellen und Schnellreferenz

## Ordner

- `tutorial/` — Typst-Quellen. `main.typ` ist die Wurzel, `chapters/` hält die
  Kapitel, `lib/` die Layout-Bausteine (`components.typ`, `theme.typ`),
  `assets/` die Schriften und Bilder.
- `code/` — die sechzehn Arduino-Sketches, je ein Ordner pro Schritt.
- `tools/` — Aufbau, Render und optionale Sketch-Prüfung.
- `dist/` — Build-Ausgaben (PDF, optionaler Build-Bericht).

## PDF bauen

```sh
tools/setup.sh   # typst 0.15.1 und die gebündelten Schriften installieren
tools/render.sh  # schreibt dist/ESP32-Lasertag-Tutorial.pdf
```

Benötigt Linux x86-64, `curl`, `tar` und `unzip`. `setup.sh` ist idempotent und
prüft die SHA256-Summen.

## Sketches prüfen (optional)

```sh
tools/setup-arduino.sh  # arduino-cli 1.6.0, ESP32-Core 3.0.7, Bibliotheken
tools/validate.sh       # kompiliert alle 16 Sketches, schreibt dist/build-report.md
```

Der Core-Download ist groß. Für den PDF-Bau wird er nicht gebraucht.

## Weitere Prüfungen

```sh
sha256sum -c tools/SHA256.txt
python3 tools/steckplan/pruefen.py
g++ -std=c++17 -Wall -Wextra -I tools/regeltest \
  tools/regeltest/spielregeln.cpp -o /tmp/lasertag-regeltest
/tmp/lasertag-regeltest
```

Der Steckplan-Test prüft Breadboard-Kontakte und Netze, keine Mechanik. Der
Regeltest bindet den echten Sketch 14 ein und ersetzt nur Uhr, GPIO, serielle
Ausgabe und IR-Bibliothek durch Testobjekte. Die Compilerprotokolle der
Quellfassung liegen unter `tools/build-logs/`; `dist/build-report.md` fasst sie
zusammen.

## Kapitel ändern

Ein Kapitel ist eine Datei `tutorial/chapters/NN_titel.typ`. Code kommt über
`#listing("/code/...")` direkt aus `code/`, nichts wird abgetippt. Layout nutzt
nur die Bausteine aus `lib/components.typ`; die API steht in
`tutorial/lib/README.md`. Nach jeder Änderung `tools/render.sh` ausführen.

Die Kapitelüberschriften und die Reihenfolge stehen in `tutorial/main.typ`.

## Sicherheit

Das ist ein IR-Lernspiel, kein Laser und kein zertifiziertes Spielzeug. Keine
Linse montieren, die LED-Leistung nicht erhöhen, nicht auf Augen oder Gesichter
zielen. Nur USB-Kleinspannung verwenden. Vor jedem Umbau USB abziehen. Die
vollständigen Hinweise stehen im Buch und in der Quellfassung.

## Herkunft

Das Buch wurde aus einem Markdown-/HTML-Paket mit 16 Sketches, zehn Figuren und
Prüfskripten erstellt. Die Sketches wurden unverändert übernommen und gegen die
dokumentierten SHA256-Summen geprüft. Die Figuren stammen aus den
Steckplan-Skripten unter `tools/steckplan/`.

## Lizenz

Dieses Werk steht unter der Lizenz **Creative Commons Namensnennung 4.0
International (CC BY 4.0)**. Copyright © 2026 René Widera. Der vollständige
Lizenztext steht in [`LICENSE`](LICENSE).
