#import "../template.typ": *

#show: verbale.with(
  titolo: "Verbale Incontro #12",
  data: "2026-12-22",
  versione: "0.1.0",
  uso: "Interno",
  redattore: "Mattia Scomparin",
  verificatore: "Carlo Nardin",
  destinatari: ("Prof. Tullio Vardanega", "Prof. Riccardo Cardin"),
  riassunto: "Incontro di allineamneto su quanto emerso nel Design Sprint con Miriade Srl del 2026-12-15: definizione di attori e componenti da implementare dell'applicazione. Variazioni nelle modalità di sviluppo dell'Analisi dei Requisiti.",
  registro_modifiche: (
    ([0.1.0], [2026-12-30], [Mattia Scomparin], [Carlo Nardin], [- Prima stesura])
  ),
)

= Informazioni generali

== Luogo e data della riunione

- *Luogo*: Google Meet
- *Data*: 2026-12-22
- *Ora*: 18:00
- *Durata*: 2 ore e 20 minuti

== Partecipanti

- Godwin Agbleze
- Nikola Miljanovic
- Carlo Nardin
- Mattia Pasquato
- Giacomo Ravazzolo
- Mattia Scomparin

= Ordine del giorno

+ Definizione della lista condivisa di utenti dell'applicazione
+ Definizione delle componenti da implementare e priorità delle stesse
+ Definizione delle modalità di sviluppo dell'Analisi dei Requisiti

= Discussione

== Definizione della lista condivisa di utenti dell'applicazione

La prima parte dell'incontro si è concentrata sul definire gli utenti che dovranno usufruire dell'applicazione oggetto del Capitolato, a partire da uno schema realizzato con la proponente Mirade Srl nel Design Sprint del 2026-12-15, rappresentante le persone e gli enti coinvolti in un caso di Sindrome di Sanfilippo.

