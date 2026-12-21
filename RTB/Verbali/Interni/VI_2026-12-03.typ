#import "../template.typ": *

#show: verbale.with(
  titolo: "Verbale Incontro #9",
  data: "2026-12-03",
  versione: "0.1.2",
  uso: "Interno",
  redattore: "Giacomo Ravazzolo",
  verificatore: "Mattia Pasquato",
  destinatari: ("Prof. Tullio Vardanega", "Prof. Riccardo Cardin"),
  riassunto: "Retrospettiva e chiusura dello Sprint 2, verifica dello stato di avanzamento della documentazione e analisi delle proposte emerse dall'incontro con l'associazione Sanfilippo Fighters, pianificazione per lo Sprint 3.",
  registro_modifiche: (
    ([1.0.1], [2026-12-21], [Nikola Miljanovic], [Carlo Nardin], [- Correzioni minori]),
    ([1.0.0], [2026-12-21], [Nikola Miljanovic], [-], [- Approvazione del responsabile]),
    ([0.1.2], [2026-12-19], [Giacomo Ravazzolo], [Mattia Pasquato], [- Correzioni minori]),
    ([0.1.1], [2026-12-18], [Giacomo Ravazzolo], [Mattia Pasquato], [- Correzioni minori]),
    ([0.1.0], [2026-12-16], [Giacomo Ravazzolo], [Mattia Pasquato], [- Prima stesura]),
  ),
)

= Informazioni generali

== Luogo e data della riunione

- *Luogo*: Google Meet
- *Data*: 2026-12-03
- *Ora*: 18:00
- *Durata*: 2 ore

== Partecipanti

- Godwin Agbleze
- Nikola Miljanovic
- Carlo Nardin
- Mattia Pasquato
- Giacomo Ravazzolo
- Mattia Scomparin

= Ordine del giorno

+ Retrospettiva dello Sprint 2 e analisi delle criticità emerse
+ Stato di avanzamento del progetto
+ Consuntivo delle ore e chiusura dello Sprint 2
+ Confronto con l’associazione Sanfilippo Fighters e nuove proposte
+ Pianificazione dello Sprint 3 e definizione delle attività

= Discussione
==  Retrospettiva dello Sprint 2 e analisi delle criticità emerse

Il responsabile uscente Godwin Agbleze apre la riunione avviando la retrospettiva dello Sprint 2 e invita i membri del gruppo a esporre le difficoltà incontrate e le criticità emerse durante il lavoro svolto. Le principali criticità riscontrate sono:

- *Comunicazione con l’azienda proponente*: il gruppo ha riscontrato alcune difficoltà organizzative nel coordinare le disponibilità di tutti i componenti con le proposte dell’azienda proponente e con l’incontro con l’associazione Sanfilippo Fighters. In particolare, la formazione AWS inizialmente prevista per il 2026-12-03 è stata posticipata per esigenze della proponente, rendendo complesso individuare una nuova data compatibile per l’intero gruppo o per la maggior parte dei membri. Per evitare rallentamenti nei prossimi sprint, il gruppo si impegnerà a pianificare e concordare gli incontri con maggiore anticipo
- *Comunicazione interna al gruppo*: rispetto alla retrospettiva precedente sono stati fatti passi avanti e la comunicazione è migliorata permettendo una gestione più efficace delle issue e del progetto. Tuttavia il gruppo ha riconosciuto che permangono ancora margini di miglioramento e che comunicazioni più tempestive avrebbero aiutato a evitare ritardi e difficoltà.
- *Flusso di versionamento*: la proposta di Mattia Scomparin per l’automazione del flusso di versionamento ha comportato alcune problematiche per il verificatore richiedendo tempo e maggiore attenzione. Al momento la soluzione necessita ancora di alcune sistemazioni per essere completa e potrà essere integrata nella repository solo una volta perfezionata.

Nel complesso il gruppo riconosce che, a differenza della retrospettiva precedente, sono migliorate la granularità delle issue e il bilanciamento del carico di lavoro e dei ruoli consentendo di raggiungere gli obiettivi entro le scadenze e valutando positivamente il lavoro svolto.

#fonte_decisione([D16], [Continuare il documento Piano di progetto e applicare le correzioni decise nella retrospettiva.])


== Stato di avanzamento del progetto

In seguito il gruppo ha analizzato la board di progetto, per fare il punto della situazione sulle attività svolte fino ad ora:

