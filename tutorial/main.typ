// Hauptdokument des Buches.
//
// Bauen:
//   tools/render.sh
// Direkt:
//   typst compile --root . --font-path tutorial/assets/fonts \
//     tutorial/main.typ dist/ESP32-Lasertag-Tutorial.pdf

#import "lib/theme.typ": *
#import "lib/components.typ": *

#set document(
  title: "Lasertag selber bauen – dein Kurs in 16 kleinen Schritten",
  author: "René Widera",
  keywords: (
    "Lasertag",
    "ESP32",
    "Arduino",
    "Infrarot",
    "IRremote",
    "Programmieren lernen",
    "Kinder",
    "Deutsch",
  ),
  date: auto,
)

#show: book

// ---------------------------------------------------------------------------
// Umschlag
// ---------------------------------------------------------------------------

#page(header: none, footer: none)[
  #v(10mm)
  #text(size: 10pt, weight: "bold", fill: accent, tracking: 0.08em)[
    ESP32 · ARDUINO IDE · INFRAROT
  ]
  #v(6mm)
  #text(size: 34pt, weight: "bold", fill: ink)[Lasertag]
  #v(2mm)
  #text(size: 24pt, fill: ink)[selber bauen]
  #v(10mm)
  #align(center)[
    #image("assets/img/01_schaltplan_ir_oled.svg", width: 94%)
  ]
  #v(8mm)
  #text(size: 13pt, fill: ink)[Dein Kurs in 16 kleinen Schritten]
  #v(1mm)
  #text(size: 11pt, fill: ink)[Für zwei Spieler · ab etwa 13 Jahren]
  #v(1fr)
  #text(size: 9pt, fill: rgb("#5A6572"))[#book-version]
]

// ---------------------------------------------------------------------------
// So liest du dieses Buch
// ---------------------------------------------------------------------------

#page[
  #text(size: 20pt, weight: "bold", fill: ink)[So liest du dieses Buch]
  #v(4mm)

  Du baust zwei Geräte, die sich mit unsichtbarem Infrarotlicht Nachrichten
  schicken. Ein Treffer kostet ein Leben. Am Ende zeigen die Displays Leben und
  Munition an. Drei Taster sind für *Feuer*, *Nachladen* und *neue Runde*
  zuständig.

  Jeder Schritt beginnt mit einem Ziel. Danach baust du nur die neuen Teile an
  und lädst den vollständigen Sketch hoch. Die Kästen helfen beim Lesen: Sie
  tragen immer ein Wort, damit du sie auch im Schwarz-Weiß-Druck erkennst.

  #v(2mm)
  #mission[
    Die Mission sagt dir, was du am Ende des Kapitels kannst oder gebaut hast.
  ]

  #goalbox(title: "Deine Aufgabe")[
    Bei einer Aufgabe bekommst du einen Auftrag. Du probierst ihn selbst aus,
    bevor du weiterliest.
  ]

  #merken[
    Merken fasst eine Regel zusammen, die du dir dauerhaft einprägen solltest.
  ]

  #tipp[
    Ein Tipp spart Zeit. Er zeigt dir einen einfachen Weg oder eine Abkürzung.
  ]

  #achtung[
    Achtung warnt vor einem Fehler, der Bauteile oder dein Programm gefährden
    kann.
  ]

  == Code im Buch und im Repository

  Jeder Schritt enthält den vollständigen Sketch. Im Repository liegt derselbe
  Code unter `code/` als `.ino`-Datei. Öffne dort den Ordner des Schritts und
  doppelklicke die Datei. Kopiere nie mehrere Schritte in denselben Sketch.

  Das Buch und die Sketches stehen unter
  #link("https://github.com/psychocoderHPC-bot/esp_lasertag")[
    github.com/psychocoderHPC-bot/esp_lasertag
  ]. Die Typst-Quellen liegen unter `tutorial/`. Nach einer Änderung erzeugt
  `tools/render.sh` das PDF neu.

  == Drucken und binden

  Dieses PDF ist für den doppelseitigen Druck auf A4 gesetzt. Die Ränder sind
  gespiegelt: innen 26 mm, außen 14 mm. Drucke beidseitig („an der langen Kante
  wenden“) und binde die linke Kante. Dann liegen alle Innenseiten am Bund.

  #v(4mm)
  #block(width: 100%, fill: surface, inset: 8pt, radius: 2pt)[
    #text(size: 8.5pt)[
      Dieses Werk steht unter der Lizenz Creative Commons Namensnennung 4.0
      International (CC BY 4.0). Copyright © 2026 René Widera. Den vollständigen
      Lizenztext enthält `LICENSE` im Repository.
    ]
  ]
]

