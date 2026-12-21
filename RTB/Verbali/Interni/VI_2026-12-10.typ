#import "../template.typ": *

#show: verbale.with(
  titolo: "Verbale Incontro #10",
  data: "2026-12-10",
  versione: "0.1.0",
  uso: "Interno",
  redattore: "Godwin Agbleze",
  verificatore: "Mattia Pasquato",
  destinatari: ("Prof. Tullio Vardanega", "Prof. Riccardo Cardin"),
  riassunto: "Allineamento sullo stato dello Sprint 3 e dei documenti in lavorazione, adozione della denominazione «RareCare», impostazione del Piano di Qualifica, riorganizzazione dei template documentali e proroga della chiusura dello sprint.",
  registro_modifiche: (
    ([1.0.1], [2026-12-21], [Nikola Miljanovic], [Carlo Nardin], [- Correzioni minori]),
    ([1.0.0], [2026-12-21], [Nikola Miljanovic], [-], [- Approvazione del responsabile]),
    ([0.1.1], [2026-12-19], [Godwin Agbleze], [Mattia Pasquato], [- Correzioni minori]),
    ([0.1.0], [2026-12-17], [Godwin Agbleze], [Mattia Pasquato], [- Prima stesura]),
  ),
)

= Informazioni generali

== Luogo e data della riunione

- *Luogo*: Google Meet
- *Data*: 2026-12-17
- *Ora*: 18:10
- *Durata*: 40 minuti

== Partecipanti

- Godwin Agbleze
- Nikola Miljanovic
- Carlo Nardin
- Mattia Pasquato
- Giacomo Ravazzolo
- Mattia Scomparin

= Ordine del giorno

+ Stato di avanzamento dello Sprint 3 e dei documenti in lavorazione.
+ Gestione del glossario, uniformità nei documenti e denominazione ufficiale per la piattaforma del progetto.
+ Stato dell'Analisi dei Requisiti in vista del Design Sprint.
+ Redazione e impostazione del Piano di Qualifica.
+ Uniformare i template documentali.
+ Revisione delle milestone e gestione della chiusura dello Sprint 3.


= Discussione

== Situazione Sprint 3

Il responsabile Nikola Miljanovic apre la riunione condividendo la Project Board per verificare lo stato delle attività in corso nello Sprint 3. Per quanto riguarda il *flusso di versionamento*, la task assegnata a Mattia Scomparin si trova in stato «Ready for test»: le modifiche richieste sono già state registrate tramite commit, ma restano da eseguire le verifiche finali in una repository dedicata.

Sul fronte della documentazione, Godwin Agbleze sta proseguendo l'aggiornamento delle *Norme di Progetto* e gli aggiustamenti minori allo strumento di redazione dei verbali, mentre Nikola Miljanovic ha in carico la prosecuzione del *Piano di Progetto*. Viene inoltre evidenziata la necessità di pubblicare quanto prima sul sito il verbale esterno dell'incontro del 2026-11-17 con Miriade Srl, redatto da Carlo Nardin, poiché contiene decisioni già riprese nel Verbale Incontro #7 ed è quindi essenziale per garantire la continuità documentale. Giacomo Ravazzolo procederà infine alla stesura del verbale dell'incontro del 2026-12-03.

== Gestione del glossario, uniformità e denominazione del progetto

Giacomo Ravazzolo aggiorna il gruppo sullo stato del *Glossario*, comunicando di aver quasi completato l'inserimento dei nuovi termini. Nikola Miljanovic fa tuttavia notare l'assenza della sezione introduttiva con redattori, verificatori e destinazione d'uso, che Giacomo Ravazzolo si impegna a integrare. Viene poi affrontato il dubbio sul fatto di inserire il pedice $G$ anche all'interno dei verbali interni ed esterni: il team ritiene che tale marcatura sia più indicata per i documenti tecnici (come Norme di Progetto e Analisi dei Requisiti).

Su proposta di Nikola Miljanovic, il gruppo discute inoltre l'*uniformità delle sezioni comuni* presenti in più documenti (come lo «Scopo del prodotto» e i riferimenti bibliografici), concordando sulla necessità di mantenere allineati i contenuti trasversali in vista delle prossime consegne. Infine, a seguito di una verifica tra i materiali della proponente, la documentazione interna e le slide di presentazione dei capitolati del docente, il gruppo decide di adottare ufficialmente la denominazione «RareCare» per tutti i documenti d'ora in avanti.

#fonte_decisione([D19], [Aggiungere la sezione introduttiva del glossario.])

#fonte_decisione([D20], [Uniformare le sezioni comuni presenti nei documenti.])

#fonte_decisione([D21], [Addottare la denominazione RareCare nei documenti.])

== Stato dell'Analisi dei Requisiti in vista del Design Sprint

Carlo Nardin illustra lo stato di avanzamento dell'*Analisi dei Requisiti*, svolta insieme a Mattia Scomparin. Dopo essersi allineati con il lavoro impostato nello sprint precedente, gli analisti hanno scelto di concentrarsi sui casi d'uso più generici e sulla parte normativa, così da evitare di produrre materiale soggetto a possibili scarti in caso di modifiche future. Il gruppo attende il Design Sprint con Miriade Srl, previsto per il 2026-12-15, per ottenere conferme sulle ipotesi attuali e consolidare una base solida su cui dettagliare i requisiti nel prossimo sprint.