Delle varie figure presenti, il gruppo ha deciso di mantenere le seguenti:
- *Paziente*: L'oggetto delle cure. Non figura tra i possibili utenti dell'applicazione in quanto spesso minorenne e sotto la tutela dei genitori. Viene comunque registrato come anagrafica per poter mettere in relazione tra loro gli altri utenti.
- *Caregiver*: Il destinatario principale dell'applicazione. Associato ad un paziente, ne gestisce le cure in relazione con gli altri utenti, che può associare al proprio paziente, rimuoverli o modificarne i permessi. Si è discusso della possibilità di mantenere più tipi di Caregiver all'interno dell'applicazione: il "principale", con tutti i permessi riguardo la gestione del paziente e delle cure, e uno "secondario", aggiunto dal "principale" con permessi di sola lettura. In quanto un sistema del genere introdurrebbe complessità, si è optato per discuterne anche con la proponente nell'incontro fissato per il 2027-01-07;
- *Care Navigator*: In quanto figura rara, bisogna prendere in considerazione il caso in cui un Caregiver ne disponga, e pure il caso contrario. Questo genererebbe ulteriore complessità sia nel prevedere flussi diversi in base alla presenza di tale figura, sia nella gestione degli accessi ai dati presenti nell'applicazione, in maniera non dissimile dall'avere più tipi di Caregiver. Per questo motivo, il gruppo ha deciso di tenerlo come possibilità, ma di discuterne sempre con la proponente;
- *Insegnante*: Avendo in carico il paziente durante l'orario scolastico, è apparso sensato includerlo tra gli utenti possibili dell'applicazione. Fornendo principalmente un canale preferenziale per le comunicazioni, permette di inviare al Caregiver aggiornamenti più tempestivi e meno dispersi sul paziente nel contesto scolastico e di ricevere note o raccomandazioni riguardo lo stato corrente paziente da parte del Caregiver;
- *Babysitter*\/*Infermiere*: Con una formazione di stampo socio-sanitario, potrebbe essere ingaggiato occuparsi del paziente in assenza del Caregiver. L'accesso all'applicazione fornirebbe una panoramica centralizzata sullo stato e le necessità del paziente;
- *Associazione di volontariato*: Inizialmente proposta dai rappresentanti dell'associazione Sanfilippo Fighters presenti al Design Sprint per tracciare le ore di prestazione fornite da liberi professionisti convenzionati con essa, questo impiego è stato decretato fuori dallo scope dell'applicazione. Ciononostante, la classe utente permane, ridotta funzionalmente ad una newsletter, con la possibilità di inviare aggiornamenti su, ad esempio, nuovi servizi forniti o prossimi eventi 

Le altre figure emerse, ovvero il *Medico* e l'*Assistente sociale* sono, invece, state scartate per una difficoltà pratica nel convincerle ad usufruire dell'applicazione: i primi in quanto spesso già in possesso di piattaforme personali a cui le funzionalità dell'applicazione si sovrapporrebbero, e i secondi in quanto pubblica amministrazione e a causa di tutti i processi burocratici che li coinvolgono. Rimane aperta la possibilità di creare dei template per le comunicazioni con tali figure, ad esempio una bozza di e-mail da riempire con i dati del paziente, in modo da agevolare le comunicazioni con essi.

Per ogni utente che il Caregiver associa al paziente che ha in carico, questi ne dovrà poi configurare i permessi. Considerato un onere troppo grande da ripetere per ogni singola aggiunta in modo coerente per ciascun ruolo, il gruppo ha deciso di adottare una serie di template di permessi, distinti per ruolo, a cui poi il Caregiver potrà andare ad apportare modifiche all'occorrenza.

== Definizione delle componenti da implementare e priorità delle stesse

La discussione passa poi alle funzionalità di alto livello che dovrebbe presentare l'applicazione, ognuna con una schermata dedicata all'interno dell'applicazione.

Sono state evidenziate le seguenti funzionalità principali:
- *Gestione documentale*: Sistema per gestire i documenti legati al paziente, con possibilità di ricerca e filtraggio per atttributi. Detto anche "fascicolo", viene organizzato dal Caregiver suddividendolo in cartelle arbitrarie, con la possibilità di aggiungere categorie trasversali alle stesse. Il Caregiver può vedere tutti i documenti presenti nel fascicolo e gestirne gli accessi, mentre gli altri utenti solo quelli che hanno aggiunto loro e quelli che il Caregiver decide di condividere loro. Rimozione e modifica sono prerogative del Caregiver, e ogni aggiunta deve essere approvata da questi, che provvederà poi a inserire i documenti nelle varie catelle. Ogni documento può disporre anche di metadati, gestiti dal Caregiver, che fungano da supporto alla categorizzazione dei documenti, con la possibilità, da valutare internamente, di farli suggerire da un'AI. Infine, il Caregiver può marcare un documento come "preferito", in modo da potervi accedere più rapidamente;
- *Gestione della rete di cura*: Sistema per gestire gli utenti collegati ad un paziente. Specifica del Caregiver, permette a questi di vedere tutti gli utenti associati al paziente che ha in carico. Queste associazioni sono dette collettivamente "rete di cura". Il Caregiver può aggiungere, rimuovere e modificare i permessi per ogni utente nella sua rete di cura, e vedere quali utenti rivestono quale ruolo al suo interno;
- *Messaggistica*: Sistema di messagistica istantanea per comunicazioni brevi. Ogni utente vi ha accesso e può scrivere ad un altro utente e ricevere messaggi, con annesse notifiche. Il Caregiver può scrivere a qualsiasi altro membro della sua rete di cura, mentre questi ultimi possono solo scrivere al Caregiver. Qualora un utente inviasse al Caregiver un documento, questi potrà decidere, tramite opzioni rapide, se aggiungerlo al fascicolo, avviandone la relativa procedura;
- *Promemoria e checklist*: Sistema di promemoria per eventi e attività da completare. Il Caregiver, in maniera simile ad un calendario elettronico, può creare dei promemoria, con la possibilità di controllare, tramite spunta, l'effettivo avvenimento dell'attività. Questi promemoria possono essere ripetuti nel tempo e sono sempre accompagnati da una notifica. La configurabilità del numero e delle tempistiche delle notifiche sono ancora in fase di discussione interna.

Oltre alle principali, sono state proposte delle funzionalità aggiuntive, che sono state ritenute secondarie:
- *Assistente AI*: Modello di AI con funzionalità RAG, interrogabile per rispondere a dubbi e quesiti sulla malattia o sulle procedure. Accessibile in ogni schermata dell'applicazione, le conversazioni non verrebbero salvate e verrebbero mantenute solo finché l'applicazione è aperta. Ritenuto secondario in quanto menzionato nel Capitolato ma non emerso durante il Design Sprint;
- *Note personali*: Pagina bianca in cui il un utente può segnarsi appunti, cose da ricordare che non rientrino nei promemoria. Funzionalità aggiuntiva emersa durante questo incontro, da valutare l'inclusione in base alle tempistiche delle funzionalità principali;
- *Gestione farmaci attivi*: Lista dei farmaci da somministrare al paziente in un dato periodo. Modificabile dal Caregiver e da chi ne ha i permessi, riporta tutti i farmaci che il paziente deve assumere e in quali dosaggi. Funge principalmente da promemoria. Nonostante si sia notato come possa portare a delle incoerenze, il gruppo ritiene possa essere una valida aggiunta, ma subordinata alle principali e da discutere con la proponente.

== Definizione delle modalità di sviluppo dell'Analisi dei Requisiti

In coda alla riunione, viene deciso come procedere con l'Analisi dei Requisiti a fronte delle decisioni prese. Il gruppo concorda nel posticipare ad un secondo momento l'analisi dei requisiti opzionali elencati nel Capitolato, concentrandosi sui temi, opzionali e non, concordati in questo incontro, dividendoli in macro-aree a grandi linee corrispondenti alle funzionalità dell'applicazione individuate.

#fonte_decisione(
  [D30], [Proseguire con l'Analisi dei Requisiti, analizzando le funzionalità decise in questo incontro.]
)

= Tracciamento Azioni

#tabella_decisioni(
  (id: [D30], azioni: (
    (azione: [Integrare i contenuti emersi nell'incontro del 2026-12-22 nell'Analisi dei Requisiti], issue: [#issue(155)], ass: [Godwin Agbleze, Nikola Miljanovic, Giacomo Ravazzolo], ver: [Carlo Nardin], scad: [2027-01-06]),
  )),
)

#pagebreak()

= Tracciamento Decisioni Precedenti

#tabella_decisioni_precedenti(
  (id: [D11], azioni: (
      (azione: [Revisione flusso di versionamento documenti], issue: [#issue(93)], stato: [In Corso]),
  )),
  (id: [D20], azioni: (
    (azione: [Uniformare le sezioni comuni presenti nei documenti], issue: [#issue(133)], stato: [In Attesa]),
  )),
  (id: [D21], azioni: (
    (azione: [Adottare la denominazione RareCare nei documenti], issue: [#issue(147)], stato: [In Corso]),
  )),
  (id: [D22], azioni: (
    (azione: [Redazione e impostazione del Piano di Qualifica], issue: [#issue(144)], stato: [In Corso]),
  )),
  (id: [D23], azioni: (
    (azione: [Riorganizzare e uniformare i template documentali nella repository], issue: [#issue(131)], stato: [In Attesa]),
  )),
  (id: [D24], azioni: (
    (azione: [Aggiornare la dashboard a seguito dell’estensione dello Sprint 3], issue: [#issue(148)], stato: [Completato]),
  )),
  (id: [D25], azioni: (
    (azione: [Aggiornare il Piano di Progetto con i nuovi rischi emersi in retrospettiva], issue: [#issue(157)], stato: [Completato]),
  )),
  (id: [D26], azioni: (
    (azione: [Proseguire con la stesura dell'Analisi dei Requisiti], issue: [#issue(155)], stato: [In Corso]),
  )),
  (id: [D27], azioni: (
    (azione: [Revisionare l'Analisi dei Requisiti tenendo conto delle nuove specifiche sui Casi d'Uso], issue: [#issue(163)], stato: [In Corso]),
  )),
  (id: [D28], azioni: (
    (azione: [Continuare il Piano di Progetto], issue: [#issue(157)], stato: [In Corso]),
  )),
  (id: [D29], azioni: (
    (azione: [Inviare e-mail a Miriade Srl per organizzare i prossimi incontri], issue: [#issue(154)], stato: [Completato]),
  )),
)

*Prossimo incontro:* 2026-12-27 alle 09:30 su Google Meet.
