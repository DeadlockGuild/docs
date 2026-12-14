#import "template_piano_progetto.typ": *

// Funzione di utilità per indicare i termini presenti nel Glossario
#let g(term) = [#term#sub[*G*]]

#show: piano_progetto.with(
  titolo: "Piano di Progetto",
  data: "2026-12-14",
  versione: "0.2.1",
  uso: "Esterno",
  redattore: ("Godwin Agbleze", "Giacomo Ravazzolo"),
  verificatore: ("Nikola Miljanovic", "Mattia Pasquato"),
  destinatari: ("Gruppo DeadlockGuild","Prof. Tullio Vardanega", "Prof. Riccardo Cardin", "Miriade Srl"),
  registro_modifiche: (
    ([0.2.1], [2026-12-14], [Giacomo Ravazzolo], [Mattia Pasquato], [- Correzioni minori]),
    ([0.2.0], [2026-12-12], [Giacomo Ravazzolo], [Mattia Pasquato], [
    - Aggiunta sezione del glossario
    - Correzioni occorenze dei termini presenti nel glossario]),
    ([0.1.1], [2026-12-03], [Godwin Agbleze], [Nikola Miljanovic], [- Correzioni minori]),
    ([0.1.0], [2026-11-21], [Godwin Agbleze], [Nikola Miljanovic], [- Prima stesura di Introduzione e Retrospettiva sprint 1]),
  ),
)



= Introduzione

== Scopo del documento

Il presente documento di ha lo scopo di definire, pianificare e monitorare le attività necessarie allo svolgimento del progetto e l'allocazione delle relative risorse, quali monte ore e ruoli per ciascun componente del gruppo.

Nel documento vengono approfonditi aspetti quali:
- l'analisi dei rischi e le relative strategie di loro mitigazione;
- i modelli di sviluppo adottati;
- la pianificazione dettagliata delle attività.

== Scopo del prodotto

*RareCare Navigator* è una soluzione software multipiattaforma dotata di un assistente virtuale basato su #g[Intelligenza Artificiale], progettata per supportare la gestione quotidiana delle malattie rare ad alta complessità assistenziale. Nella sua fase iniziale, il prodotto si focalizzerà sulla *#g[Sindrome di Sanfilippo]* (Mucopolisaccaridosi di tipo III), una patologia neurodegenerativa progressiva caratterizzata dalla perdita graduale delle capacità cognitive, motorie e relazionali.

Nello scenario attuale (_AS-IS_), le famiglie dei pazienti operano in una condizione di isolamento e marcata frammentazione dei servizi, dovendo coordinare autonomamente i flussi informativi e la documentazione tra centri clinici specialistici, pediatri, terapisti, istituti scolastici, servizi sociali ed enti amministrativi. Tale gestione determina un elevato carico organizzativo ed emotivo sui #g[Caregiver].

Il prodotto mira a facilitare la transizione verso uno scenario _TO-BE_ basato su un percorso assistenziale integrato e accessibile, affiancando e potenziando l'operato del *#g[Care Navigator]* (con funzioni di #g[_case manager_]). La piattaforma funge quindi da connettore tecnologico e punto di riferimento unico, garantendo la gestione centralizzata e sicura di documenti, scadenze, checklist operative e comunicazioni tra tutti gli attori della rete di cura.

