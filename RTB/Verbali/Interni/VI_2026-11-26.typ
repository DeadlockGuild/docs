#import "../template.typ": *

#show: verbale.with(
  titolo: "Verbale Incontro #8",
  data: "2026-11-26",
  versione: "1.0.1",
  uso: "Interno",
  redattore: "Carlo Nardin",
  verificatore: ("Nikola Miljanovic", "Mattia Pasquato"),
  destinatari: ("Prof. Tullio Vardanega", "Prof. Riccardo Cardin"),
  riassunto: "Allineamento sullo stato dello Sprint 2 e della documentazione, regole di gestione del backlog e della Project Board, miglioramento del workflow GitHub e pianificazione dei prossimi incontri.",
  registro_modifiche: (
    ([1.0.1], [2026-12-14], [Godwin Agbleze], [Mattia Pasquato], [- Correzioni minori]),
    ([1.0.0], [2026-12-01], [Godwin Agbleze], [-], [- Approvazione del responsabile]),
    ([0.1.1], [2026-11-30], [Carlo Nardin], [Nikola Miljanovic], [- Correzioni minori]),
    ([0.1.0], [2026-11-27], [Carlo Nardin], [Nikola Miljanovic], [- Prima stesura]),
  ),
)

= Informazioni generali

== Luogo e data della riunione

- *Luogo*: Google Meet
- *Data*: 2026-11-26
- *Ora*: 18:30
- *Durata*: 1 ora

== Partecipanti

- Godwin Agbleze
- Nikola Miljanovic
- Carlo Nardin
- Mattia Pasquato
- Giacomo Ravazzolo
- Mattia Scomparin

= Ordine del giorno

+ Verifica dello stato di avanzamento dello Sprint 2 e dei documenti in lavorazione.
+ Regole operative su Glossario, Definition of Done, gestione del backlog e Project Board.
+ Proposta di miglioramento del workflow GitHub per la verifica locale del sito.
+ Calendario dei prossimi incontri esterni e organizzazione del periodo festivo.

= Discussione

== Stato di avanzamento dello Sprint 2 e documentazione

Il responsabile Godwin Agbleze apre la riunione esaminando sulla Project Board lo stato delle attività in corso nello Sprint 2:
- *Verbali*: è pronta per la verifica la prima stesura del verbale interno del 2026-11-18.
- *Studio servizi AWS e Analisi dei Requisiti*: il documento interno dedicato ai servizi AWS citati nel capitolato è ormai prossimo alla conclusione e verrà reso disponibile a tutto il team per prepararsi alla sessione di formazione tecnica. Sul fronte dell'Analisi dei Requisiti, gli analisti Giacomo Ravazzolo e Mattia Pasquato proseguono lo studio preliminare: gli incontri previsti con l'associazione e il Design Sprint permetteranno di approfondire il dominio e di consolidare il lavoro svolto finora.
- *Piano di Progetto e gestione dei rischi*: Godwin Agbleze mostra la struttura iniziale del Piano di Progetto. Sul tema dei rischi, il gruppo decide di inserire a inizio documento una lista codificata di rischi generali (legati a stime, comunicazione, impegni lavorativi/universitari e tecnologie), così da richiamarli in modo sintetico nelle retrospettive di sprint e aggiungerne di più specifici quando necessario.
- *Flusso di versionamento e Norme di Progetto*: Mattia Scomparin aggiorna il team sulle prove per automatizzare il versionamento, su cui resta da chiarire la gestione dei documenti incrementali; Carlo Nardin prosegue intanto la stesura delle Norme di Progetto.

Il gruppo discute poi l'indicazione del docente in merito al *Glossario*: poiché chi consulta un documento può leggerne anche una sola sezione, il pedice $G$ dovrà essere apposto a *ogni occorrenza* del termine e non soltanto alla prima. Andranno quindi aggiornati sia i riferimenti nei documenti già redatti sia la sezione introduttiva dedicata al Glossario.

#fonte_decisione([D13], [Applicare la marcatura dei termini del Glossario a ogni occorrenza nei documenti e aggiornare di conseguenza la relativa sezione introduttiva.])

== Organizzazione del Way of Working e della Project Board

