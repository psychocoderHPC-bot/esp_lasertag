#import "../lib/components.typ": *

#chapter("Kapitel", "2", [Konkreter Steckplan], goal: [
  Du steckst die Schaltung auf BB-408P und BREADBOARD1 830 Loch für Loch
  auf – ohne zu raten und ohne doppelt belegte Kontakte.
])[

  Ergänzung zum Lernkurs. Den Aufbau zweimal herstellen; der zweite Spieler
  bekommt dieselbe Verdrahtung.

  == Die beiden Boards festlegen

  - *B1 = BB-408P*, sechs Kontakte pro Gruppe: A–F und G–L, Reihen 1–30. Hier
    sitzt der *DEBO JT ESP32-C*.
  - *B2 = BREADBOARD1 830*, fünf Kontakte pro Gruppe: A–E und F–J. Hier sitzen
    IR-Bauteile und Taster. Verwendet werden Reihen 1–58.
  - Lege beide Boards so hin, dass die kleinen Reihennummern oben beginnen und
    nach unten größer werden. Beschrifte sie mit B1 und B2.
  - `B2:C10` bedeutet *Board B2, Spalte C, Reihe 10*. Die Lochbezeichnung gilt
    immer nur für dieses Board.
  - In jeder Reihe sind die Löcher einer Gruppe verbunden. Über die Mittelrinne
    hinweg besteht keine Verbindung. Verschiedene Reihen sind nicht verbunden.
  - *Die seitlichen Plus-/Minus-Stromschienen bleiben vollständig unbenutzt.*
    Die Stromverteilung erfolgt über die ausdrücklich angegebenen Reihen und
    Brücken; dadurch spielt eine unterbrochene Stromschiene keine Rolle.

  Die Bilder sind von oben gezeichnet, nicht maßstabsgetreu für
  Bauteilgehäuse. Farbige Linien sind isolierte Drähte; *nur die markierten
  Endpunkte werden eingesteckt*. Kreuzungen und dazwischenliegende Löcher sind
  keine Anschlüsse. Du darfst den Drahtbogen anders legen, seine beiden
  Endpunkte bleiben gleich. Kurze blanke Brücken dürfen keine fremden
  Bauteilbeine berühren.

  == 1. ESP32 platzieren

  ESP32 mit der Antenne zur kleinen Reihennummer, USB-C zur größeren
  Reihennummer einsetzen:

  - Linke Stiftleiste: *C4 bis C18*, oben EN, unten Vin.
  - Rechte Stiftleiste: *K4 bis K18*, oben D23, unten 3V3.
  - Die Kabel kommen links in *A*, rechts in *L*. Diese Löcher teilen sich die
    Reihe mit dem jeweiligen ESP-Pin.
  - *Vin bleibt unbeschaltet.* USB-C versorgt das Board, 3V3 die
    Zusatzschaltung.

  Die Zeichnung setzt 25,4 mm Stiftleistenabstand für C–K voraus. Die
  Herstellerunterlagen bestätigen die Pinfolge, enthalten aber keine bemaßte
  Stiftleistenzeichnung; die mechanische Passung konnte ich nicht am gekauften
  Exemplar prüfen. Vor dem Eindrücken beide Stiftleisten lose ausrichten,
  niemals Pins seitlich erzwingen. Sollte dein Exemplar 22,86 mm statt 25,4 mm
  haben, passt rechts *J4–J18* bei weiterhin C4–C18 links: Die Kabel bleiben
  trotzdem unverändert in A und L, weil G–L pro Reihe verbunden sind.
  Entscheidend sind dieselben Reihen 4–18 und der Aufdruck EN/D23 oben,
  Vin/3V3 unten.

  #fig("assets/img/05_esp32_steckposition.svg", [ESP32-Steckposition mit einzelnen Kabelabgriffen.])

  #tbl(
    ([Signal], [ESP-Reihe], [Kabel in B1], [Ziel]),
    (
      ([3V3], [18 rechts], [L18], [B2:A1]),
      ([GND], [17 rechts], [L17], [B2:F2]),
      ([GPIO26 / Sender], [12 links], [A12], [B2:A16]),
      ([GPIO27 / Empfänger], [13 links], [A13], [B2:A25]),
      ([GPIO25 / Feuer], [11 links], [A11], [B2:B44]),
      ([GPIO32 / Nachladen], [9 links], [A9], [B2:B50]),
      ([GPIO33 / neue Runde], [10 links], [A10], [B2:B56]),
      ([GPIO21 / SDA], [8 rechts], [L8], [OLED SDA]),
      ([GPIO22 / SCL], [5 rechts], [L5], [OLED SCL]),
    ),
    columns: (1.5fr, auto, auto, auto),
  )

  == 2. Die Verbindungskabel

  Jedes Kabel hat eine Nummer. Verwende die Farbe aus dem Bild, soweit deine
  Kabelauswahl es erlaubt; *die Endpunkte sind entscheidend*. Für das OLED
  passen Buchse-Stecker-Leitungen: Buchse am Modul, Stecker im Breadboard. Die
  vier Modulanschlüsse nach *VCC/GND/SDA/SCL-Aufdruck* verbinden, nicht nach
  einer geratenen Links-rechts-Reihenfolge.

  #fig("assets/img/10_verbindungskabel.svg", [Verbindungskabel zwischen ESP32, Zusatzboard und OLED.])

  #tbl(
    ([Kabel], [Von], [Nach], [Funktion], [Farbe]),
    (
      ([W01], [B1:L18], [B2:A1], [3V3], [Rot]),
      ([W02], [B1:L17], [B2:F2], [GND], [Schwarz]),
      ([W03], [B1:A12], [B2:A16], [TX / GPIO26], [Orange]),
      ([W04], [B1:A13], [B2:A25], [RX / GPIO27], [Violett]),
      ([W05], [B1:A11], [B2:B44], [Feuer / GPIO25], [Grün]),
      ([W06], [B1:A9], [B2:B50], [Laden / GPIO32], [Blau]),
      ([W07], [B1:A10], [B2:B56], [Neustart / GPIO33], [Braun]),
      ([W08], [B1:L8], [OLED:SDA], [SDA / GPIO21], [Türkis]),
      ([W09], [B1:L5], [OLED:SCL], [SCL / GPIO22], [Gelb]),
      ([W10], [B2:H1], [OLED:VCC], [3V3], [Rot]),
      ([W11], [B2:H2], [OLED:GND], [GND], [Schwarz]),
      ([W12], [B2:B1], [B2:F1], [3V3-Brücke], [Rot]),
      ([W13], [B2:G1], [B2:B32], [3V3 für R4], [Rot]),
      ([W14], [B2:A6], [B2:A10], [LED-K nach C], [Orange]),
      ([W15], [B2:A12], [B2:H14], [Emitter nach GND], [Schwarz]),
      ([W16], [B2:E20], [B2:F20], [R3 nach GND], [Schwarz]),
      ([W17], [B2:D26], [B2:H26], [TSOP nach GND], [Schwarz]),
      ([W18], [B2:J2], [B2:J14], [GND-Verteiler], [Schwarz]),
      ([W19], [B2:I14], [B2:J20], [GND-Verteiler], [Schwarz]),
      ([W20], [B2:I20], [B2:J26], [GND-Verteiler], [Schwarz]),
      ([W21], [B2:I26], [B2:J32], [GND-Verteiler], [Schwarz]),
      ([W22], [B2:I32], [B2:J46], [GND für S1], [Schwarz]),
      ([W23], [B2:I46], [B2:J52], [GND für S2], [Schwarz]),
      ([W24], [B2:I52], [B2:J58], [GND für S3], [Schwarz]),
    ),
    columns: (auto, auto, auto, 1.5fr, auto),
  )

  W12–W24 sind Brücken auf B2. W18–W24 bauen den GND-Verteiler auf. Eine Kette
  benutzt absichtlich I und J abwechselnd, damit niemals zwei Stecker dasselbe
  Loch brauchen. Lange Brücken möglichst am Rand des Boards führen; im
  Gesamtbild ist ihr Weg zur Übersicht verkürzt dargestellt.

  == 3. Bauteile in feste Löcher einsetzen

  USB abziehen. Widerstände und Kondensatoren nicht in zwei Löcher derselben
  Fünfergruppe stecken: Das würde sie überbrücken. Bauteilbeine mit etwas
  Abstand zum Gehäuse vorsichtig biegen; keine Kraft direkt am Kunststoffgehäuse.
  Hohe Bauteile können etwas über dem Brett stehen, damit ihre Gehäuse nicht
  kollidieren; blanke Beine dürfen sich nicht berühren.

  #tbl(
    ([Bauteil], [Wert / Funktion], [Erstes Loch], [Zweites Loch]),
    (
      ([R1], [180 Ω], [B2:E1], [B2:E5]),
      ([D1], [TSAL6200 A / K], [B2:C5], [B2:C6]),
      ([R2], [1 kΩ], [B2:E11], [B2:E16]),
      ([R3], [10 kΩ], [B2:D11], [B2:D20]),
      ([R4], [180 Ω], [B2:D27], [B2:E32]),
      ([C1], [100 nF], [B2:E26], [B2:E27]),
      ([C2], [100 µF: − / +], [B2:A26], [B2:A27]),
    ),
    columns: (auto, 1fr, auto, auto),
  )

  *D1:* Anode in C5, Kathode in C6. *C2:* Minusstreifen/Minusbein nach A26,
  Plusbein nach A27. C1 und die Widerstände haben keine Polung.

  #tbl(
    ([Bauteil], [Anschluss], [Loch auf B2]),
    (
      ([Q1 BC337-40], [C – Kollektor], [C10]),
      ([Q1 BC337-40], [B – Basis], [C11]),
      ([Q1 BC337-40], [E – Emitter], [C12]),
      ([U2 TSOP38238], [1 – OUT], [C25]),
      ([U2 TSOP38238], [2 – GND], [C26]),
      ([U2 TSOP38238], [3 – VS], [C27]),
      ([S1 Feuer], [vier Beine], [E44, F44, E46, F46]),
      ([S2 Nachladen], [vier Beine], [E50, F50, E52, F52]),
      ([S3 neue Runde], [vier Beine], [E56, F56, E58, F58]),
    ),
    columns: (auto, 1fr, auto),
  )

  *Die drei Beine von Q1 und U2 liegen längs des Breadboards, also in drei
  verschiedenen nummerierten Reihen.* Nicht nebeneinander in C10/D10/E10
  stecken: Dort wären alle drei Anschlüsse kurzgeschlossen! Die Anschlussbilder
  im Haupttutorial zeigen, wie du C/B/E bzw. OUT/GND/VS erkennst. Danach drehst
  du das Bauteil so, dass die genannten Anschlüsse in ihren festgelegten
  Löchern landen. In den Steckbildern sind die drei einzelnen Beinpositionen
  beschriftet; sie bilden gemeinsam ein Bauteil.

  Die 6×6-mm-Taster sitzen über der Mittelrinne. Das übliche Beinraster ist
  nicht exakt gleich dem Breadboardraster; Beine nur vorsichtig ausrichten. S1
  nutzt elektrisch die diagonal gegenüberliegenden E44 und F46, S2 E50/F52, S3
  E56/F58. Deshalb bleibt der Anschluss auch bei den zwei üblichen Anordnungen
  der internen Kontaktpaare richtig. Stromlos prüfen: Zwischen den jeweiligen
  Diagonalen *ohne Druck offen, mit Druck verbunden*. Ein Taster, der schon
  ohne Druck Durchgang hat, ist falsch eingesetzt oder beschädigt.

  == 4. Gesamtansicht und vergrößerte Ausschnitte

  Die Gesamtansicht zeigt sämtliche belegten Reihen von B2. Für das einzelne
  Stecken die vergrößerten Bilder und Tabellen benutzen. W01–W11 enden an
  anderen Boards/Modulen; ihre Gegenstellen zeigt die Kabelübersicht. Die
  unbenutzten seitlichen Stromschienen und letzten Reihen sind in den
  Ausschnitten nicht dargestellt.

  #fig("assets/img/06_breadboard_gesamt.svg", [Gesamtbelegung des 830er-Breadboards.], width: 72%)

  === Sender: Reihen 1–20

  #fig("assets/img/07_sender_steckplan.svg", [Sender auf dem Breadboard.])

  Kontrolliere den Stromweg: 3V3 in Reihe 1 → R1 → Reihe 5 → LED → Reihe 6 →
  W14 → Reihe 10/Kollektor. Der Emitter in Reihe 12 führt über W15 zu GND.
  GPIO26 kommt in Reihe 16 an und steuert über R2 die Basis in Reihe 11. R3
  zieht diese Basis über Reihe 20 auf GND.

  === Empfänger: Reihen 25–32

  #fig("assets/img/08_empfaenger_steckplan.svg", [Empfänger auf dem Breadboard.])

  3V3 kommt über W13 in Reihe 32 an. R4 verbindet diese mit Reihe 27/VS. Beide
  Kondensatoren liegen zwischen Reihe 26/GND und 27/VS. OUT in Reihe 25 geht
  über W04 zu GPIO27. Am Empfänger gibt es *keinen direkten Draht von 3V3 nach
  VS*, der R4 überbrückt.

  === Taster: Reihen 44–58

  #fig("assets/img/09_taster_steckplan.svg", [Drei Taster auf dem Breadboard.])

  S1 verbindet beim Drücken GPIO25 mit GND; entsprechend verbinden S2 GPIO32
  und S3 GPIO33 mit GND. Die Pull-ups schaltet das Programm intern ein. Keine
  zusätzliche Verbindung von den Tastern zu 3V3 stecken.

  == 5. Passend zum Lernkurs schrittweise aufbauen

  Nicht sofort die ganze Schaltung stecken. Diese Reihenfolge gibt dir nach
  jedem Ausbau einen eigenen Test:

  + *Kurs 1–2:* Nur ESP32 in B1 und USB anschließen. Textausgabe testen.
  + *Kurs 3–6:* S1 einsetzen. W02 und W05 sowie die GND-Kette W18–W22 stecken.
    Tastertests durchführen. Noch kein Sender/Empfänger nötig.
  + *Kurs 7–9:* W01 und W12 sowie OLED-Kabel W08–W11 ergänzen. I²C-Adresse
    finden, Text und Klickzähler anzeigen.
  + *Kurs 10:* TSOP, R4, C1, C2 einsetzen. W04, W13 und W17 ergänzen. Die
    GND-Kette ist bereits vorhanden. Zweites Gerät zunächst als Sender aus
    Schritt 11 nutzen.
  + *Kurs 11–12:* Q1, D1, R1, R2, R3 einsetzen. W03, W14–W16 ergänzen. Erst
    automatische IR-Nachrichten, dann Tastenschüsse testen.
  + *Kurs 13:* S3 einsetzen, W07 und W23–W24 ergänzen; beide Geräte mit
    verschiedenen Spieler-IDs testen.
  + *Kurs 14–16:* S2 einsetzen und W06 ergänzen. Nun ist die vollständige
    Schaltung fertig. Software und Pinbelegung bleiben wie im Haupttutorial.

  *Vor jedem Ausbau USB abziehen.* Auf dem zweiten Gerät dieselben Löcher und
  Kabelnummern verwenden; nur `PLAYER_ID` wird 2.

  == 6. Was geprüft wurde

  Die Steckkoordinaten wurden programmgesteuert gegen die elektrische Schaltung
  geprüft:

  - Kein Loch wird von zwei Bauteilen oder Steckern gleichzeitig belegt.
  - Alle Anschlusskoordinaten liegen im verwendeten Breadboardraster.
  - Die 13 benötigten elektrischen Netze sind korrekt verbunden und
    untereinander getrennt.
  - Die offenen Taster erzeugen bei beiden üblichen Kontaktpaar-Anordnungen
    keinen Kurzschluss; ihre diagonalen Kontakte verbinden erst beim Drücken die
    Signalnetze mit GND.

  Nachweis: `tools/steckplan/Pruefergebnis.txt`; wiederholbar mit
  `python3 tools/steckplan/pruefen.py`. Der Test modelliert
  Breadboard-Kontakte und Drähte, keine mechanischen Gehäuse, keine
  Analogschaltung und keine reale Hardware. Die Arduino-Sketches behalten die
  bereits dokumentierten Compile-Ergebnisse. Mechanische Passung, Polung und
  Verdrahtung vor Ort stromlos prüfen; ein physischer Aufbau lag hier nicht vor.

  == Quellen zur Anordnung

  - #link("https://www.berrybase.de/breadboard-mit-408-kontakten-6-kontaktreihen-je-seite-optimiert-fuer-esp8266-esp32-nodemcu")[BB-408P – Produktbilder und Kontaktraster]:
    30 Reihen, Gruppen A–F/G–L; die Angaben „sechs Kontaktreihen“ bedeuten
    nicht sechs freie Reihen neben einem eingesetzten ESP32.
  - #link("https://joy-it.net/files/files/Produkte/SBC-NodeMCU-ESP32-C/SBC-NodeMCU-ESP32-C_Manual-EN_2025-01-17.pdf")[Joy-IT ESP32-C – Handbuch mit Pinfolge], Seite 2.
  - #link("https://www.reichelt.de/de/de/shop/produkt/experimentier-steckboard_830_kontakte-282600")[BREADBOARD1 830].
  - #link("https://www.reichelt.de/de/de/shop/produkt/kurzhubtaster_6x6mm_hoehe_4_3mm_12v_vertikal-27892")[TASTER 3301].

  Die Bilder sind eigens gezeichnete Steckpläne, keine Fotos eines getesteten
  Aufbaus.
]
