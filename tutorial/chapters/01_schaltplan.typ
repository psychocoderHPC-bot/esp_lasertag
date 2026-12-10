#import "../lib/components.typ": *

#chapter("Kapitel", "1", [Der vollständige Schaltplan], goal: [
  Du kennst jede Verbindung eines Geräts und weißt, warum Widerstände,
  Transistor und Kondensatoren an ihrem Platz sitzen.
])[

  *Die beiden folgenden Blätter gehören zusammen.* Beide Spieler erhalten
  dieselbe Schaltung; nur `PLAYER_ID` im Programm unterscheidet sich. Alle
  `GND`-Bezeichnungen eines Geräts sind elektrisch verbunden, ebenso alle
  `3V3`-Bezeichnungen. Zwischen den beiden Geräten ist keine Drahtverbindung
  nötig: Die Kommunikation erfolgt optisch.

  #fig("assets/img/01_schaltplan_ir_oled.svg", [Schaltplan: IR-Sender, IR-Empfänger und OLED.])

  #fig("assets/img/02_schaltplan_taster.svg", [Schaltplan: ESP32, USB und drei Taster.])

  == Anschlussliste – jede Verbindung einzeln abhaken

  #tbl(
    ([Von], [Nach], [Bemerkung]),
    (
      ([ESP32 USB-C], [USB-Datenkabel zum PC oder geeignete USB-Versorgung], [Nicht zusätzlich Vin speisen]),
      ([ESP32 3V3], [Plus-Verteiler], [*3,3 V*, nicht Vin]),
      ([ESP32 GND], [GND-Verteiler], [Gemeinsame Masse aller Teile dieses Geräts]),
      ([GPIO26 / D26], [R2, 1 kΩ, erstes Ende], [Sendesignal]),
      ([R2, zweites Ende], [Q1 Basis B und R3, erstes Ende], [Gemeinsamer Basisknoten]),
      ([R3, 10 kΩ, zweites Ende], [GND], [Hält den Sender beim Start aus]),
      ([Q1 Emitter E], [GND], [Stromrückweg]),
      ([Q1 Kollektor C], [D1 Kathode K], [Kurzes LED-Bein / flache Gehäuseseite]),
      ([3V3], [R1, 180 Ω, erstes Ende], [LED-Vorwiderstand]),
      ([R1, zweites Ende], [D1 Anode A], [Langes LED-Bein]),
      ([3V3], [R4, 180 Ω, erstes Ende], [Empfängerversorgung filtern]),
      ([R4, zweites Ende], [TSOP Pin 3 VS, C1 erstes Ende, C2 Plus], [Gemeinsamer gefilterter Versorgungsknoten]),
      ([TSOP Pin 2 GND], [GND], [Nicht mit VS vertauschen]),
      ([C1, 100 nF, zweites Ende], [GND], [Keramik, ungepolt]),
      ([C2, 100 µF, Minus], [GND], [Minusstreifen am Elko beachten]),
      ([TSOP Pin 1 OUT], [GPIO27 / D27], [Kein externer Pull-up nötig]),
      ([OLED VCC], [3V3], [Beschriftung am Modul ablesen]),
      ([OLED GND], [GND], [Beschriftung am Modul ablesen]),
      ([OLED SDA], [GPIO21 / D21], [I²C-Daten]),
      ([OLED SCL], [GPIO22 / D22], [I²C-Takt]),
      ([GPIO25 / D25], [S1, Kontaktpaar A], [Feuer]),
      ([S1, Kontaktpaar B], [GND], [Offen = HIGH, gedrückt = LOW]),
      ([GPIO32 / D32], [S2, Kontaktpaar A], [Nachladen]),
      ([S2, Kontaktpaar B], [GND], [Interner Pull-up im Programm]),
      ([GPIO33 / D33], [S3, Kontaktpaar A], [Neue Runde, nur lokales Gerät]),
      ([S3, Kontaktpaar B], [GND], [Interner Pull-up im Programm]),
    ),
    columns: (1.1fr, 2fr, 1.9fr),
  )

  Nicht verwendete Anschlüsse bleiben frei. GPIO-Nummern sind die aufgedruckten
  D-Nummern, *keine gezählten Steckleistenpositionen*. `EN` ist der Resetknopf
  des Boards; S3 ist ein eigener Taster.

  == Bauteile richtig herum einsetzen

  #fig("assets/img/03_bauteilanschluesse.svg", [Ansichten und Anschlüsse von Transistor, Empfänger und LED.])

  Beim CDIL BC337 zeigt die Zeichnung bei flacher Seite zu dir und Beinen nach
  unten *C–B–E*. Das CDIL-Datenblatt nummeriert diese Ansicht von links nach
  rechts als *3–2–1* (1=E, 2=B, 3=C). Andere Hersteller können anders
  nummerieren. Die Buchstaben/Funktion und die Blickrichtung sind entscheidend.
  Vor dem Stecken den tatsächlich gelieferten Hersteller prüfen.

  TSOP38238: gewölbte Empfangsseite zu dir, Beine nach unten:
  *1 OUT – 2 GND – 3 VS*. Das gilt nicht pauschal für ähnlich benannte
  TSOP-Typen.

  #fig("assets/img/04_breadboard.svg", [Breadboard-Verbindungen und Taster-Kontaktpaare.])

  Ein vierbeiniger Taster hat zwei intern verbundene Paare. Nimm einen Anschluss
  aus jedem Paar; zwei Anschlüsse desselben Paars sind auch ohne Drücken
  verbunden. Bestimme die Paare stromlos mit dem Multimeter. Die Skizze zeigt
  das Prinzip, nicht die garantierte räumliche Kontaktlage jeder Tasterbauform.

  == Warum diese Widerstände?

  Der Transistor ist ein elektrisch gesteuerter Schalter. GPIO26 liefert über R2
  nur den kleinen Basisstrom, nicht direkt den LED-Strom. R3 zieht die Basis auf
  GND, wenn der GPIO noch nicht aktiv ist.

  Grob gerechnet:
  $ I_"LED" = (3.3 "V" - 1.2 "V" - 0.2 "V") / (180 Omega) approx 10.6 "mA" $.
  Das ist der Strom *während eines eingeschalteten Impulses*, nicht der
  zeitliche Mittelwert. Die genaue LED-Spannung hängt vom Strom und Exemplar
  ab. R1 setzt selbst bei einem versehentlich dauerhaft eingeschalteten
  Transistor eine niedrige elektrische Stromgrenze; diese Rechnung ersetzt
  keine optische Sicherheitsprüfung. R1 nicht überbrücken oder für mehr
  Reichweite verkleinern.

  R2 ergibt grob $(3.3 - 0.7) "V" / (1000 Omega) approx 2.6 "mA"$
  GPIO-Strom. R4 und die parallel liegenden C1/C2 glätten Störungen an der
  Empfängerversorgung. C1/C2 dicht an VS/GND des TSOP platzieren, Leitungen
  kurz halten. 100 µF hinter 180 Ω braucht beim Einschalten kurz zum Laden; das
  ist normal.
]
