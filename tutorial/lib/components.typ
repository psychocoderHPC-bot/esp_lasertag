// Wiederverwendbare Bausteine für alle Kapitel.
// Öffentliche API: siehe lib/README.md.

#import "theme.typ": *

// ---------------------------------------------------------------------------
// Farbige Hinweiskästen. Jeder Kasten trägt eine Textmarke, nie nur Farbe.
// ---------------------------------------------------------------------------

#let callout(label, color, body, fill: surface) = block(
  width: 100%,
  above: 8pt,
  below: 8pt,
  fill: fill,
  stroke: (left: 3pt + color),
  inset: (left: 10pt, right: 9pt, top: 6pt, bottom: 6pt),
  radius: 2pt,
)[
  #text(size: 8.5pt, weight: "bold", fill: color)[#label]
  #v(2pt)
  #body
]

#let mission(body) = callout("Mission", accent, body, fill: accent.lighten(90%))
#let tipp(body) = callout("Tipp", green, body, fill: green.lighten(90%))
#let achtung(body) = callout("Achtung", warm, body, fill: warm.lighten(90%))
#let probiere(body) = callout("Probiere", violet, body, fill: violet.lighten(90%))
#let merken(body) = callout("Merken", ink, body, fill: surface)
#let goalbox(body, title: "Ziel") = callout(title, accent, body, fill: accent.lighten(92%))

// ---------------------------------------------------------------------------
// Kapitelanfang: neue Seite, kleine Rubrik, große Nummer, Titel, optionales Ziel.
// ---------------------------------------------------------------------------

#let chapter(kicker, number, title, goal: none, body) = {
  current-chapter.update(title)
  pagebreak(weak: false)
  in-chapter-heading.update(true)
  block(width: 100%, above: 0pt, below: 15pt)[
    #v(4mm)
    #text(size: 9pt, weight: "bold", fill: accent, tracking: 0.1em)[#upper(kicker)]
    #v(1mm)
    #text(size: 42pt, weight: "bold", fill: accent)[#number]
    #v(8pt)
    #heading(level: 1)[#title]
    #v(6pt)
  ]
  in-chapter-heading.update(false)
  if goal != none {
    goalbox(goal)
  }
  body
}

// Teil-Trenner: eigene Seite ohne Kopf- und Fußzeile.
#let part(kicker, title, blurb: none) = {
  page(header: none, footer: none)[
    #v(55mm)
    #text(size: 10pt, weight: "bold", fill: accent, tracking: 0.12em)[#upper(kicker)]
    #v(2mm)
    #text(size: 30pt, weight: "bold", fill: ink)[#title]
    #v(5mm)
    #line(length: 40%, stroke: 1.2pt + accent)
    #if blurb != none [
      #v(5mm)
      #block(width: 78%)[#text(size: 12pt, fill: ink)[#blurb]]
    ]
  ]
}

// ---------------------------------------------------------------------------
// Abbildungen und Tabellen
// ---------------------------------------------------------------------------

#let fig(path, caption, width: 100%, height: none) = figure(
  if height == none {
    image("/tutorial/" + path, width: width)
  } else {
    image("/tutorial/" + path, width: width, height: height)
  },
  caption: caption,
)

#let tbl(headers, rows, columns: none) = {
  let n = headers.len()
  table(
    columns: if columns == none { (1fr,) * n } else { columns },
    table.header(..headers),
    ..rows.flatten(),
  )
}

// ---------------------------------------------------------------------------
// Code-Listings: Datei lesen, Titelzeile, Zeilennummern, C-Highlighting.
// Die Sketches haben höchstens 90 Zeichen je Zeile (8 pt Mono passen in den
// Satzspiegel). Blöcke fassen bis zu 52 Zeilen; der letzte Block behält
// mindestens 8 Zeilen, damit kein Einzeiler-Rest entsteht.
// ---------------------------------------------------------------------------

#let _filename(path) = path.split("/").last()

