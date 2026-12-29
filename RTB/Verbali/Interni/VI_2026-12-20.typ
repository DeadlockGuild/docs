#import "../template.typ": *

#show: verbale.with(
  titolo: "Verbale Incontro #11",
  data: "2026-12-20",
  versione: "0.1.0",
  uso: "Interno",
  redattore: "Mattia Scomparin",
  verificatore: "Carlo Nardin",
  destinatari: ("Prof. Tullio Vardanega", "Prof. Riccardo Cardin"),
  riassunto: "Retrospettiva e chiusura dello Sprint 3, revisione di scadenze e milestone a valle degli incontri con la proponente, pianificazione di Sprint 4 e incontri futuri con la proponente.",
  registro_modifiche: (
    ([0.1.0], [2026-12-27], [Scomparin Mattia], [Carlo Nardin], [- Prima stesura]),
    ([0.1.0], [2026-12-27], [Mattia Scomparin], [Carlo Nardin], [- Prima stesura]),
  ),
)

= Informazioni generali

== Luogo e data della riunione

- *Luogo*: Google Meet
- *Data*: 2026-12-20
- *Ora*: 09:30
- *Durata*: 2 ore e 30 minuti

== Partecipanti

- Godwin Agbleze
- Nikola Miljanovic
- Carlo Nardin
- Mattia Pasquato
- Giacomo Ravazzolo
- Mattia Scomparin

= Ordine del giorno

+ Gestione del lavoro durante la pausa natalizia
+ Retrospettiva dello Sprint 3 e analisi delle criticità emerse
+ Consuntivo orario e chiusura dello Sprint 3
+ Revisione milestone di progetto
+ Pianificazione dello Sprint 4 e definizione delle attività
+ Definizione dei prossimi impegni del gruppo con la proponente Miriade Srl

= Discussione

== Gestione del lavoro durante la pausa natalizia

Il gruppo ha iniziato concordando di continuare il lavoro sul progetto durante il periodo di pausa dalle lezioni, escludendo i giorni 24, 25 e 26 dicembre e il giorno 1 gennaio, ponendo l'obiettivo di arrivare al rientro con una proposta di requisiti da sottoporre a Emanuele Righetto, referente per Miriade Srl, per un confronto.

== Retrospettiva dello Sprint 3 e analisi delle criticità emerse

Il responsabile uscente Nikola Miljanovic prosegue poi avviando la retrospettiva dello Sprint 3, invitando i membri del gruppo ad esprimere eventuali criticità e difficoltà riscontrate.
Sono state riportate principalmente:

- *Sovraccarico del verificatore a fine Sprint*: È stato fatto notare come per questo Sprint si sia finiti per richiedere la verifica a ridosso della fine dello stesso, oberando di lavoro il verificatore negli ultimi giorni. Questo è stato riconosciuto come rischio organizzativo, in particolare riguardo alla possibilità di richieste di verifica corpose in fase di sviluppo. Il gruppo ha convenuto di cercare il più possibile di diluire le richieste di verifica all'interno dello Sprint, lasciando la libertà ai membri di fissare eventuali scadenze intermedie per le proprie task o parti delle stesse.
- *Dipendenze interpersonali e attesa*: È stato riscontrato tra gli analisti un caso di attesa passiva: uno dei due si era proposto di scandagliare il Capitolato per trovare aree analizzabili che non andassero a sovrapporsi con i temi da trattare nel Design Sprint con Miriade Srl del 2026-12-15, e l'altro ha deciso di aspettare una notizia da questi. Il secondo Analista, però, passato un po' di tempo senza ricevere aggiornamenti, non ha preso l'iniziativa di contattare il collega o di prendere in mano il Capitolato e ricercare anch'egli aree analizzabili. Ciò ha portato il primo Analista ad addossarsi tutto il lavoro di analisi di ciò che ha trovato, confidando nella proattività del collega. Tale situazione rimarca i problemi di comunicazione riscontrati nello Sprint 1, che, seppur migliorati nello Sprint 2, rimangono ancora presenti nel gruppo.

#fonte_decisione(
  [D25], [Aggiungere al Piano di Progetto come rischio organizzativo la possibilità di caricare eccessivamente di lavoro i verificatori.],
)

== Consuntivo orario e chiusura dello Sprint 3

L'incontro prosegue con l'aggiornamento della dashboard, registrando il consuntivo orario dello Sprint 3 (2026-12-03 - 2026-12-20) e confrontando le stime con il lavoro effettivo svolto da ciascun ruolo. Rimangono ancora esclusi i ruoli di Programmatore e Progettista.