Il gruppo affronta alcuni aspetti metodologici legati alla gestione delle task:
- *Definition of Done*: per affinare i criteri di completamento già seguiti dal gruppo e ridurre possibili ambiguità, si discute come strutturare in modo più esplicito la #emph[Definition of Done]. Il team concorda di evitare liste di controllo troppo dettagliate sulle singole issue — che finirebbero per guidare il verificatore compromettendone l'autonomia rispetto a chi redige il contenuto — e di formalizzare invece nelle Norme di Progetto la base di criteri generali valida per tutte le task, affiancabile solo da brevi indicazioni di contesto quando necessario. La versione aggiornata verrà valutata insieme a fine sprint.
- *Gestione delle nuove issue a sprint avviato*: viene stabilito un criterio condiviso per le attività che emergono durante lo sprint. Le task non urgenti vengono collocate in *Backlog* e possono essere spostate nello sprint corrente solo se un componente con il ruolo competente ha già terminato i propri compiti; le attività urgenti e rapide vengono inserite direttamente nello sprint se sostenibili senza ritardi; le attività urgenti ma onerose entrano nello sprint spostando in *Backlog* altre task meno prioritarie.
- *Campo «Ruolo» nella Project Board*: per rendere subito chiara la distribuzione dei carichi e agevolare la presa in carico delle task dal *Backlog*, si decide di aggiungere alle issue sulla Project Board un campo dedicato al *Ruolo* di competenza.

#fonte_decisione([D14], [Aggiungere il campo «Ruolo» alle issue nella Project Board.])

== Miglioramento del workflow GitHub per la verifica del sito

Nikola Miljanovic propone di modificare la GitHub Action eseguita all'apertura delle Pull Request affinché l'artefatto generato contenga l'intera directory `public` e non soltanto la sottocartella dei file PDF. Questa modifica permette a chi verifica di aprire direttamente in locale il file `index.html` e controllare l'intero sito documentale con maggiore facilità.

Il team condivide l'utilità della proposta e apre la relativa issue in *Backlog*, rimandandone l'assegnazione alla rotazione dei ruoli del prossimo sprint.

#fonte_decisione([D15], [Modificare la GitHub Action delle Pull Request per includere l'intera cartella public negli artefatti generati.])

== Prossimi incontri e periodo festivo

Viene riepilogato il calendario degli appuntamenti fissati per la settimana successiva:
- *Martedì 2026-12-01 (17:00 -- 18:00)*: incontro online con l'associazione Sanfilippo Fighters;
- *Giovedì 2026-12-03 (17:00 -- 18:00)*: sessione formativa sui servizi AWS con Miriade Srl.

Infine, per rispondere alla richiesta del committente di comunicare entro il 21 dicembre le modalità operative del gruppo durante le vacanze natalizie, il team svolge un primo confronto sulle disponibilità individuali e sugli impegni d'esame: al netto dei principali giorni festivi, il periodo verrà sfruttato per mantenere continuità sul progetto e portare avanti l'Analisi dei Requisiti in preparazione della RTB.

#pagebreak()

= Tracciamento Azioni

#tabella_decisioni(
  (id: [D13], azioni: (
      (azione: [Aggiornare i riferimenti ai termini del Glossario e la relativa sezione introduttiva nei documenti], issue: [#issue(103)], ass: [Da definire], ver: [Da definire], scad: [Da definire]),
  )),
  (id: [D14], azioni: (
      (azione: [Aggiungere il campo «Ruolo» alle issue nella Project Board], issue: [#issue(104)], ass: [Da definire], ver: [Da definire], scad: [Da definire]),
  )),
  (id: [D15], azioni: (
      (azione: [Modificare la GitHub Action delle Pull Request per includere l'intera cartella public negli artefatti generati], issue: [#issue(102)], ass: [Da definire], ver: [Da definire], scad: [Da definire]),
  )),
)

= Tracciamento Decisioni Precedenti

#tabella_decisioni_precedenti(
  (id: [D8], azioni: (
      (azione: [Creare documento di base interno per lo studio dei servizi AWS citati nel capitolato], issue: [#issue(87)], stato: [In Corso]),
  )),
  (id: [D9], azioni: (
      (azione: [Iniziare il documento Piano di Progetto], issue: [#issue(85)], stato: [In Corso]),
  )),
  (id: [D10], azioni: (
      (azione: [Continuare con l'Analisi dei Requisiti], issue: [#issue(89)], stato: [In Corso]),
      (azione: [Proseguire con le Norme di Progetto], issue: [#issue(88)], stato: [In Corso]),
  )),
  (id: [D11], azioni: (
      (azione: [Revisione flusso di versionamento documenti], issue: [#issue(93)], stato: [In Corso]),
  )),
  (id: [D12], azioni: (
      (azione: [Aggiornare dashboard per chiusura Sprint 1 e inizio Sprint 2], issue: [#issue(95)], stato: [Completato]),
      (azione: [Preparare Diario di Bordo per il 2026-11-23], issue: [#issue(84)], stato: [Completato]),
      (azione: [Preparare Diario di Bordo per il 2026-11-30], issue: [#issue(92)], stato: [In Corso]),
  )),
)

*Prossimo incontro:* 2026-12-03 alle 18:15 su Google Meet.
