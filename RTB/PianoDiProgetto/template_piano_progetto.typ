// template.typ

// Funzione di utilità per indicare i termini presenti nel Glossario
#let g(term) = [#term#sub[*G*]]

#let piano_progetto(
  titolo: "",
  data: "",
  versione: "",
  uso: "",
  redattore: "",
  verificatore: "",
  destinatari: ("Prof. Tullio Vardanega", "Prof. Riccardo Cardin"),
  riassunto: "",
  registro_modifiche: (),
  body
) = {
  set text(lang: "it", font: ("Atkinson Hyperlegible Next", "Liberation Sans"), weight: 400)
  show strong: set text(font: "Atkinson Hyperlegible Next", weight: 700)
  set page(margin: (x: 2.5cm, y: 2.5cm))
  set heading(numbering: "1.")
  set par(justify: true)
  set list(marker: [•])
  show link: it => text(fill: rgb("#c85815"), weight: "bold")[#it]

  // Copertina
  align(center)[
    #v(1cm)
    #figure(image("../../assets/logo_nobg.png", width: 35%), outlined: false, numbering: none)
    #v(0.5cm)
    #text(size: 14pt, weight: "bold")[UNIVERSITÀ DEGLI STUDI DI PADOVA] \
    #text(size: 12pt)[Corso di Laurea in Informatica] \
    #text(size: 12pt)[Ingegneria del Software -- A.A. 2026/2027]
    
    #v(1.0cm)
    #line(length: 100%, stroke: 1.5pt + rgb("#c85815"))
    #v(1.0cm)
    
    #par(justify: false, text(size: 28pt, font: "Montserrat", weight: 800, fill: rgb("#c85815"), hyphenate: false)[#titolo])
    #v(0.5cm)
    #text(size: 14pt)[Data: #data] \
    #text(size: 14pt)[Versione: #versione]
    
    #v(1.2cm)
    #grid(
      columns: (1fr, 1fr),
      align: (right, left),
      inset: (x: 10pt, y: 5pt),
      text(weight: "bold")[Uso:], uso,
      // Con più redattori (array) l'etichetta passa al plurale
      ..if type(redattore) == array {
        (text(weight: "bold")[Redattori:], redattore.join([\ ]))
      } else {
        (text(weight: "bold")[Redattore:], redattore)
      },
      // Con più verificatori (array) l'etichetta passa al plurale
      ..if type(verificatore) == array {
        (text(weight: "bold")[Verificatori:], verificatore.join([\ ]))
      } else {
        (text(weight: "bold")[Verificatore:], verificatore)
      },
      text(weight: "bold")[Destinatari:], destinatari.join([\ ]),
    )
    
    #v(0.7cm)
    #line(length: 100%, stroke: 1.5pt + rgb("#c85815"))
    #v(0.7cm)
    
    #if riassunto != "" [
      #text(size: 14pt, weight: "bold")[Riassunto del verbale] \
      #v(0.1em)
      #text(size: 12pt)[#riassunto]
    ]
  ]

  pagebreak(weak: true)

  // Header Pagine
  set page(
    numbering: "1",
    header: [
      #grid(
        columns: (1fr, auto, 1fr),
        align: horizon,
        line(length: 100%, stroke: 1.5pt + rgb("#c85815")),
        box(inset: (x: 10pt))[#image("../../assets/logo_text_nobg.png", width: 85pt)],
        line(length: 100%, stroke: 1.5pt + rgb("#c85815"))
      )
    ],
  )

  // Registro Modifiche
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

  // Indice
  show outline.entry.where(level: 1): it => {
    v(12pt, weak: true)
    strong(it)
  }
  outline(indent: auto)
  pagebreak()

  outline(
  title: [Indice delle tabelle],
  target: figure.where(kind: table),
  )
  pagebreak()

  outline(
  title: [Indice dei grafici],
  target: figure.where(kind: "grafico"),
  )
  pagebreak()
  
  body
}