- *Piano di progetto*: Godwin Agbleze ha presentato la prima stesura del documento, illustrandone l'introduzione e la struttura. Questa comprende una sezione iniziale dedicata ai rischi, che vengono poi richiamati nelle singole retrospettive qualora si siano manifestati, la retrospettiva dello Sprint 1 con la relativa analisi e le tabelle riepilogative di preventivo e consuntivo orario.
- *Analisi dei requisiti*: Mattia Pasquato e Giacomo Ravazzolo hanno presentato il documento aggiornato con la prima parte dei casi d'uso relativi all'accesso all'applicazione oltre a una tabella con la prima bozza dei requisiti funzionali, di qualità e di vincolo. Tale tabella potrà subire variazioni a seguito del workshop del 2026-12-15 con l'azienda proponente e la presidente dell'associazione Sanfilippo Fighters.
- *Norme di Progetto*: Carlo Nardin ha illustrato l'avanzamento del documento integrato con un'ampia aggiunta delle decisioni prese nelle riunioni precedenti ma non ancora formalizzate riguardanti la documentazione, la gestione della configurazione, i processi e il coordinamento.
- *Studio dei servizi AWS*: Mattia Pasquato e Giacomo Ravazzolo hanno condiviso il documento interno che descrive i servizi AWS citati nel capitolato. Il documento è stato redatto per fornire al gruppo una conoscenza di base in vista della formazione tenuta dall'azienda proponente.

#fonte_decisione([D17], [Proseguire la stesura e il perfezionamento dei documenti di progetto (Glossario, Analisi dei Requisiti, Norme di Progetto e Piano di Progetto).])

== Consuntivo delle ore e chiusura dello Sprint 2

Sulla dashboard viene poi registrato il consuntivo orario dello Sprint 2 (2026-11-19 – 2026-12-02), mettendo a confronto le ore stimate con quelle realmente svolte per ciascun ruolo (con Progettista e Programmatore a 0 ore, poiché sono figure non ancora coinvolte):

- *Responsabile* (Godwin Agbleze): 4 ore stimate, 3 ore effettive;
- *Amministratori* (Mattia Scomparin, Carlo Nardin): 10 ore stimate complessive, 5 ore
- effettive per Carlo Nardin e 4 ore effettive per Mattia Scomparin;
- *Analisti* (Giacomo Ravazzolo, Mattia Pasquato): 10 ore stimate complessive, 5 ore effettive per Giacomo Ravazzolo e 4 ore effettive per Mattia Pasquato (escludendo dal conteggio il tempo dedicato alla redazione del documento sui servizi AWS);
- *Verificatore* (Nikola Miljanovic): 4 ore stimate, 4 ore effettive.

Nel complesso, lo Sprint 2 totalizza 25 ore effettive a fronte di 28 ore stimate: il gruppo evidenzia un miglioramento nelle stime e nella gestione del preventivo, pur con un lieve rallentamento dovuto alle incertezze sui confronti con l'azienda, che hanno portato a procedere con cautela per evitare di dover rifare lavoro già impostato.

== Confronto con l'associazione Sanfilippo Fighters e nuove proposte

A seguito dell'incontro con l'associazione Sanfilippo Fighters, il gruppo ha discusso quanto emerso rilevando diverse incomprensioni e aspetti da chiarire. In particolare, le richieste e le idee condivise durante il confronto sembrano discostarsi in parte da quanto previsto nel capitolato e risultano rilevanti per l'analisi dei requisiti, generando alcune perplessità all'interno del gruppo. Tra i principali spunti e proposte emersi durante il confronto si evidenziano:

- *Ruolo del Care Navigator*: dalla lettura del capitolato il gruppo aveva compreso che la figura del Care Navigator fosse più diffusa e che il problema principale riguardasse solo la complessità organizzativa. È emerso invece che si tratta di una figura rara, di cui pochissimi caregiver dispongono. Di conseguenza, il carico organizzativo ricade quasi interamente sulle famiglie, rendendo fondamentale che l'applicazione funga da vera e propria guida per orientare i caregiver e metterli facilmente in contatto con i servizi di cui hanno bisogno semplificando la loro quotidianità.

- *Spazio di condivisione delle informazioni sul paziente*: è stata proposta un'area condivisa tra le diverse figure che ruotano attorno al paziente (come insegnanti, terapisti, babysitter) per scambiare informazioni utili alla sua gestione quotidiana, ad esempio brani musicali che lo aiutano a rilassarsi o con i quali comunica, abitudini.

- *Diario giornaliero condiviso*: è emersa l'idea di un diario consultabile e aggiornabile dai vari attori per registrare le attività svolte dal paziente (come quanto fatto a scuola o i farmaci assunti), così da tenere traccia degli eventi ed evitare di doversi affidare solo alla memoria

L'obiettivo del gruppo è utilizzare il workshop per fare chiarezza definitiva su questi punti, così da ridurre i dubbi, evitare rallentamenti e procedere in modo solido con la stesura dei requisiti.

==  Pianificazione dello Sprint 3 e definizione delle attività

Con la chiusura dello *Sprint 2* prende avvio lo Sprint 3, pianificato dal *2026-12-03* al *2026-12-16*. Applicando la rotazione dei ruoli e i correttivi emersi dalla retrospettiva, il gruppo ha definito la seguente assegnazione e stima oraria (per un totale di 25 ore complessive):