== Glossario
Al fine di evitare ambiguità terminologiche e incomprensioni relative a vocaboli tecnici, acronimi e concetti di dominio derivanti dall’uso del linguaggio naturale, il gruppo redige e mantiene un _Glossario_ esterno. I termini in esso definiti sono contrassegnati nel corpo del testo, a ogni loro occorrenza, con la lettera *G* posta a pedice (ad esempio: #g[Termine]).


== Riferimenti

=== Riferimenti normativi

- *Norme di Progetto* \
  #link("https://deadlockguild.github.io/docs/pdf/RTB/NormeDiProgetto/norme_di_progetto.pdf")

- *Regolamento del progetto didattico* (ultimo accesso: 2026-11-30) \
  #link("https://www.math.unipd.it/~tullio/IS-1/2026/Dispense/PD1.pdf")

=== Riferimenti informativi

- *Glossario* \
    #link("https://deadlockguild.github.io/docs/pdf/RTB/Glossario/glossario.pdf")

- *T02 -- Processi di ciclo di vita* (ultimo accesso: 2026-12-01) \
  #link("https://www.math.unipd.it/~tullio/IS-1/2026/Dispense/T02.pdf")

- *T04 -- Gestione di progetto* (ultimo accesso: 2026-12-01) \
  #link("https://www.math.unipd.it/~tullio/IS-1/2026/Dispense/T04.pdf")

= Analisi dei rischi

Lo scopo dell'analisi dei rischi è individuare, valutare e assegnare una priorità alle potenziali incertezze o minacce che il gruppo può incontrare durante lo svolgimento del progetto, riducendone la probabilità di occorrenza e l'impatto negativo.

Ogni rischio riportato successivamente è caratterizzato da:

- *ID Rischio*: identificativo univoco del rischio.

- *Descrizione*: breve descrizione delle cause e degli effetti del rischio.

- *Impatto negativo*: quantifica l'intensità del danno che il rischio può arrecare allo sviluppo del prodotto.

- *Piano di mitigazione*: descrive le azioni che il gruppo intende adottare per prevenire il rischio o contenerne gli effetti dannosi.

L'approccio adottato dal gruppo per la gestione dei rischi è articolato in 4 fasi applicate in modo continuo durante tutto il ciclo di vita del progetto:

- *Identificazione*: vengono identificati i rischi analizzando gli strumenti, le tecnologie adottate, il dominio del progetto e le dinamiche interne del gruppo. Lo scopo di questa fase è generare una lista di potenziali rischi.

- *Analisi*: ogni rischio viene valutato in modo approfondito per determinarne la probabilità di occorrenza e l'impatto negativo sul progetto.

- *Gestione dei rischi*: in questa fase vengono messe in atto misure preventive e correttive rispetto i rischi individuati per limitarne i danni.

- *Monitoraggio e controllo*: vengono eseguite verifiche periodiche sull'#g[efficacia] delle soluzioni adottate e sulla possibile insorgenza di nuovi rischi. Questa fase garantisce che la gestione si adatti all'evoluzione del progetto.

== Sistema di classsificazione


== Rischi tecnologici

== Rischi organizzativi

= Stima dei costi

= Modello di sviluppo

= Pianificazione

== RTB

=== Sprint 1

- *Inizio*: 2026-11-05
- *Fine*: 2026-11-18

==== Attività dello sprint

Le attività che il gruppo si era prefissato di concludere nel corso delle due settimane erano:
- la predisposizione della struttura del Glossario;
- la definizione delle prime #g[milestone] di progresso;
- la redazione dei verbali interni del 2026-11-05 e del 2026-11-12;
- l'inizio della stesura del documento di _Analisi dei Requisiti_;
- l'aggiunta della colonna *Ready for release* alla #g[dashboard] per il tracciamento delle issue;
- la revisione dello stile grafico del Diario di Bordo;
- la creazione di una #g[dashboard] sul sito web del gruppo per il monitoraggio del #g[preventivo], del #g[consuntivo] e delle #g[milestone].

==== Preventivo

#figure(
  table(
  columns: 8,
  table.header[*Membro*][*Resp.*][*Amm.*][*Ana.*][*Proge.*][*Progr.*][*Ver.*][*Totale*],
  [Godwin Agbleze], [0], [0], [4], [0], [0], [0], [4],
  
  [Nikola Miljanovic], [0], [4], [0],[0], [0],[0], [4],
  
  [Carlo Nardin], [0], [0], [4], [0], [0], [0], [4],
  
  [Mattia Pasquato], [0], [4], [0], [0], [0], [0], [4],
  
  [Giacomo Ravazzolo], [3], [0], [0], [0], [0], [0], [3],
  
  [Mattia Scomparin],  [0], [0], [0], [0], [0], [4], [4],

  [*Totale per ruolo*],  [3], [8], [8], [0], [0], [4], [23],
  ),
  caption: [#g[Preventivo] delle ore nel primo #g[sprint] per membro e per ruolo]
)


==== Consuntivo

#figure(
  table(
  columns: 8,
  table.header[*Membro*][*Resp.*][*Amm.*][*Ana.*][*Proge.*][*Progr.*][*Ver.*][*Totale*],
  [Godwin Agbleze], [0], [0], [3], [0], [0], [0], [3],
  
  [Nikola Miljanovic], [0], [5], [0],[0], [0],[0], [5],
  [Carlo Nardin], [0], [0], [3], [0], [0], [0], [3],
  
  [Mattia Pasquato], [0], [5], [0], [0], [0], [0], [5],
  
  [Giacomo Ravazzolo], [2], [0], [0], [0], [0], [0], [2],
  
  [Mattia Scomparin],  [0], [0], [0], [0], [0], [2], [2],

  [*Totale per ruolo*],  [2], [10], [6], [0], [0], [2], [20],
  ),
  caption: [#g[Consuntivo] delle ore nel primo #g[sprint] per membro e per ruolo]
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
    [*Totale*], [440 €],
  ),
  caption: [Costi sostenuti nel primo #g[sprint]]
)


==== Retrospettiva

Il primo #g[sprint] si è concluso con un bilancio non del tutto positivo, dato il mancato completamento di alcune attività pianificate.

Il gruppo ha infatti riscontrato alcune difficoltà organizzative e operative. In particolare, è emerso uno sbilanciamento nella distribuzione dei carichi di lavoro: gran parte delle attività iniziali è ricaduta sul ruolo di Amministratore, ricoperto in questo primo periodo da due studenti-lavoratori. Per i prossimi #g[sprint], il gruppo ha quindi stabilito di distribuire in modo più equilibrato l'assegnazione dei ruoli, evitando di concentrare il medesimo incarico su membri con impegni lavorativi.

A questo si è aggiunta una scarsa tempestività nella comunicazione degli impedimenti incontrati. Il gruppo riconosce la necessità di segnalare prontamente sui canali interni eventuali ritardi o criticità rispetto alle scadenze fissate, così da permettere al Responsabile di riorganizzare le priorità o di ridistribuire i compiti tra i membri con il medesimo ruolo.

Infine, sono state rilevate alcune lacune nella gestione e nella definizione delle _issue_ su #g[GitHub], che spesso presentavano titoli troppo generici, rendendo poco chiari gli obiettivi e i criteri di completamento delle singole attività.
Per ovviare a questo problema, il gruppo ha deciso di redigere descrizioni più dettagliate per ogni _issue_ e di impostare scadenze calibrate sul tempo effettivo stimato per la singola _task_, anziché farle coincidere automaticamente con la chiusura dello #g[sprint].
