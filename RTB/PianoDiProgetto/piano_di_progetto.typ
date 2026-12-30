#import "template_piano_progetto.typ": *

#show: piano_progetto.with(
  titolo: "Piano di Progetto",
  data: "2026-12-28",
  versione: "0.4.2",
  uso: "Esterno",
  redattore: ("Godwin Agbleze", "Giacomo Ravazzolo", "Nikola Miljanovic", "Mattia Pasquato", "Mattia Scomparin"),
  verificatore: ("Nikola Miljanovic", "Mattia Pasquato", "Carlo Nardin"),
  destinatari: ("Gruppo DeadlockGuild", "Prof. Tullio Vardanega", "Prof. Riccardo Cardin", "Miriade Srl"),
  registro_modifiche: (
    ([0.4.2], [2026-12-30], [Mattia Scomparin], [Carlo Nardin], [- Corretto nome del progetto]),
    ([0.4.1], [2026-12-28], [Mattia Pasquato], [Carlo Nardin], [
      - Integrate le attività e corretti rischi attesi e Preventivo Sprint 4
      - Corretti rischi riscontrati e retrospettiva Sprint 3
      - Chiarita la mitigazione del rischio "RO-6"
      - Ripristinate le voci 0.2.0 e 0.2.1 del registro delle modifiche
      - Correzioni di forma e della marcatura dei termini del glossario
    ]),
    ([0.4.0], [2026-12-27], [Mattia Pasquato], [Carlo Nardin], [
      - Consuntivo, costi sostenuti, rischi riscontrati e retrospettiva Sprint 3
      - Rischi attesi, attività e Preventivo Sprint 4
      - Aggiornate le date delle milestone
      - Inserita scheda rischio "RO-6"
    ]),
    ([0.3.1], [2026-12-19], [Nikola Miljanovic], [Mattia Pasquato], [
      - Modifiche minori di forma e struttura
      - Integrazioni Sprint 3
    ]),
    ([0.3.0], [2026-12-18], [Nikola Miljanovic], [Mattia Pasquato], [
      - Modifiche alla struttura e allo stile
      - Inserite schede rischi "RO-1", "RO-2", "RO-3", "RO-4", "RO-5", "RT-1", "RT-2", "RT-3", "RT-4", "RT-5", "RE-1"
      - Preventivo e Consuntivo Sprint 2
      - Preventivo Sprint 3
    ]),
    ([0.2.1], [2026-12-14], [Giacomo Ravazzolo], [Mattia Pasquato], [- Correzioni minori]),
    ([0.2.0], [2026-12-12], [Giacomo Ravazzolo], [Mattia Pasquato], [
      - Aggiunta sezione del glossario
      - Correzioni occorrenze dei termini presenti nel glossario
    ]),
    ([0.1.1], [2026-12-03], [Godwin Agbleze], [Nikola Miljanovic], [- Correzioni minori]),
    ([0.1.0], [2026-11-21], [Godwin Agbleze], [Nikola Miljanovic], [
      - Prima stesura
      - Preventivo e Consuntivo Sprint 1
    ]),
  ),
)

= Introduzione

== Scopo del documento

Il presente documento ha lo scopo di definire, pianificare e monitorare le attività necessarie allo svolgimento del progetto e l'allocazione delle relative risorse, quali monte ore e ruoli per ciascun componente del gruppo.

Nel documento vengono approfonditi aspetti quali:
- l'analisi dei rischi e le relative strategie di loro mitigazione;
- i modelli di sviluppo adottati;
- la pianificazione dettagliata delle attività.

== Scopo del prodotto

*RareCare* è una soluzione software multipiattaforma dotata di un assistente virtuale basato su #g[Intelligenza Artificiale], progettata per supportare la gestione quotidiana delle malattie rare ad alta complessità assistenziale. Nella sua fase iniziale, il prodotto si focalizzerà sulla #g[*Sindrome di Sanfilippo*] (Mucopolisaccaridosi di tipo III), una patologia neurodegenerativa progressiva caratterizzata dalla perdita graduale delle capacità cognitive, motorie e relazionali.

Nello scenario attuale (_AS-IS_), le famiglie dei pazienti operano in una condizione di isolamento e marcata frammentazione dei servizi, dovendo coordinare autonomamente i flussi informativi e la documentazione tra centri clinici specialistici, pediatri, terapisti, istituti scolastici, servizi sociali ed enti amministrativi. Tale gestione determina un elevato carico organizzativo ed emotivo sui #g[Caregiver].

Il prodotto mira a facilitare la transizione verso uno scenario _TO-BE_ basato su un percorso assistenziale integrato e accessibile, affiancando e potenziando l'operato del #g[*Care Navigator*] (con funzioni di #g[_case manager_]). La piattaforma funge quindi da connettore tecnologico e punto di riferimento unico, garantendo la gestione centralizzata e sicura di documenti, scadenze, checklist operative e comunicazioni tra tutti gli #g[attori] della rete di cura.

== Glossario

Al fine di evitare ambiguità terminologiche e incomprensioni relative a vocaboli tecnici, acronimi e concetti di dominio derivanti dall'uso del linguaggio naturale, il gruppo redige e mantiene un _Glossario_ esterno. I termini in esso definiti sono contrassegnati nel corpo del testo, a ogni loro occorrenza, con la lettera *G* posta a pedice (ad esempio: #g[Branch]), escludendo i titoli di sezione, i riferimenti bibliografici, i frammenti di codice e i verbali interni ed esterni.

== Riferimenti

=== Riferimenti normativi

- *Norme di Progetto* \
  #link("https://deadlockguild.github.io/docs/pdf/RTB/NormeDiProgetto/norme_di_progetto.pdf")

- *Regolamento del progetto didattico* (ultimo accesso: 2026-11-30) \
  #link("https://www.math.unipd.it/~tullio/IS-1/2026/Dispense/PD1.pdf")

=== Riferimenti informativi

- *Glossario* \
  #link("https://deadlockguild.github.io/docs/pdf/RTB/Glossario/glossario.pdf")

- *Preventivo Costi e Dichiarazione Impegni* \
  #link("https://deadlockguild.github.io/docs/pdf/Candidatura/ValutazioneCostiOre/preventivo_costi_dichiarazione_impegni.pdf")
  
- *T02 -- Processi di ciclo di vita* (ultimo accesso: 2026-12-01) \
  #link("https://www.math.unipd.it/~tullio/IS-1/2026/Dispense/T02.pdf")

