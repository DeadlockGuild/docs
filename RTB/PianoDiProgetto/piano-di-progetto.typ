#import "template-piano-progetto.typ": *

// Funzione di utilità per indicare i termini presenti nel Glossario
#let g(term) = [#emph(term)#sub[G]]

#show: piano-progetto.with(
  titolo: "Piano di Progetto",
  data: "2026-11-21",
  versione: "0.1.0",
  uso: "Esterno",
  redattore: ("Godwin Agbleze"),
  verificatore: ("Nikola Miljanovic"),
  destinatari: ("Gruppo DeadlockGuild","Prof. Tullio Vardanega", "Prof. Riccardo Cardin", "Miriade S.r.l."),
  registro_modifiche: (
    ("0.1.0", "2026-11-DD", [
      - Godwin Agbleze
  ], "Nikola Miljanovic", 
    [- Prima stesura. Introduzione e Retrospettiva sprint 1]),
  ),
)



= Introduzione

== Scopo del documento

Il presente documento di Piano di Progetto ha lo scopo di definire, pianificare e monitorare le attività necessarie allo svolgimento del progetto e l'allocazione delle risorse all'interno del progetto, quali ore e ruoli per ciascun componente del gruppo.

Nel documento vengono approfonditi aspetti come:
- l'analisi dei rischi e la loro mitigazione;
- i modelli di sviluppo;
- la pianificazione delle attività.

== Scopo del prodotto

*RareCare Navigator* è una piattaforma digitale e multipiattaforma dotata di un assistente virtuale basato su #g[Intelligenza Artificiale], ideata per supportare la gestione quotidiana delle malattie rare e ad alta complessità assistenziale. In particolare, il progetto si concentra inizialmente sulla *#g[Sindrome di Sanfilippo]* (Mucopolisaccaridosi di tipo III), una patologia neurodegenerativa progressiva che comporta una perdita graduale delle capacità cognitive, motorie e relazionali.

Allo stato attuale (situazione _AS-IS_), le famiglie dei pazienti affrontano un forte isolamento e una marcata frammentazione dei servizi, trovandosi a dover coordinare autonomamente le comunicazioni e la documentazione tra centri clinici specialistici, pediatri, terapisti, istituti scolastici, servizi sociali ed enti amministrativi. Ciò genera un pesante carico organizzativo ed emotivo sui #g[Caregiver].

Il prodotto mira a trasformare questo scenario in un percorso assistenziale coordinato e accessibile (situazione _TO-BE_), affiancando e potenziando la figura umana del *#g[Care Navigator]* (con funzioni di _case manager_). La piattaforma agisce quindi come connettore tecnologico e punto di riferimento stabile, centralizzando in sicurezza documenti, scadenze, checklist operative e comunicazioni tra tutti gli attori della rete di cura.

== Glossario

.....

== Riferimenti

=== Riferimenti normativi

- Norme di Progetto (v) \
  *_link alle norme di progetto_*
- Regolamento del progetto didattico \
  https://www.math.unipd.it/~tullio/IS-1/2026/Dispense/PD1.pdf

- Regolamento del progetto didattico \
  https://www.math.unipd.it/~tullio/IS-1/2026/Dispense/PD1.pdf

=== Riferimenti informativi

- Glossario (v) \
  *_link al glossario_*

- Dispense del corso di Ingegneria del Software relative ai processi di ciclo di vita del software \
  https://www.math.unipd.it/~tullio/IS-1/2026/Dispense/T02.pdf

- Dispense del corso di Ingegneria del Software relative alla gestione di progetto \
  https://www.math.unipd.it/~tullio/IS-1/2026/Dispense/T04.pdf

= Analisi dei rischi

Lo scopo dell'anlisi dei rischi è di individuare, valutare e dare priorità alle potenziali incertezze o minacce, che il gruppo può incontrare durante lo svolgimento del progetto, e ridurne le probabilità e gli impatti negativi che possono avere sul progetto.

Ogni rischio riportato successivamente è caratterizzato da:

- *ID Rischio*: identificativo univoco del rischio.

- *Descrizione*: breve descrizione delle cause e gli effetti del rischio.

- *Impatto negativo*: quantifica l'intensità del danno che il rischio può avere all'interno del progetto.

- *Piano di mitigazione*: descrive come il gruppo intende mitigare i danni causati dal rischio.

L'approccio adottato dal gruppo per la gestione dei rischi è articolata in 4 fasi applicate in modo continuo durante tutto il ciclo di vita del progetto:

- *Identificazione* Vengono identificati i rischi basandosi sugli strumenti, tecnologie adottate, il dominio del progetto e le dinamiche interne del gruppo. Lo scopo di questa fase è generare una potenziale lista di rischi.

- *Analisi* Ogni rischio viene valutato in modo approfondito per determinarne la probabilità e il suo impatto negativo sul progetto.

- *Gestione dei rischi* In questa fase vengono messe in atto misure preventive e di mitigazione contro i rischi individuati per limitarne i danni.

- *Monitoraggio e controllo* Vengono svolti controlli periodici sulle soluzione adottate per la gestione e l'identificazione di nuovi rischi. Il monitoraggio e controllo garantisce che la gestione dei rischi si adatti alle condizioni mutevoli del progetto.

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

Le attività che il gruppo si era prefissato di concludere durante queste due settimane erano:
- la definizione della struttura iniziale del Glossario;
- la definizione delle prime milestone di progresso;
- la redazione dei verbali interni del 2026-11-05 e del 2026-11-12;
- l'inizio della stesura dell'Analisi dei Requisiti;
- l'aggiunta della colonna Ready for release alla dashboard per il tracciamento delle issue;
- la revisione dello stile grafico del Diario di Bordo;
- la creazione di una dashboard sul sito web del gruppo per il monitoraggio del preventivo, del consuntivo e delle milestone.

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
  caption: [Preventivo delle ore nel primo sprint per membro e per ruolo]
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
  caption: [Consuntivo delle ore nel primo sprint per membro e per ruolo]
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
  caption: [Costi sostenuti nel primo sprint]
)


==== Retrospettiva

Il primo sprint si è concluso con un bilancio non del tutto positivo, dato il mancato completamento di alcune attività pianificate.

Il gruppo ha infatti riscontrato alcune difficoltà organizzative e operative. In particolare, è emerso uno sbilanciamento nella distribuzione dei carichi di lavoro: gran parte delle attività iniziali è ricaduta sul ruolo di Amministratore, ricoperto in questo primo periodo da due membri entrambi studenti-lavoratori. Per i prossimi sprint il gruppo ha quindi stabilito di bilanciare maggiormente l’assegnazione dei ruoli, evitando di concentrare gli stessi incarichi su membri con impegni lavorativi.

A questo si è aggiunta una mancanza di comunicazione tempestiva riguardo agli impedimenti incontrati. Il gruppo riconosce la necessità di segnalare prontamente sui canali interni eventuali ritardi o criticità rispetto alle scadenze fissate, così da permettere al Responsabile di riorganizzare le priorità o ridistribuire i compiti tra i membri con il medesimo ruolo.

Infine, sono state rilevate alcune lacune nella gestione e nella definizione delle issue su GitHub, che spesso presentavano titoli troppo generici, rendendo poco chiaro l’obiettivo e i criteri di completamento delle singole attività.
Per ovviare a questo problema, il gruppo ha deciso di redigere descrizioni più dettagliate per ogni issue e di impostare scadenze calibrate sul tempo effettivo stimato per la singola task, anziché farle coincidere automaticamente con la chiusura dello sprint.