#let _caption(filename, title, continuation: false) = block(
  width: 100%,
  fill: ink,
  inset: (x: 8pt, y: 5pt),
  radius: (top: 2pt),
)[
  #grid(
    columns: (1fr, auto),
    column-gutter: 8mm,
    text(size: 8.5pt, weight: "bold", fill: white)[#(
      if continuation { "Fortsetzung" } else if title != none { title } else { "Listing" }
    )],
    align(right)[#text(font: font-mono, size: 8pt, fill: white)[#filename]],
  )
]

#let listing(path, title: none, note: none, lang: "c") = {
  let source = read(path)
  let lines = source.split("\n")
  if lines.len() > 0 and lines.last() == "" {
    lines = lines.slice(0, lines.len() - 1)
  }
  let total = lines.len()
  let filename = _filename(path)
  let digits = str(calc.max(total, 1)).len()

  let max-lines = 58
  let first = max-lines
  if total > first and total - first < 8 and total > 8 {
    first = total - 8
  }

  let starts = {
    let out = (0,)
    if total > first {
      out.push(first)
    }
    let pos = first
    while total - pos > max-lines {
      let next = pos + max-lines
      let rest = total - next
      if rest > 0 and rest < 8 {
        next = total - 8
      }
      out.push(next)
      pos = next
    }
    out
  }

  for ci in range(starts.len()) {
    if ci == 0 and total > 34 { pagebreak(weak: true) }
    let start = starts.at(ci)
    let span = if ci == 0 { first } else { max-lines }
    let stop = calc.min(start + span, total)
    if ci > 0 { pagebreak(weak: false) }

    let chunk-lines = if total == 0 { ("",) } else { lines.slice(start, stop) }
    let code = chunk-lines.join("\n")
    let nums = if total == 0 {
      ""
    } else {
      range(start + 1, stop + 1)
        .map(n => " " * (digits - str(n).len()) + str(n))
        .join("\n")
    }

    block(
      width: 100%,
      breakable: false,
      above: if ci == 0 { 10pt } else { 0pt },
      below: if ci == starts.len() - 1 { 10pt } else { 4pt },
      stroke: 0.5pt + line-color,
      radius: 2pt,
    )[
      #_caption(filename, title, continuation: ci > 0)
      #block(width: 100%, fill: surface, inset: (x: 8pt, y: 6pt))[
        #show raw: set text(font: font-mono, size: 8pt)
        #grid(
          columns: (auto, 1fr),
          column-gutter: 10pt,
          align: (right + top, left + top),
          raw(nums, block: true),
          raw(code, lang: lang, block: true),
        )
      ]
      #if note != none and ci == starts.len() - 1 [
        #block(width: 100%, inset: (x: 8pt, y: 5pt))[
          #text(size: 8.5pt, fill: ink)[#note]
        ]
      ]
    ]
  }
}

// ---------------------------------------------------------------------------
// Nachschlage-Hilfen
// ---------------------------------------------------------------------------

#let fehler(items) = block(width: 100%, above: 10pt, below: 10pt)[
  #text(size: 9pt, weight: "bold", fill: warm)[Häufiger Fehler]
  #v(3pt)
  #table(
    columns: (1fr, 1fr),
    table.header([So sieht es aus], [Das hilft]),
    ..items.flatten(),
  )
]

#let pinref(rows) = block(width: 100%, above: 8pt, below: 8pt, breakable: false)[
  #table(
    columns: (auto, 1fr),
    align: (left, left),
    table.header([Pin], [Bedeutung]),
    ..rows.flatten(),
  )
]

#let checklist(items) = block(width: 100%, above: 6pt, below: 6pt)[
  #for item in items {
    grid(
      columns: (4.6mm, 1fr),
      column-gutter: 3pt,
      align: (center + horizon, left),
      rect(width: 3.4mm, height: 3.4mm, stroke: 0.7pt + ink),
      item,
    )
    v(2pt)
  }
]

#let notespace(lines: 6) = {
  block(width: 100%, above: 8pt, below: 8pt, breakable: false)[
    #for _ in range(lines) {
      line(length: 100%, stroke: (paint: line-color, thickness: 0.5pt, dash: "loosely-dotted"))
      v(7mm)
    }
  ]
}