- *Responsabile*: Nikola Miljanovic (3 ore stimate);
- *Amministratori*: Giacomo Ravazzolo, Godwin Agbleze (10 ore stimate complessive);
- *Analisti*: Carlo Nardin, Mattia Scomparin (8 ore stimate complessive);
- *Verificatore*: Mattia Pasquato (4 ore stimate);
- *Progettista* e *Programmatore*: non assegnati in questo sprint (0 ore).

Le attività dello Sprint 3 si concentrano sulla prosecuzione e sul perfezionamento della documentazione di progetto, sulle attività legate al workshop di chiarimento con l'associazione e la proponente, e sulla gestione ordinaria del periodo, tra cui la redazione dei Diari di Bordo e l'organizzazione delle relative attività sulla Project Board.

#fonte_decisione([D18], [Chiudere lo Sprint 2 e avviare lo Sprint 3 secondo la pianificazione definita, aggiornando la dashboard e le attività sulla Project Board e proseguendo le attività di gestione del periodo e di documentazione.])

#pagebreak();

= Tracciamento Azioni

#tabella_decisioni(
  (id: [D16], azioni: (
      (azione: [Proseguimento della redazione del Piano di progetto], issue: [#issue(123)], ass: [Nikola Miljanovic], ver: [Mattia Pasquato], scad: [2026-12-16]),
  )),
  (id: [D17], azioni: (
      (azione: [Proseguire il documento Analisi dei requisiti per integrare nuovi requisiti nel documento], issue: [#issue(122)], ass: [Carlo Nardin, Mattia Scomparin], ver: [Mattia Pasquato], scad: [2026-12-16]),
      (azione: [Integrare le nuove decisioni nelle Norme di progetto], issue: [#issue(118)], ass: [Godwin Agbleze], ver: [Mattia Pasquato], scad: [2026-12-18]),
  )),
  (id: [D18], azioni: (
      (azione: [Aggiornare la dashboard con i dati dello sprint 2], issue: [#issue(124)], ass: [Giacomo Ravazzolo], ver: [Mattia Pasquato], scad: [2026-12-06]),
      (azione: [Integrare i nuovi termini nel Glossario], issue: [#issue(91)], ass: [Giacomo Ravazzolo], ver: [Mattia Pasquato], scad: [2026-12-13]),
      (azione: [Redigere il Diario di Bordo del 2026-12-14], issue: [#issue(121)], ass: [Giacomo Ravazzolo], ver: [Mattia Pasquato], scad: [2026-12-14]),
      (azione: [Adeguare la marcatura dei termini di glossario nei documenti], issue: [#issue(103)], ass: [Giacomo Ravazzolo], ver: [Mattia Pasquato], scad: [2026-12-14]),
      (azione: [Aggiustamenti allo strumento di redazione documentale], issue: [#issue(120)], ass: [Godwin Agbleze], ver: [Mattia Pasquato], scad: [2026-12-16]),
  )),
)

= Tracciamento Decisioni Precedenti

#tabella_decisioni_precedenti(
  (id: [D8], azioni: (
      (azione: [Creare documento di base interno per lo studio dei servizi AWS citati nel capitolato], issue: [#issue(87)], stato: [Completato]),
  )),
  (id: [D9], azioni: (
      (azione: [Iniziare il documento Piano di Progetto], issue: [#issue(85)], stato: [Completato]),
  )),
  (id: [D10], azioni: (
      (azione: [Continuare con l’Analisi dei Requisiti], issue: [#issue(89)], stato: [Completato]),
      (azione: [Proseguire con le Norme di Progetto], issue: [#issue(88)], stato: [Completato]),
  )),
  (id: [D11], azioni: (
      (azione: [Revisione flusso di versionamento documenti], issue: [#issue(93)], stato: [In Corso]),
  )),
  (id: [D12], azioni: (
      (azione: [Preparare Diario di Bordo per il 2026-11-30], issue: [#issue(92)], stato: [Completato]),
  )),
  (id: [D13], azioni: (
      (azione: [Aggiornare i riferimenti ai termini del Glossario e la relativa sezione introduttiva nei documenti], issue: [#issue(103)], stato: [Completato]),
  )),
  (id: [D14], azioni: (
      (azione: [Aggiungere il campo «Ruolo» alle issue nella Project Board], issue: [#issue(104)], stato: [Completato]),
  )),
  (id: [D15], azioni: (
      (azione: [Modificare la GitHub Action delle Pull Request per includere l’intera cartella public negli artefatti generati], issue: [#issue(102)], stato: [Completato]),
  )),
)

*Prossimo incontro:* 2026-12-10 alle 18:15 su Google Meet.
