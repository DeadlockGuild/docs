// Glossario
#let g(term) = [#term#sub[*G*]]

#let col_brand = rgb("#c85815")
#let col_brand_soft = rgb("#f8e6d9")
#let col_blu = rgb("#1f5a8a")
#let col_blu_soft = rgb("#eef4fa")
#let col_verde = rgb("#2e7d32")
#let col_verde_soft = rgb("#edf7ee")
#let col_ambra = rgb("#b26a00")
#let col_rosso = rgb("#b71c1c")
#let col_grigio = rgb("#6b7280")

// Struttura documento
#let piano_qualifica(
  titolo: "Piano di Qualifica",
  data: "",
  versione: "",
  uso: "Esterno",
  redattore: "",
  verificatore: "",
  destinatari: (),
  registro_modifiche: (),
  body,
) = {
  set text(lang: "it", font: ("Atkinson Hyperlegible Next", "Liberation Sans"), weight: 400)
  show strong: set text(font: "Atkinson Hyperlegible Next", weight: 700)
  set page(margin: (x: 2.5cm, y: 2.5cm))
  set heading(numbering: "1.")
  set par(justify: true)
  set list(marker: [•])
  show link: it => text(fill: col_brand, weight: "bold")[#it]
  show ref: it => text(fill: col_brand, weight: "bold")[#it]
  show figure.where(kind: table): set block(breakable: true)

  align(center)[
    #v(1cm)
    #figure(image("../../assets/logo_nobg.png", width: 35%), outlined: false, numbering: none)
    #v(0.5cm)
    #text(size: 14pt, weight: "bold")[UNIVERSITÀ DEGLI STUDI DI PADOVA] \
    #text(size: 12pt)[Corso di Laurea in Informatica] \
    #text(size: 12pt)[Ingegneria del Software -- A.A. 2026/2027]

    #v(1.0cm)
    #line(length: 100%, stroke: 1.5pt + col_brand)
    #v(1.0cm)

    #par(justify: false, text(size: 28pt, font: "Montserrat", weight: 800, fill: col_brand, hyphenate: false)[#titolo])
    #v(0.5cm)
    #text(size: 14pt)[Data: #data] \
    #text(size: 14pt)[Versione: #versione]

    #v(1.2cm)
    #grid(
      columns: (1fr, 1fr),
      align: (right, left),
      inset: (x: 10pt, y: 5pt),
      text(weight: "bold")[Uso:], uso,
      ..if type(redattore) == array {
        (text(weight: "bold")[Redattori:], redattore.join([\ ]))
      } else {
        (text(weight: "bold")[Redattore:], redattore)
      },
      ..if type(verificatore) == array {
        (text(weight: "bold")[Verificatori:], verificatore.join([\ ]))
      } else {
        (text(weight: "bold")[Verificatore:], verificatore)
      },
      text(weight: "bold")[Destinatari:], destinatari.join([\ ]),
    )

    #v(0.7cm)
    #line(length: 100%, stroke: 1.5pt + col_brand)
    #v(0.7cm)
  ]

  pagebreak(weak: true)

  set page(
    numbering: "1",
    header: [
      #grid(
        columns: (1fr, auto, 1fr),
        align: horizon,
        line(length: 100%, stroke: 1.5pt + col_brand),
        box(inset: (x: 10pt))[#image("../../assets/logo_text_nobg.png", width: 85pt)],
        line(length: 100%, stroke: 1.5pt + col_brand),
      )
    ],
  )

  if registro_modifiche.len() > 0 {
    heading([Registro delle modifiche], numbering: none, outlined: false)
    text(
      size: 10pt,
      table(
        columns: (0.7fr, 1.5fr, 2fr, 2fr, 4fr),
        align: horizon + left,
        table.header([*Ver.*], [*Data*], [*Redattore*], [*Verificatore*], [*Descrizione*]),
        ..registro_modifiche.flatten()
      )
    )
    pagebreak(weak: true)
  }

  show outline.entry.where(level: 1): it => {
    v(12pt, weak: true)
    strong(it)
  }
  outline(title: [Indice], indent: auto)
  pagebreak()

  outline(title: [Elenco delle tabelle], target: figure.where(kind: table))
  v(1.2cm)
  outline(title: [Elenco delle immagini], target: figure.where(kind: image))
  pagebreak()

  body
}

// Tabelle del PdQ
#let tabella_pdq(colonne, allineamenti, intestazioni, ..celle) = text(
  size: 9.3pt,
  table(
    columns: colonne,
    align: allineamenti,
    inset: (x: 7pt, y: 6pt),
    stroke: 0.5pt + luma(210),
    fill: (col, row) => if row == 0 { col_brand } else if calc.rem(row, 2) == 0 { luma(248) } else { white },
    table.header(..intestazioni.map(h => text(fill: white, weight: "bold")[#h])),
    ..celle.pos()
  )
)

// Grafici per Cruscotto
#let grafico_linee(
  etichette_x: (),
  min_y: 0.0,
  max_y: 100.0,
  tacche_y: (),
  suffisso_y: "",
  serie: (),
  soglie: (),
) = block(
  width: 100%,
  breakable: false,
  stroke: 0.6pt + luma(215),
  radius: 4pt,
  inset: (x: 12pt, y: 10pt),
  fill: white,
)[
  #set text(size: 8.5pt)
  #align(center)[
    #box[
      #grid(
        columns: serie.len() + soglie.len(),
        column-gutter: 14pt,
        align: horizon,
        ..serie.map(s => box[
          #box(width: 14pt, height: 6pt, baseline: -1pt)[
            #place(horizon + left, line(length: 14pt, stroke: 1.8pt + s.colore))
            #place(horizon + center, circle(radius: 2.2pt, fill: s.colore, stroke: none))
          ]
          #h(4pt)
          #text(weight: "bold")[#s.nome]
        ]),
        ..soglie.map(sg => box[
          #box(width: 14pt, height: 6pt, baseline: -1pt)[
            #place(horizon + left, line(length: 14pt, stroke: (paint: sg.colore, thickness: 1.3pt, dash: "dashed")))
          ]
          #h(4pt)
          #text(fill: luma(60))[#sg.nome]
        ]),
      )
    ]
  ]
  #v(6pt)
  #let w_tot = 410pt
  #let h_tot = 148pt
  #let x0 = 52pt
  #let y0 = 10pt
  #let pw = 338pt
  #let ph = 112pt
  #let pad_x = 26pt
  #let n_x = etichette_x.len()
  #let map_x(idx) = if n_x <= 1 { x0 + pw / 2 } else { x0 + pad_x + ((pw - 2 * pad_x) * idx) / (n_x - 1) }
  #let map_y(val) = y0 + ph - (ph * (val - min_y)) / (max_y - min_y)
  #align(center)[
    #box(width: w_tot, height: h_tot)[
      #for t in tacche_y {
        let py = map_y(t)
        place(top + left, dx: x0, dy: py, line(length: pw, stroke: 0.45pt + luma(228)))
        place(top + left, dx: 0pt, dy: py - 6pt, box(width: x0 - 6pt, height: 12pt)[
          #align(right + horizon)[#text(fill: luma(85))[#str(t)#suffisso_y]]
        ])
      }
      #place(top + left, dx: x0, dy: y0, line(start: (0pt, 0pt), end: (0pt, ph), stroke: 0.8pt + luma(150)))
      #place(top + left, dx: x0, dy: y0 + ph, line(length: pw, stroke: 0.8pt + luma(150)))
      #for (idx, et) in etichette_x.enumerate() {
        let px = map_x(idx)
        place(top + left, dx: px, dy: y0 + ph, line(start: (0pt, 0pt), end: (0pt, 4pt), stroke: 0.8pt + luma(150)))
        place(top + left, dx: px - 36pt, dy: y0 + ph + 6pt, box(width: 72pt)[
          #align(center)[#text(weight: "bold", fill: luma(50))[#et]]
        ])
      }
      #for sg in soglie {
        let sy = map_y(sg.valore)
        place(top + left, dx: x0, dy: sy, line(length: pw, stroke: (paint: sg.colore, thickness: 1.2pt, dash: "dashed")))
      }
      #for s in serie {
        let vals = s.valori
        let dy_lbl = s.at("offset_y", default: -13pt)
        if vals.len() > 1 {
          for i in range(vals.len() - 1) {
            let p1 = (map_x(i), map_y(vals.at(i)))
            let p2 = (map_x(i + 1), map_y(vals.at(i + 1)))
            place(top + left, line(start: p1, end: p2, stroke: 1.8pt + s.colore))
          }
        }
        for (i, v) in vals.enumerate() {
          let px = map_x(i)
          let py = map_y(v)
          place(top + left, dx: px - 2.8pt, dy: py - 2.8pt, circle(radius: 2.8pt, fill: s.colore, stroke: 0.8pt + white))
          if s.at("mostra_valori", default: true) {
            let et_v = s.at("testi", default: ()).at(i, default: str(v) + suffisso_y)
            let cur_dy = s.at("offsets_y", default: ()).at(i, default: dy_lbl)
            let cur_dx = s.at("offsets_x", default: ()).at(i, default: 0pt)
            place(top + left, dx: px - 30pt + cur_dx, dy: py + cur_dy, box(width: 60pt)[
              #align(center)[#text(size: 7.8pt, weight: "bold", fill: s.colore)[#et_v]]
            ])
          }
        }
      }
    ]
  ]
]

