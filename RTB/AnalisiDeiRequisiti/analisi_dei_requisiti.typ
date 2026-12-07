#set text(lang: "it", font: ("Atkinson Hyperlegible Next", "Liberation Sans"), weight: 400)
#show strong: set text(font: "Atkinson Hyperlegible Next", weight: 700)
#set page(margin: (x: 2.5cm, y: 2.5cm))
#set heading(numbering: "1.")
#set par(justify: true)
#set list(marker: [•])
#show link: it => text(fill: rgb("#c85815"), weight: "bold")[#it]

// Funzione di utilità per indicare i termini presenti nel Glossario
#let g(term) = [#term#sub[*G*]]

#align(center)[
  #v(1cm)

  #figure(image("../../assets/logo_nobg.png", width: 35%), outlined: false, numbering: none)
  #v(0.5cm)
  #text(size: 14pt, weight: "bold")[UNIVERSITÀ DEGLI STUDI DI PADOVA] \
  #text(size: 12pt)[Corso di Laurea in Informatica] \
  #text(size: 12pt)[Ingegneria del Software -- A.A. 2026/2027]
  
  #v(1.2cm)
  #line(length: 100%, stroke: 1.5pt + rgb("#c85815"))
  #v(1.2cm)
  
  #text(size: 28pt, font: "Montserrat", weight: 800, fill: rgb("#c85815"))[Analisi dei Requisiti] \
  #v(0.5cm)
  #text(size: 14pt)[Data: 2026-12-07] \
  #text(size: 14pt)[Versione: 0.3.2]
  
  #v(1.5cm)
  #grid(
    columns: (1fr, 1fr),
    align: (right, left),
    inset: (x: 10pt, y: 5pt),
    row-gutter: 0.7em,
    text(weight: "bold")[Uso:], [Esterno],
    text(weight: "bold")[Redattori:], [Godwin Agbleze \ Carlo Nardin \ Mattia Pasquato \ Giacomo Ravazzolo],
    text(weight: "bold")[Verificatori:], [Mattia Scomparin \ Nikola Miljanovic \ Mattia Pasquato],
    text(weight: "bold")[Destinatari:], [Prof. Tullio Vardanega \ Prof. Riccardo Cardin \ Miriade Srl],
  )
  
  #v(1.0cm)
  #line(length: 100%, stroke: 1.5pt + rgb("#c85815"))
  #v(1.0cm)
]

#pagebreak(weak: true)

#set page(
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


#heading([Registro delle modifiche], numbering: none, outlined: false)
#text(
  size: 10pt,
  table(
    columns: (0.7fr, 1.5fr, 2fr, 2fr, 4fr),
    align: horizon + left,
    table.header([*Ver.*], [*Data*], [*Redattore*], [*Verificatore*], [*Descrizione*]),
    [0.3.2], [2026-12-07], [Godwin Agbleze], [Mattia Pasquato], [- Aggiornamento percorsi logo],
    [0.3.1], [2026-12-03], [Giacomo Ravazzolo], [Nikola Miljanovic], [- Correzioni minori],
    [0.3.0], [2026-12-02], [Giacomo Ravazzolo], [Nikola Miljanovic], [
    - Redazione dell’introduzione e degli attori della sezione 3 
    - Scrittura dei casi d’uso da UC1 a UC20],
    [0.2.0], [2026-11-28], [Mattia Pasquato], [Nikola Miljanovic], [- Stesura dei requisiti funzionali, di qualità e di vincolo; aggiunta dell'amministratore di sistema tra gli utenti],
    [0.1.1], [2026-11-20], [Carlo Nardin], [Mattia Scomparin], [- Correzioni varie: Termini glossario e formattazione testo],
    [0.1.0], [2026-11-18], [Carlo Nardin \ Godwin Agbleze], [Mattia Scomparin], [- Introduzione, descrizione generale del prodotto e impostazione della struttura per i requisiti]
  )
)

#pagebreak(weak: true)


#show outline.entry.where(level: 1): it => {
  v(12pt, weak: true)
  strong(it)
}
#outline(title: [Indice], indent: auto)
#pagebreak()

#outline(
    title: [Elenco delle immagini],
    target: figure.where(kind: image),
  )
#pagebreak()

= Introduzione

