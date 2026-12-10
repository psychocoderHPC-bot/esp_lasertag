#import "../lib/components.typ": *

#chapter("Schritt", "13", [Das erste Duell], goal: [
  Zwei Geräte mit Spielerkennung und fünf Leben verbinden.
])[

  *Aufbauen:* Beide Geräte mit Sender, Empfänger, S1 und S3 aufbauen. `PLAYER_ID` einmal 1 und einmal 2 setzen.

  *So gehst du vor:* Öffne `code/13_Duell/13_Duell.ino`. Lies die Erklärung,
  überprüfe den Sketch, lade ihn hoch und teste das Ergebnis. Nimm erst danach
  die kleine Änderung vor.

  *Verstehen:* `struct` bündelt die Zustände eines Tasters; jedes Objekt hat eigene Werte. `receiveShot()` akzeptiert nur den anderen Spieler, unseren Befehl und ein gültiges NEC-Telegramm. 800 ms Schutz verhindern schnelle Mehrfachtreffer. S3 startet nur das eigene Gerät neu.

  *Erfolgskontrolle:* Fünf gegnerische Treffer führen zu 0 Leben; dann kein Schuss mehr. Eigenes Licht zählt nicht. S3 setzt zurück.

  *Deine Mini-Aufgabe:* Spielt langsam und abwechselnd. Prüft danach eigene Reflexionen und einen sechsten Treffer.

  == Schritt 13 ganz langsam auseinandernehmen

  Dieser Schritt ist der größte Sprung. Teile ihn bei Bedarf in fünf kleine
  Versuche auf, ohne die Hardware zu ändern:

  + *IDs:* Setze auf Gerät A `PLAYER_ID=1`, auf B `PLAYER_ID=2`. Schreibe
    jeweils einen Aufkleber mit der Nummer auf das Gerät. Ohne verschiedene IDs
    werden Schüsse ignoriert.
  + *Nur A sendet:* B bleibt auf Empfang. Beobachte einen einzelnen Treffer im
    seriellen Monitor von B.
  + *Rollen tauschen:* B sendet, A verliert ein Leben. Beschreibe, warum jedes
    Gerät Sender und Empfänger braucht.
  + *Grenze ausprobieren:* Schieße fünfmal mit mehr als 800 ms Pause. Erkläre
    `lives > 0`. Ein sechster Treffer darf die Zahl nicht negativ machen.
  + *Neue Runde:* Drücke S3 an beiden Geräten. Das ist eine Absprache zwischen
    Spielern; S3 verschickt kein Neustartpaket.

  *So liest du die Nachricht:* `ADDRESS_BASE` ist unsere Projektkennung
  `0x4A00`. Hinzu kommt die eigene Spielerzahl. Der Empfänger akzeptiert exakt
  die Kennung des jeweils anderen Spielers. `SHOT = 42` ist der vereinbarte
  Schussbefehl. Das ist keine Verschlüsselung und kein Schutz vor absichtlich
  nachgebauten Telegrammen.

  *So liest du eine Regel:* `fire && lives > 0 && ammo > 0 && !reloading`
  bedeutet: neuer Tastendruck *und* noch Leben *und* noch Munition *und nicht*
  gerade Nachladen. Erst wenn alle Bedingungen stimmen und die Schusspause
  abgelaufen ist, darf gesendet werden.


  #listing("/code/13_Duell/13_Duell.ino", title: [Vollständiger Sketch `13_Duell`])
]