// ---------------------------------------------------------------------------
// Inhalt
// ---------------------------------------------------------------------------

#outline(title: [Inhalt], depth: 1)

// ---------------------------------------------------------------------------
// Bevor du loslegst
// ---------------------------------------------------------------------------

#page[
  #heading(level: 1)[Bevor du loslegst]
  #v(2mm)

  Pro Etappe brauchst du etwa 10–25 Minuten, beim ersten Verdrahten auch
  länger. Plant mehrere kurze Nachmittage. Nach einem Erfolg darf Schluss sein!
  Die erwachsene Person prüft die Verdrahtung vor dem Einschalten; das Kind
  tippt, verändert, erklärt und testet selbst.

  Für *jeden* Schritt gilt:

  + Lies nur das Ziel dieses Schrittes. Sage vorher, was passieren müsste.
  + Baue nur die neu benötigten Teile an – vorher USB abziehen.
  + Öffne den vollständigen Sketch. Lies ihn erst, dann tippe ihn ab oder lade
    ihn als Ausgangspunkt.
  + Klicke *Überprüfen* (Häkchen). Behebe den ersten Fehler, bevor du weitere
    suchst.
  + Klicke *Hochladen* (Pfeil). Prüfe das beschriebene Ergebnis.
  + Löse die kleine Änderungsaufgabe. Erkläre in eigenen Worten, was du
    geändert hast.
  + Speichere deine Variante als eigenen Sketch. Bei Problemen zurück zum
    mitgelieferten Ausgangspunkt.

  Die Bibliotheken erledigen die zeitkritische IR-Übertragung und das Zeichnen
  von Buchstaben. Du programmierst die Steuerung und sämtliche Spielregeln
  selbst. Eine Bibliothek von Grund auf neu zu schreiben ist für diesen
  Einstieg nicht nötig.

  == Was dieses Projekt genau baut

  Die Basis verwendet *pro Spieler eine TSAL6200 und einen TSOP38238*, einen
  BC337-40, ein Display und drei Taster. Die zusätzlichen IR-Bauteile aus eurem
  Warenkorb bleiben zunächst Reserve. Mehrere Empfängerausgänge dürfen *nicht
  einfach zusammengeschaltet* werden. Ein Rundum-Sensorsystem ist eine spätere
  Erweiterung mit eigener Schaltung und Software.

  #achtung[
    Das ist ein IR-Lernspiel für erste Versuche im Raum, kein Laser und kein
    System mit zugesagter Außenreichweite. Startet ohne Linse, ohne
    Leistungserhöhung und mit Abstand zwischen Sender und eigenem Empfänger.
    Zielt auf den Sensor am Gerät, nicht auf Augen oder Gesichter. Unsichtbares
    Licht ist nicht automatisch augensicher. Der Aufbau ist nicht optisch
    vermessen oder als Spielzeug zertifiziert. Prüft zunächst auf dem Tisch;
    keine Kabel am Körper befestigen und mit USB-Kabeln nicht herumlaufen.

    Nur USB-Kleinspannung verwenden, kein offenes Netzteil, keine
    Netzspannungsverdrahtung, keine losen Lithiumzellen. Keine Spannung
    anlegen, solange Kurzschlüsse oder verpolte Bauteile möglich sind. Bei
    Wärme, Geruch oder instabilem Neustart sofort USB abziehen.
  ]

  == Teile – passend zur bisherigen Auswahl

  #tbl(
    ([Teil], [Pro Gerät], [Zwei Geräte], [Zweck]),
    (
      ([DEBO JT ESP32-C / Joy-IT SBC-NodeMCU-ESP32-C], [1], [2], [Klassischer ESP32, USB-C; *kein ESP32-C3*]),
      ([DEBO OLED2 0.96 / SBC-OLED01, SSD1306, I²C, 128×64], [1], [2], [Bildschirm mit vier Anschlüssen]),
      ([TSAL6200], [1], [2], [IR-Sende-LED, D1]),
      ([TSOP 38238], [1], [2], [38-kHz-Empfänger, U2]),
      ([BC 337-40, CDIL], [1], [2], [NPN-Schalter, Q1]),
      ([METALL 180, 180 Ω], [2], [4], [R1 LED-Strom, R4 Empfängerfilter]),
      ([METALL 1,00K, 1 kΩ], [1], [2], [R2 Basiswiderstand]),
      ([METALL 10,0K, 10 kΩ], [1], [2], [R3 Basis nach GND]),
      ([X7R-2,5 100N KOM, 100 nF], [1], [2], [C1 direkt am Empfänger]),
      ([RAD 100/16, 100 µF / 16 V], [1], [2], [C2 parallel zu C1, Polung beachten]),
      ([TASTER 3301], [3], [*6*], [S1, S2, S3; fünf im Warenkorb reichen nicht]),
      ([Breadboard, geeigneter ESP32-Adapter, Steckleitungen], [nach Aufbau], [nach Aufbau], [Alle benötigten Pins müssen erreichbar sein]),
      ([USB-Datenkabel, z. B. passend GC M0117], [1], [2], [Laden und Programmieren]),
      ([USB-Versorgung, z. B. GOOBAY 44951], [nach Anschlüssen], [nach Anschlüssen], [Je Gerät ein geeigneter USB-Ausgang]),
    ),
    columns: (1.5fr, auto, auto, 1.6fr),
  )

  Die vorgesehenen BB-408P / BREADBOARD1 830 und Kabelsets können für den
  Aufbau dienen. Entscheidend sind zugängliche Kontakte; breite ESP32-Boards
  verdecken häufig die benachbarten Löcher. Nutzt Adapter oder zwei passend
  angeordnete Breadboards. Der konkrete Steckplan in Kapitel 2 legt die
  Positionen auf BB-408P und BREADBOARD1 830 fest.

  Zum Prüfen hilfreich: ein Multimeter mit Durchgangsprüfung. Widerstände
  anhand Aufdruck/Packung oder Messung sortieren. Kondensator 100 nF trägt oft
  `104`; das ist nicht 100 µF.
]