- *Responsabile* (Nikola Miljanovic): 3 ore stimate, 2 ore effettive;
- *Amministratori* (Godwin Agbleze, Giacomo Ravazzolo): 10 ore stimate complessive, 2 ore effettive per Godwin Agbleze e 5 ore effettive per Giacomo Ravazzolo (7 totali);
- *Analisti* (Carlo Nardin, Mattia Scomparin): 8 ore stimate complessive, 4 ore effettive per Carlo Nardin, 1 ora effettiva per Mattia Scomparin (5 totali);
- *Verificatore* (Mattia Pasquato): 4 ore stimate, 4 ore effettive.

Nel complesso, lo Sprint 3 totalizza 18 ore effettive a fronte di 25 ore stimate. La stima si è rivelata eccessiva: il Design Sprint ha avuto un impatto frenante sulle attività, soprattutto di analisi, per il timore di fare del lavoro che sarebbe stato scartato a valle di nuovi sviluppi dal confronto con la proponente, e ha causato una sovrastima della mole di lavoro realizzabile prima dello stesso. L'aver allungato lo Sprint, chiudendolo il 2026-12-20 anziché il 2026-12-17, ha permesso di elaborare gli argomenti emersi nel Design Sprint, anche se non completamente, lasciando comunque il gruppo disallineato sulla direzione del progetto, e la mancata comunicazione tra analisti ha causato uno scostamento sostanziale del monte ore. Per quanto riguarda gli amministratori, una suddivisione apparentemente equa delle task si è rivelata più onerosa per uno rispetto che per l'altro, causando la discrepanza nella rendicontazione.

== Revisione milestone di progetto

A fronte dei rallentamenti causati dal Design Sprint, il gruppo ha deciso di rivedere le milestone di progetto, in quanto incompatibili con le tempistiche necessarie a soddisfarle. Le milestone di presentazione e confronto con la proponente dei requisiti sono state spostate a gennaio: la presentazione del primo lotto di requisiti è scalata al 2027-01-08 (era 2026-12-18), mentre la presentazione dei requisiti completi al 2027-01-21 (era 2027-01-15). Le milestone successive sono rimaste invariate, però il gruppo si riserva di valutare ulteriori cambiamenti in base all'andamento dello Sprint.

== Pianificazione dello Sprint 4 e definizione delle attività

Con la chiusura, Sprint 3 lascia il posto allo Sprint 4, pianificato dal 2026-12-21 al 2027-01-07. Applicando la rotazione dei ruoli e i correttivi emersi nella retrospettiva, il gruppo ha definito la seguente assegnazione e stima oraria (per un totale di 37 ore complessive):

- *Responsabile*: Mattia Pasquato (2 ore stimate);
- *Amministratore*: Mattia Scomparin (5 ore stimate);
- *Analisti*: Godwin Agbleze, Nikola Miljanovic e Giacomo Ravazzolo (20 ore stimate complessive);
- *Verificatore*: Carlo Nardin (10 ore stimate);
- *Progettista* e *Programmatore*: non assegnati in questo Sprint (0 ore).

Le attività si concentreranno nell'espandere l'Analisi dei Requisiti in base a ciò che verrà deciso nell'incontro interno pianificato per il *2026-12-22*, con lo scopo di discutere i punti emersi dal Design Sprint e allineare i membri del gruppo sulla direzione del progetto. Inoltre, sarà necessario rivedere i Casi d'Uso già redatti per applicare correzioni in base alla variazione delle specifiche segnalata dal prof. Cardin. Ovviamente, non verranno tralasciati i documenti di progetto, quali Glossario, Norme di Progetto e Piano di Progetto, che continueranno a venire aggiornati. Verrà, infine, avviato il documento Piano di Qualifica, a carico dei verificatori.

#fonte_decisione(
  [D26], [Proseguire con l'Analisi dei Requisiti.]
)
#fonte_decisione(
  [D27], [Correggere Casi d'Uso in base alle nuove specifiche.]
)
#fonte_decisione(
  [D28], [Proseguire con la stesura di Glossario, Norme di Progetto e Piano di Progetto se e quando necessario.]
)
#fonte_decisione(
  [D29], [Iniziare il documento Piano di Qualifica.]
)


== Definizione dei prossimi impegni del gruppo con la proponente Miriade Srl

Il responsabile entrate Mattia Pasquato, d'accordo con il gruppo, decide di contattare Miriade Srl già il giorno successivo (2026-12-21) per richiedere un colloquio di confronto sui requisiti prodotti durante il periodo natalizio, puntando ad ottenerlo il prima possibile, idealmente il 2027-01-07 o il 2027-01-08 appena la proponente rientra dalle ferie natalizie. Viene anche preventivato un incontro coincidente con la seconda milestone di presentazione dei requisiti (2027-01-21), a seguito di: una raffinazione dei requisiti già presentati, un confronto con il prof. Cardin riguardo la conformità dei requisiti analizzati e il completamento dell'Analisi dei Requisiti tenendo da conto i due riscontri precedenti.

