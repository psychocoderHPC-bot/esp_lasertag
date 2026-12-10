#import "../lib/components.typ": *

#chapter("Schritt", "7", [Das Display finden], goal: [
  Die Adresse des OLED ermitteln.
])[

  *Aufbauen:* USB abziehen. OLED: GND→GND, VCC→3V3, SDA→21, SCL→22. Beschriftung lesen, nicht Steckerreihenfolge raten.

  *So gehst du vor:* Öffne `code/07_I2C/07_I2C.ino`. Lies die Erklärung,
  überprüfe den Sketch, lade ihn hoch und teste das Ergebnis. Nimm erst danach
  die kleine Änderung vor.

  *Verstehen:* I²C nutzt zwei Signalleitungen. `Wire.begin(21,22)` legt SDA und SCL fest. Der Scanner fragt jede Adresse ab. `0x` bezeichnet eine Hexadezimalzahl.

  *Erfolgskontrolle:* Meist erscheint 0x3C, manchmal 0x3D. Keine Adresse: Versorgung und vertauschte SDA/SCL prüfen.

  *Deine Mini-Aufgabe:* Notiere die gefundene Adresse. Sie wird im nächsten Sketch gebraucht.

  #notespace(lines: 4)

  #listing("/code/07_I2C/07_I2C.ino", title: [Vollständiger Sketch `07_I2C`])
]
