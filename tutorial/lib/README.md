# Layout-API für die Kapitel

Alle Kapitel importieren `../lib/components.typ`; `main.typ` aktiviert das Layout
mit `#show: book` und bindet die Kapiteldateien ein.

```typ
#import "../lib/components.typ": *

#chapter("Schritt", "3", [Ein Knopf antwortet], goal: [
  Du liest einen Eingang aus und benutzt eine Bedingung.
])[
  #mission[Baue einen Taster, der im seriellen Monitor antwortet.]
  #listing("/code/03_Taster/03_Taster.ino", title: [Vollständiger Sketch])
  #achtung[USB vor dem Umbau abziehen.]
]
```

`chapter(kicker, number, title, goal: none, body)` · `part(kicker, title, blurb: none)` ·
`mission(body)` · `tipp(body)` · `achtung(body)` · `probiere(body)` · `merken(body)` ·
`goalbox(body, title: "Ziel")` · `fehler(items)` mit `items = (("falsch", "so hilft es"), ...)` ·
`listing(path, title: none, note: none, lang: "c")` · `fig(path, caption, width: 100%, height: none)` ·
`tbl(headers, rows, columns: none)` · `pinref(rows)` mit `rows = (("Pin", "Bedeutung"), ...)` ·
`checklist(items)` mit `items = ([Punkt], ...)` · `notespace(lines: 6)`.

## Regeln

- Listing-Pfade sind root-relativ (`/code/...`); `render.sh` setzt `--root` auf
  das Repository-Wurzelverzeichnis.
- Höchstens 90 Zeichen pro Codezeile; die Listingschrift bleibt 8 pt Mono.
- Code nutzt JetBrains Mono NL ohne Programmier-Ligaturen. `==`, `!=`, `->`
  und `>=` erscheinen dadurch als ASCII-Zeichen, nicht als Ligatur-Glyphen.
- Die Listings setzen die Mono-Schrift lexikalisch (`#set text`), nicht über
  eine `show raw`-Regel. So bleiben die Zeichen auch bei einem Fontwechsel ASCII.
- Listings werden seitenweise in Blöcken von höchstens 58 Zeilen gesetzt; der
  letzte Block behält mindestens 8 Zeilen, damit kein Einzeiler-Rest entsteht.
- Der Code wird per `read()` direkt aus `code/` gelesen. Änderungen am Sketch
  erscheinen nach `tools/render.sh` im PDF; nichts wird doppelt gepflegt.
- Abbildungen liegen unter `tutorial/assets/img/`. SVG wird bevorzugt; die
  Matplotlib-Figuren haben ihre Schriften als Pfade eingebettet.
- Jeder Kasten trägt eine Textmarke; Farbe allein trägt nie eine Bedeutung.
- Abschnittsüberschriften sind `==` (Ebene 2). Das Inhaltsverzeichnis zeigt
  nur Kapitel (Ebene 1).