- *T04 -- Gestione di progetto* (ultimo accesso: 2026-12-01) \
  #link("https://www.math.unipd.it/~tullio/IS-1/2026/Dispense/T04.pdf")

= Analisi dei rischi

Lo scopo dell'analisi dei rischi è individuare, valutare e assegnare una priorità alle potenziali incertezze o minacce che il gruppo può incontrare durante lo svolgimento del progetto, riducendone la probabilità di occorrenza e l'impatto negativo.

Ogni rischio riportato successivamente è caratterizzato da:

- *ID rischio*: identificativo univoco del rischio;
- *Descrizione*: breve descrizione delle cause e degli effetti del rischio;
- *Probabilità*: stima della probabilità che il rischio si verifichi;
- *Impatto negativo*: quantifica l'intensità del danno che il rischio può arrecare allo sviluppo del prodotto;
- *Piano di mitigazione*: descrive le azioni che il gruppo intende adottare per prevenire il rischio o contenerne gli effetti dannosi.

Ogni ID rischio adotta la seguente convenzione strutturale:

#align(center)[
  #block(
    fill: luma(240),
    inset: (x: 14pt, y: 8pt),
    radius: 4pt,
    stroke: 0.5pt + luma(200),
  )[
    #text(size: 1.2em, weight: "bold")[`R[X]-[Y]`]
  ]
]

dove *[X]* indica la tipologia di rischio
e *[Y]* indica un numero progressivo distinto per tipologia di rischio.

Per facilitare la classificazione e il monitoraggio, i rischi sono suddivisi in tre categorie principali, ciascuna identificata dalla propria iniziale (*X*) nel codice `R[X]-[Y]`:

- *Organizzativo (`O`)*: riguarda le difficoltà legate al coordinamento del team, al rispetto delle scadenze e alla stima dei tempi, includendo eventuali sovrapposizioni con esami o altri impegni universitari;
- *Tecnologico (`T`)*: comprende gli imprevisti legati alla curva di apprendimento di nuovi linguaggi o framework, alla configurazione degli ambienti di sviluppo, all'integrazione dei componenti e a possibili bug in librerie esterne;
- *Economico (`E`)*: concerne lo sforamento del monte ore o del budget preventivato.

#pagebreak()

== Gestione dei rischi

L'approccio adottato dal gruppo per la gestione dei rischi è articolato in 4 fasi applicate in modo continuo durante tutto il ciclo di vita del progetto:

- *Identificazione*: vengono identificati i rischi analizzando gli strumenti, le tecnologie adottate, il dominio del progetto e le dinamiche interne del gruppo. Lo scopo di questa fase è generare una lista di potenziali rischi;
- *Analisi*: ogni rischio viene valutato in modo approfondito per determinarne la probabilità di occorrenza e l'impatto negativo sul progetto;
- *Trattamento dei rischi*: in questa fase vengono messe in atto misure preventive e correttive rispetto ai rischi individuati per limitarne i danni;
- *Monitoraggio e controllo*: vengono eseguite verifiche periodiche sull'#g[efficacia] delle soluzioni adottate e sulla possibile insorgenza di nuovi rischi. Questa fase garantisce che la gestione si adatti all'evoluzione del progetto.

== Rischi organizzativi

=== Riunioni interne

#scheda-rischio(
  id: "RO-1",
  descrizione: [
    L'indisponibilità temporanea di uno o più membri del gruppo dovuta a impegni personali, lavorativi o accademici concomitanti può causare assenze alle riunioni interne, la necessità di riprogrammare i meeting o l'impossibilità di fissare la riunione di chiusura dello #g[_sprint_] nei tempi previsti.
  ],
  probabilita: [
    Bassa
  ],
  impatto: [
    Medio - Alto
  ],
  mitigazione: [
    Ciascun membro è tenuto a comunicare con adeguato anticipo eventuali indisponibilità sui canali ufficiali, così da consentire una rapida riorganizzazione del lavoro. Le riunioni interne si tengono inoltre con cadenza settimanale per garantire finestre temporali ricorrenti e facilmente pianificabili.
  ]
)<RO-1>

=== Riunioni esterne

#scheda-rischio(
  id: "RO-2",
  descrizione: [
    Impegni lavorativi comunicati da parte dell'azienda proponente possono causare l'annullamento o il rinvio delle riunioni esterne, pregiudicando gli incontri formativi e le riunioni di confronto sull'avanzamento del progetto.
  ],
  probabilita: [
    Bassa
  ],
  impatto: [
    Medio
  ],
  mitigazione: [
    Il gruppo concorda le date degli incontri con l'azienda proponente con adeguato anticipo. Qualora una riunione venga comunque annullata, viene riprogrammata in modo tempestivo, evitando di pregiudicare le riunioni interne o altri impegni urgenti del team.
  ]
)<RO-2>

=== Studenti lavoratori

#scheda-rischio(
  id: "RO-3",
  descrizione: [
    La presenza nel gruppo di studenti lavoratori può causare temporanei rallentamenti nel momento in cui sia necessaria una loro azione per avanzare nelle attività durante il rispettivo orario lavorativo, quando potrebbero essere impossibilitati a intervenire in modo tempestivo.
  ],
  probabilita: [
    Media
  ],
  impatto: [
    Medio
  ],
  mitigazione: [
    Il gruppo evita di assegnare contemporaneamente il medesimo ruolo di progetto agli studenti lavoratori, garantendo costantemente l'operatività e impedendo che un ruolo risulti interamente bloccato.
  ]
)<RO-3>

=== Sovrastima della durata e della difficoltà di un'attività

#scheda-rischio(
  id: "RO-4",
  descrizione: [
    Una stima eccessiva del tempo necessario allo svolgimento delle singole attività può portare al completamento anticipato delle _task_ rispetto a quanto pianificato, lasciando temporaneamente risorse inutilizzate all'interno dello #g[_sprint_].
  ],
  probabilita: [
    Bassa
  ],
  impatto: [
    Basso
  ],
  mitigazione: [
    I membri che completano le proprie attività in anticipo rispetto alla scadenza pianificata prendono in carico nuove _task_ dal #g[backlog], ottimizzando l'impiego del tempo residuo nello #g[_sprint_].
  ],
)<RO-4>

=== Sottostima della durata e della difficoltà di un'attività