== Redazione e impostazione del Piano di Qualifica

Godwin Agbleze segnala l'assenza del *Piano di Qualifica*, un documento esterno fondamentale richiesto per la RTB che definisce gli obiettivi di qualità del prodotto e del processo, oltre alle modalità di verifica e validazione. Il gruppo concorda sulla necessità di redigere e impostare il documento a partire dal prossimo sprint.

#fonte_decisione([D22], [Redazione e impostazione del Piano di Qualifica in vista della RTB.])

== Uniformare i template documentali

Nikola Miljanovic evidenzia alcune incoerenze nella struttura della repository: alcuni documenti (come il Glossario) possiedono un proprio template dedicato, mentre altri (come le Norme di Progetto) riutilizzano direttamente il template dei verbali. Per favorire il riuso del codice ed evitare duplicazioni, Mattia Pasquato propone di definire un template generico comune nella root della repository e di creare una catena di importazione affinché i documenti con esigenze specifiche — come la tabella delle decisioni nei verbali — possano importarlo ed estenderlo. La proposta viene accolta positivamente dal team e tracciata nel Backlog per i prossimi interventi.

#fonte_decisione([D23], [Riorganizzare i template della repository adottando un template base comune da estendere tramite importazione per i documenti specifici.])

== Revisione delle milestone e gestione della chiusura dello Sprint 3

Il gruppo analizza le scadenze fissate per il mese di gennaio, rilevando la necessità di rivedere le *milestone di progetto* alla luce delle tempistiche ristrette e della chiusura aziendale di Miriade Srl per le festività natalizie. Per evitare di pianificare modifiche potenzialmente soggette a ulteriori variazioni, i partecipanti concordano di rimandare la revisione formale delle milestone alla riunione di retrospettiva, subito dopo aver raccolto i riscontri del Design Sprint.

Infine, per agevolare la gestione degli impegni lavorativi segnalati da Mattia Pasquato per la settimana successiva, il gruppo decide di estendere la durata dello Sprint 3 posticipandone la chiusura il 2026-12-20.

#fonte_decisione([D24], [Aggiornare la dashboard a seguito dell'estensione dello Sprint 3.])

#pagebreak()

= Tracciamento Azioni

#tabella_decisioni(
      (id: [D19], azioni: (
      (azione: [Aggiungere la sezione introduttiva del glossario], issue: [#issue(91)], ass: [Da definire], ver: [Da definire], scad: [Da definire]),
  )),
    (id: [D20], azioni: (
      (azione: [Uniformare le sezioni comuni presenti nei documenti], issue: [#issue(133)], ass: [Da definire], ver: [Da definire], scad: [Da definire]),
  )),
      (id: [D21], azioni: (
      (azione: [Addottare la denominazione RareCare nei documenti], issue: [#issue(147)], ass: [Da definire], ver: [Da definire], scad: [Da definire]),
  )),
  (id: [D22], azioni: (
      (azione: [Redazione e impostazione del Piano di Qualifica], issue: [#issue(144)], ass: [Da definire], ver: [Da definire], scad: [Da definire]),
  )),
  (id: [D23], azioni: (
      (azione: [Riorganizzare e uniformare i template documentali nella repository], issue: [#issue(131)], ass: [Da definire], ver: [Da definire], scad: [Da definire]),
  )),
    (id: [D24], azioni: (
      (azione: [Aggiornare la dashboard a seguito dell'estensione dello Sprint 3], issue: [#issue(148)], ass: [Da definire], ver: [Da definire], scad: [Da definire]),
  )),
)


= Tracciamento Decisioni Precedenti

#tabella_decisioni_precedenti(
  (id: [D11], azioni: (
      (azione: [Revisione flusso di versionamento documenti], issue: [#issue(93)], stato: [In Corso]),
  )),
  (id: [D16], azioni: (
      (azione: [Proseguimento della redazione del Piano di Progetto], issue: [#issue(123)], stato: [In Corso]),
  )),
  (id: [D17], azioni: (
      (azione: [Proseguire il documento Analisi dei Requisiti per integrare nuovi requisiti nel documento], issue: [#issue(122)], stato: [In Corso]),
      (azione: [Integrare le nuove decisioni nelle Norme di Progetto], issue: [#issue(118)], stato: [In Corso]),
  )),
  (id: [D18], azioni: (
      (azione: [Aggiornare la dashboard con i dati dello Sprint 2], issue: [#issue(124)], stato: [Completato]),
      (azione: [Integrare i nuovi termini nel Glossario], issue: [#issue(91)], stato: [In Corso]),
      (azione: [Redigere il Diario di Bordo del 2026-12-14], issue: [#issue(121)], stato: [In Corso]),
      (azione: [Adeguare la marcatura dei termini di glossario nei documenti], issue: [#issue(103)], stato: [In Corso]),
      (azione: [Aggiustamenti allo strumento di redazione documentale], issue: [#issue(120)], stato: [In Corso]),
  )),
)

*Prossimo incontro:* 2026-12-20 alle 09:00 su Google Meet.