// Scheda di definizione dei rischi
#let scheda-rischio(
  id: "",
  descrizione: [],
  probabilita: [],
  impatto: [],
  mitigazione: [],
) = {
  let primario = rgb("#c85815")
  let grigio-bordo = luma(220)
  let sfondo-neutro = luma(247)
  let testo-etichetta = luma(65)

  figure(
    kind: table,
    caption: [Scheda del rischio #id],
    block(
      breakable: false,
      radius: 5pt,
      clip: true,
      stroke: 0.7pt + grigio-bordo,
      fill: white,
      width: 100%,
      spacing: 1.2em,
    )[
      #table(
        columns: (28%, 72%),
        inset: (x: 12pt, y: 9pt),
        align: (left + top, left + top),
        fill: (x, y) => if x == 0 or y == 0 { sfondo-neutro } else { white },
        stroke: (x, y) => (
          bottom: if y == 0 { 1.5pt + primario } else if y < 4 { 0.5pt + grigio-bordo } else { none },
          right: if x == 0 and y > 0 { 0.5pt + grigio-bordo } else { none },
        ),
        // Intestazione
        table.cell(colspan: 2, inset: (x: 12pt, y: 10pt))[
          #text(size: 0.8em, fill: testo-etichetta, weight: "semibold")[ID RISCHIO]
          #h(8pt)
          #text(size: 1.45em, fill: primario, weight: "bold")[#raw(id)]
        ],
        // Contenuto
        [#text(fill: testo-etichetta, weight: "semibold")[Descrizione]],
        [#descrizione],
  
        [#text(fill: testo-etichetta, weight: "semibold")[Probabilità]],
        [#probabilita],
  
        [#text(fill: testo-etichetta, weight: "semibold")[Impatto negativo]],
        [#impatto],
  
        [#text(fill: testo-etichetta, weight: "semibold")[Piano di mitigazione]],
        [#mitigazione],
      )
    ]
  )
}

// Badge-pillola per riferimento ai rischi
#let badge-rischio(id) = {
  let primario = rgb("#c85815")
  let grigio-bordo = luma(220)
  let sfondo-neutro = luma(247)

  link(label(id), box(
    fill: sfondo-neutro,
    stroke: (
      left: 2.5pt + primario,
      rest: 0.7pt + grigio-bordo,
    ),
    radius: 4pt,
    inset: (x: 8pt, y: 4pt),
    baseline: 20%,
  )[
    #text(size: 0.95em, fill: primario, weight: "bold")[#raw(id)]
  ])
}

// Contenitore badge-pillola rischi
#let lista-rischi(..rischi) = {
  block(spacing: 0.8em)[
    #rischi.pos().join(h(6pt))
  ]
}

// Linea del tempo per la visualizzazione delle milestone del gruppo
#let timeline(eventi) = {
  let primario = rgb("#c85815")
  let grigio-linea = luma(215)
  let grigio-testo = luma(90)

  grid(
    columns: (22%, 1fr),
    row-gutter: 0pt,
    ..eventi.enumerate().map(((i, e)) => {
      let ultimo = (i == eventi.len() - 1)
      let principale = e.at("principale", default: false)

      (
        // Colonna sinistra: Data
        grid.cell(
          inset: (right: 14pt, top: 1pt, bottom: if ultimo { 4pt } else { 18pt }),
          align: right + top,
        )[
          #text(
            size: 0.9em,
            weight: if principale { "bold" } else { "semibold" },
            fill: if principale { primario } else { grigio-testo },
          )[#e.data]
        ],
        // Colonna destra: Linea, pallino e contenuto
        grid.cell(
          inset: (left: 16pt, top: 0pt, bottom: if ultimo { 4pt } else { 18pt }),
          stroke: (left: if ultimo { none } else { 1.5pt + grigio-linea }),
        )[
          // Pallino centrato sulla linea verticale
          #place(
            top + left,
            dx: -16pt - 4.5pt,
            dy: 2pt,
            circle(
              radius: 4.5pt,
              fill: if principale { primario } else { white },
              stroke: 1.5pt + primario,
            ),
          )
          // Titolo e descrizione
          #text(
            weight: "bold",
            size: if principale { 1.05em } else { 1em },
            fill: if principale { primario } else { black },
          )[#e.titolo]
          #if "descrizione" in e and e.descrizione != none [
            \ #text(size: 0.92em, fill: luma(60))[#e.descrizione]
          ]
        ],
      )
    }).flatten()
  )
}

#let grafico-torta(dati, raggio: 60pt, ciambella: false, id_sprint: 0) = {
  let totale = dati.map(d => d.ore).sum()
  let cx = raggio
  let cy = raggio

  // Costruzione degli spicchi
  let spicchi = ()
  let angolo = -90deg // Parte da ore 12

  for d in dati {
    if d.ore > 0 {
      let frazione = d.ore / totale
      let ampiezza = frazione * 360deg
      let passi = calc.max(2, int(calc.ceil(frazione * 120)))

      let punti = ((cx, cy),)
      for i in range(passi + 1) {
        let a = angolo + ampiezza * (i / passi)
        punti.push((cx + raggio * calc.cos(a), cy + raggio * calc.sin(a)))
      }

      spicchi.push(
        place(top + left, polygon(fill: d.colore, stroke: 1.2pt + white, ..punti))
      )
      angolo += ampiezza
    }
  }
  figure(
    kind: "grafico",
    supplement: [Grafico],
    caption: [Ripartizione delle ore svolte per ruolo nello #g[Sprint] #id_sprint],
    // Grafico + Legenda affiancati
    grid(
      columns: (auto, auto),
      column-gutter: 24pt,
      align: horizon,
      box(width: raggio * 2, height: raggio * 2)[
        #for s in spicchi { s }
        #if ciambella [
          #place(center + horizon, circle(radius: raggio * 0.58, fill: white))
          #place(center + horizon)[
            #align(center)[
              #text(size: 1.3em, weight: "bold")[#totale h] \
              #text(size: 0.75em, fill: luma(100))[ore totali]
            ]
          ]
        ]
      ],
      table(
        columns: (auto, auto, auto, auto),
        stroke: none,
        inset: (x: 5pt, y: 4pt),
        align: (center + horizon, left + horizon, right + horizon, right + horizon),
        ..dati.map(d => {
          let perc = if totale > 0 { calc.round(d.ore / totale * 100, digits: 1) } else { 0 }
          (
            box(width: 9pt, height: 9pt, radius: 2pt, fill: d.colore),
            text(weight: "semibold")[#d.ruolo],
            text(fill: luma(80))[#d.ore h],
            text(fill: luma(110), size: 0.9em)[(#perc%)],
          )
        }).flatten()
      )
    )
  )
}

// Formattazione per il focus delle ore nelle tabelle
#let focus_ore(n) = {
  table.cell(fill: rgb("#c85815").lighten(88%))[
    #text(fill: rgb("#c85815"), weight: "bold")[#n]
  ]
}

// Formattazione per il focus delle ore TOTALI nelle tabelle
#let focus_ore_totali(n) = {
  table.cell(fill: rgb("#858181").lighten(88%))[
    #text(fill: rgb("#858181"), weight: "bold")[#n]
  ]
}