#let grafico_barre(
  categorie: (),
  valori: (),
  testi_valori: (),
  min_y: 0.0,
  max_y: 100.0,
  tacche_y: (),
  colore_barre: col_brand,
  soglie: (),
) = block(
  width: 100%,
  breakable: false,
  stroke: 0.6pt + luma(215),
  radius: 4pt,
  inset: (x: 12pt, y: 10pt),
  fill: white,
)[
  #set text(size: 8.5pt)
  #align(center)[
    #box[
      #grid(
        columns: 1 + soglie.len(),
        column-gutter: 16pt,
        align: horizon,
        box[
          #box(width: 10pt, height: 8pt, baseline: -1pt, fill: colore_barre, radius: 1.5pt)
          #h(4pt)
          #text(weight: "bold")[Valore rilevato]
        ],
        ..soglie.map(sg => box[
          #box(width: 14pt, height: 6pt, baseline: -1pt)[
            #place(horizon + left, line(length: 14pt, stroke: (paint: sg.colore, thickness: 1.3pt, dash: "dashed")))
          ]
          #h(4pt)
          #text(fill: luma(60))[#sg.nome]
        ]),
      )
    ]
  ]
  #v(6pt)
  #let w_tot = 410pt
  #let h_tot = 152pt
  #let x0 = 40pt
  #let y0 = 10pt
  #let pw = 354pt
  #let ph = 116pt
  #let n_c = categorie.len()
  #let step_w = pw / n_c
  #let bar_w = 28pt
  #let map_y(val) = y0 + ph - (ph * (val - min_y)) / (max_y - min_y)
  #align(center)[
    #box(width: w_tot, height: h_tot)[
      #for t in tacche_y {
        let py = map_y(t)
        place(top + left, dx: x0, dy: py, line(length: pw, stroke: 0.45pt + luma(228)))
        place(top + left, dx: 0pt, dy: py - 6pt, box(width: x0 - 6pt, height: 12pt)[
          #align(right + horizon)[#text(fill: luma(85))[#str(t)]]
        ])
      }
      #for (i, v) in valori.enumerate() {
        let cx = x0 + step_w * i + step_w / 2
        let py = map_y(v)
        let bh = (y0 + ph) - py
        place(top + left, dx: cx - bar_w / 2, dy: py, rect(width: bar_w, height: bh, fill: colore_barre, radius: (top: 2pt)))
        let lbl = testi_valori.at(i, default: str(v))
        place(top + left, dx: cx - 24pt, dy: py - 12pt, box(width: 48pt)[
          #align(center)[#text(size: 8pt, weight: "bold", fill: colore_barre)[#lbl]]
        ])
        place(top + left, dx: cx - step_w / 2, dy: y0 + ph + 5pt, box(width: step_w)[
          #align(center)[#text(size: 8pt, weight: "bold", fill: luma(50))[#categorie.at(i)]]
        ])
      }
      #for sg in soglie {
        let sy = map_y(sg.valore)
        place(top + left, dx: x0, dy: sy, line(length: pw, stroke: (paint: sg.colore, thickness: 1.2pt, dash: "dashed")))
      }
      #place(top + left, dx: x0, dy: y0, line(start: (0pt, 0pt), end: (0pt, ph), stroke: 0.8pt + luma(150)))
      #place(top + left, dx: x0, dy: y0 + ph, line(length: pw, stroke: 0.8pt + luma(150)))
    ]
  ]
]
