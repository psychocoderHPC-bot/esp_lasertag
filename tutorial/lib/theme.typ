// Gemeinsames Layout, Farben und Schriften für das gesamte Buch.
// Alle Kapitel importieren dieses Modul; `main.typ` aktiviert `book`.

#let palette = (
  ink: rgb("#1B1F24"),
  accent: rgb("#1F5FA8"),
  warm: rgb("#C25E00"),
  green: rgb("#2E7D32"),
  violet: rgb("#6A3FA0"),
  surface: rgb("#F5F7FA"),
  line: rgb("#D6DBE1"),
)

#let ink = palette.ink
#let accent = palette.accent
#let warm = palette.warm
#let green = palette.green
#let violet = palette.violet
#let surface = palette.surface
#let line-color = palette.line

#let font-body = "Atkinson Hyperlegible"
#let font-mono = "JetBrains Mono NL"
#let book-title = "Lasertag selber bauen"
#let book-subtitle = "dein Kurs in 16 kleinen Schritten"
#let book-version = "Version 1.0 · Stand Dezember 2026"
#let current-chapter = state("chapter", "")
// Nur während der Kapitelüberschrift wahr, damit die show-Regel die große
// Kapitelzeile von den Abschnittsüberschriften trennt.
#let in-chapter-heading = state("in-chapter-heading", false)

// Set- und Show-Regeln eines importierten Moduls greifen nicht automatisch.
// Deshalb bündelt `book` das gesamte Layout und wird per `#show: book` aktiv.
#let book(body) = {
  // A4, gespiegelte Ränder für den doppelseitigen Druck mit Bindung links.
  set page(
    paper: "a4",
    binding: left,
    margin: (top: 22mm, bottom: 20mm, inside: 26mm, outside: 14mm),
    header-ascent: 12mm,
    header: context {
      set text(size: 8pt, fill: ink)
      grid(
        columns: (1fr, auto),
        column-gutter: 8mm,
        [#book-title],
        align(right)[#current-chapter.get()],
      )
      v(2pt)
      line(length: 100%, stroke: 0.4pt + line-color)
    },
    footer: context {
      set text(size: 8pt, fill: ink)
      align(center)[Seite #counter(page).display() von #counter(page).final().first()]
    },
  )

  set text(
    font: font-body,
    size: 10.5pt,
    lang: "de",
    hyphenate: true,
    fill: ink,
  )
  set par(justify: true, leading: 0.72em, spacing: 0.85em)
  show raw.where(block: false): set text(font: font-mono, size: 9pt)

  set heading(numbering: none)
  show heading: it => context {
    set par(justify: false)
    let chapter-title = in-chapter-heading.get()
    if it.level == 1 and chapter-title {
      block(sticky: true, above: 0pt, below: 0pt)[
        #set text(size: 26pt, weight: "bold", fill: ink)
        #it
      ]
    } else if it.level <= 2 {
      v(20pt, weak: true)
      block(sticky: true, above: 0pt, below: 14pt)[
        #set text(size: 15pt, weight: "bold", fill: ink)
        #it
      ]
    } else {
      v(12pt, weak: true)
      block(sticky: true, above: 0pt, below: 12pt)[
        #set text(size: 12pt, weight: "bold", fill: accent)
        #it
      ]
    }
  }

  set footnote(numbering: "1")
  show footnote.entry: set text(size: 8.5pt)

  set table(
    stroke: 0.5pt + line-color,
    inset: (x: 6pt, y: 4pt),
    fill: (x, y) => if y == 0 { surface } else { none },
  )
  show table.cell.where(y: 0): set text(weight: "bold")

  set list(indent: 1.1em, spacing: 0.45em)
  set enum(indent: 1.4em, spacing: 0.45em)

  set outline.entry(fill: repeat[.])

  // Abbildungen werden fortlaufend nummeriert; die Bildunterschrift trägt
  // die Nummer, damit im Text eindeutig darauf verwiesen werden kann.
  set figure(supplement: [Abbildung], numbering: "1")
  show figure.caption: set text(size: 9pt)

  body
}
