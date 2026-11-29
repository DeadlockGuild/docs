#import "template-piano-progetto.typ": *

// Funzione di utilità per indicare i termini presenti nel Glossario
#let g(term) = [#emph(term)#sub[G]]

#show: piano-progetto.with(
  titolo: "Piano di Progetto",
  data: "2026-11-21",
  versione: "0.1.0",
  uso: "Esterno",
  redattore: ("Godwin Agbleze"),
  verificatore: "",
  destinatari: ("Gruppo DeadlockGuild","Prof. Tullio Vardanega", "Prof. Riccardo Cardin", "Miriade S.r.l."),
  registro_modifiche: (
    ("0.1.0", "2026-11-DD", [
      - Godwin Agbleze
  ], "", 
    [ ]),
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

Per evitare ambiguità interpretative dovute all'uso del linguaggio naturale e alla specificità dei termini clinici, normativi e tecnologici del dominio, il gruppo affianca al presente documento un _Glossario_ esterno. Tutti i vocaboli e gli acronimi definiti all'interno del _Glossario_ sono indicati nel testo, alla loro prima occorrenza significativa, in corsivo e contrassegnati dal pedice $G$ (ad esempio: #g[Disease Pack]).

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

- *ID Rischio*: --------------

- *Descrizione*: --------------

- *Impatto negativo*: --------------

- *Piano di mitigazione*: --------------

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