#scheda-rischio(
  id: "RO-5",
  descrizione: [
    La sottostima del tempo necessario allo svolgimento di un'attività può causare ritardi nel completamento della _task_ e compromettere il rispetto delle scadenze dello #g[_sprint_].
  ],
  probabilita: [
    Media
  ],
  impatto: [
    Medio
  ],
  mitigazione: [
    Il gruppo cerca di migliorare progressivamente le stime temporali basandosi sull'esperienza delle attività precedenti. Qualora un'attività risulti comunque sottostimata, possono essere allocate ulteriori risorse se il completamento entro lo #g[_sprint_] corrente è vincolante; in caso contrario, l'attività viene presa in carico dal membro con il medesimo ruolo nello #g[_sprint_] successivo.
  ]
)<RO-5>

=== Concentrazione delle verifiche a fine sprint

#scheda-rischio(
  id: "RO-6",
  descrizione: [
    Una distribuzione poco efficace delle attività nel corso dello #g[_sprint_] può portare al completamento di gran parte delle _task_ solo a ridosso della scadenza. In questo caso il Verificatore non può diluire il proprio lavoro nel tempo, ma è costretto a concentrarlo negli ultimi giorni, con il rischio di #g[verifiche] meno accurate e di ritardi nella chiusura delle attività.
  ],
  probabilita: [
    Media
  ],
  impatto: [
    Medio
  ],
  mitigazione: [
    Il gruppo assegna alle singole _task_ scadenze distribuite lungo l'intero #g[_sprint_], evitando di farle coincidere con la sua chiusura, e suddivide le _issue_ più corpose in attività più contenute, così da rilasciare sezioni più piccole. Appena completata una _task_, il membro incaricato richiede subito la #g[verifica] al Verificatore, senza attendere la fine dello #g[_sprint_]. L'incontro interno di metà #g[_sprint_] consente di controllare l'avanzamento e di riorganizzare le priorità qualora le #g[verifiche] si stiano accumulando.
  ]
)<RO-6>

== Rischi tecnologici

=== Apprendimento dei linguaggi e delle tecnologie

#scheda-rischio(
  id: "RT-1",
  descrizione: [
    La scarsa familiarità di uno o più membri con i linguaggi, i framework o gli strumenti adottati per il progetto può causare rallentamenti nelle fasi di sviluppo e un incremento degli errori.
  ],
  probabilita: [
    Alta
  ],
  impatto: [
    Medio
  ],
  mitigazione: [
    Il gruppo dedica una fase iniziale allo studio della documentazione ufficiale e alla realizzazione di un prototipo esplorativo (#g[PoC]). Le conoscenze acquisite vengono condivise tramite la produzione di apposita documentazione informativa pubblicata internamente.
  ],
)<RT-1>

=== Differenze negli ambienti di sviluppo

#scheda-rischio(
  id: "RT-2",
  descrizione: [
    Differenze tra i sistemi operativi, le architetture hardware o le versioni locali degli strumenti di sviluppo utilizzati dai membri possono causare errori di compilazione o comportamenti anomali.
  ],
  probabilita: [
    Bassa
  ],
  impatto: [
    Basso - Medio
  ],
  mitigazione: [
    Il gruppo concorda sulla necessità di standardizzare l'ambiente di esecuzione attraverso apposite tecnologie, eliminando le discrepanze legate alle singole macchine.
  ],
)<RT-2>

=== Integrazione di moduli sviluppati in parallelo

#scheda-rischio(
  id: "RT-3",
  descrizione: [
    L'integrazione tra componenti sviluppati in parallelo da membri diversi può generare incompatibilità, errori di comunicazione o malfunzionamenti non rilevati durante lo sviluppo isolato dei singoli moduli.
  ],
  probabilita: [
    Media
  ],
  impatto: [
    Alto
  ],
  mitigazione: [
    Il gruppo definisce le modalità di comunicazione tra i moduli prima di avviare l'implementazione. L'unione avviene in modo graduale tramite test di integrazione eseguiti con regolarità.
  ],
)<RT-3>

=== Gestione del versionamento e CI/CD

#scheda-rischio(
  id: "RT-4",
  descrizione: [
    Una gestione errata dei #g[branch] su #g[Git], conflitti di merge complessi o malfunzionamenti delle #g[pipeline] di CI/CD possono ostacolare l'integrazione del codice e bloccare i processi automatici di build, test e compilazione dei documenti.
  ],
  probabilita: [
    Media
  ],
  impatto: [
    Medio
  ],
  mitigazione: [
    Il gruppo adotta una strategia di branching definita e documentata nelle _Norme di Progetto_, imponendo l'uso di Pull Request con revisione obbligatoria prima del merge sul ramo `main`.
  ],
)<RT-4>

=== Guasti hardware e perdita dei dati

#scheda-rischio(
  id: "RT-5",
  descrizione: [
    Guasti improvvisi ai dispositivi personali dei membri ed errori locali di gestione dei file possono causare la perdita temporanea o permanente di codice o documentazione non ancora salvati.
  ],
  probabilita: [
    Bassa
  ],
  impatto: [
    Alto
  ],
  mitigazione: [
    Ogni membro effettua commit e push frequenti sulla #g[repository] remota, evitando di mantenere modifiche rilevanti solo in locale.
  ],
)<RT-5>

== Rischi economici

=== Superamento del budget preventivato

#scheda-rischio(
  id: "RE-1",
  descrizione: [
    Il superamento del monte ore complessivo preventivato per la realizzazione del progetto, dovuto a imprevisti tecnici o a stime errate delle attività, può causare un incremento del costo totale oltre il budget stabilito.
  ],
  probabilita: [
    Bassa
  ],
  impatto: [
    Alto
  ],
  mitigazione: [
    Il gruppo monitora regolarmente il #g[consuntivo] orario al termine di ogni #g[_sprint_], confrontandolo con il #g[preventivo] iniziale. In caso di scostamenti significativi, le attività vengono ripianificate dando priorità ai #g[requisiti] obbligatori e ottimizzando il carico di lavoro residuo.
  ],
)<RE-1>

#pagebreak()

= Stima dei costi

Per la realizzazione del progetto, ciascuno dei membri del gruppo si impegna a dedicare *91 ore* produttive, per un monte ore complessivo di *546 ore*.

Il #g[preventivo] economico ammonta a *11.220,00 €* ed è stato calcolato distribuendo le ore in modo equo tra i componenti, tenendo conto del costo orario associato a ciascun ruolo. La quota maggiore di lavoro è concentrata sulle attività tecniche di programmazione (24,2%), #g[verifica] (20,9%) e progettazione (19,8%), seguite dall'analisi (16,5%) e dai ruoli gestionali di responsabile (9,9%) e amministratore (8,8%).

Per una visione più dettagliata si fornisce di seguito un estratto in forma tabellare dei contenuti del documento _Preventivo Costi e Dichiarazione Impegni_.