// ---------------------------------------------------------------------------
// Teil I – Bauen
// ---------------------------------------------------------------------------

#part("Teil I", [Bauen], blurb: [Schaltplan, Steckplan und Werkzeuge. Lies diesen Teil einmal ganz, bevor du den ersten Sketch hochlädst.])

#include "chapters/01_schaltplan.typ"
#include "chapters/02_steckplan.typ"
#include "chapters/03_ide.typ"
#include "chapters/04_lernkarte.typ"

// ---------------------------------------------------------------------------
// Teil II – Lernen
// ---------------------------------------------------------------------------

#part("Teil II", [Lernen], blurb: [Sechzehn Schritte vom ersten „Hallo“ bis zum fertigen Spiel. Baue immer nur den neuen Teil an.])

#include "chapters/05_schritt01.typ"
#include "chapters/06_schritt02.typ"
#include "chapters/07_schritt03.typ"
#include "chapters/08_schritt04.typ"
#include "chapters/09_schritt05.typ"
#include "chapters/10_schritt06.typ"
#include "chapters/11_schritt07.typ"
#include "chapters/12_schritt08.typ"
#include "chapters/13_schritt09.typ"
#include "chapters/14_schritt10.typ"
#include "chapters/15_schritt11.typ"
#include "chapters/16_schritt12.typ"
#include "chapters/17_schritt13.typ"
#include "chapters/18_schritt14.typ"
#include "chapters/19_schritt15.typ"
#include "chapters/20_schritt16.typ"

// ---------------------------------------------------------------------------
// Teil III – Spielen und Nachschlagen
// ---------------------------------------------------------------------------

#part("Teil III", [Spielen und Nachschlagen], blurb: [Vor dem ersten Spiel abhaken, Fehler finden, Begriffe nachlesen und die Prüfnachweise einordnen.])

#include "chapters/21_spiel.typ"
#include "chapters/22_fehler.typ"
#include "chapters/23_loesungen.typ"
#include "chapters/24_pruefung.typ"
#include "chapters/25_quellen.typ"

#part("Anhang", [Schnellreferenz], blurb: [Pins, Bibliotheken und alle Sketches auf einen Blick.])

#include "chapters/99_anhang.typ"