== Scopo del documento
Il presente documento di _Analisi dei Requisiti_ ha lo scopo di definire e strutturare i bisogni espressi dalla proponente *Miriade Srl* per il progetto *RareCare Navigator* (#g[Capitolato] C5), traducendoli in requisiti software chiari, classificati e tracciabili.

L'obiettivo del documento è duplice:
- fornire un punto di riferimento condiviso tra il gruppo *DeadlockGuild*, l'azienda proponente e i committenti (*Prof. Tullio Vardanega* e *Prof. Riccardo Cardin*) in merito alle capacità attese dal sistema;
- costituire la base conoscitiva su cui fondare le successive attività di progettazione architetturale, sviluppo e validazione del prodotto fino alla revisione #g[RTB] (_Requirements and Technology Baseline_) e al collaudo finale.

== Scopo del prodotto
*RareCare Navigator* è una piattaforma digitale e multipiattaforma dotata di un assistente virtuale basato su #g[Intelligenza Artificiale], ideata per supportare la gestione quotidiana delle malattie rare e ad alta complessità assistenziale. In particolare, il progetto si concentra inizialmente sulla *#g[Sindrome di Sanfilippo]* (Mucopolisaccaridosi di tipo III), una patologia neurodegenerativa progressiva che comporta una perdita graduale delle capacità cognitive, motorie e relazionali.

Allo stato attuale (situazione _AS-IS_), le famiglie dei pazienti affrontano un forte isolamento e una marcata frammentazione dei servizi, trovandosi a dover coordinare autonomamente le comunicazioni e la documentazione tra centri clinici specialistici, pediatri, terapisti, istituti scolastici, servizi sociali ed enti amministrativi. Ciò genera un pesante carico organizzativo ed emotivo sui #g[Caregiver].

Il prodotto mira a trasformare questo scenario in un percorso assistenziale coordinato e accessibile (situazione _TO-BE_), affiancando e potenziando la figura umana del *#g[Care Navigator]* (con funzioni di _case manager_). La piattaforma agisce quindi come connettore tecnologico e punto di riferimento stabile, centralizzando in sicurezza documenti, scadenze, checklist operative e comunicazioni tra tutti gli attori della rete di cura.

== Glossario
Per evitare ambiguità interpretative dovute all'uso del linguaggio naturale e alla specificità dei termini clinici, normativi e tecnologici del dominio, il gruppo affianca al presente documento un _Glossario_ esterno. Tutti i vocaboli e gli acronimi definiti all'interno del _Glossario_ sono indicati nel testo, alla loro prima occorrenza significativa, in corsivo e contrassegnati dal pedice $G$ (ad esempio: #g[Disease Pack]).

== Maturità e miglioramenti del documento
Il presente documento è soggetto a un processo di redazione incrementale e a spirale: non va quindi considerato definitivo fino al consolidamento delle relative #g[Baseline], ma evolve progressivamente con l'approfondimento del dominio applicativo e con i confronti periodici tra il gruppo *DeadlockGuild* e la proponente *Miriade Srl*.

Ogni variazione, aggiunta o affinamento dei _Casi d'Uso_ e dei requisiti viene tracciato tramite il sistema di versionamento e riportato nel _Registro delle modifiche_, al fine di mantenere la coerenza e la tracciabilità del documento lungo tutto il ciclo di sviluppo fino alla revisione RTB e al collaudo finale.

== Riferimenti

=== Riferimenti normativi
- *Norme di Progetto* \
  #link("https://deadlockguild.github.io/docs/pdf/RTB/NormeDiProgetto/norme_di_progetto.pdf")
- *Regolamento del progetto didattico* (ultimo accesso: 2026-11-18) \
  #link("https://www.math.unipd.it/~tullio/IS-1/2026/Dispense/PD1.pdf")
- *Capitolato d'appalto C5 -- RareCare: Piattaforma AI per la raccolta dati e il supporto decisionale nelle malattie rare*, Miriade Srl (ultimo accesso: 2026-11-18) \
  #link("https://www.math.unipd.it/~tullio/IS-1/2026/Progetto/C5-RareCare.pdf")
- *Verbale esterno del 2026-10-23* \
  #link("https://deadlockguild.github.io/docs/pdf/Candidatura/Verbali/Esterni/VE_Miriade_2026-10-23.pdf")

- *Regolamento Generale sulla Protezione dei Dati -- #g[GDPR] (Regolamento UE 2016/679)* (ultimo accesso: 2026-11-18) \
  #link("https://eur-lex.europa.eu/eli/reg/2016/679/oj")

=== Riferimenti informativi
- *Glossario* \
  #link("https://deadlockguild.github.io/docs/pdf/RTB/Glossario/glossario.pdf")
- *T05 -- Analisi dei Requisiti* (ultimo accesso: 2026-11-18) \
  #link("https://www.math.unipd.it/~tullio/IS-1/2026/Dispense/T05.pdf")
- *P2 -- I Diagrammi dei Casi d'Uso* (ultimo accesso: 2026-11-18) \
  #link("https://www.math.unipd.it/~rcardin/swea/2022/Diagrammi%20Use%20Case.pdf")


#pagebreak()


= Descrizione del prodotto

== Obiettivi del prodotto
Il progetto *RareCare Navigator* si pone l'obiettivo di ridurre il divario informativo e organizzativo che grava sulle famiglie colpite da patologie rare, perseguendo cinque finalità principali:
1. *Orientamento continuo e affidabile*: guidare familiari e operatori nella comprensione dei protocolli sanitari, delle pratiche burocratiche e dei diritti/benefici di legge, rendendo accessibili informazioni complesse.
2. *Coordinamento sicuro della rete di cura*: mettere in comunicazione strutturata la famiglia, il Care Navigator, i professionisti sanitari e gli enti coinvolti, garantendo che ciascun soggetto acceda esclusivamente ai dati pertinenti al proprio ruolo e autorizzati per lo specifico paziente.
3. *Gestione proattiva di attività e scadenze*: accompagnare il percorso assistenziale attraverso una timeline clinica e checklist dinamiche adattate alla fase della patologia, prevenendo dimenticanze su visite, esami, terapie e rinnovi amministrativi o scolastici (#g[PAI], #g[PEI], invalidità).
4. *Supporto decisionale basato su fonti verificate*: impiegare modelli di #g[LLM] e architetture #g[RAG] per estrarre informazioni da documentazione clinica e normativa già validata, mantenendo sempre il controllo e la conferma finale in capo all'essere umano.
5. *Riusabilità ed estendibilità del sistema*: disaccoppiare il nucleo applicativo della piattaforma dalle specificità della singola malattia rara attraverso un modello a plugin (#g[Disease Pack]), così da permettere l'adozione futura della piattaforma per altre patologie senza intervenire sul codice del _core_.

== Funzionalità e vincoli del prodotto

=== Macro-funzionalità del prodotto
La piattaforma si articola nelle seguenti macro-aree funzionali:
- *Hub di Coordinamento e Rete Integrata di Comunicazione*: ambiente collaborativo con controllo granulare dei permessi (basato su ruolo, relazione con il paziente e visibilità del singolo documento) per connettere gli attori associati al paziente e consentire lo scambio diretto di messaggi e documentazione.
- *#g[Fascicolo Digitale] e #g[Document Repository]*: archivio cifrato per il caricamento, il versionamento, la conservazione e la condivisione controllata di referti medici, piani terapeutici (PAI), piani educativi (PEI) e certificazioni amministrative.
- *#g[Smart Checklist] e Timeline di Cura*: rappresentazione cronologica del percorso assistenziale e generazione di liste di attività (_to-do list_) legate alla fase clinica in cui si trova il paziente, basate sui template del Disease Pack e soggette a validazione umana.
- *Motore di Workflow, Scadenze e Notifiche*: registrazione delle scadenze cliniche e burocratiche con pianificazione automatica di promemoria inviati tramite notifiche push ed e-mail, ed eventuale segnalazione al Care Navigator in caso di mancato completamento.
- *Assistente Conversazionale RAG (_Care Navigator AI Assistant_)*: chat interattiva in linguaggio naturale che risponde a quesiti clinico-informativi e amministrativi attingendo esclusivamente alla base di conoscenza validata del Disease Pack, citando le fonti utilizzate, dichiarando i propri limiti quando l'informazione non è disponibile e astenendosi da qualsiasi decisione medica.
- *Architettura Modulare a Disease Pack*: gestione di pacchetti configurativi e documentali specifici per patologia (contenenti fasi della malattia, template di checklist e scadenze, documenti validati per il RAG, vocabolari clinici e istruzioni di contesto per l'assistente).
- *Funzionalità evolutive e opzionali*:
  - estrazione automatica di entità cliniche e scadenze da note testuali o vocali tramite tecniche #g[NLP] / #g[NER] e sintesi di checklist dai piani PAI/PEI, sempre subordinate a revisione e conferma umana;
  - modulo di *mappatura geospaziale* dei centri clinici e dei servizi territoriali (primo requisito opzionale per priorità);
  - *assistente vocale (_Voice Bot_)* per l'interazione a mani libere in mobilità o emergenza (secondo requisito opzionale per priorità);
  - *analisi predittiva dei bisogni* tramite modelli di #g[Machine Learning] (terzo requisito opzionale per priorità).

=== Vincoli generali del prodotto
Lo sviluppo e il funzionamento del sistema sono soggetti ai seguenti vincoli principali:
- *Protezione dei dati sanitari e conformità normativa*: il sistema tratta categorie particolari di dati personali (dati relativi alla salute, inclusi quelli di minori, art. 9 GDPR) e deve rispettare i principi di #g[Privacy by Design] e #g[Privacy by Default], la gestione esplicita e revocabile dei consensi, il tracciamento immutabile degli accessi (#g[Audit log]) e la residenza dei dati nell'Unione Europea.
- *Assenza di autonomia decisionale medica dell'IA*: per vincolo normativo e di sicurezza del paziente, l'intelligenza artificiale non può prendere decisioni cliniche autonome; ogni suggerimento, checklist o dato estratto dall'IA richiede un'esplicita approvazione umana prima di diventare effettivo.
- *Perimetro del dominio e validazione delle fonti*: per l'intero progetto viene realizzato esclusivamente il Disease Pack relativo alla Sindrome di Sanfilippo, i cui contenuti documentali sono forniti già validati dall'associazione *Sanfilippo Fighters*.
- *Assenza di dati reali in fase di sviluppo e test*: non è previsto l'utilizzo di dati appartenenti a pazienti reali; tutte le attività di sviluppo e verifica si basano su dati fittizi (#g[Mock data]).
- *Scelte tecnologiche e infrastrutturali*: le tecnologie indicate nel capitolato (stack cloud #g[AWS], #g[Flutter], #g[Amazon Bedrock], #g[AWS Cognito]) rappresentano raccomandazioni non vincolanti da cui il gruppo può discostarsi motivando le proprie scelte. La proponente mette a disposizione account AWS con permessi controllati e limiti settimanali sul consumo di token dei modelli linguistici.

== Utenti e loro caratteristiche
Il sistema si rivolge a una rete eterogenea di attori che ruotano attorno al paziente. La definizione puntuale dei profili e la scelta tra un account unico per nucleo familiare o profili separati verranno consolidate durante il *#g[Design Sprint]*; nella fase attuale si individuano le seguenti figure di riferimento:
- *Paziente / Famiglia (Caregiver)*: è l'utente primario della piattaforma. Spesso opera in condizioni di forte stress emotivo e carico organizzativo; necessita quindi di un'interfaccia empatica, accessibile e a basso sforzo cognitivo. Gestisce il fascicolo del paziente, consulta la timeline, le checklist e l'assistente virtuale, inserisce scadenze e controlla in modo granulare quali documenti condividere con gli altri attori.
- *Care Navigator*: figura di riferimento umano (#g[case manager]) che accompagna e coordina la famiglia lungo il percorso assistenziale. Utilizza la piattaforma per monitorare l'avanzamento delle attività, supportare l'aggiornamento delle fasi e ricevere segnalazioni sulle scadenze non portate a termine.
- *Professionista sanitario (es. medico, pediatra, terapista)*: consulta e carica la documentazione clinica di propria competenza relativa ai pazienti che ha in carico (quali gli esami richiesti e i referti esplicitamente condivisi dalla famiglia). Non ha facoltà di modificare il Disease Pack.
- *Struttura clinica / Centro specialistico*: ente sanitario coinvolto nella presa in carico del paziente, abilitato a validare e confermare le tappe e le checklist proposte dal sistema per le diverse fasi della patologia.
- *Ente pubblico o scolastico (es. scuola, servizi sociali)*: attore esterno della rete di cura (come un dirigente scolastico o docente referente per il PEI) che accede in sola consultazione ai soli documenti amministrativi o educativi che la famiglia ha scelto esplicitamente di condividere.
- *Amministratore di sistema*: figura tecnica, ricoperta durante il progetto dal gruppo di sviluppo, che carica e mantiene i Disease Pack e gli eventuali dati di configurazione della piattaforma (come l'elenco delle strutture del modulo geospaziale). È l'unico attore autorizzato a modificare i Disease Pack.


#pagebreak()

= Casi d'Uso
== Introduzione
Questa sezione descrive i casi d'uso individuati per il progetto *RareCare Navigator* dal gruppo *DeadlockGuild*. Le fonti da cui sono stati ricavati sono:
- il capitolato d'appalto proposto da *Miriade Srl*;
- il workshop con la proponente e con l'associazione *Sanfilippo Fighters*;
- le riunioni sostenute con la proponente.

Ogni #g[caso d'uso] è identificato in modo univoco dalla sigla UC seguita da un numero progressivo, a cui segue un titolo che ne sintetizza lo scopo (ad esempio UC1 - Registrazione). Ogni #g[caso d'uso] è descritto attraverso le seguenti informazioni:

- *#g[Attore] principale:* l'#g[attore] che avvia attivamente l'interazione con il sistema per raggiungere un proprio obiettivo, dando inizio allo scenario principale.
- *Attori secondari:* attori (utenti o sistemi esterni) coinvolti nel #g[caso d'uso], che non ne determinano l'avvio ma forniscono input, risorse o servizi necessari al suo completamento, oppure agiscono in risposta a richieste del sistema. 
- *Precondizioni:* condizioni che devono essere vere affinché il #g[caso d'uso] possa iniziare, ovvero lo stato in cui si trova il sistema prima della sua esecuzione.
- *Postcondizioni:* stato in cui viene lasciato il sistema al termine del #g[caso d'uso], a seguito del completamento dello scenario principale.
- *Trigger:* evento o azione specifica che dà avvio all'esecuzione del #g[caso d'uso].
- *Scenario principale:* sequenza ordinata dei passi, eseguiti da attori e sistema, che porta dalle precondizioni alle postcondizioni quando tutto si svolge come previsto.
- *Scenari alternativi:* sequenze di passi che deviano dallo scenario principale a causa di scelte alternative dell'attore, errori o condizioni particolari, e che portano il sistema in uno stato diverso da quello previsto dalle postcondizioni dello scenario principale.  
- *Inclusioni:* riferimenti ai #g[casi d'uso] che il #g[caso d'uso] corrente richiama sempre e incondizionatamente durante il proprio scenario principale, per riutilizzare funzionalità comuni a più #g[casi d'uso].  
- *Estensioni:* riferimenti ai #g[casi d'uso] che si aggiungono al #g[caso d'uso] corrente solo al verificarsi di una determinata condizione, in un punto preciso del suo scenario (extension point).  
- *Generalizzazioni:* riferimenti ai #g[casi d'uso] (o agli attori) più generali da cui il #g[caso d'uso] corrente deriva, ereditandone il comportamento e aggiungendo o modificando alcuni aspetti.  

Le relazioni di generalizzazione, estensione e inclusione con altri #g[casi d'uso] sono indicate esplicitamente, tramite il relativo identificativo, nei #g[casi d'uso] interessati.

== Attori
Gli attori individuati per il progetto *RareCare Navigator* sono i seguenti:
- *Utente non registrato:* utente che non possiede ancora un account sulla piattaforma e può eseguire solo la procedura di registrazione.
- *Utente non autenticato:* utente che possiede un account ma non ha effettuato l'accesso alla piattaforma e può eseguire solo la procedura di autenticazione.
- *Utente autenticato:* utente che ha effettuato l'accesso alla piattaforma e può eseguire le funzionalità consentite dal proprio ruolo nella rete di cura.
- *Servizio di autenticazione:* servizio esterno di gestione delle identità e di verifica a più fattori (Amazon Cognito), con cui il sistema interagisce per registrare e autenticare gli utenti.

#text(red)[da completare]

== Elenco dei Casi d'uso
#set list(marker: ([•], [◦]))
=== UC1 - Registrazione dell'utente <uc1>
#figure(
  image("/assets/use_cases/UC1-UC4.png", width: 100%),
  caption: [Diagramma dei casi d'uso UC1, UC2, UC3 e UC4],
) <fig_uc1>

- *#g[Attore] principale:* Utente non registrato
- *Attori secondari:* Servizio di autenticazione
- *Precondizioni:*
  - L'utente ha accesso all'applicazione web.
  - L'utente non possiede un account.
- *Postcondizioni:*
  - Il sistema ha creato un account associato all'indirizzo email indicato.
  - L'account è stato attivato tramite la verifica dell'indirizzo email.
- *Trigger:* L'utente seleziona l'opzione di registrazione per creare un account.
- *Scenario principale:*
  + Il sistema mostra il modulo di registrazione.
  + L'utente inserisce il proprio indirizzo email (#link(<uc2>)[UC2]).
  + L'utente inserisce la password (#link(<uc3>)[UC3]).
  + L'utente conferma l'invio dei dati.
  + Il sistema verifica che i campi siano compilati e in un formato valido.
  + Il sistema invia i dati al servizio di autenticazione, che verifica che l'indirizzo email non sia già associato a un account.
  + Il servizio di autenticazione crea l'account in attesa di verifica e invia all'utente un'email contenente un link di conferma.
  + Il sistema informa l'utente che l'email di conferma è stata inviata.
  + L'utente apre il link di conferma ricevuto via email.
  + Il servizio di autenticazione verifica il link e attiva l'account.
  + Il sistema informa l'utente che la registrazione è stata completata.
- *Scenari alternativi:*
  - Al passo 5, se l'indirizzo email non è in un formato valido, il sistema segnala l'errore e si torna al passo 2 dove l'utente può correggerlo.
  - Al passo 5, se la password non rispetta i criteri richiesti, il sistema segnala l'errore e si torna al passo 3 dove l'utente può correggerla.
  - Al passo 5, se ci sono campi obbligatori mancanti, il sistema segnala l'errore e si torna al passo 2.
  - Al passo 6, se l'indirizzo email è già associato a un account, il sistema informa l'utente e il #g[caso d'uso] termina.
  - Al passo 10, se l'utente apre un link di conferma scaduto, l'account resta non attivo e si procede con #link(<uc4>)[UC4].
- *Inclusioni:* 
  - #link(<uc2>)[UC2 - Inserimento indirizzo email durante la registrazione]
  - #link(<uc3>)[UC3 - Inserimento password durante la registrazione]
- *Estensioni:* 
  - #link(<uc4>)[UC4 - Registrazione fallita]
- *Generalizzazioni:* -

=== UC2 - Inserimento indirizzo email durante la registrazione <uc2>
- *#g[Attore] principale:* Utente non registrato
- *Attori secondari:* -
- *Precondizioni:*
  - #link(<uc1>)[UC1] è in esecuzione ed è giunto al passo 2.
  - Il sistema mostra all'utente il campo email nel modulo di registrazione.
- *Postcondizioni:*
  - Il sistema ha acquisito l'indirizzo email indicato dall'utente, che verrà verificato da #link(<uc1>)[UC1].
- *Trigger:* Lo scenario principale di #link(<uc1>)[UC1] raggiunge il passo 2 e richiede all'utente l'inserimento dell'indirizzo email.
- *Scenario principale:*
  + Il sistema mostra il campo per l'inserimento dell'indirizzo email.
  + L'utente non registrato inserisce il proprio indirizzo email.
  + Il sistema acquisisce il dato inserito nel campo email del modulo di registrazione.
- *Scenari alternativi:*
  - Al passo 2, se l'utente lascia il campo per l'indirizzo email vuoto o inserisce un indirizzo non valido, l'errore viene segnalato da #link(<uc1>)[UC1] al passo 5, durante la verifica dei dati inviati.
- *Inclusioni:* -
- *Estensioni:* -
- *Generalizzazioni:* -

=== UC3 - Inserimento password durante la registrazione <uc3>
- *#g[Attore] principale:* Utente non registrato
- *Attori secondari:* -
- *Precondizioni:*
  - #link(<uc1>)[UC1] è in esecuzione ed è giunto al passo 3.
  - Il sistema mostra all'utente il campo password nel modulo di registrazione.
- *Postcondizioni:*
  - Il sistema ha acquisito la password indicata dall'utente, che verrà verificata da #link(<uc1>)[UC1].
- *Trigger:* Lo scenario principale di #link(<uc1>)[UC1] ha raggiunto il passo 3 e richiede all'utente di inserire la password.
- *Scenario principale:*
  + Il sistema mostra il campo per l'inserimento della password nel modulo di registrazione.
  + L'utente non registrato inserisce la password.
  + Il sistema acquisisce il dato inserito nel campo password del modulo di registrazione.
- *Scenari alternativi:*
  - Al passo 2, se l'utente lascia il campo vuoto o inserisce una password che non rispetta i criteri richiesti, l'errore viene segnalato da #link(<uc1>)[UC1] al passo 5, durante la verifica dei dati.
- *Inclusioni:* -
- *Estensioni:* -
- *Generalizzazioni:* -

=== UC4 - Registrazione fallita <uc4>
- *#g[Attore] principale:* Utente non registrato
- *Attori secondari:* Servizio di autenticazione
- *Precondizioni:*
  - #link(<uc1>)[UC1] è in esecuzione e ha raggiunto il passo 10.
  - Il link di conferma inviato all'utente è scaduto.
- *Postcondizioni:*
  - La registrazione non viene completata e l'account non viene attivato.
  - I dati della registrazione non confermata non sono più utilizzabili, così l'utente può registrarsi di nuovo con lo stesso indirizzo email.
- *Trigger:* Lo scenario principale di #link(<uc1>)[UC1] ha raggiunto il passo 10 e l'utente apre il link di conferma dopo la sua scadenza.
- *Scenario principale:*
  + Il servizio di autenticazione segnala al sistema che il link di conferma è scaduto. 
  + Il sistema informa l'utente, con un messaggio di errore, che la registrazione non è stata completata.
  + Il sistema offre all'utente la possibilità di avviare una nuova registrazione.
- *Scenari alternativi:* - 
- *Inclusioni:* -
- *Estensioni:* - 
- *Generalizzazioni:* -

=== UC5 - Autenticazione dell'utente <uc5>
#figure(
  image("/assets/use_cases/UC5-UC8.png", width: 100%),
  caption: [Diagramma dei casi d'uso UC5, UC6, UC7 e UC8],
) <fig_uc2>

- *#g[Attore] principale:* Utente non autenticato
- *Attori secondari:* Servizio di autenticazione
- *Precondizioni:*
  - L'utente ha accesso all'applicazione web.
  - L'utente possiede un account attivo.
  - L'utente non dispone di una #g[sessione] di autenticazione già attiva sul dispositivo in uso.
- *Postcondizioni:*
  - L'utente risulta autenticato nel sistema.
  - Il sistema presenta l'interfaccia corrispondente al ruolo dell'utente.
- *Trigger:* L'utente seleziona l'opzione di accesso all'applicazione.
- *Scenario principale:*
  + Il sistema mostra il modulo di accesso.
  + L'utente non autenticato inserisce il proprio indirizzo email (#link(<uc6>)[UC6]).
  + L'utente non autenticato inserisce la password (#link(<uc7>)[UC7]).
  + L'utente conferma l'invio dei dati.
  + Il sistema verifica che i campi siano compilati e in un formato valido.
  + Il sistema invia le credenziali al servizio di autenticazione, che verifica che corrispondano a un account esistente.
  + Il sistema richiede all'utente il secondo fattore di verifica.
  + L'utente inserisce il secondo fattore di verifica.
  + Il servizio di autenticazione verifica il secondo fattore e conferma l'identità dell'utente.
  + Il sistema consente l'accesso e mostra l'interfaccia corrispondente al ruolo dell'utente.
- *Scenari alternativi:* 
  - Al passo 5, se un campo è vuoto o l'indirizzo email non è in un formato valido, il sistema segnala l'errore e si torna al passo 2.
  - Al passo 5, se la password non rispetta i criteri richiesti, il sistema segnala l'errore e si torna al passo 3.
  - Al passo 6, se le credenziali non corrispondono a nessun account, l'accesso viene negato e si procede con #link(<uc8>)[UC8].
  - Al passo 9, se il secondo fattore è errato o scaduto, l'accesso viene negato e si procede con #link(<uc8>)[UC8].
- *Inclusioni:* 
  - #link(<uc6>)[UC6 - Inserimento indirizzo email durante l'autenticazione]
  - #link(<uc7>)[UC7 - Inserimento password durante l'autenticazione]
- *Estensioni:* 
  - #link(<uc8>)[UC8 - Autenticazione fallita]
- *Generalizzazioni:* -

=== UC6 - Inserimento indirizzo email durante l'autenticazione <uc6>
- *#g[Attore] principale:* Utente non autenticato
- *Attori secondari:* -
- *Precondizioni:*
  - #link(<uc5>)[UC5] è in esecuzione ed è giunto al passo 2.
  - Il sistema mostra all'utente il campo per l'indirizzo email.
- *Postcondizioni:*
  - Il sistema ha acquisito l'indirizzo email indicato dall'utente, che verrà verificato da #link(<uc5>)[UC5].
- *Trigger:* #link(<uc5>)[UC5] giunge al passo 2 e richiede l'inserimento dell'indirizzo email.
- *Scenario principale:*
  + Il sistema mostra il campo per l'inserimento dell'indirizzo email.
  + L'utente non autenticato inserisce il proprio indirizzo email.
  + Il sistema acquisisce il dato inserito nel campo per l'indirizzo email.
- *Scenari alternativi:*
  - Al passo 2, se l'utente lascia il campo vuoto o inserisce un indirizzo email non valido, l'errore viene segnalato da #link(<uc5>)[UC5] al passo 5, durante la verifica dei dati.
- *Inclusioni:* -
- *Estensioni:* -
- *Generalizzazioni:* -

=== UC7 - Inserimento password durante l'autenticazione <uc7>
- *#g[Attore] principale:* Utente non autenticato
- *Attori secondari:* -
- *Precondizioni:*
  - #link(<uc5>)[UC5] è in esecuzione ed è giunto al passo 3.
  - Il sistema mostra all'utente il campo per l'inserimento della password.
- *Postcondizioni:*
  - Il sistema ha acquisito la password indicata dall'utente, che verrà verificata da #link(<uc5>)[UC5].
- *Trigger:* #link(<uc5>)[UC5] giunge al passo 3 e richiede l'inserimento della password.
- *Scenario principale:*
  + Il sistema mostra il campo per l'inserimento della password.
  + L'utente non autenticato inserisce la password.
  + Il sistema acquisisce il dato inserito nel campo password.
- *Scenari alternativi:*
  - Al passo 2, se l'utente lascia il campo vuoto o inserisce una password che non rispetta i criteri richiesti, l'errore viene segnalato da #link(<uc5>)[UC5] al passo 5, durante la verifica dei dati.
- *Inclusioni:* -
- *Estensioni:* -
- *Generalizzazioni:* -

=== UC8 - Autenticazione fallita <uc8>
- *#g[Attore] principale:* Utente non autenticato
- *Attori secondari:* Servizio di autenticazione
- *Precondizioni:*
  - #link(<uc5>)[UC5] è in esecuzione.
  - La verifica dell'identità dell'utente non ha avuto esito positivo (credenziali non corrispondenti o secondo fattore di autenticazione non superato).
- *Postcondizioni:*
  - L'utente non è stato autenticato e non ha accesso alla piattaforma.
  - Il sistema presenta il modulo di accesso.
- *Trigger:* Il servizio di autenticazione segnala che la verifica dell'identità non ha avuto esito positivo.
- *Scenario principale:*
  + Il servizio di autenticazione comunica al sistema l'esito negativo della verifica.
  + Il sistema mostra all'utente un messaggio di errore generico, senza indicare quale dato sia errato.
  + Il sistema ripresenta il modulo di accesso.
- *Scenari alternativi:* -
- *Inclusioni:* -
- *Estensioni:* -
- *Generalizzazioni:* -

=== UC9 - Logout dall'applicazione <uc9>
#figure(
  image("/assets/use_cases/UC9.png", width: 80%),
  caption: [Diagramma del caso d'uso UC9],
) <fig_uc3>

- *#g[Attore] principale:* Utente autenticato
- *Attori secondari:* -
- *Precondizioni:*
  - L'utente risulta autenticato nell'applicazione.
- *Postcondizioni:*
  - La #g[sessione] dell'utente autenticato è terminata.
  - L'utente non risulta più autenticato nel sistema.
  - Il sistema mostra il modulo di accesso.
- *Trigger:* L'utente autenticato seleziona l'opzione di logout dall'applicazione.
- *Scenario principale:*
  + Il sistema termina la #g[sessione] attiva dell'utente.
  + Il sistema ripresenta il modulo di accesso per effettuare il login.
- *Scenari alternativi:* 
  - Al passo 1, se la #g[sessione] risulta già scaduta o non più valida, il sistema informa l'utente che la #g[sessione] era già terminata e mostra il modulo di accesso. 
- *Inclusioni:* -
- *Estensioni:* -
- *Generalizzazioni:* -

=== UC10 - Modifica della password <uc10>
#figure(
  image("/assets/use_cases/UC10-UC15.png", width: 100%),
  caption: [Diagramma dei casi d'uso UC10, UC11, UC12, UC13, UC14 e UC15],
) <fig_uc4>

- *#g[Attore] principale:* Utente autenticato
- *Attori secondari:* Servizio di autenticazione
- *Precondizioni:*
  - L'utente è autenticato nell'applicazione.
- *Postcondizioni:*
  - La password dell'account è stata sostituita con quella nuova e la vecchia non è più valida per l'accesso.
  - L'utente rimane autenticato nell'applicazione.
- *Trigger:* L'utente seleziona l'opzione di modifica della password del proprio account.
- *Scenario principale:*
  + Il sistema mostra il modulo di modifica della password.
  + L'utente autenticato inserisce la vecchia password (#link(<uc11>)[UC11]).
  + L'utente autenticato inserisce la nuova password (#link(<uc12>)[UC12]).
  + L'utente autenticato inserisce di nuovo la nuova password per confermarla (#link(<uc13>)[UC13]).
  + L'utente conferma l'invio dei dati.
  + Il sistema verifica che i campi siano compilati, che la nuova password rispetti i criteri richiesti e che coincida con la sua conferma.
  + Il sistema invia al servizio di autenticazione i dati inseriti dall'utente.
  + Il servizio di autenticazione verifica che la vecchia password sia corretta e che la nuova sia diversa da essa.
  + Il servizio di autenticazione sostituisce la password dell'account con quella nuova e comunica l'esito positivo al sistema.
  + Il sistema informa l'utente che la password è stata modificata.
- *Scenari alternativi:* 
  - Al passo 6, se l'utente lascia un campo vuoto, il sistema segnala l'errore e si torna al passo 2.
  - Al passo 6, se la nuova password non rispetta i criteri richiesti o non coincide con la sua conferma, il sistema segnala l'errore e si torna al passo 3.
  - Al passo 8, se la vecchia password inserita dall'utente non è corretta, si procede con #link(<uc14>)[UC14].
  - Al passo 8, se la nuova password coincide con la vecchia, si procede con #link(<uc15>)[UC15].
- *Inclusioni:* 
  - #link(<uc11>)[UC11 - Inserimento della vecchia password]
  - #link(<uc12>)[UC12 - Inserimento della nuova password]
  - #link(<uc13>)[UC13 - Conferma della nuova password]
- *Estensioni:* 
  - #link(<uc14>)[UC14 - Vecchia password errata]
  - #link(<uc15>)[UC15 - Vecchia e nuova password coincidenti]
- *Generalizzazioni:* -

=== UC11 - Inserimento della vecchia password <uc11>
- *#g[Attore] principale:* Utente autenticato
- *Attori secondari:* -
- *Precondizioni:*
  - #link(<uc10>)[UC10] è in esecuzione ed è giunto al passo 2.
  - Il sistema mostra all'utente il campo per inserire la vecchia password.
- *Postcondizioni:*
  - Il sistema ha acquisito la vecchia password inserita dall'utente, che verrà verificata dal servizio di autenticazione tramite #link(<uc10>)[UC10].
- *Trigger:* #link(<uc10>)[UC10] giunge al passo 2 e richiede l'inserimento della vecchia password.
- *Scenario principale:*
  + Il sistema mostra all'utente il campo per l'inserimento della vecchia password nel modulo di modifica della password.
  + L'utente autenticato inserisce la vecchia password nel campo indicato.
  + Il sistema acquisisce il dato inserito nel campo della vecchia password nel modulo di modifica della password.
- *Scenari alternativi:* 
  - Al passo 2, se l'utente lascia il campo vuoto e non soddisfa i criteri stabiliti, l'errore viene segnalato da #link(<uc10>)[UC10] al passo 6, durante la verifica dei dati.
- *Inclusioni:* -
- *Estensioni:* -
- *Generalizzazioni:* -

=== UC12 - Inserimento della nuova password <uc12>
- *#g[Attore] principale:* Utente autenticato
- *Attori secondari:* -
- *Precondizioni:*
  - #link(<uc10>)[UC10] è in esecuzione ed è giunto al passo 3.
  - Il sistema mostra all'utente il campo per la nuova password.
- *Postcondizioni:*
  - Il sistema ha acquisito la nuova password inserita dall'utente, che verrà verificata da #link(<uc10>)[UC10].
- *Trigger:* #link(<uc10>)[UC10] giunge al passo 3 e richiede l'inserimento della nuova password.
- *Scenario principale:*
  + Il sistema mostra il campo per l'inserimento della nuova password nel modulo di modifica della password.
  + L'utente autenticato inserisce la nuova password.
  + Il sistema acquisisce il dato inserito nel campo della nuova password nel modulo di modifica della password. 
- *Scenari alternativi:* 
  - Al passo 2, se l'utente lascia il campo vuoto o inserisce una password che non soddisfa i criteri stabiliti, l'errore viene segnalato da #link(<uc10>)[UC10] al passo 6, durante la verifica dei dati.
- *Inclusioni:* -
- *Estensioni:* -
- *Generalizzazioni:* -

=== UC13 - Conferma della nuova password <uc13>
- *#g[Attore] principale:* Utente autenticato
- *Attori secondari:* -
- *Precondizioni:*
  - #link(<uc10>)[UC10] è in esecuzione ed è giunto al passo 4.
  - Il sistema mostra all'utente il campo per la conferma della nuova password.
- *Postcondizioni:*
  - Il sistema ha acquisito la conferma della nuova password inserita dall'utente, che verrà confrontata con la nuova password da #link(<uc10>)[UC10].
- *Trigger:* #link(<uc10>)[UC10] giunge al passo 4 e richiede all'utente di inserire di nuovo la nuova password.
- *Scenario principale:*
  + Il sistema mostra all'utente il campo per la conferma della nuova password nel modulo di modifica della password.
  + L'utente autenticato inserisce di nuovo la nuova password.
  + Il sistema acquisisce il dato inserito nel campo di conferma nel modulo di modifica della password. 
- *Scenari alternativi:* 
  - Al passo 2, se l'utente lascia il campo vuoto o non soddisfa i criteri stabiliti, l'errore viene segnalato da #link(<uc10>)[UC10] al passo 6, durante la verifica dei dati.
- *Inclusioni:* -
- *Estensioni:* -
- *Generalizzazioni:* -

=== UC14 - Vecchia password errata <uc14>
- *#g[Attore] principale:* Utente autenticato
- *Attori secondari:* Servizio di autenticazione
- *Precondizioni:*
  - #link(<uc10>)[UC10] è in esecuzione ed è giunto al passo 8.
  - La vecchia password inserita dall'utente non corrisponde a quella attuale dell'account.
- *Postcondizioni:*
  - La password dell'account dell'utente non è stata cambiata. 
  - L'utente può reinserire i dati nel modulo di modifica della password, a partire dal passo 2 di #link(<uc10>)[UC10].
- *Trigger:* Il servizio di autenticazione comunica al sistema che la vecchia password non è corretta. 
- *Scenario principale:*
  + Il servizio di autenticazione interrompe la modifica della password e segnala l'errore al sistema.
  + Il sistema informa l'utente, con un messaggio di errore, che la vecchia password non è corretta.
  + Il sistema ripresenta il modulo di modifica della password e si torna al passo 2 di #link(<uc10>)[UC10].
- *Scenari alternativi:* -
- *Inclusioni:* -
- *Estensioni:* -
- *Generalizzazioni:* -

=== UC15 - Vecchia e nuova password coincidenti <uc15>
- *#g[Attore] principale:* Utente autenticato
- *Attori secondari:* Servizio di autenticazione
- *Precondizioni:*
  - #link(<uc10>)[UC10] è in esecuzione ed è giunto al passo 8.
  - La nuova password inserita dall'utente coincide con quella vecchia.
- *Postcondizioni:*
  - La password dell'account dell'utente non è stata cambiata.
  - L'utente può inserire una nuova password diversa, a partire dal passo 3 di #link(<uc10>)[UC10].
- *Trigger:* Il servizio di autenticazione comunica al sistema che la nuova password coincide con la vecchia.
- *Scenario principale:*
  + Il servizio di autenticazione interrompe la modifica della password e segnala l'errore al sistema.
  + Il sistema informa l'utente, con un messaggio di errore, che la nuova password deve essere diversa da quella vecchia.
  + Il sistema ripresenta il modulo di modifica della password e si torna al passo 3 di #link(<uc10>)[UC10].
- *Scenari alternativi:* -
- *Inclusioni:* -
- *Estensioni:* -
- *Generalizzazioni:* -

=== UC16 - Recupero della password <uc16>
#figure(
  image("/assets/use_cases/UC16-UC20.png", width: 100%),
  caption: [Diagramma dei casi d'uso UC16, UC17, UC18, UC19 e UC20],
) <fig_uc5>

- *#g[Attore] principale:* Utente non autenticato
- *Attori secondari:* Servizio di autenticazione
- *Precondizioni:*
  - L'utente è registrato ma non è autenticato.
- *Postcondizioni:*
  - La password precedente non è più valida e l'utente può accedere con quella nuova.
  - L'utente rimane non autenticato e nella schermata del modulo di accesso.
- *Trigger:* L'utente non autenticato seleziona l'opzione di recupero della password nel modulo di accesso.
- *Scenario principale:*
  + Il sistema mostra il modulo per il recupero della password.
  + Il sistema chiede all'utente non autenticato di inserire il proprio indirizzo email.
  + L'utente inserisce il proprio indirizzo email nel campo apposito (#link(<uc17>)[UC17]).
  + L'utente conferma l'invio dei dati.
  + Il sistema verifica che il campo sia compilato e che l'indirizzo email sia in un formato valido.
  + Il sistema invia l'indirizzo email inserito dall'utente al servizio di autenticazione.
  + Il servizio di autenticazione verifica l'email dell'utente e invia a tale indirizzo un #g[codice OTP].
  + Il sistema informa l'utente che riceverà un #g[codice OTP] per il recupero della password.
  + L'utente inserisce nel campo opportuno il #g[codice OTP] ricevuto (#link(<uc18>)[UC18]).
  + L'utente inserisce nel campo opportuno la nuova password (#link(<uc19>)[UC19]).
  + L'utente conferma l'invio dei dati.
  + Il sistema verifica che i campi siano compilati e che la nuova password rispetti i criteri richiesti.
  + Il sistema invia al servizio di autenticazione il #g[codice OTP] e la nuova password inseriti dall'utente non autenticato.
  + Il servizio di autenticazione verifica che il #g[codice OTP] sia valido e sostituisce la password dell'account con quella nuova.
  + Il servizio di autenticazione comunica al sistema l'esito positivo del recupero della password.
  + Il sistema informa l'utente che la password è stata reimpostata e ripresenta il modulo di accesso.
- *Scenari alternativi:* 
  - Al passo 5, se il campo è vuoto o l'indirizzo email non è in formato valido, il sistema segnala l'errore e si ritorna al passo 3.
  - Al passo 7, se l'indirizzo email non è associato a nessun account, il servizio di autenticazione lo comunica al sistema, che informa l'utente con un messaggio di errore generico e si torna al passo 3.
  - Al passo 12, se il campo del #g[codice OTP] è vuoto, il sistema segnala l'errore e si torna al passo 9.
  - Al passo 12, se il campo della nuova password è vuoto o la password non rispetta i criteri richiesti, il sistema segnala l'errore e si torna al passo 10.
  - Al passo 14, se il #g[codice OTP] non è valido (errato o scaduto), si procede con #link(<uc20>)[UC20].
- *Inclusioni:* 
  - #link(<uc17>)[UC17 - Inserimento indirizzo email durante il recupero password]
  - #link(<uc18>)[UC18 - Inserimento codice OTP]
  - #link(<uc19>)[UC19 - Inserimento della nuova password durante il recupero]
- *Estensioni:* 
  - #link(<uc20>)[UC20 - Recupero password fallito]
- *Generalizzazioni:* -

=== UC17 - Inserimento indirizzo email durante il recupero password <uc17>
- *#g[Attore] principale:* Utente non autenticato
- *Attori secondari:* -
- *Precondizioni:*
  - #link(<uc16>)[UC16] è in esecuzione ed è giunto al passo 3.
  - Il sistema mostra all'utente il campo per l'inserimento dell'indirizzo email nel modulo di recupero della password.
- *Postcondizioni:*
  - Il sistema ha acquisito l'indirizzo email inserito dall'utente, che verrà verificato da #link(<uc16>)[UC16].
- *Trigger:* #link(<uc16>)[UC16] giunge al passo 3 e richiede l'inserimento dell'indirizzo email per il recupero della password.
- *Scenario principale:*
  + Il sistema mostra il campo per l'indirizzo email nel modulo di recupero della password.
  + L'utente non autenticato inserisce il proprio indirizzo email.
  + Il sistema acquisisce il dato inserito nel campo dedicato all'indirizzo email.
- *Scenari alternativi:* 
  - Al passo 2, se l'utente lascia il campo vuoto o inserisce un indirizzo email non valido, l'errore viene segnalato da #link(<uc16>)[UC16] al passo 5, durante la verifica dei dati.
- *Inclusioni:* -
- *Estensioni:* -
- *Generalizzazioni:* -

=== UC18 - Inserimento codice OTP <uc18>
- *#g[Attore] principale:* Utente non autenticato
- *Attori secondari:* -
- *Precondizioni:*
  - #link(<uc16>)[UC16] è in esecuzione ed è giunto al passo 9.
  - Il sistema mostra all'utente il campo per il #g[codice OTP].
- *Postcondizioni:*
  - Il sistema ha acquisito il #g[codice OTP] inserito dall'utente, che verrà verificato dal servizio di autenticazione tramite #link(<uc16>)[UC16].
- *Trigger:* #link(<uc16>)[UC16] giunge al passo 9 e richiede l'inserimento del #g[codice OTP].
- *Scenario principale:*
  + Il sistema mostra all'utente il campo per l'inserimento del #g[codice OTP] nel modulo di recupero della password.
  + L'utente non autenticato inserisce il #g[codice OTP].
  + Il sistema acquisisce il dato inserito nel campo del modulo di recupero password.
- *Scenari alternativi:* 
  - Al passo 2, se l'utente lascia il campo vuoto, l'errore viene segnalato da #link(<uc16>)[UC16] al passo 12, durante la verifica dei dati.
  - Al passo 2, se il codice inserito non è valido, l'errore viene segnalato da #link(<uc16>)[UC16] al passo 14, durante la verifica del servizio di autenticazione.
- *Inclusioni:* -
- *Estensioni:* -
- *Generalizzazioni:* -

=== UC19 - Inserimento della nuova password durante il recupero <uc19>
- *#g[Attore] principale:* Utente non autenticato
- *Attori secondari:* -
- *Precondizioni:*
  - #link(<uc16>)[UC16] è in esecuzione ed è giunto al passo 10.
  - Il sistema mostra all'utente il campo per la nuova password.
- *Postcondizioni:*
  - Il sistema ha acquisito la nuova password inserita dall'utente, che verrà verificata da #link(<uc16>)[UC16].
- *Trigger:* #link(<uc16>)[UC16] giunge al passo 10 e richiede l'inserimento della nuova password.
- *Scenario principale:*
  + Il sistema mostra il campo per l'inserimento della nuova password nel modulo di recupero della password.
  + L'utente non autenticato inserisce la nuova password.
  + Il sistema acquisisce il dato inserito nel campo del modulo di recupero della password.
- *Scenari alternativi:*
  - Al passo 2, se l'utente lascia il campo vuoto o inserisce una password che non rispetta i criteri richiesti, l'errore viene segnalato da #link(<uc16>)[UC16] al passo 12, durante la verifica dei dati.
- *Inclusioni:* -
- *Estensioni:* -
- *Generalizzazioni:* -

=== UC20 - Recupero password fallito <uc20>
- *#g[Attore] principale:* Utente non autenticato
- *Attori secondari:* Servizio di autenticazione
- *Precondizioni:*
  - #link(<uc16>)[UC16] è in esecuzione ed è giunto al passo 14.
  - Il #g[codice OTP] inserito dall'utente non è valido (errato o scaduto).
- *Postcondizioni:*
  - La password dell'account non è stata modificata e l'utente rimane non autenticato.
  - L'utente può avviare di nuovo il recupero a partire dal passo 2 di #link(<uc16>)[UC16].
- *Trigger:* Il servizio di autenticazione comunica al sistema che il #g[codice OTP], inserito dall'utente, non è valido.
- *Scenario principale:*
  + Il servizio di autenticazione interrompe la procedura di recupero della password e segnala l'errore al sistema.
  + Il sistema informa l'utente, con un messaggio di errore, che il recupero password non è andato a buon fine.
  + Il sistema ripresenta il modulo di recupero della password e si torna al passo 2 di #link(<uc16>)[UC16].
- *Scenari alternativi:* -
- *Inclusioni:* -
- *Estensioni:* -
- *Generalizzazioni:* -

#pagebreak()

#set list(marker: [•])

= Requisiti

In questa sezione vengono elencati i requisiti individuati durante l'attività di analisi a partire dal Capitolato d'appalto, dai casi d'uso e dai colloqui con l'azienda proponente.

Ogni requisito è identificato da un codice univoco secondo il formalismo:
#align(center)[
  *`R[Importanza][Tipo][Numero]`*
]
dove:
- *Importanza* assume uno dei seguenti valori:
  - *`O`* (*Obbligatorio*): requisito irrinunciabile per il soddisfacimento delle richieste del committente;
  - *`D`* (*Desiderabile*): requisito non strettamente necessario per l'#g[MVP], ma dal valore aggiunto riconosciuto e auspicato dalla proponente;
  - *`F`* (*Facoltativo* / *Opzionale*): requisito opzionale o evolutivo, la cui realizzazione è subordinata al completamento dei requisiti obbligatori e agli accordi con la proponente.
- *Tipo* assume uno dei seguenti valori:
  - *`F`* (*Funzionale*): descrive una funzionalità o un comportamento osservabile che il sistema deve mettere a disposizione;
  - *`Q`* (*Qualità*): specifica gli attributi qualitativi, prestazionali, architetturali, di sicurezza e di usabilità del prodotto e del processo;
  - *`V`* (*Vincolo*): definisce restrizioni normative, di dominio o tecnologiche a cui il sistema deve attenersi.
- *Numero*: identificativo intero progressivo all'interno di ciascuna combinazione di importanza e tipo.

La colonna *Fonti* indica l'origine di ciascun requisito:
- *Capitolato*: Capitolato d'appalto C5 e relativo _Allegato 1 -- Suggerimenti architetturali_;
- *VE 2026-10-23*: Verbale esterno dell'incontro con la proponente del 2026-10-23;
- *Interno*: requisito individuato dal gruppo durante l'attività di analisi, da confermare con la proponente.

Per facilitarne la consultazione, i requisiti di ciascuna tabella sono raggruppati per area funzionale. L'attore *Utente* indica un qualsiasi utente autenticato della piattaforma, indipendentemente dal ruolo.

// Riga di intestazione di un'area all'interno delle tabelle dei requisiti
#let area(titolo) = table.cell(colspan: 3, fill: rgb("#f8e6d9"), align: left)[*#titolo*]

// Tabella dei requisiti
#let tabella_requisiti(..righe) = text(
  size: 10pt,
  table(
    columns: (1fr, 4.5fr, 1.5fr),
    align: (center + horizon, left + horizon, center + horizon),
    table.header([*Codice*], [*Descrizione*], [*Fonti*]),
    ..righe,
  ),
)

== Requisiti funzionali

#tabella_requisiti(
  area[Autenticazione e gestione dell'account],
  [ROF1], [L'utente non autenticato deve potersi registrare alla piattaforma fornendo i propri dati anagrafici, un indirizzo e-mail e una password.], [Capitolato],
  [ROF2], [L'utente non autenticato deve potersi autenticare alla piattaforma tramite le proprie credenziali.], [Capitolato],
  [ROF3], [Il sistema deve richiedere un secondo fattore di autenticazione (MFA) agli utenti con ruolo professionale (Care Navigator, professionista sanitario, struttura clinica, ente pubblico o scolastico).], [Capitolato],
  [ROF4], [L'utente deve poter terminare la propria sessione (_logout_).], [Interno],
  [ROF5], [L'utente non autenticato deve poter recuperare l'accesso al proprio account tramite una procedura di reimpostazione della password inviata via e-mail.], [Interno],
  [ROF6], [L'utente deve poter visualizzare e modificare i dati del proprio profilo e la propria password.], [Interno],
  [RDF1], [Il Caregiver deve poter attivare facoltativamente l'autenticazione a più fattori sul proprio account.], [Capitolato],

  area[Consensi e diritti sui dati personali],
  [ROF7], [Al primo accesso, l'utente deve prendere visione dell'informativa sul trattamento dei dati e prestare un consenso esplicito al trattamento dei dati sanitari prima di poter utilizzare la piattaforma.], [Capitolato],
  [ROF8], [Il Caregiver deve poter visualizzare i consensi prestati per ciascun attore della rete di cura e revocarli in qualsiasi momento.], [Capitolato],
  [ROF9], [L'utente deve poter richiedere l'esportazione dei propri dati personali in un formato strutturato e leggibile.], [Capitolato],
  [ROF10], [L'utente deve poter richiedere la cancellazione del proprio account e dei dati personali associati.], [Capitolato],

  area[Rete di cura e permessi],
  [ROF11], [Il Caregiver deve poter creare il profilo del paziente indicandone i dati anagrafici e la patologia, alla quale il sistema associa il Disease Pack corrispondente.], [Capitolato],
  [ROF12], [Il Caregiver deve poter modificare i dati anagrafici del paziente.], [Interno],
  [ROF13], [Il Caregiver deve poter invitare un nuovo attore nella rete di cura del paziente specificandone il ruolo (Care Navigator, professionista sanitario, struttura clinica, ente pubblico o scolastico).], [Capitolato \ VE 2026-10-23],
  [ROF14], [L'attore invitato deve poter accettare o rifiutare l'invito a entrare nella rete di cura di un paziente.], [Interno],
  [ROF15], [L'utente deve poter visualizzare l'elenco degli attori della rete di cura del paziente con il rispettivo ruolo.], [Capitolato],
  [ROF16], [Il Caregiver deve poter rimuovere un attore dalla rete di cura del paziente; il sistema deve revocargli immediatamente l'accesso a tutti i dati del paziente.], [Interno],
  [ROF17], [Il sistema deve consentire a ciascun attore l'accesso ai soli dati dei pazienti della cui rete di cura fa parte, limitatamente alle operazioni ammesse dal proprio ruolo e agli attributi della singola risorsa.], [Capitolato],
  [ROF18], [Il professionista sanitario deve poter accedere ai documenti relativi agli esami da lui richiesti per il paziente e a quelli che il Caregiver ha esplicitamente condiviso con lui.], [VE 2026-10-23],
  [ROF19], [L'ente pubblico o scolastico deve poter consultare, in sola lettura, esclusivamente i documenti che il Caregiver ha esplicitamente condiviso con lui.], [Capitolato \ VE 2026-10-23],
  [ROF20], [L'utente che fa parte della rete di cura di più pazienti deve poter selezionare il paziente su cui operare.], [Interno],
  [ROF21], [L'utente deve poter visualizzare una dashboard del paziente che riepiloghi, nei limiti dei propri permessi, le prossime scadenze, le attività da completare e i documenti caricati di recente.], [Capitolato],
  [RDF2], [L'utente deve poter inviare messaggi testuali diretti agli altri attori della rete di cura del paziente.], [VE 2026-10-23],
  [RDF3], [L'utente deve poter allegare a un messaggio un documento del fascicolo, che il destinatario può aprire solo se autorizzato a visualizzarlo.], [VE 2026-10-23],
  [RFF1], [L'amministratore di sistema deve poter configurare i permessi associati ai ruoli e definire nuovi tipi di attore senza modificare il codice della piattaforma.], [VE 2026-10-23],

  area[Fascicolo digitale],
  [ROF22], [L'utente autorizzato deve poter caricare un documento nel fascicolo del paziente indicandone la tipologia (referto, piano terapeutico, PAI, PEI, certificazione amministrativa o scolastica).], [Capitolato],
  [ROF23], [Il sistema deve associare a ogni documento i relativi metadati: titolo, tipologia, data del documento, data di caricamento e autore del caricamento.], [Interno],
  [ROF24], [L'utente deve poter visualizzare l'elenco dei documenti del paziente a cui ha accesso, filtrandoli per tipologia e per data.], [Interno],
  [ROF25], [L'utente deve poter visualizzare e scaricare un documento a cui ha accesso.], [Capitolato],
  [ROF26], [Il Caregiver deve poter stabilire, per ciascun documento, quali attori della rete di cura sono autorizzati a visualizzarlo, e modificare tale scelta in qualsiasi momento.], [Capitolato \ VE 2026-10-23],
  [ROF27], [L'utente autorizzato deve poter caricare una nuova versione di un documento; il sistema deve conservare tutte le versioni precedenti.], [Capitolato],
  [ROF28], [L'utente deve poter consultare lo storico delle versioni di un documento a cui ha accesso.], [Capitolato],
  [ROF29], [L'utente deve poter eliminare un documento da lui caricato.], [Interno],
  [ROF30], [Il professionista sanitario deve poter caricare nel fascicolo del paziente la documentazione clinica di propria competenza.], [Capitolato],

  area[Fasi della patologia, checklist e timeline],
  [ROF31], [Il sistema deve associare a ogni paziente una fase clinica corrente, scelta tra quelle definite dal Disease Pack della sua patologia.], [Capitolato],
  [ROF32], [Il Care Navigator deve poter aggiornare la fase clinica corrente del paziente.], [VE 2026-10-23],
  [ROF33], [All'impostazione di una nuova fase clinica, il sistema deve proporre le attività previste dai template del Disease Pack per quella fase; le attività diventano effettive solo dopo la conferma del Caregiver o della struttura clinica.], [Capitolato \ VE 2026-10-23],
  [ROF34], [L'utente deve poter visualizzare la checklist delle attività del paziente con lo stato di ciascuna (da completare, completata).], [Capitolato],
  [ROF35], [L'utente autorizzato deve poter segnare un'attività come completata o riportarla allo stato da completare.], [Capitolato],
  [ROF36], [Il Caregiver e il Care Navigator devono poter aggiungere manualmente un'attività alla checklist del paziente.], [Interno],
  [ROF37], [Il Caregiver e il Care Navigator devono poter modificare o eliminare un'attività della checklist.], [Interno],
  [ROF38], [L'utente deve poter visualizzare la timeline di cura del paziente, ossia la rappresentazione cronologica delle fasi, delle attività e delle scadenze passate e future.], [Capitolato],
  [ROF39], [Il Care Navigator deve poter monitorare lo stato di avanzamento delle attività e delle scadenze di tutti i pazienti che segue.], [Capitolato],

  area[Scadenze e notifiche],
  [ROF40], [L'utente autorizzato deve poter inserire manualmente una scadenza indicandone titolo, categoria (clinica, amministrativa, scolastica), data ed eventuale descrizione.], [Capitolato \ VE 2026-10-23],
  [ROF41], [L'utente autorizzato deve poter modificare o eliminare una scadenza.], [Interno],
  [ROF42], [L'utente deve poter visualizzare l'elenco delle scadenze del paziente in ordine cronologico, con evidenza di quelle imminenti e di quelle superate.], [Capitolato],
  [ROF43], [L'utente autorizzato deve poter segnare una scadenza come completata; il sistema deve quindi annullare i promemoria non ancora inviati.], [Capitolato],
  [ROF44], [Il sistema deve pianificare automaticamente, per ogni scadenza, più promemoria a intervalli prestabiliti (ad esempio 30, 7 e 1 giorno prima).], [Capitolato],
  [ROF45], [Il sistema deve inviare i promemoria tramite notifiche push sui dispositivi dell'utente.], [Capitolato],
  [ROF46], [Il sistema deve inviare i promemoria tramite e-mail.], [Capitolato],
  [ROF47], [Il sistema deve inviare una segnalazione al Care Navigator quando una scadenza viene superata senza che sia stata segnata come completata.], [Capitolato],
  [ROF48], [Il sistema deve proporre le scadenze previste dai template del Disease Pack per la fase clinica del paziente; le scadenze diventano effettive solo dopo conferma umana.], [Capitolato],
  [RDF4], [L'utente deve poter scegliere i canali (push, e-mail) attraverso cui ricevere i promemoria.], [Interno],
  [RDF5], [L'utente deve poter consultare all'interno dell'applicazione l'elenco delle notifiche ricevute.], [Interno],

  area[Assistente conversazionale],
  [ROF49], [L'utente deve poter porre domande in linguaggio naturale all'assistente virtuale tramite un'interfaccia di chat.], [Capitolato],
  [ROF50], [L'assistente deve generare le risposte basandosi esclusivamente sui documenti della base di conoscenza del Disease Pack associato al paziente.], [Capitolato \ VE 2026-10-23],
  [ROF51], [Ogni risposta dell'assistente deve riportare i riferimenti ai documenti da cui sono tratte le informazioni, consentendo all'utente di aprirli.], [Capitolato \ VE 2026-10-23],
  [ROF52], [Se non trova fonti pertinenti alla domanda, l'assistente deve dichiarare di non disporre dell'informazione e invitare l'utente a contattare il proprio Care Navigator, senza formulare ipotesi.], [Capitolato],
  [ROF53], [Se l'utente chiede informazioni su documenti a cui l'assistente non ha accesso, l'assistente deve dichiarare il proprio limite senza inventare dati.], [VE 2026-10-23],
  [ROF54], [L'assistente deve rifiutare di fornire indicazioni diagnostiche o terapeutiche, rinviando l'utente al personale sanitario.], [Capitolato],
  [ROF55], [L'interfaccia dell'assistente deve mostrare un avviso che ne chiarisca la natura informativa e l'impossibilità di sostituire il parere del personale sanitario.], [Capitolato],
  [ROF56], [Il sistema deve consentire l'uso dell'assistente in relazione a un paziente solo agli utenti che fanno parte della sua rete di cura.], [Capitolato],
  [RDF6], [Ogni risposta dell'assistente deve poter mostrare, oltre al riferimento, l'estratto del documento da cui proviene l'informazione.], [VE 2026-10-23],
  [RDF7], [L'utente deve poter consultare la cronologia delle proprie conversazioni con l'assistente.], [Interno],
  [RDF8], [L'assistente deve poter proporre tappe e attività coerenti con la fase clinica del paziente, che diventano effettive solo dopo conferma umana.], [VE 2026-10-23],
  [RFF2], [L'assistente deve poter rispondere a domande sui documenti del fascicolo del paziente, accedendo esclusivamente ai documenti di quel paziente che l'utente è autorizzato a visualizzare.], [VE 2026-10-23],
  [RFF3], [L'assistente deve poter attingere, oltre al Disease Pack, a fonti esterne validate concordate con la proponente e con l'associazione.], [VE 2026-10-23],

  area[Estrazione automatica di informazioni],
  [RFF4], [Il sistema deve estrarre automaticamente dai documenti caricati (es. referti, PAI, PEI) scadenze, farmaci, dosaggi e sintomi.], [Capitolato],
  [RFF5], [L'utente deve poter registrare una nota vocale o testuale, dalla quale il sistema estrae automaticamente scadenze, farmaci, dosaggi e sintomi.], [Capitolato],
  [RFF6], [Il sistema deve presentare all'utente le informazioni estratte automaticamente, permettendogli di confermarle, correggerle o scartarle; solo le informazioni confermate vengono salvate.], [Capitolato],
  [RFF7], [Il sistema deve generare, a partire dai piani PAI e PEI caricati, una proposta di checklist e di promemoria adattata alla fase clinica del paziente, soggetta a conferma umana.], [Capitolato],
  [RFF8], [Le scadenze estratte e confermate devono essere registrate nel sistema con la relativa pianificazione dei promemoria.], [VE 2026-10-23],

  area[Funzionalità evolutive],
  [RFF9], [L'utente deve poter visualizzare su una mappa i centri clinici e i servizi territoriali più vicini alla propria posizione.], [Capitolato \ VE 2026-10-23],
  [RFF10], [L'utente deve poter filtrare le strutture della mappa per tipologia di servizio e consultarne i dettagli (indirizzo, contatti, servizi offerti).], [Interno],
  [RFF11], [L'amministratore di sistema deve poter inserire, modificare ed eliminare le strutture mostrate sulla mappa.], [VE 2026-10-23],
  [RFF12], [L'utente deve poter porre domande all'assistente tramite la voce.], [Capitolato],
  [RFF13], [L'utente deve poter ascoltare la risposta dell'assistente tramite sintesi vocale.], [Capitolato],
  [RFF14], [Il sistema deve suggerire proattivamente le prossime tappe cliniche o burocratiche sulla base dell'evoluzione tipica della patologia; i suggerimenti diventano effettivi solo dopo conferma umana.], [Capitolato],

  area[Disease Pack e amministrazione],
  [ROF57], [L'amministratore di sistema deve poter caricare nella piattaforma un Disease Pack contenente fasi della patologia, template di checklist e scadenze, documenti della base di conoscenza, vocabolari clinici e istruzioni per l'assistente.], [Capitolato \ VE 2026-10-23],
  [ROF58], [Il sistema deve indicizzare i documenti del Disease Pack nella base di conoscenza dell'assistente, conservandone i metadati di provenienza (fonte, data, versione, validatore).], [Capitolato],
  [ROF59], [Il sistema deve aggiungere le istruzioni del Disease Pack al contesto di ogni domanda posta all'assistente.], [Capitolato \ VE 2026-10-23],
  [ROF60], [Il sistema deve impedire la modifica del Disease Pack a tutti gli utenti diversi dall'amministratore di sistema.], [VE 2026-10-23],

  area[Audit],
  [ROF61], [Il sistema deve registrare ogni accesso in lettura o in modifica ai dati del paziente, indicando l'utente, l'operazione, la risorsa coinvolta e l'istante.], [Capitolato],
  [RDF9], [Il Caregiver deve poter consultare il registro degli accessi ai dati del paziente.], [Interno],
)

== Requisiti di qualità

#tabella_requisiti(
  area[Usabilità e accessibilità],
  [ROQ1], [L'interfaccia deve adottare un design empatico e intuitivo, con layout e componenti che trasmettano chiarezza e calma, e fornire un riscontro visivo immediato a ogni azione dell'utente.], [Capitolato],
  [ROQ2], [L'interfaccia deve rispettare le linee guida di accessibilità WCAG 2.1 al livello AA.], [Capitolato],
  [ROQ3], [Le funzionalità di uso frequente (consultazione delle scadenze, apertura della chat con l'assistente, caricamento di un documento) devono essere raggiungibili con al massimo tre interazioni dalla schermata principale.], [Capitolato],
  [ROQ4], [L'interfaccia e le risposte dell'assistente devono essere in lingua italiana.], [Interno],
  [RDQ1], [L'interfaccia deve adattarsi alle dimensioni dello schermo di smartphone, tablet e computer.], [Capitolato],

  area[Affidabilità dell'assistente],
  [ROQ5], [La qualità delle risposte dell'assistente deve essere misurata su un insieme di domande e risposte attese, validato dalla proponente e dall'associazione, e raggiungere una soglia di correttezza da concordare con la proponente.], [Capitolato],
  [ROQ6], [Il sistema deve verificare, prima di mostrarla all'utente, che ogni risposta dell'assistente sia supportata dalle fonti recuperate, scartando le risposte non fondate.], [Capitolato],
  [ROQ7], [Il sistema deve filtrare le domande poste all'assistente, bloccando i temi non ammessi e i dati personali non necessari.], [Capitolato],
  [RDQ2], [La risposta dell'assistente deve essere mostrata progressivamente, man mano che viene generata.], [Capitolato],

  area[Sicurezza],
  [ROQ8], [Tutte le comunicazioni tra client e servizi devono essere cifrate con protocollo TLS 1.3.], [Capitolato],
  [ROQ9], [Tutti i dati memorizzati (documenti, database, indice vettoriale, log) devono essere cifrati a riposo con algoritmo AES-256.], [Capitolato],
  [ROQ10], [Il client non deve contenere logica di autorizzazione né chiavi di accesso ai servizi di intelligenza artificiale; le credenziali dei servizi devono essere conservate in un gestore di segreti e non nel codice.], [Capitolato],
  [ROQ11], [I log del sistema, compresi quelli delle interazioni con i modelli linguistici, non devono contenere dati personali in chiaro, oppure devono contenerli in forma pseudonimizzata.], [Capitolato],
  [ROQ12], [Il registro degli accessi ai dati del paziente deve essere immutabile: le voci registrate non devono poter essere modificate né eliminate.], [Capitolato],
  [RDQ3], [Le chiavi di cifratura devono essere gestite dal fornitore del servizio, ruotate periodicamente e separate per tipologia di dato.], [Capitolato],
  [RDQ4], [Il sistema deve proteggersi dagli attacchi web più comuni e limitare il numero di richieste accettate per singolo client.], [Capitolato],

  area[Architettura e manutenibilità],
  [ROQ13], [Il supporto a una nuova patologia deve richiedere esclusivamente la realizzazione di un nuovo Disease Pack, senza modifiche al codice del _core_.], [Capitolato \ VE 2026-10-23],
  [ROQ14], [Il _core_ del sistema deve essere indipendente dalla patologia e separato dai servizi di intelligenza artificiale e dai Disease Pack.], [Capitolato],
  [ROQ15], [Il sistema deve garantire alta disponibilità e adattarsi automaticamente al carico, contenendo i costi in assenza di utilizzo.], [Capitolato],
  [ROQ16], [Il sistema deve raccogliere in modo centralizzato log, metriche e allarmi di tutti i componenti.], [Capitolato],
  [ROQ17], [L'infrastruttura deve essere definita tramite codice versionato (IaC), così da poter ricreare in modo riproducibile gli ambienti di sviluppo, test e dimostrazione.], [Capitolato],
  [RDQ5], [L'accesso ai servizi esterni (in particolare ai modelli linguistici) deve avvenire tramite interfacce che ne permettano la sostituzione senza modificare la logica applicativa.], [Capitolato],
  [RDQ6], [Le regole di autorizzazione devono essere espresse in forma dichiarativa e separate dal codice applicativo.], [Capitolato],
  [RDQ7], [Devono essere configurati allarmi che segnalino il superamento delle soglie di spesa dei servizi cloud.], [Capitolato],

  area[Processo e documentazione],
  [ROQ18], [Lo sviluppo del prodotto e della documentazione deve rispettare quanto definito nelle _Norme di Progetto_.], [Interno],
  [ROQ19], [Il prodotto deve essere accompagnato da un _Manuale Utente_ che ne descriva l'utilizzo per ciascun tipo di attore.], [Interno],
  [ROQ20], [Il prodotto deve essere accompagnato da una _Specifica Tecnica_ che ne descriva l'architettura e le scelte progettuali.], [Interno],
)

== Requisiti di vincolo

#tabella_requisiti(
  area[Vincoli normativi e di dominio],
  [ROV1], [Il sistema deve trattare i dati personali in conformità al GDPR, applicando i principi di Privacy by Design e Privacy by Default, con particolare riguardo ai dati sanitari di minori (art. 9).], [Capitolato],
  [ROV2], [Durante la fase di analisi deve essere redatta una valutazione d'impatto sulla protezione dei dati (DPIA, art. 35 GDPR).], [Capitolato],
  [ROV3], [Tutti i dati devono essere memorizzati ed elaborati all'interno dell'Unione Europea, comprese le richieste ai modelli linguistici.], [Capitolato],
  [ROV4], [Il sistema non deve prendere decisioni autonome sul percorso di cura del paziente: ogni contenuto proposto dall'intelligenza artificiale deve essere confermato da un essere umano prima di diventare effettivo.], [Capitolato \ VE 2026-10-23],
  [ROV5], [L'assistente deve limitarsi a funzioni di orientamento, organizzazione e informazione, così da non ricadere nella disciplina dei dispositivi medici (MDR) e dei sistemi di intelligenza artificiale ad alto rischio (_EU AI Act_).], [Capitolato],
  [ROV6], [I dati dei pazienti non devono essere utilizzati per addestrare modelli di intelligenza artificiale.], [Capitolato],
  [ROV7], [Il prodotto deve includere il solo Disease Pack della Sindrome di Sanfilippo, i cui contenuti sono forniti dall'associazione Sanfilippo Fighters e considerati già validati.], [VE 2026-10-23],
  [ROV8], [Lo sviluppo e il collaudo devono avvenire esclusivamente con dati fittizi (Mock data), senza utilizzare dati di pazienti reali.], [VE 2026-10-23],

  area[Vincoli tecnologici],
  [ROV9], [Il frontend deve essere fruibile su iOS, Android e Web a partire da un'unica base di codice.], [Capitolato],
  [ROV10], [L'autenticazione deve basarsi sugli standard OAuth2 e OIDC, adottando per le applicazioni il flusso _Authorization Code_ con PKCE.], [Capitolato],
  [ROV11], [Il sistema deve operare entro i servizi e i limiti di consumo dell'account AWS messo a disposizione dalla proponente.], [VE 2026-10-23],
  [RDV1], [Il frontend deve essere realizzato con Flutter o React Native.], [Capitolato],
  [RDV2], [Il backend deve adottare un'architettura cloud native e serverless (es. AWS Lambda, Amazon API Gateway).], [Capitolato],
  [RDV3], [I modelli linguistici devono essere integrati tramite servizi di intelligenza artificiale gestiti (es. Amazon Bedrock, OpenAI o modelli open source di HuggingFace).], [Capitolato],
  [RDV4], [L'infrastruttura deve essere distribuita in una regione AWS europea (eu-south-1 Milano o eu-central-1 Francoforte).], [Capitolato],
)

== Riepilogo dei requisiti

#text(
  size: 10pt,
  table(
    columns: (2fr, 1fr, 1fr, 1fr, 1fr),
    align: center + horizon,
    table.header([*Tipo*], [*Obbligatori*], [*Desiderabili*], [*Facoltativi*], [*Totale*]),
    [Funzionali], [61], [9], [14], [84],
    [Di qualità], [20], [7], [0], [27],
    [Di vincolo], [11], [4], [0], [15],
    [*Totale*], [*92*], [*20*], [*14*], [*126*],
  ),
)