#figure(
  kind: table,
  caption: [Ripartizione preventiva di ore e costi per ruolo e per membro],
  block(
    breakable: false,
    radius: 5pt,
    clip: true,
    stroke: 0.7pt + luma(220),
    width: 100%,
  )[
    #table(
      columns: (28%, 16%, 17%, 19%, 20%),
      inset: (x: 10pt, y: 8pt),
      align: (left, right, right, right, right),
      fill: (x, y) => if y == 0 { rgb("#c85815") } else if y == 7 { luma(245) } else { white },
      stroke: (x, y) => (
        bottom: if y == 6 { 1.2pt + rgb("#c85815") } else if y < 7 { 0.5pt + luma(220) } else { none },
      ),
      table.header(
        text(fill: white, weight: "bold")[Ruolo],
        text(fill: white, weight: "bold")[Costo/h],
        text(fill: white, weight: "bold")[Ore ruolo],
        text(fill: white, weight: "bold")[Ore/membro],
        text(fill: white, weight: "bold")[Costo totale],
      ),
      [*Responsabile*], [30 €/h], [54 h], [9 h], [1.620,00 €],
      [*Amministratore*], [20 €/h], [48 h], [8 h], [960,00 €],
      [*Analista*], [25 €/h], [90 h], [15 h], [2.250,00 €],
      [*Progettista*], [25 €/h], [108 h], [18 h], [2.700,00 €],
      [*Programmatore*], [15 €/h], [132 h], [22 h], [1.980,00 €],
      [*Verificatore*], [15 €/h], [114 h], [19 h], [1.710,00 €],
      [*Totale*], [], [*546 h*], [*91 h*], text(fill: rgb("#c85815"), weight: "bold")[11.220,00 €],
    )
  ],
)

= Modello di sviluppo

Per lo svolgimento del progetto, il gruppo adotta un modello di sviluppo *Agile* ispirato al framework *Scrum*, basato su iterazioni incrementali (#g[_sprint_]) della durata standard di *due settimane*. 

La scelta di questo approccio deriva dai principali vantaggi offerti dai metodi Agile:
- la flessibilità nella gestione dei #g[requisiti]\;
- il rilascio progressivo di incrementi verificabili;
- il monitoraggio costante dell'avanzamento;
- la possibilità di individuare e correggere tempestivamente eventuali criticità.

Questa struttura iterativa permette inoltre di venire incontro alle esigenze di tutti i componenti, garantendo una gestione sostenibile del carico di lavoro anche per gli studenti lavoratori presenti nel gruppo.

#pagebreak()

= Pianificazione

A metà di ogni #g[_sprint_] è previsto un incontro interno di allineamento per verificare lo stato di avanzamento dei lavori. Al termine delle due settimane si svolge invece una retrospettiva con l'obiettivo di chiarire eventuali dubbi o difficoltà, raccogliere criticità e aspetti positivi emersi e definire le attività per lo #g[_sprint_] successivo, ferma restando la possibilità di aggiungere ulteriori _task_ in corso d'opera.

Ogni #g[_sprint_] è documentato secondo una struttura standard che comprende:

- *Inizio*: data di avvio dello #g[_sprint_]\;
- *Fine*: data di conclusione dello #g[_sprint_]\;
- *Rischi attesi*: individuazione dei rischi ritenuti più probabili nel periodo considerato;
- *Attività dello #g[_sprint_]*: elenco delle _task_ previste;
- #g[*Preventivo*]: stima delle ore assegnate a ciascun ruolo;
- #g[*Consuntivo*]: rendicontazione delle ore effettivamente svolte;
- *Costi sostenuti*: riepilogo dei costi sostenuti per ruolo;
- *Rischi riscontrati*: individuazione dei rischi che si sono effettivamente verificati nel corso dello #g[_sprint_]\;
- *Retrospettiva*: analisi dell'andamento dello #g[_sprint_], delle criticità riscontrate e delle eventuali azioni migliorative.

Per migliorare la leggibilità delle tabelle di #g[preventivo] e #g[consuntivo] riportate per ciascuno #g[_sprint_], i ruoli di progetto sono indicati in forma abbreviata secondo la legenda seguente:

#figure(
  kind: table,
  caption: [Legenda delle abbreviazioni dei ruoli],
  block(
    breakable: false,
    radius: 5pt,
    clip: true,
    stroke: 0.7pt + luma(220),
    width: 100%,
  )[
    #table(
      columns: (18%, 32%, 18%, 32%),
      inset: (x: 10pt, y: 7pt),
      align: (left, left, left, left),
      fill: (x, y) => if y == 0 { rgb("#c85815") } else if calc.even(x) { luma(247) } else { white },
      stroke: (x, y) => (
        bottom: if y < 3 { 0.5pt + luma(220) } else { none },
        right: if x == 1 and y > 0 { 0.7pt + luma(220) } else { none },
      ),
      table.header(
        text(fill: white, weight: "bold")[Sigla],
        text(fill: white, weight: "bold")[Ruolo],
        text(fill: white, weight: "bold")[Sigla],
        text(fill: white, weight: "bold")[Ruolo],
      ),
      text(fill: rgb("#c85815"), weight: "bold")[Resp.],  [Responsabile],
      text(fill: rgb("#c85815"), weight: "bold")[Amm.],   [Amministratore],
      text(fill: rgb("#c85815"), weight: "bold")[Ana.],   [Analista],
      text(fill: rgb("#c85815"), weight: "bold")[Proge.], [Progettista],
      text(fill: rgb("#c85815"), weight: "bold")[Progr.], [Programmatore],
      text(fill: rgb("#c85815"), weight: "bold")[Ver.],   [Verificatore],
    )
  ],
)

== Milestone

Oltre alle due #g[milestone] principali richieste dal progetto — #g[*RTB*] (Requirements and Technology #g[Baseline]) e #g[*PB*] (Product #g[Baseline]) — il gruppo si impone il raggiungimento di ulteriori traguardi intermedi per scandire in modo più preciso l'avanzamento delle attività.

Si riporta un estratto degli impegni temporali del gruppo, consultabili in maniera più dettagliata attraverso la #g[#link("https://deadlockguild.github.io/docs/Tools/DashboardProgetto/")[dashboard]] di progetto.