#fonte_decisione(
  [D30], [Mandare e-mail a Miriade Srl per pianificare l'incontro di confronto sui requisiti analizzati.]
)

= Tracciamento Azioni

#tabella_decisioni(
  (id: [D25], azioni: (
    (azione: [Proseguire con la redazione del Piano di Progetto], issue: [#issue(157)], ass: [Mattia Pasquato], ver: [Carlo Nardin], scad: [Da definire]),
  )),
  (id: [D26], azioni: (
    (azione: [Proseguire con la stesura dell'Analisi dei Requisiti], issue: [#issue(155)], ass: [Da definire], ver: [Carlo Nardin], scad: [2027-01-06]),
  )),
  (id: [D27], azioni: (
    (azione: [Revisionare l'Analisi dei Requisiti tenendo di conto delle nuove specifiche riguardo i Casi d'Uso], issue: [Da definire], ass: [Da definire], ver: [Carlo Nardin], scad: [2027-01-06]),
  )),
  (id: [D28], azioni: (
    (azione: [Continuare il Piano di Progetto], issue: [#issue(157)], ass: [Mattia Pasquato], ver: [Carlo Nardin], scad: [2027-01-06]),
    (azione: [Aggiungere alle Norme di Progetto i modi di impiego degli strumenti di Intelligenza Artificiale], issue: [Da definire], ass: [da definire], ver: [Da definire], scad: [Da definire]),
  )),
  (id: [D29], azioni: (
    (azione: [Redazione e impostazione Piano di Qualifica], issue: [#issue(144)], ass: [Da definire], ver: [Da definire], scad: [2027-01-06]),
  )),
  (id: [D30], azioni: (
    (azione: [Inviare e-mail a Miriade Srl per organizzare i prossimi incontri], issue: [#issue(154)], ass: [Mattia Pasquato], ver: [-], scad: [2026-12-21]),
  )),
)

= Tracciamento Decisioni Precedenti

#tabella_decisioni_precedenti(
  (id: [D11], azioni: (
    (azione: [Revisione flusso di versionamento documenti], issue: [#issue(93)], stato: [In Corso]),
  )),
  (id: [D16], azioni: (
    (azione: [Proseguimento della redazione del Piano di Progetto], issue: [#issue(123)], stato: [Completato]),
  )),
  (id: [D17], azioni: (
    (azione: [Proseguire il documento Analisi dei Requisiti per integrare nuovi requisiti nel documento], issue: [#issue(122)], stato: [Completato]),
    (azione: [Integrare le nuove decisioni nelle Norme di Progetto], issue: [#issue(118)], stato: [Completato]),
  )),
  (id: [D18], azioni: (
    (azione: [Integrare i nuovi termini nel Glossario], issue: [#issue(91)], stato: [Completato]),
    (azione: [Redigere il Diario di Bordo del 2026-12-14], issue: [#issue(121)], stato: [Completato]),
    (azione: [Adeguare la marcatura dei termini di glossario nei documenti], issue: [#issue(103)], stato: [Completato]),
    (azione: [Aggiustamenti allo strumento di redazione documentale], issue: [#issue(120)], stato: [Completato]),
  )),
  (id: [D19], azioni: (
    (azione: [Aggiungere la sezione introduttiva del glossario], issue: [#issue(91)], stato: [Completato]),
  )),
  (id: [D20], azioni: (
    (azione: [Uniformare le sezioni comuni presenti nei documenti], issue: [#issue(133)], stato: [Da fare - Priorità bassa]),
  )),
  (id: [D21], azioni: (
    (azione: [Adottare la denominazione RareCare nei documenti], issue: [#issue(147)], stato: [In Corso]),
  )),
  (id: [D22], azioni: (
    (azione: [Redazione e impostazione del Piano di Qualifica], issue: [#issue(144)], stato: [In Corso]),
  )),
  (id: [D23], azioni: (
    (azione: [Riorganizzare e uniformare i template documentali nella repository], issue: [#issue(131)], stato: [In Corso]),
  )),
  (id: [D24], azioni: (
    (azione: [Aggiornare la dashboard a seguito dell’estensione dello Sprint 3], issue: [#issue(148)], stato: [In Corso]),
  ))
)

*Prossimo incontro:* 2026-12-22 alle 09:30 su Google Meet.