#scale(83%, reflow: true)[
#figure(
  kind: "grafico",
  supplement: [Grafico],
  caption: [Linea temporale delle #g[milestone] di progetto],
  align(left)[
    #timeline((
      (
        data: "08 Gen 2027",
        titolo: [Primi #g[requisiti]],
        descrizione: [Presentazione del primo lotto di #g[requisiti] alla proponente.],
      ),
      (
        data: "21 Gen 2027",
        titolo: [#g[Verifica] dei #g[requisiti]],
        descrizione: [Presentazione alla proponente di tutti i #g[requisiti] completati.],
      ),
      (
        data: "29 Gen 2027",
        titolo: [#g[RTB]],
        descrizione: [Requirements and Technology #g[Baseline].],
        principale: true,
      ),
      (
        data: "26 Mar 2027",
        titolo: [Completamento #g[MVP]],
        descrizione: "Completamento delle funzionalità previste e chiusura dello sviluppo.",
      ),
      (
        data: "09 Apr 2027",
        titolo: [#g[PB]],
        descrizione: [Product #g[Baseline] e consegna finale del prodotto.],
        principale: true,
      ),
    ))
  ],
)
]

#pagebreak()

= Fasi di progetto

== RTB

=== Sprint 1

- *Inizio*: 2026-11-05
- *Fine*: 2026-11-18

==== Rischi attesi

#lista-rischi(
  badge-rischio("RO-1"),
  badge-rischio("RO-4"),
  badge-rischio("RO-5"),
)

==== Attività dello sprint

- predisposizione della struttura del _Glossario_;
- definizione delle prime #g[milestone] di progresso;
- aggiornamento della struttura dei verbali;
- stesura e pubblicazione dei verbali riferiti alle riunioni interne del 2026-11-05 e del 2026-11-12;
- inizio della stesura dell'_Analisi dei #g[Requisiti]_;
- inizio della stesura delle _Norme di Progetto_;
- ristrutturazione della #g[dashboard] per il tracciamento delle _issue_;
- revisione dello stile grafico del Diario di Bordo;
- creazione di una #g[dashboard] sul sito web del gruppo per il monitoraggio del #g[preventivo], del #g[consuntivo] e delle #g[milestone].

==== Preventivo

#figure(
  table(
  columns: 8,
  table.header[*Membro*][*Resp.*][*Amm.*][*Ana.*][*Proge.*][*Progr.*][*Ver.*][*Totale*],
  [Godwin Agbleze], [0], [0], [#focus_ore(4)], [0], [0], [0], [#focus_ore_totali(4)],
  
  [Nikola Miljanovic], [0], [#focus_ore(4)], [0],[0], [0],[0], [#focus_ore_totali(4)],
  
  [Carlo Nardin], [0], [0], [#focus_ore(4)], [0], [0], [0], [#focus_ore_totali(4)],
  
  [Mattia Pasquato], [0], [#focus_ore(4)], [0], [0], [0], [0], [#focus_ore_totali(4)],
  
  [Giacomo Ravazzolo], [#focus_ore(3)], [0], [0], [0], [0], [0], [#focus_ore_totali(3)],
  
  [Mattia Scomparin],  [0], [0], [0], [0], [0], [#focus_ore(4)], [#focus_ore_totali(4)],

  [*Totale per ruolo*],  [#focus_ore_totali(3)], [#focus_ore_totali(8)], [#focus_ore_totali(8)], [#focus_ore_totali(0)], [#focus_ore_totali(0)], [#focus_ore_totali(4)], [#focus_ore_totali(23)],
  ), 
  caption: [#g[Preventivo] delle ore per membro e ruolo nello #g[Sprint] 1]
)

==== Consuntivo

#figure(
  table(
  columns: 8,
  table.header[*Membro*][*Resp.*][*Amm.*][*Ana.*][*Proge.*][*Progr.*][*Ver.*][*Totale*],
  [Godwin Agbleze], [0], [0], [#focus_ore(3)], [0], [0], [0], [#focus_ore_totali(3)],
  
  [Nikola Miljanovic], [0], [#focus_ore(5)], [0],[0], [0], [0], [#focus_ore_totali(5)],
  
  [Carlo Nardin], [0], [0], [#focus_ore(3)], [0], [0], [0], [#focus_ore_totali(3)],
  
  [Mattia Pasquato], [0], [#focus_ore(5)], [0], [0], [0], [0], [#focus_ore_totali(5)],
  
  [Giacomo Ravazzolo], [#focus_ore(2)], [0], [0], [0], [0], [0], [#focus_ore_totali(2)],
  
  [Mattia Scomparin],  [0], [0], [0], [0], [0], [#focus_ore(2)], [#focus_ore_totali(2)],

  [*Totale per ruolo*],  [#focus_ore_totali(2)], [#focus_ore_totali(10)], [#focus_ore_totali(6)], [#focus_ore_totali(0)], [#focus_ore_totali(0)], [#focus_ore_totali(2)], [#focus_ore_totali(20)],
  ),
  
  caption: [#g[Consuntivo] delle ore per membro e ruolo nello #g[Sprint] 1]
)

#grafico-torta(
  ciambella: true,
  id_sprint: 1,
  (
    (ruolo: "Responsabile",   ore: 2,  colore: rgb("2b83ba")),
    (ruolo: "Amministratore", ore: 10,  colore: rgb("1b9e77")),
    (ruolo: "Analista",       ore: 6, colore: rgb("e6ab02")),
    (ruolo: "Progettista",    ore: 0, colore: rgb("f28e2b")),
    (ruolo: "Programmatore",  ore: 0, colore: rgb("c85815")),
    (ruolo: "Verificatore",   ore: 2, colore: rgb("5e4fa2")),
  ),
)

==== Costi sostenuti

#figure(
  table(
    columns: 2,
    table.header[*Ruolo*][*Costo*],
    [Responsabile], [60 €],
    [Amministratore], [200 €],
    [Analista], [150 €],
    [Progettista], [0 €],
    [Programmatore], [0 €],
    [Verificatore], [30 €],
    [*Totale*], [*440 €*],
  ),
  caption: [Costi sostenuti nello #g[Sprint] 1]
)

==== Rischi riscontrati

#lista-rischi(
  badge-rischio("RO-3"),
  badge-rischio("RO-5"),
)

==== Retrospettiva

Il primo #g[_sprint_] si è concluso con un bilancio non del tutto positivo, dato il mancato completamento di alcune attività pianificate.

Il gruppo ha infatti riscontrato alcune difficoltà organizzative e operative. In particolare, è emerso uno sbilanciamento nella distribuzione dei carichi di lavoro: gran parte delle attività iniziali è ricaduta sul ruolo di Amministratore, ricoperto in questo primo periodo da due studenti lavoratori. Per i prossimi #g[_sprint_], il gruppo ha quindi stabilito di distribuire in modo più equilibrato l'assegnazione dei ruoli, evitando di concentrare il medesimo incarico su membri con impegni lavorativi.

A questo si è aggiunta una scarsa tempestività nella comunicazione degli impedimenti incontrati. Il gruppo riconosce la necessità di segnalare prontamente sui canali interni eventuali ritardi o criticità rispetto alle scadenze fissate, così da permettere al Responsabile di riorganizzare le priorità o di ridistribuire i compiti tra i membri con il medesimo ruolo.

Infine, sono state rilevate alcune lacune nella gestione e nella definizione delle _issue_ su #g[GitHub], che spesso presentavano titoli troppo generici, rendendo poco chiari gli obiettivi e i criteri di completamento delle singole attività.
Per ovviare a questo problema, il gruppo ha deciso di redigere descrizioni più dettagliate per ogni _issue_ e di impostare scadenze calibrate sul tempo effettivo stimato per la singola _task_, anziché farle coincidere automaticamente con la chiusura dello #g[_sprint_].

#pagebreak()

=== Sprint 2

- *Inizio*: 2026-11-19
- *Fine*: 2026-12-02

==== Rischi attesi

#lista-rischi(
  badge-rischio("RO-1"),
  badge-rischio("RO-2"),
  badge-rischio("RO-4"),
  badge-rischio("RO-5"),
)

==== Attività dello sprint

- aggiornamento della #g[dashboard] di progetto con i dati a #g[consuntivo] dello #g[_Sprint_] 1;
- inizio della stesura del _Piano di Progetto_;
- partecipazione alla riunione esterna con Sanfilippo Fighters del 2026-12-01;
- continuazione della stesura delle _Norme di Progetto_;
- aggiornamento dell'_Analisi dei #g[Requisiti]_;
- creazione di un documento interno per l'approfondimento delle tecnologie #g[AWS] citate nel #g[capitolato]\;
- stesura e approvazione del verbale della riunione esterna con Miriade Srl del 2026-11-17;
- stesura e pubblicazione dei verbali riferiti alle riunioni interne del 2026-11-18 e del 2026-11-26.

==== Preventivo

#figure(
  table(
  columns: 8,
  table.header[*Membro*][*Resp.*][*Amm.*][*Ana.*][*Proge.*][*Progr.*][*Ver.*][*Totale*],
  [Godwin Agbleze], [#focus_ore(4)], [0], [0], [0], [0], [0], [#focus_ore_totali(4)],
  
  [Nikola Miljanovic], [0], [0], [0], [0], [0], [#focus_ore(4)], [#focus_ore_totali(4)],
  
  [Carlo Nardin], [0], [#focus_ore(5)], [0], [0], [0], [0], [#focus_ore_totali(5)],
  
  [Mattia Pasquato], [0], [0], [#focus_ore(5)], [0], [0], [0], [#focus_ore_totali(5)],
  
  [Giacomo Ravazzolo], [0], [0], [#focus_ore(5)], [0], [0], [0], [#focus_ore_totali(5)],
  
  [Mattia Scomparin],  [0], [#focus_ore(5)], [0], [0], [0], [0], [#focus_ore_totali(5)],

  [*Totale per ruolo*],  [#focus_ore_totali(4)], [#focus_ore_totali(10)], [#focus_ore_totali(10)], [#focus_ore_totali(0)], [#focus_ore_totali(0)], [#focus_ore_totali(4)], [#focus_ore_totali(28)],
  ),
  caption: [#g[Preventivo] delle ore per membro e ruolo nello #g[Sprint] 2]
)

==== Consuntivo

#figure(
  table(
  columns: 8,
  table.header[*Membro*][*Resp.*][*Amm.*][*Ana.*][*Proge.*][*Progr.*][*Ver.*][*Totale*],
  
  [Godwin Agbleze], [#focus_ore(3)], [0], [0], [0], [0], [0], [#focus_ore_totali(3)],
  
  [Nikola Miljanovic], [0], [0], [0], [0], [0], [#focus_ore(4)], [#focus_ore_totali(4)],
  
  [Carlo Nardin], [0], [#focus_ore(5)], [0], [0], [0], [0], [#focus_ore_totali(5)],
  
  [Mattia Pasquato], [0], [0], [#focus_ore(4)], [0], [0], [0], [#focus_ore_totali(4)],
  
  [Giacomo Ravazzolo], [0], [0], [#focus_ore(5)], [0], [0], [0], [#focus_ore_totali(5)],
  
  [Mattia Scomparin],  [0], [#focus_ore(4)], [0], [0], [0], [0], [#focus_ore_totali(4)],

  [*Totale per ruolo*],  [#focus_ore_totali(3)], [#focus_ore_totali(9)], [#focus_ore_totali(9)], [#focus_ore_totali(0)], [#focus_ore_totali(0)], [#focus_ore_totali(4)], [#focus_ore_totali(25)],
  ),
  caption: [#g[Consuntivo] delle ore per membro e ruolo nello #g[Sprint] 2]
)

#grafico-torta(
  id_sprint: 2,
  ciambella: true,
  (
    (ruolo: "Responsabile",   ore: 3,  colore: rgb("2b83ba")),
    (ruolo: "Amministratore", ore: 9,  colore: rgb("1b9e77")),
    (ruolo: "Analista",       ore: 9, colore: rgb("e6ab02")),
    (ruolo: "Progettista",    ore: 0, colore: rgb("f28e2b")),
    (ruolo: "Programmatore",  ore: 0, colore: rgb("c85815")),
    (ruolo: "Verificatore",   ore: 4, colore: rgb("5e4fa2")),
  ),
)

==== Costi sostenuti

#figure(
  table(
    columns: 2,
    table.header[*Ruolo*][*Costo*],
    [Responsabile], [90 €],
    [Amministratore], [180 €],
    [Analista], [225 €],
    [Progettista], [0 €],
    [Programmatore], [0 €],
    [Verificatore], [60 €],
    [*Totale*], [*555 €*],
  ),
  caption: [Costi sostenuti nello #g[Sprint] 2]
)

==== Rischi riscontrati

#lista-rischi(
  badge-rischio("RO-4"),
)

==== Retrospettiva

Il secondo #g[_sprint_] si è concluso con un bilancio positivo, mostrando un chiaro miglioramento nel numero di _task_ completate rispetto allo #g[_sprint_] precedente.

La durata di alcune _task_ assegnate ai ruoli di Responsabile, Amministratore e Analista è risultata leggermente sovrastimata, determinando uno scarto complessivo di 3 ore in meno rispetto al #g[preventivo] (25 ore svolte su 28 stimate).

Restano inoltre alcuni aspetti su cui lavorare per i prossimi cicli, in particolare rendere più costante la comunicazione interna e migliorare l'organizzazione generale delle attività.

Un punto molto positivo è stato il rapporto con l'azienda proponente: il dialogo è risultato efficace e la costante disponibilità, unita alla rapidità nelle risposte, ha permesso al gruppo di sciogliere subito i dubbi emersi.

Anche sul fronte documentale i progressi sono stati più che soddisfacenti, consentendo di portare avanti il lavoro già impostato e di avviare la stesura del _Piano di Progetto_. Infine, il primo studio preliminare su #g[AWS], facilitato dalla documentazione interna preparata dagli Analisti, si è dimostrato molto utile per avvicinare tutto il gruppo alle tecnologie che verranno utilizzate nello sviluppo.

#pagebreak()

=== Sprint 3

- *Inizio*: 2026-12-03
- *Fine*: 2026-12-20

==== Rischi attesi

#lista-rischi(
  badge-rischio("RO-1"),
  badge-rischio("RO-2"),
  badge-rischio("RO-5"),
  badge-rischio("RT-1"),
)

==== Attività dello sprint

- aggiornamento della #g[dashboard] di progetto con i dati a #g[consuntivo] dello #g[_Sprint_] 2;
- partecipazione alla prima sessione di formazione #g[AWS] con Miriade Srl;
- pianificazione e partecipazione alla seconda sessione di formazione #g[AWS] con Miriade Srl;
- partecipazione all'incontro di #g[Design Sprint] assieme a Miriade Srl e Sanfilippo Fighters;
- continuazione della stesura delle _Norme di Progetto_;
- aggiornamento del _tool_ per la stesura dei verbali in modo da correggere la sintassi #g[Typst] generata;
- stesura e pubblicazione dei verbali riferiti alle riunioni interne del 2026-12-03 e del 2026-12-10;
- pubblicazione del verbale approvato riferito alla riunione esterna con Miriade Srl del 2026-11-17;
- integrazione dell'_Analisi dei #g[Requisiti]_ con nuovi #g[casi d'uso]\;
- aggiornamento del _Piano di Progetto_ con i dettagli dello #g[_Sprint_] 2 e i dati a #g[preventivo] dello #g[_Sprint_] 3;
- aggiornamento della convenzione di marcatura dei termini del _Glossario_ e adattamento degli altri documenti di progetto;
- integrazione del _Glossario_ con nuove definizioni.

==== Preventivo

#figure(
  table(
  columns: 8,
  table.header[*Membro*][*Resp.*][*Amm.*][*Ana.*][*Proge.*][*Progr.*][*Ver.*][*Totale*],
  [Godwin Agbleze], [0], [#focus_ore(5)], [0], [0], [0], [0], [#focus_ore_totali(5)],
  
  [Nikola Miljanovic], [#focus_ore(3)], [0], [0], [0], [0], [0], [#focus_ore_totali(3)],
  
  [Carlo Nardin], [0], [0], [#focus_ore(4)], [0], [0], [0], [#focus_ore_totali(4)],
  
  [Mattia Pasquato], [0], [0], [0], [0], [0], [#focus_ore(4)], [#focus_ore_totali(4)],
  
  [Giacomo Ravazzolo], [0], [#focus_ore(5)], [0], [0], [0], [0], [#focus_ore_totali(5)],
  
  [Mattia Scomparin],  [0], [0], [#focus_ore(4)], [0], [0], [0], [#focus_ore_totali(4)],

  [*Totale per ruolo*],  [#focus_ore_totali(3)], [#focus_ore_totali(10)], [#focus_ore_totali(8)], [#focus_ore_totali(0)], [#focus_ore_totali(0)], [#focus_ore_totali(4)], [#focus_ore_totali(25)],
  ),
  caption: [#g[Preventivo] delle ore per membro e ruolo nello #g[Sprint] 3]
)

==== Consuntivo

#figure(
  table(
  columns: 8,
  table.header[*Membro*][*Resp.*][*Amm.*][*Ana.*][*Proge.*][*Progr.*][*Ver.*][*Totale*],
  [Godwin Agbleze], [0], [#focus_ore(2)], [0], [0], [0], [0], [#focus_ore_totali(2)],
  
  [Nikola Miljanovic], [#focus_ore(2)], [0], [0], [0], [0], [0], [#focus_ore_totali(2)],
  
  [Carlo Nardin], [0], [0], [#focus_ore(4)], [0], [0], [0], [#focus_ore_totali(4)],
  
  [Mattia Pasquato], [0], [0], [0], [0], [0], [#focus_ore(4)], [#focus_ore_totali(4)],
  
  [Giacomo Ravazzolo], [0], [#focus_ore(5)], [0], [0], [0], [0], [#focus_ore_totali(5)],
  
  [Mattia Scomparin], [0], [0], [#focus_ore(1)], [0], [0], [0], [#focus_ore_totali(1)],

  [*Totale per ruolo*],  [#focus_ore_totali(2)], [#focus_ore_totali(7)], [#focus_ore_totali(5)], [#focus_ore_totali(0)], [#focus_ore_totali(0)], [#focus_ore_totali(4)], [#focus_ore_totali(18)],
  ),
  caption: [#g[Consuntivo] delle ore per membro e ruolo nello #g[Sprint] 3]
)

#grafico-torta(
  id_sprint: 3,
  ciambella: true,
  (
    (ruolo: "Responsabile",   ore: 2, colore: rgb("2b83ba")),
    (ruolo: "Amministratore", ore: 7, colore: rgb("1b9e77")),
    (ruolo: "Analista",       ore: 5, colore: rgb("e6ab02")),
    (ruolo: "Progettista",    ore: 0, colore: rgb("f28e2b")),
    (ruolo: "Programmatore",  ore: 0, colore: rgb("c85815")),
    (ruolo: "Verificatore",   ore: 4, colore: rgb("5e4fa2")),
  ),
)

==== Costi sostenuti

#figure(
  table(
    columns: 2,
    table.header[*Ruolo*][*Costo*],
    [Responsabile], [60 €],
    [Amministratore], [140 €],
    [Analista], [125 €],
    [Progettista], [0 €],
    [Programmatore], [0 €],
    [Verificatore], [60 €],
    [*Totale*], [*385 €*],
  ),
  caption: [Costi sostenuti nello #g[Sprint] 3]
)

==== Rischi riscontrati

#lista-rischi(
  badge-rischio("RO-1"),
  badge-rischio("RO-5"),
  badge-rischio("RO-6"),
)

==== Retrospettiva

Il terzo #g[_sprint_] si è concluso con un bilancio complessivamente positivo per quanto riguarda l'avanzamento della documentazione, pur facendo emergere alcune difficoltà nella distribuzione del lavoro nel tempo.

Le ore svolte sono state 18 sulle 25 stimate, con uno scarto di 7 ore in meno rispetto al #g[preventivo] che ha interessato i ruoli di Responsabile, Amministratore e Analista. La stima complessiva si è rivelata eccessiva: in attesa dell'incontro di #g[Design Sprint] del 2026-12-15, necessario per confermare le ipotesi alla base dell'_Analisi dei #g[Requisiti]_, il gruppo ha rallentato soprattutto le attività di analisi, per evitare di produrre contenuti che sarebbero poi stati scartati. La chiusura dello #g[_sprint_] è stata inoltre posticipata al 2026-12-20, sia per elaborare quanto emerso dall'incontro sia per agevolare la gestione degli impegni lavorativi all'interno del gruppo.

La criticità principale ha riguardato le #g[verifiche], che si sono concentrate negli ultimi giorni dello #g[_sprint_]. Il rallentamento precedente al #g[Design Sprint] ha contribuito a far concludere molte attività a ridosso della scadenza, sovraccaricando il Verificatore e impedendogli di diluire il lavoro nel corso delle settimane.

Per i prossimi #g[_sprint_], il gruppo ha quindi previsto di rilasciare sezioni più piccole dei documenti, suddividendo ove necessario le _issue_ in attività più contenute, così da permettere al Verificatore di dilazionare meglio i controlli. L'incontro interno di metà #g[_sprint_] sarà inoltre l'occasione per verificare che le attività vengano sottoposte a #g[verifica] con regolarità e, in caso contrario, riorganizzare le priorità.

Come nello #g[_sprint_] precedente, il rapporto con l'azienda proponente si è confermato un punto di forza: le due sessioni di formazione su #g[AWS] e l'incontro di #g[Design Sprint], svolto assieme a Miriade Srl e Sanfilippo Fighters, hanno permesso di approfondire le tecnologie da utilizzare e di definire i ruoli degli utenti e le loro interazioni.

Anche sul fronte documentale i progressi sono stati soddisfacenti, con l'avanzamento dell'_Analisi dei #g[Requisiti]_, delle _Norme di Progetto_, del _Piano di Progetto_ e del _Glossario_.

#pagebreak()

=== Sprint 4

- *Inizio*: 2026-12-21
- *Fine*: 2027-01-07

La durata dello #g[_sprint_] è stata estesa rispetto alle due settimane standard per tenere conto della pausa natalizia, durante la quale il gruppo prosegue le attività ad eccezione dei giorni 24, 25 e 26 dicembre e 1 gennaio.

==== Rischi attesi

#lista-rischi(
  badge-rischio("RO-1"),
  badge-rischio("RO-5"),
  badge-rischio("RO-6"),
)

==== Attività dello sprint

- aggiornamento della #g[dashboard] di progetto con i dati a #g[consuntivo] dello #g[_Sprint_] 3;
- continuazione della stesura dell'_Analisi dei #g[Requisiti]_, che comprende:
  - la definizione dei #g[casi d'uso] relativi al calendario;
  - la definizione dei #g[casi d'uso] relativi alla gestione della rete;
  - la definizione dei #g[casi d'uso] relativi alla chat;
  - la definizione dei #g[casi d'uso] relativi all'assistente #g[AI]\;
  - la definizione dei #g[casi d'uso] relativi alla gestione dei documenti;
- revisione degli utenti del sistema e della parte descrittiva di "Smart Checklist e Timeline di Cura" nell'_Analisi dei #g[Requisiti]_, a seguito di quanto emerso dal #g[Design Sprint] con Miriade Srl;
- revisione dell'_Analisi dei #g[Requisiti]_ secondo le nuove indicazioni del committente, che comprende:
  - la modifica delle schede dei #g[casi d'uso] UC1-UC20;
  - la modifica dei diagrammi dei #g[casi d'uso] UC1-UC20;
- redazione e impostazione del _Piano di Qualifica_;
- aggiornamento del _Piano di Progetto_ con i dati a #g[consuntivo] dello #g[_Sprint_] 3 e i dati a #g[preventivo] dello #g[_Sprint_] 4;
- revisione del flusso di #g[versionamento] dei documenti;
- miglioramento della struttura dei template dei documenti;
- modifica della denominazione del prodotto da "RareCare Navigator" a "RareCare" nei documenti;
- stesura e pubblicazione dei verbali riferiti alle riunioni interne del 2026-12-20, del 2026-12-22, del 2026-12-27 e del 2027-01-03.

==== Preventivo

Le 20 ore di Analista sono divise in parti uguali tra i tre membri, con valori arrotondati al primo decimale.

#figure(
  table(
  columns: 8,
  table.header[*Membro*][*Resp.*][*Amm.*][*Ana.*][*Proge.*][*Progr.*][*Ver.*][*Totale*],
  [Godwin Agbleze], [0], [0], [#focus_ore("6,7")], [0], [0], [0], [#focus_ore_totali("6,7")],
  
  [Nikola Miljanovic], [0], [0], [#focus_ore("6,7")], [0], [0], [0], [#focus_ore_totali("6,7")],
  
  [Carlo Nardin], [0], [0], [0], [0], [0], [#focus_ore(10)], [#focus_ore_totali(10)],
  
  [Mattia Pasquato], [#focus_ore(2)], [0], [0], [0], [0], [0], [#focus_ore_totali(2)],
  
  [Giacomo Ravazzolo], [0], [0], [#focus_ore("6,7")], [0], [0], [0], [#focus_ore_totali("6,7")],
  
  [Mattia Scomparin], [0], [#focus_ore(5)], [0], [0], [0], [0], [#focus_ore_totali(5)],

  [*Totale per ruolo*],  [#focus_ore_totali(2)], [#focus_ore_totali(5)], [#focus_ore_totali(20)], [#focus_ore_totali(0)], [#focus_ore_totali(0)], [#focus_ore_totali(10)], [#focus_ore_totali(37)],
  ),
  caption: [#g[Preventivo] delle ore per membro e ruolo nello #g[Sprint] 4]
)

==== Consuntivo

==== Costi sostenuti

==== Rischi riscontrati

==== Retrospettiva
