#set text(lang: "it", font: ("Atkinson Hyperlegible Next", "Liberation Sans"), weight: 400)
#show strong: set text(font: "Atkinson Hyperlegible Next", weight: 700)
#set page(margin: (x: 2.5cm, y: 2.5cm))
#set heading(numbering: "1.")
#set par(justify: true)
#set list(marker: [•])
#show link: it => text(fill: rgb("#c85815"), weight: "bold")[#it]

// Funzione di utilità per indicare i termini presenti nel Glossario
#let g(term) = [#term#sub[*G*]]

// Funzione di utilità per segnare gli slot per diagrammi/disegni UML futuri
#let placeholder(testo) = block(
  width: 100%,
  inset: 16pt,
  radius: 4pt,
  fill: rgb("#f8e6d9"),
  stroke: (paint: rgb("#c85815"), dash: "dashed"),
)[#align(center)[*Diagramma da inserire:* #testo]]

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
  #text(size: 14pt)[Data: 2026-12-30] \
  #text(size: 14pt)[Versione: 0.6.2]
  
  #v(0.5cm)
  #grid(
    columns: (1fr, 1fr),
    align: (right, left),
    inset: (x: 10pt, y: 5pt),
    row-gutter: 0.7em,
    text(weight: "bold")[Uso:], [Esterno],
    text(weight: "bold")[Redattori:], [Mattia Scomparin \ Nikola Miljanovic \ Godwin Agbleze \ Carlo Nardin \ Mattia Pasquato \ Giacomo Ravazzolo],
    text(weight: "bold")[Verificatori:], [Mattia Scomparin \ Nikola Miljanovic \ Mattia Pasquato \ Carlo Nardin],
    text(weight: "bold")[Destinatari:], [Prof. Tullio Vardanega \ Prof. Riccardo Cardin \ Miriade Srl],
  )
  
  #v(0.8cm)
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
    [0.6.2], [2026-12-30], [Nikola Miljanovic], [Carlo Nardin], [
    - Correzioni minori],
    [0.6.1], [2026-12-30], [Mattia Scomparin], [Carlo Nardin], [
    - Corretto nome del progetto],
    [0.6.0], [2026-12-30], [Nikola Miljanovic], [Carlo Nardin], [
    - Aggiunta dei casi d'uso su dati anagrafici, MFA e gestione del consenso GDPR
    - Riordino e rinumerazione dei casi d'uso da UC1 a UC48 con aggiornamento dei riferimenti
    - Riallineamento di scenari alternativi e scenari di errore nei casi d'uso
    - Inserimento dei placeholder per i diagrammi aggiornati e correzioni minori di formattazione],
    [0.5.4], [2026-12-29], [Giacomo Ravazzolo], [Carlo Nardin], [
    - Correzioni minori],
    [0.5.3], [2026-12-28], [Giacomo Ravazzolo], [Carlo Nardin], [
    - Correzione della sezione 2.2.1
    - Correzione della sezione 2.3
    - Correzione della sezione 3.2],
    [0.5.2], [2026-12-28], [Godwin Agbleze], [Carlo Nardin], [
    - Aggiunta campo scenari d'errore a casi d'uso da UC1 a UC20 e correzione testuale scenari alternativi],
    [0.5.1], [2026-12-19], [Carlo Nardin], [Mattia Pasquato], [
    - Correzioni ai casi d'uso da UC26 a UC40],
    [0.5.0], [2026-12-19], [Carlo Nardin], [Mattia Pasquato], [
    - Scrittura dei casi d'uso del Fascicolo Digitale da UC26 a UC40 con relativi diagrammi],
    [0.4.1], [2026-12-18], [Carlo Nardin], [Mattia Pasquato], [
    - Aggiornamento della sezione 3.1 con l'introduzione degli scenari di errore
    - Correzioni ai casi d'uso da UC21 a UC25],
    [0.4.0], [2026-12-17], [Carlo Nardin], [Mattia Pasquato], [
    - Scrittura dei casi d'uso su profilo utente e diritti GDPR da UC21 a UC25 con relativi diagrammi],
    [0.3.4], [2026-12-14], [Giacomo Ravazzolo], [Mattia Pasquato], [- Correzioni minori],
    [0.3.3], [2026-12-13], [Giacomo Ravazzolo], [Mattia Pasquato], [- Correzioni occorrenze dei termini presenti nel glossario],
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
#pagebreak(weak: true)

#outline(
    title: [Elenco delle immagini],
    target: figure.where(kind: image),
  )
#pagebreak(weak: true)

= Introduzione

== Scopo del documento
Il presente documento di _Analisi dei Requisiti_ ha lo scopo di definire e strutturare i bisogni espressi dalla proponente *Miriade Srl* per il progetto *RareCare* (#g[Capitolato] C5), traducendoli in #g[requisiti] software chiari, classificati e tracciabili.

L'obiettivo del documento è duplice:
- fornire un punto di riferimento condiviso tra il gruppo *DeadlockGuild*, l'azienda proponente e i committenti (*Prof. Tullio Vardanega* e *Prof. Riccardo Cardin*) in merito alle capacità attese dal sistema;
- costituire la base conoscitiva su cui fondare le successive attività di progettazione architetturale, sviluppo e #g[validazione] del prodotto fino alla revisione #g[RTB] (_Requirements and Technology Baseline_) e al collaudo finale.

== Scopo del prodotto
*RareCare* è una piattaforma digitale e multipiattaforma dotata di un assistente virtuale basato su #g[Intelligenza Artificiale], ideata per supportare la gestione quotidiana delle malattie rare e ad alta complessità assistenziale. In particolare, il progetto si concentra inizialmente sulla *#g[Sindrome di Sanfilippo]* (Mucopolisaccaridosi di tipo III), una patologia neurodegenerativa progressiva che comporta una perdita graduale delle capacità cognitive, motorie e relazionali.

Allo stato attuale (situazione _AS-IS_), le famiglie dei pazienti affrontano un forte isolamento e una marcata frammentazione dei servizi, trovandosi a dover coordinare autonomamente le comunicazioni e la documentazione tra centri clinici specialistici, pediatri, terapisti, istituti scolastici, servizi sociali ed enti amministrativi. Ciò genera un pesante carico organizzativo ed emotivo sui #g[Caregiver].

Il prodotto mira a trasformare questo scenario in un percorso assistenziale coordinato e accessibile (situazione _TO-BE_), affiancando e potenziando la figura umana del *#g[Care Navigator]* (con funzioni di #g[_case manager_]). La piattaforma agisce quindi come connettore tecnologico e punto di riferimento stabile, centralizzando in sicurezza documenti, scadenze, checklist operative e comunicazioni tra tutti gli #g[attori] della rete di cura.

== Glossario
Al fine di evitare ambiguità terminologiche e incomprensioni relative a vocaboli tecnici, acronimi e concetti di dominio derivanti dall’uso del linguaggio naturale, il gruppo redige e mantiene un _Glossario_ esterno. I termini in esso definiti sono contrassegnati nel corpo del testo, a ogni loro occorrenza, con la lettera *G* posta a pedice (ad esempio: #g[Termine]).

== Maturità e miglioramenti del documento
Il presente documento è soggetto a un processo di redazione incrementale e a spirale: non va quindi considerato definitivo fino al consolidamento delle relative #g[Baseline], ma evolve progressivamente con l'approfondimento del dominio applicativo e con i confronti periodici tra il gruppo *DeadlockGuild* e la proponente *Miriade Srl*.

Ogni variazione, aggiunta o affinamento dei #g[_Casi d'Uso_] e dei #g[requisiti] viene tracciato tramite il sistema di #g[versionamento] e riportato nel _Registro delle modifiche_, al fine di mantenere la coerenza e la tracciabilità del documento lungo tutto il ciclo di sviluppo fino alla revisione #g[RTB] e al collaudo finale.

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
Il progetto *RareCare* si pone l'obiettivo di ridurre il divario informativo e organizzativo che grava sulle famiglie colpite da patologie rare, perseguendo cinque finalità principali:
1. *Orientamento continuo e affidabile*: guidare familiari e operatori nella comprensione dei protocolli sanitari, delle pratiche burocratiche e dei diritti/benefici di legge, rendendo accessibili informazioni complesse.
2. *Coordinamento sicuro della rete di cura*: mettere in comunicazione strutturata la famiglia, il #g[Care Navigator], i professionisti sanitari e gli enti coinvolti, garantendo che ciascun soggetto acceda esclusivamente ai dati pertinenti al proprio ruolo e autorizzati per lo specifico paziente.
3. *Gestione proattiva di attività e scadenze*: accompagnare il percorso assistenziale attraverso checklist dinamiche e personalizzabili, configurabili in base alle esigenze del paziente, per monitorare in modo ordinato gli impegni e prevenire dimenticanze su visite, esami, terapie e rinnovi amministrativi o scolastici (#g[PAI], #g[PEI], invalidità).
4. *Supporto decisionale basato su fonti verificate*: impiegare modelli di #g[LLM] e architetture #g[RAG] per estrarre informazioni da documentazione clinica e normativa già validata, mantenendo sempre il controllo e la conferma finale in capo all'essere umano.
5. *Riusabilità ed estendibilità del sistema*: disaccoppiare il nucleo applicativo della piattaforma dalle specificità della singola malattia rara attraverso un modello a plugin (#g[Disease Pack]), così da permettere l'adozione futura della piattaforma per altre patologie senza intervenire sul codice del _core_.

== Funzionalità e vincoli del prodotto

=== Macro-funzionalità del prodotto
La piattaforma si articola nelle seguenti macro-aree funzionali:
- *Hub di Coordinamento e Rete Integrata di Comunicazione*: ambiente collaborativo che permette al #g[caregiver] di creare la rete di cura con gli #g[attori] associati al paziente, gestirne in modo granulare i permessi (basati su ruolo, relazione con il paziente e visibilità del singolo documento) e scambiare direttamente messaggi e documentazione.
- *#g[Fascicolo Digitale] e #g[Document Repository]*: archivio cifrato per il caricamento, il #g[versionamento], la conservazione e la condivisione controllata di referti medici, piani terapeutici (#g[PAI]), piani educativi (#g[PEI]) e certificazioni amministrative.
- *Checklist*: gestione di liste di attività (_to-do list_) personalizzate dal #g[caregiver] o proposte automaticamente dal sistema, soggette a validazione umana.
- *Motore di #g[Workflow], Scadenze e Notifiche*: gestione delle scadenze cliniche e burocratiche registrate dal #g[caregiver], per le quali il sistema provvede automaticamente a pianificare e inviare i relativi promemoria, con eventuale segnalazione al #g[Care Navigator], se presente, in caso di mancato completamento.
- *Assistente Conversazionale #g[RAG] (_#g[Care Navigator] #g[AI] Assistant_)*: chat interattiva in linguaggio naturale che risponde a quesiti clinico-informativi e amministrativi attingendo esclusivamente alla base di conoscenza validata del #g[Disease Pack], citando le fonti utilizzate, dichiarando i propri limiti quando l'informazione non è disponibile e astenendosi da qualsiasi decisione medica.
- *Architettura Modulare a #g[Disease Pack]*: gestione di pacchetti configurativi e documentali specifici per patologia (contenenti fasi della malattia, template di checklist e scadenze, documenti validati per il #g[RAG], vocabolari clinici e istruzioni di contesto per l'assistente).
- *Funzionalità evolutive e opzionali*:
  - estrazione automatica di entità cliniche e scadenze da documenti caricati e note testuali o vocali tramite tecniche #g[NLP] / #g[NER], a supporto della registrazione manuale, e sintesi di checklist dai piani #g[PAI]/#g[PEI], sempre subordinate a revisione e conferma umana;
  - modulo di *mappatura geospaziale* dei centri clinici e dei servizi territoriali (primo #g[requisito] opzionale per priorità);
  - *assistente vocale (_Voice Bot_)* per l'interazione a mani libere in mobilità o emergenza (secondo #g[requisito] opzionale per priorità);
  - *analisi predittiva dei bisogni* tramite modelli di #g[Machine Learning] (terzo #g[requisito] opzionale per priorità).

=== Vincoli generali del prodotto
Lo sviluppo e il funzionamento del sistema sono soggetti ai seguenti vincoli principali:
- *Protezione dei dati sanitari e conformità normativa*: il sistema tratta categorie particolari di dati personali (dati relativi alla salute, inclusi quelli di minori, art. 9 #g[GDPR]) e deve rispettare i principi di #g[Privacy by Design] e #g[Privacy by Default], la gestione esplicita e revocabile dei consensi, il tracciamento immutabile degli accessi (#g[Audit log]) e la residenza dei dati nell'Unione Europea.
- *Assenza di autonomia decisionale medica dell'IA*: per vincolo normativo e di sicurezza del paziente, l'#g[intelligenza artificiale] non può prendere decisioni cliniche autonome; ogni suggerimento, checklist o dato estratto dall'IA richiede un'esplicita approvazione umana prima di diventare effettivo.
- *Perimetro del dominio e validazione delle fonti*: per l'intero progetto viene realizzato esclusivamente il #g[Disease Pack] relativo alla #g[Sindrome di Sanfilippo], i cui contenuti documentali sono forniti già validati dall'associazione *Sanfilippo Fighters*.
- *Assenza di dati reali in fase di sviluppo e test*: non è previsto l'utilizzo di dati appartenenti a pazienti reali; tutte le attività di sviluppo e #g[verifica] si basano su dati fittizi (#g[Mock data]).
- *Scelte tecnologiche e infrastrutturali*: le tecnologie indicate nel #g[capitolato] (stack cloud #g[AWS], #g[Flutter], #g[Amazon Bedrock], #g[Amazon Cognito]) rappresentano raccomandazioni non vincolanti da cui il gruppo può discostarsi motivando le proprie scelte. La proponente mette a disposizione account #g[AWS] con permessi controllati e limiti settimanali sul consumo di token dei modelli linguistici.

== Utenti e loro caratteristiche
Il sistema si rivolge a una rete eterogenea di #g[attori] che ruotano attorno al paziente. A seguito del *#g[Design Sprint]*, che ha permesso di comprendere meglio il contesto e definire con maggiore precisione i ruoli, le figure di riferimento sono le seguenti:
- *#g[Caregiver] (Famiglia/Tutore)*: è l'utente primario della piattaforma. Crea il profilo del paziente, costruisce e gestisce la rete di cura, definendo i permessi dei diversi #g[attori] coinvolti. Poiché spesso opera in condizioni di forte stress emotivo e carico organizzativo, ha bisogno di un'interfaccia empatica, accessibile e a basso sforzo cognitivo. Gestisce il fascicolo del paziente, organizza le attività quotidiane tramite checklist e scadenze, consulta l'assistente virtuale e decide in modo granulare quali documenti condividere.
- *#g[Care Navigator]*: figura di riferimento umana (con funzione di #g[case manager]) che accompagna e coordina la famiglia lungo il percorso assistenziale. Quando presente, monitora l'avanzamento delle attività e riceve segnalazioni sulle scadenze non completate; quando manca, la piattaforma supporta direttamente il #g[caregiver] nell'organizzazione del percorso.
- *Professionista sanitario*: consulta e carica la documentazione clinica di propria competenza relativa ai pazienti che ha in carico (quali gli esami richiesti e i referti esplicitamente condivisi dalla famiglia). Non ha facoltà di modificare il #g[Disease Pack]. Include:
  - *Medico*: segue il paziente in visite e controlli periodici, valuta esami e referti e indica le azioni cliniche da intraprendere.
  - *Terapista*: affianca con continuità il paziente nei percorsi riabilitativi e terapeutici nella quotidianità.
  - *Infermiere*: offre supporto nelle situazioni più complesse che richiedono competenze sanitarie nella gestione quotidiana.
- *Babysitter*: figura di supporto non sanitaria che segue il paziente in momenti in cui il #g[caregiver] non è disponibile. Accede solo alle informazioni e alle attività condivise dal #g[caregiver].
- *Scuola e insegnanti*: #g[attori] interni alla rete di cura (come docenti o referenti scolastici per il #g[PEI]) che seguono il paziente durante la giornata. Possono consultare i documenti condivisi dal #g[caregiver], scambiare messaggi con lui e condividere documentazione pertinente al percorso scolastico.
- *Amministratore di sistema*: figura tecnica, ricoperta durante il progetto dal gruppo di sviluppo, che carica e mantiene i #g[Disease Pack] e gli eventuali dati di configurazione della piattaforma (come l'elenco delle strutture del modulo geospaziale). È l'unico #g[attore] autorizzato a modificare i #g[Disease Pack].


#pagebreak()

= Casi d'Uso
== Introduzione
Questa sezione descrive i #g[casi d'uso] individuati per il progetto *RareCare* dal gruppo *DeadlockGuild*. Le fonti da cui sono stati ricavati sono:
- il #g[capitolato] d'appalto proposto da *Miriade Srl*;
- il workshop con la proponente e con l'associazione *Sanfilippo Fighters*;
- le riunioni sostenute con la proponente.

Ogni #g[caso d'uso] è identificato in modo univoco dalla sigla UC seguita da un numero progressivo, a cui segue un titolo che ne sintetizza lo scopo (ad esempio UC1 - Registrazione). Ogni #g[caso d'uso] è descritto attraverso le seguenti informazioni:

- *#g[Attore] principale:* l'#g[attore] che avvia attivamente l'interazione con il sistema per raggiungere un proprio obiettivo, dando inizio allo scenario principale.
- *#g[Attori] secondari:* #g[attori] (utenti o sistemi esterni) coinvolti nel #g[caso d'uso], che non ne determinano l'avvio ma forniscono input, risorse o servizi necessari al suo completamento, oppure agiscono in risposta a richieste del sistema. 
- *Precondizioni:* condizioni che devono essere vere affinché il #g[caso d'uso] possa iniziare, ovvero lo stato in cui si trova il sistema prima della sua esecuzione.
- *Postcondizioni:* stato in cui viene lasciato il sistema al termine del #g[caso d'uso], a seguito del completamento dello scenario principale.
- *Trigger:* evento o azione specifica che dà avvio all'esecuzione del #g[caso d'uso].
- *Scenario principale:* sequenza ordinata dei passi, eseguiti da #g[attori] e sistema, che porta dalle precondizioni alle postcondizioni quando tutto si svolge come previsto.
- *Scenari alternativi:* sequenze di passi che deviano dallo scenario principale per scelte opzionali dell'#g[attore] o condizioni particolari, riportando comunque il sistema al raggiungimento delle postcondizioni dello scenario principale.
- *Scenari di errore:* sequenze di passi che si verificano in presenza di errori o condizioni che impediscono il completamento dello scenario principale, lasciando il sistema in uno stato diverso da quello previsto dalle postcondizioni.
- *Inclusioni:* riferimenti ai #g[casi d'uso] che il #g[caso d'uso] corrente richiama sempre e incondizionatamente durante il proprio scenario principale, per riutilizzare funzionalità comuni a più #g[casi d'uso].  
- *Estensioni:* riferimenti ai #g[casi d'uso] che si aggiungono al #g[caso d'uso] corrente solo al verificarsi di una determinata condizione, in un punto preciso del suo scenario (extension point).  
- *Generalizzazioni:* riferimenti ai #g[casi d'uso] (o agli #g[attori]) più generali da cui il #g[caso d'uso] corrente deriva, ereditandone il comportamento e aggiungendo o modificando alcuni aspetti.  

Le relazioni di generalizzazione, estensione e inclusione con altri #g[casi d'uso] sono indicate esplicitamente, tramite il relativo identificativo, nei #g[casi d'uso] interessati.

== Attori
#set list(marker: ([•], [◦], [-]))

Gli #g[attori] individuati per il progetto *RareCare* sono i seguenti:
- *Utente*: utente non ancora riconosciuto dal sistema, con o senza un account, che può registrarsi o autenticarsi.
- *Utente autenticato*: qualunque utente che abbia effettuato l'accesso alla piattaforma. È la generalizzazione di Membro della rete di cura e Amministratore di sistema.
  - *Amministratore di sistema*: utente autenticato responsabile della gestione dei #g[Disease Pack]. Specializza Utente autenticato.
  - *Membro della rete di cura*: utente autenticato che fa parte della rete di cura di uno o più pazienti, come il #g[Care Navigator], il medico, il terapista, l'infermiere, la babysitter o l'insegnante. È la generalizzazione di #g[Caregiver] e specializza Utente autenticato.
    - *#g[Caregiver]*: familiare o tutore che ha la responsabilità del paziente e ne gestisce la rete di cura. Eredita da Membro della rete di cura.
- *Servizio di autenticazione:* servizio esterno di gestione delle identità e di verifica a più fattori, con cui il sistema interagisce per registrare e autenticare gli utenti.

== Elenco dei Casi d'uso
#set list(marker: ([•], [◦]))
=== UC1 - Registrazione dell'utente <uc1>
#figure(
  placeholder("UC1-UC7"),
  kind: image,
  caption: [Diagramma dei #g[casi d'uso] UC1, UC2, UC3, UC4, UC5, UC6 e UC7],
) <fig_uc1>

- *#g[Attore] principale:* Utente
- *#g[Attori] secondari:* Servizio di autenticazione
- *Precondizioni:*
  - L'utente ha accesso all'applicazione.
  - L'utente non possiede un account.
- *Postcondizioni:*
  - Il sistema ha creato un account associato all'indirizzo email indicato e ha salvato nome e cognome nel profilo dell'utente.
  - L'account è stato attivato tramite la verifica dell'indirizzo email.
  - Il consenso dell'utente al trattamento dei dati è salvato nel sistema con data e ora di conferma.
- *Trigger:* L'utente seleziona l'opzione di registrazione per creare un account.
- *Scenario principale:*
  + Il sistema mostra il modulo di registrazione.
  + L'utente inserisce il proprio nome (#link(<uc2>)[UC2]).
  + L'utente inserisce il proprio cognome (#link(<uc3>)[UC3]).
  + L'utente inserisce il proprio indirizzo email (#link(<uc4>)[UC4]).
  + L'utente inserisce la password (#link(<uc5>)[UC5]).
  + L'utente accetta l'informativa sulla privacy prestando il consenso al trattamento dei dati sanitari (#link(<uc6>)[UC6]).
  + L'utente conferma l'invio dei dati.
  + Il sistema verifica che i campi siano compilati e in un formato valido.
  + Il sistema invia i dati al servizio di autenticazione, che verifica che l'indirizzo email non sia già associato a un account.
  + Il servizio di autenticazione crea l'account all'indirizzo email fornito, salva il nome e il cognome dell'utente associandoli al profilo e invia all'utente un'email contenente un link di verifica.
  + Il sistema informa l'utente che l'email di conferma è stata inviata.
  + L'utente apre il link di conferma ricevuto via email.
  + Il servizio di autenticazione verifica il link e attiva l'account.
  + Il sistema salva il consenso al trattamento dei dati, associandolo all'account dell'utente con data e ora di conferma.
  + Il sistema informa l'utente che la registrazione è stata completata.
- *Scenari alternativi:*
  - Al passo 8, se il nome o il cognome non sono in un formato valido, il sistema segnala l'errore e si torna al passo 2 dove l'utente può correggerli.
  - Al passo 8, se l'indirizzo email non è in un formato valido, il sistema segnala l'errore e si torna al passo 4 dove l'utente può correggerlo.
  - Al passo 8, se la password non rispetta i criteri richiesti, il sistema segnala l'errore e si torna al passo 5 dove l'utente può correggerla.
  - Al passo 8, se ci sono campi obbligatori mancanti, il sistema segnala l'errore e si torna al passo 2.
  - Al passo 8, se l'informativa sulla privacy non è stata accettata, il sistema segnala l'errore e si torna al passo 6.
- *Scenari di errore:*
  - Al passo 9, se l'indirizzo email è già associato a un account, il sistema informa l'utente e il #g[caso d'uso] termina.
  - Al passo 13, se l'utente apre un link di conferma scaduto, l'account resta non attivo e si procede con #link(<uc7>)[UC7].
- *Inclusioni:* 
  - #link(<uc2>)[UC2 - Inserimento del nome durante la registrazione]
  - #link(<uc3>)[UC3 - Inserimento del cognome durante la registrazione]
  - #link(<uc4>)[UC4 - Inserimento indirizzo email durante la registrazione]
  - #link(<uc5>)[UC5 - Inserimento password durante la registrazione]
  - #link(<uc6>)[UC6 - Presa visione dell'informativa e consenso al trattamento dei dati]
- *Estensioni:* -
- *Generalizzazioni:* -

=== UC2 - Inserimento del nome durante la registrazione <uc2>
- *#g[Attore] principale:* Utente
- *#g[Attori] secondari:* -
- *Precondizioni:*
  - #link(<uc1>)[UC1] è in esecuzione ed è giunto al passo 2.
  - Il sistema mostra all'utente il campo per il nome nel modulo di registrazione.
- *Postcondizioni:*
  - Il sistema ha acquisito il nome indicato dall'utente, che verrà verificato da #link(<uc1>)[UC1].
- *Trigger:* Lo scenario principale di #link(<uc1>)[UC1] raggiunge il passo 2 e richiede all'utente l'inserimento del nome.
- *Scenario principale:*
  + Il sistema mostra il campo per l'inserimento del nome.
  + L'utente inserisce il proprio nome.
  + Il sistema acquisisce il dato inserito nel campo nome del modulo di registrazione.
- *Scenari alternativi:*
  - Al passo 2, se l'utente lascia il campo per il nome vuoto o inserisce un valore non valido, l'errore viene segnalato da #link(<uc1>)[UC1] al passo 8, durante la verifica dei dati inviati.
- *Scenari di errore:* -
- *Inclusioni:* -
- *Estensioni:* -
- *Generalizzazioni:* -

=== UC3 - Inserimento del cognome durante la registrazione <uc3>
- *#g[Attore] principale:* Utente
- *#g[Attori] secondari:* -
- *Precondizioni:*
  - #link(<uc1>)[UC1] è in esecuzione ed è giunto al passo 3.
  - Il sistema mostra all'utente il campo per il cognome nel modulo di registrazione.
- *Postcondizioni:*
  - Il sistema ha acquisito il cognome indicato dall'utente, che verrà verificato da #link(<uc1>)[UC1].
- *Trigger:* Lo scenario principale di #link(<uc1>)[UC1] raggiunge il passo 3 e richiede all'utente l'inserimento del cognome.
- *Scenario principale:*
  + Il sistema mostra il campo per l'inserimento del cognome.
  + L'utente inserisce il proprio cognome.
  + Il sistema acquisisce il dato inserito nel campo cognome del modulo di registrazione.
- *Scenari alternativi:*
  - Al passo 2, se l'utente lascia il campo per il cognome vuoto o inserisce un valore non valido, l'errore viene segnalato da #link(<uc1>)[UC1] al passo 8, durante la verifica dei dati inviati.
- *Scenari di errore:* -
- *Inclusioni:* -
- *Estensioni:* -
- *Generalizzazioni:* -

=== UC4 - Inserimento indirizzo email durante la registrazione <uc4>
- *#g[Attore] principale:* Utente
- *#g[Attori] secondari:* -
- *Precondizioni:*
  - #link(<uc1>)[UC1] è in esecuzione ed è giunto al passo 4.
  - Il sistema mostra all'utente il campo email nel modulo di registrazione.
- *Postcondizioni:*
  - Il sistema ha acquisito l'indirizzo email indicato dall'utente, che verrà verificato da #link(<uc1>)[UC1].
- *Trigger:* Lo scenario principale di #link(<uc1>)[UC1] raggiunge il passo 4 e richiede all'utente l'inserimento dell'indirizzo email.
- *Scenario principale:*
  + Il sistema mostra il campo per l'inserimento dell'indirizzo email.
  + L'utente inserisce il proprio indirizzo email.
  + Il sistema acquisisce il dato inserito nel campo email del modulo di registrazione.
- *Scenari alternativi:*
  - Al passo 2, se l'utente lascia il campo per l'indirizzo email vuoto o inserisce un indirizzo non valido, l'errore viene segnalato da #link(<uc1>)[UC1] al passo 8, durante la verifica dei dati inviati.
- *Scenari di errore:* -
- *Inclusioni:* -
- *Estensioni:* -
- *Generalizzazioni:* -

=== UC5 - Inserimento password durante la registrazione <uc5>
- *#g[Attore] principale:* Utente
- *#g[Attori] secondari:* -
- *Precondizioni:*
  - #link(<uc1>)[UC1] è in esecuzione ed è giunto al passo 5.
  - Il sistema mostra all'utente il campo password nel modulo di registrazione.
- *Postcondizioni:*
  - Il sistema ha acquisito la password indicata dall'utente, che verrà verificata da #link(<uc1>)[UC1].
- *Trigger:* Lo scenario principale di #link(<uc1>)[UC1] ha raggiunto il passo 5 e richiede all'utente di inserire la password.
- *Scenario principale:*
  + Il sistema mostra il campo per l'inserimento della password nel modulo di registrazione.
  + L'utente inserisce la password.
  + Il sistema acquisisce il dato inserito nel campo password del modulo di registrazione.
- *Scenari alternativi:*
  - Al passo 2, se l'utente lascia il campo vuoto o inserisce una password che non rispetta i criteri richiesti, l'errore viene segnalato da #link(<uc1>)[UC1] al passo 8, durante la verifica dei dati.
- *Scenari di errore:* -
- *Inclusioni:* -
- *Estensioni:* -
- *Generalizzazioni:* -

=== UC6 - Presa visione dell'informativa e consenso al trattamento dei dati <uc6>
- *#g[Attore] principale:* Utente
- *#g[Attori] secondari:* -
- *Precondizioni:*
  - #link(<uc1>)[UC1] è in esecuzione ed è giunto al passo 6.
  - Il sistema mostra all'utente il campo per la visione e l'accettazione dell'informativa sulla privacy.
  - L'utente non ha ancora accettato l'informativa sulla privacy e sul trattamento dei dati prevista dal #g[GDPR].
- *Postcondizioni:*
  - Il sistema ha acquisito l'accettazione dell'informativa sulla privacy da parte dell'utente.
- *Trigger:* Lo scenario principale di #link(<uc1>)[UC1] raggiunge il passo 6 e invita l'utente a leggere e confermare l'informativa sulla privacy come richiesto dal #g[GDPR].
- *Scenario principale:*
  + Il sistema mostra all'utente l'informativa sul trattamento dei dati.
  + L'utente accetta l'informativa sulla privacy prestando il consenso al trattamento dei dati sanitari.
  + Il sistema acquisisce l'accettazione al trattamento dei dati.
- *Scenari alternativi:*
  - Al passo 2, se l'utente rifiuta di prestare il consenso richiesto per il trattamento dei dati, il sistema non registra il consenso, informa l'utente che senza accettare l'informativa non è possibile usare l'applicazione e segnala l'errore in #link(<uc1>)[UC1] al passo 8, durante la verifica dei dati inviati.
- *Scenari di errore:* -
- *Inclusioni:* -
- *Estensioni:* -
- *Generalizzazioni:* -

=== UC7 - Registrazione fallita <uc7>
- *#g[Attore] principale:* Utente
- *#g[Attori] secondari:* Servizio di autenticazione
- *Precondizioni:*
  - #link(<uc1>)[UC1] è in esecuzione e ha raggiunto il passo 13.
  - Il link di conferma inviato all'utente è scaduto.
- *Postcondizioni:*
  - La registrazione non viene completata e l'account non viene attivato.
  - I dati della registrazione non confermata non sono più utilizzabili, così l'utente può registrarsi di nuovo con lo stesso indirizzo email.
- *Trigger:* Lo scenario principale di #link(<uc1>)[UC1] ha raggiunto il passo 13 e l'utente apre il link di conferma dopo la sua scadenza.
- *Scenario principale:*
  + Il servizio di autenticazione segnala al sistema che il link di conferma è scaduto. 
  + Il sistema informa l'utente, con un messaggio di errore, che la registrazione non è stata completata.
  + Il sistema invalida la procedura di creazione account e offre all'utente la possibilità di avviare una nuova registrazione.
- *Scenari alternativi:* - 
- *Scenari di errore:* -
- *Inclusioni:* -
- *Estensioni:* - 
- *Generalizzazioni:* -

#pagebreak(weak: true)

=== UC8 - Autenticazione dell'utente <uc8>
#figure(
  placeholder("UC8-UC11"),
  kind: image,
  caption: [Diagramma dei #g[casi d'uso] UC8, UC9, UC10 e UC11],
) <fig_uc2>

- *#g[Attore] principale:* Utente
- *#g[Attori] secondari:* Servizio di autenticazione
- *Precondizioni:*
  - L'utente ha accesso all'applicazione.
  - L'utente possiede un account attivo.
  - L'utente non dispone di una #g[sessione] di autenticazione già attiva sul dispositivo in uso.
- *Postcondizioni:*
  - L'utente risulta autenticato nel sistema.
  - Il sistema presenta l'interfaccia corrispondente al ruolo dell'utente.
- *Trigger:* L'utente seleziona l'opzione di accesso all'applicazione.
- *Scenario principale:*
  + Il sistema mostra il modulo di accesso.
  + L'utente inserisce il proprio indirizzo email (#link(<uc9>)[UC9]).
  + L'utente inserisce la password (#link(<uc10>)[UC10]).
  + L'utente conferma l'invio dei dati.
  + Il sistema verifica che i campi siano compilati e in un formato valido.
  + Il sistema invia le credenziali al servizio di autenticazione, che verifica che corrispondano a un account esistente e controlla se per l'utente è prevista la verifica a più fattori.
  + Il sistema consente l'accesso e mostra l'interfaccia corrispondente al ruolo dell'utente.
- *Scenari alternativi:*
  - Al passo 5, se un campo è vuoto o l'indirizzo email non è in un formato valido, il sistema segnala l'errore e si torna al passo 2.
  - Al passo 5, se la password non rispetta i criteri richiesti, il sistema segnala un errore generico e si torna al passo 3.
  - Al passo 6, se l'account richiede la verifica a più fattori, il sistema richiede il secondo fattore di verifica, l'utente lo inserisce e il servizio di autenticazione ne verifica la validità confermando l'identità prima di proseguire al passo 7.
  - Al passo 6, se il consenso al trattamento dei dati risulta revocato (#link(<uc32>)[UC32]), il sistema avvia la riaccettazione del consenso (#link(<uc33>)[UC33]) prima di proseguire al passo 7.
- *Scenari di errore:*
  - Al passo 6, se le credenziali non corrispondono a nessun account, l'accesso viene negato e si procede con #link(<uc11>)[UC11].
  - Al passo 6, nel caso in cui sia richiesto il secondo fattore di verifica e il codice inserito risulti errato o scaduto, l'accesso viene negato e si procede con #link(<uc11>)[UC11].
- *Inclusioni:*
  - #link(<uc9>)[UC9 - Inserimento indirizzo email durante l'autenticazione]
  - #link(<uc10>)[UC10 - Inserimento password durante l'autenticazione]
- *Estensioni:*
  - #link(<uc33>)[UC33 - Riaccettazione del consenso al trattamento dei dati personali]
- *Generalizzazioni:* -

=== UC9 - Inserimento indirizzo email durante l'autenticazione <uc9>
- *#g[Attore] principale:* Utente
- *#g[Attori] secondari:* -
- *Precondizioni:*
  - #link(<uc8>)[UC8] è in esecuzione ed è giunto al passo 2.
  - Il sistema mostra all'utente il campo per l'indirizzo email.
- *Postcondizioni:*
  - Il sistema ha acquisito l'indirizzo email indicato dall'utente, che verrà verificato da #link(<uc8>)[UC8].
- *Trigger:* #link(<uc8>)[UC8] giunge al passo 2 e richiede l'inserimento dell'indirizzo email.
- *Scenario principale:*
  + Il sistema mostra il campo per l'inserimento dell'indirizzo email.
  + L'utente inserisce il proprio indirizzo email.
  + Il sistema acquisisce il dato inserito nel campo per l'indirizzo email.
- *Scenari alternativi:*
  - Al passo 2, se l'utente lascia il campo vuoto o inserisce un indirizzo email non valido, l'errore viene segnalato da #link(<uc8>)[UC8] al passo 5, durante la verifica dei dati.
- *Scenari di errore:* -
- *Inclusioni:* -
- *Estensioni:* -
- *Generalizzazioni:* -

=== UC10 - Inserimento password durante l'autenticazione <uc10>
- *#g[Attore] principale:* Utente
- *#g[Attori] secondari:* -
- *Precondizioni:*
  - #link(<uc8>)[UC8] è in esecuzione ed è giunto al passo 3.
  - Il sistema mostra all'utente il campo per l'inserimento della password.
- *Postcondizioni:*
  - Il sistema ha acquisito la password indicata dall'utente, che verrà verificata da #link(<uc8>)[UC8].
- *Trigger:* #link(<uc8>)[UC8] giunge al passo 3 e richiede l'inserimento della password.
- *Scenario principale:*
  + Il sistema mostra il campo per l'inserimento della password.
  + L'utente inserisce la password.
  + Il sistema acquisisce il dato inserito nel campo password.
- *Scenari alternativi:*
  - Al passo 2, se l'utente lascia il campo vuoto o inserisce una password che non rispetta i criteri richiesti, l'errore generico viene segnalato da #link(<uc8>)[UC8] al passo 5, durante la verifica dei dati.
- *Scenari di errore:* -
- *Inclusioni:* -
- *Estensioni:* -
- *Generalizzazioni:* -

=== UC11 - Autenticazione fallita <uc11>
- *#g[Attore] principale:* Utente
- *#g[Attori] secondari:* Servizio di autenticazione
- *Precondizioni:*
  - #link(<uc8>)[UC8] è in esecuzione.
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
- *Scenari di errore:* -
- *Inclusioni:* -
- *Estensioni:* -
- *Generalizzazioni:* -

=== UC12 - Logout dall'applicazione <uc12>
#figure(
  placeholder("UC12"),
  kind: image,
  caption: [Diagramma del #g[caso d'uso] UC12],
) <fig_uc3>

- *#g[Attore] principale:* Utente autenticato
- *#g[Attori] secondari:* -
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
- *Scenari di errore:* -
- *Inclusioni:* -
- *Estensioni:* -
- *Generalizzazioni:* -

#pagebreak(weak: true)

=== UC13 - Recupero della password <uc13>
#figure(
  placeholder("UC13-UC17"),
  kind: image,
  caption: [Diagramma dei #g[casi d'uso] UC13, UC14, UC15, UC16 e UC17],
) <fig_uc4>

- *#g[Attore] principale:* Utente
- *#g[Attori] secondari:* Servizio di autenticazione
- *Precondizioni:*
  - L'utente è registrato ma non è autenticato.
- *Postcondizioni:*
  - La password precedente non è più valida e l'utente può accedere con quella nuova.
  - L'utente rimane non autenticato e nella schermata del modulo di accesso.
- *Trigger:* L'utente seleziona l'opzione di recupero della password nel modulo di accesso.
- *Scenario principale:*
  + Il sistema mostra il modulo per il recupero della password.
  + Il sistema chiede all'utente di inserire il proprio indirizzo email.
  + L'utente inserisce il proprio indirizzo email nel campo apposito (#link(<uc14>)[UC14]).
  + L'utente conferma l'invio dei dati.
  + Il sistema verifica che il campo sia compilato e che l'indirizzo email sia in un formato valido.
  + Il sistema invia l'indirizzo email inserito dall'utente al servizio di autenticazione.
  + Il servizio di autenticazione verifica l'email dell'utente e invia a tale indirizzo un codice #g[OTP].
  + Il sistema informa l'utente che riceverà un codice #g[OTP] per il recupero della password.
  + L'utente inserisce nel campo opportuno il codice #g[OTP] ricevuto (#link(<uc15>)[UC15]).
  + L'utente inserisce nel campo opportuno la nuova password (#link(<uc16>)[UC16]).
  + L'utente conferma l'invio dei dati.
  + Il sistema verifica che i campi siano compilati e che la nuova password rispetti i criteri richiesti.
  + Il sistema invia al servizio di autenticazione il codice #g[OTP] e la nuova password inseriti dall'utente.
  + Il servizio di autenticazione verifica che il codice #g[OTP] sia valido e sostituisce la password dell'account con quella nuova.
  + Il servizio di autenticazione comunica al sistema l'esito positivo del recupero della password.
  + Il sistema informa l'utente che la password è stata reimpostata e ripresenta il modulo di accesso.
- *Scenari alternativi:* 
  - Al passo 5, se il campo è vuoto o l'indirizzo email non è in un formato valido, il sistema segnala l'errore e si torna al passo 3.
  - Al passo 7, se l'indirizzo email non è associato a nessun account, il servizio di autenticazione lo comunica al sistema, che informa l'utente con un messaggio di errore generico e si torna al passo 3.
  - Al passo 12, se il campo del codice #g[OTP] è vuoto, il sistema segnala l'errore e si torna al passo 9.
  - Al passo 12, se il campo della nuova password è vuoto o la password non rispetta i criteri richiesti, il sistema segnala l'errore e si torna al passo 10.
- *Scenari di errore:* 
  - Al passo 14, se il codice #g[OTP] non è valido (errato o scaduto), si procede con #link(<uc17>)[UC17].
- *Inclusioni:* 
  - #link(<uc14>)[UC14 - Inserimento indirizzo email durante il recupero password]
  - #link(<uc15>)[UC15 - Inserimento codice OTP]
  - #link(<uc16>)[UC16 - Inserimento della nuova password durante il recupero]
- *Estensioni:* -
- *Generalizzazioni:* -

=== UC14 - Inserimento indirizzo email durante il recupero password <uc14>
- *#g[Attore] principale:* Utente
- *#g[Attori] secondari:* -
- *Precondizioni:*
  - #link(<uc13>)[UC13] è in esecuzione ed è giunto al passo 3.
  - Il sistema mostra all'utente il campo per l'inserimento dell'indirizzo email nel modulo di recupero della password.
- *Postcondizioni:*
  - Il sistema ha acquisito l'indirizzo email inserito dall'utente, che verrà verificato da #link(<uc13>)[UC13].
- *Trigger:* #link(<uc13>)[UC13] giunge al passo 3 e richiede l'inserimento dell'indirizzo email per il recupero della password.
- *Scenario principale:*
  + Il sistema mostra il campo per l'indirizzo email nel modulo di recupero della password.
  + L'utente inserisce il proprio indirizzo email.
  + Il sistema acquisisce il dato inserito nel campo dedicato all'indirizzo email.
- *Scenari alternativi:*
  - Al passo 2, se l'utente lascia il campo vuoto o inserisce un indirizzo email non valido, l'errore viene segnalato da #link(<uc13>)[UC13] al passo 5, durante la verifica dei dati.
- *Scenari di errore:* -
- *Inclusioni:* -
- *Estensioni:* -
- *Generalizzazioni:* -

=== UC15 - Inserimento codice OTP <uc15>
- *#g[Attore] principale:* Utente
- *#g[Attori] secondari:* -
- *Precondizioni:*
  - #link(<uc13>)[UC13] è in esecuzione ed è giunto al passo 9.
  - Il sistema mostra all'utente il campo per il codice #g[OTP].
- *Postcondizioni:*
  - Il sistema ha acquisito il codice #g[OTP] inserito dall'utente, che verrà verificato dal servizio di autenticazione tramite #link(<uc13>)[UC13].
- *Trigger:* #link(<uc13>)[UC13] giunge al passo 9 e richiede l'inserimento del codice #g[OTP].
- *Scenario principale:*
  + Il sistema mostra all'utente il campo per l'inserimento del codice #g[OTP] nel modulo di recupero della password.
  + L'utente inserisce il codice #g[OTP].
  + Il sistema acquisisce il dato inserito nel campo del modulo di recupero password.
- *Scenari alternativi:*
  - Al passo 2, se l'utente lascia il campo vuoto, l'errore viene segnalato da #link(<uc13>)[UC13] al passo 12, durante la verifica dei dati.
  - Al passo 2, se il codice inserito non è valido, l'errore viene segnalato da #link(<uc13>)[UC13] al passo 14, durante la verifica del servizio di autenticazione.
- *Scenari di errore:* -
- *Inclusioni:* -
- *Estensioni:* -
- *Generalizzazioni:* -

=== UC16 - Inserimento della nuova password durante il recupero <uc16>
- *#g[Attore] principale:* Utente
- *#g[Attori] secondari:* -
- *Precondizioni:*
  - #link(<uc13>)[UC13] è in esecuzione ed è giunto al passo 10.
  - Il sistema mostra all'utente il campo per la nuova password.
- *Postcondizioni:*
  - Il sistema ha acquisito la nuova password inserita dall'utente, che verrà verificata da #link(<uc13>)[UC13].
- *Trigger:* #link(<uc13>)[UC13] giunge al passo 10 e richiede l'inserimento della nuova password.
- *Scenario principale:*
  + Il sistema mostra il campo per l'inserimento della nuova password nel modulo di recupero della password.
  + L'utente inserisce la nuova password.
  + Il sistema acquisisce il dato inserito nel campo del modulo di recupero della password.
- *Scenari alternativi:*
  - Al passo 2, se l'utente lascia il campo vuoto o inserisce una password che non rispetta i criteri richiesti, l'errore viene segnalato da #link(<uc13>)[UC13] al passo 12, durante la verifica dei dati.
- *Scenari di errore:* -
- *Inclusioni:* -
- *Estensioni:* -
- *Generalizzazioni:* -

=== UC17 - Recupero password fallito <uc17>
- *#g[Attore] principale:* Utente
- *#g[Attori] secondari:* Servizio di autenticazione
- *Precondizioni:*
  - #link(<uc13>)[UC13] è in esecuzione ed è giunto al passo 14.
  - Il codice #g[OTP] inserito dall'utente non è valido (errato o scaduto).
- *Postcondizioni:*
  - La password dell'account non è stata modificata e l'utente rimane non autenticato.
  - L'utente può avviare di nuovo il recupero a partire dal passo 2 di #link(<uc13>)[UC13].
- *Trigger:* Il servizio di autenticazione comunica al sistema che il codice #g[OTP] inserito dall'utente non è valido.
- *Scenario principale:*
  + Il servizio di autenticazione interrompe la procedura di recupero della password e segnala l'errore al sistema.
  + Il sistema informa l'utente, con un messaggio di errore, che il recupero password non è andato a buon fine.
  + Il sistema ripresenta il modulo di recupero della password e si torna al passo 2 di #link(<uc13>)[UC13].
- *Scenari alternativi:* -
- *Scenari di errore:* -
- *Inclusioni:* -
- *Estensioni:* -
- *Generalizzazioni:* -

#pagebreak(weak: true)

=== UC18 - Visualizzazione del profilo utente <uc18>
#figure(
  placeholder("UC18-UC21"),
  kind: image,
  caption: [Diagramma dei #g[casi d'uso] UC18, UC19, UC20 e UC21],
) <fig_uc5>

- *#g[Attore] principale:* Utente autenticato
- *#g[Attori] secondari:* -
- *Precondizioni:*
  - L'utente è autenticato nell'applicazione.
- *Postcondizioni:*
  - Il sistema mostra i dati anagrafici e di contatto del profilo dell'utente, l'indirizzo email di accesso, gli eventuali ruoli ricoperti nelle reti di cura dei pazienti a cui è collegato e lo stato dell'autenticazione a più fattori (MFA attiva/disattiva).
- *Trigger:* L'utente autenticato seleziona l'opzione per visualizzare il proprio profilo personale.
- *Scenario principale:*
  + Il sistema recupera i dati anagrafici e di contatto del profilo, l'indirizzo email di accesso, gli eventuali ruoli associati all'utente nelle reti di cura a cui partecipa e lo stato della MFA.
  + Il sistema mostra all'utente la schermata del profilo personale.
- *Scenari alternativi:* -
- *Scenari di errore:*
  - Al passo 1, se si verifica un errore nel recupero dei dati del profilo, il sistema mostra un messaggio di errore e lascia l'utente nella schermata precedente.
- *Inclusioni:* -
- *Estensioni:* -
- *Generalizzazioni:* -

=== UC19 - Modifica dei dati del profilo utente <uc19>
- *#g[Attore] principale:* Utente autenticato
- *#g[Attori] secondari:* -
- *Precondizioni:*
  - L'utente è autenticato nell'applicazione.
  - L'utente si trova nella schermata del proprio profilo personale (#link(<uc18>)[UC18]).
- *Postcondizioni:*
  - I dati anagrafici e di contatto del profilo dell'utente sono stati aggiornati nel sistema con i nuovi valori inseriti.
- *Trigger:* L'utente autenticato seleziona l'opzione di modifica dei dati del profilo.
- *Scenario principale:*
  + Il sistema mostra il modulo di modifica compilato con i dati anagrafici e di contatto eventualmente già presenti nel profilo.
  + L'utente autenticato modifica i campi desiderati.
  + L'utente conferma il salvataggio delle modifiche.
  + Il sistema verifica che tutti i campi obbligatori siano compilati e in un formato valido.
  + Il sistema salva i nuovi dati anagrafici e di contatto del profilo dell'utente.
  + Il sistema informa l'utente che il profilo è stato aggiornato e mostra i dati aggiornati.
- *Scenari alternativi:*
  - Al passo 2, l'utente modifica il proprio nome (#link(<uc20>)[UC20]).
  - Al passo 2, l'utente modifica il proprio cognome (#link(<uc21>)[UC21]).
  - Al passo 4, se uno o più campi obbligatori sono vuoti o contengono valori non validi, il sistema non salva le modifiche, segnala l'errore indicando i campi da correggere e si torna al passo 2.
- *Scenari di errore:*
  - Al passo 5, se si verifica un errore durante il salvataggio, il sistema mostra un messaggio di errore e lascia invariati i dati del profilo.
- *Inclusioni:* -
- *Estensioni:*
  - #link(<uc20>)[UC20 - Modifica del nome]
  - #link(<uc21>)[UC21 - Modifica del cognome]
- *Generalizzazioni:* -

=== UC20 - Modifica del nome <uc20>
- *#g[Attore] principale:* Utente autenticato
- *#g[Attori] secondari:* -
- *Precondizioni:*
  - #link(<uc19>)[UC19] è in esecuzione ed è giunto al passo 2.
  - Il sistema mostra all'utente il campo del nome precompilato nel modulo di modifica del profilo.
- *Postcondizioni:*
  - Il sistema ha acquisito il nuovo nome inserito dall'utente, che verrà verificato e salvato da #link(<uc19>)[UC19].
- *Trigger:* L'utente autenticato interviene sul campo del nome nel modulo di modifica del profilo.
- *Scenario principale:*
  + L'utente autenticato inserisce il nuovo nome nel campo dedicato.
  + Il sistema acquisisce il nuovo valore nel modulo di modifica del profilo.
- *Scenari alternativi:*
  - Al passo 1, se l'utente lascia il campo del nome vuoto o inserisce un valore non valido, l'errore viene segnalato da #link(<uc19>)[UC19] al passo 4, durante la verifica dei dati.
- *Scenari di errore:* -
- *Inclusioni:* -
- *Estensioni:* -
- *Generalizzazioni:* -

=== UC21 - Modifica del cognome <uc21>
- *#g[Attore] principale:* Utente autenticato
- *#g[Attori] secondari:* -
- *Precondizioni:*
  - #link(<uc19>)[UC19] è in esecuzione ed è giunto al passo 2.
  - Il sistema mostra all'utente il campo del cognome precompilato nel modulo di modifica del profilo.
- *Postcondizioni:*
  - Il sistema ha acquisito il nuovo cognome inserito dall'utente, che verrà verificato e salvato da #link(<uc19>)[UC19].
- *Trigger:* L'utente autenticato interviene sul campo del cognome nel modulo di modifica del profilo.
- *Scenario principale:*
  + L'utente autenticato inserisce il nuovo cognome nel campo dedicato.
  + Il sistema acquisisce il nuovo valore nel modulo di modifica del profilo.
- *Scenari alternativi:*
  - Al passo 1, se l'utente lascia il campo del cognome vuoto o inserisce un valore non valido, l'errore viene segnalato da #link(<uc19>)[UC19] al passo 4, durante la verifica dei dati.
- *Scenari di errore:* -
- *Inclusioni:* -
- *Estensioni:* -
- *Generalizzazioni:* -

#pagebreak(weak: true)

=== UC22 - Modifica della password <uc22>
#figure(
  placeholder("UC22-UC27"),
  kind: image,
  caption: [Diagramma dei #g[casi d'uso] UC22, UC23, UC24, UC25, UC26 e UC27],
) <fig_uc6>

- *#g[Attore] principale:* Utente autenticato
- *#g[Attori] secondari:* Servizio di autenticazione
- *Precondizioni:*
  - L'utente è autenticato nell'applicazione.
- *Postcondizioni:*
  - La password dell'account è stata sostituita con quella nuova e la vecchia non è più valida per l'accesso.
  - L'utente rimane autenticato nell'applicazione.
- *Trigger:* L'utente seleziona l'opzione di modifica della password del proprio account.
- *Scenario principale:*
  + Il sistema mostra il modulo di modifica della password.
  + L'utente autenticato inserisce la vecchia password (#link(<uc23>)[UC23]).
  + L'utente autenticato inserisce la nuova password (#link(<uc24>)[UC24]).
  + L'utente autenticato inserisce di nuovo la nuova password per confermarla (#link(<uc25>)[UC25]).
  + L'utente conferma l'invio dei dati.
  + Il sistema verifica che i campi siano compilati, che la nuova password rispetti i criteri richiesti e che coincida con la sua conferma.
  + Il sistema invia al servizio di autenticazione i dati inseriti dall'utente.
  + Il servizio di autenticazione verifica che la vecchia password sia corretta e che la nuova sia diversa da essa.
  + Il servizio di autenticazione sostituisce la password dell'account con quella nuova e comunica l'esito positivo al sistema.
  + Il sistema informa l'utente che la password è stata modificata.
- *Scenari alternativi:* 
  - Al passo 6, se l'utente lascia un campo vuoto, il sistema segnala l'errore e si torna al passo 2.
  - Al passo 6, se la nuova password non rispetta i criteri richiesti o non coincide con la sua conferma, il sistema segnala l'errore e si torna al passo 3.
- *Scenari di errore:*
  - Al passo 8, se la vecchia password inserita dall'utente non è corretta, si procede con #link(<uc26>)[UC26].
  - Al passo 8, se la nuova password coincide con la vecchia, si procede con #link(<uc27>)[UC27].
- *Inclusioni:* 
  - #link(<uc23>)[UC23 - Inserimento della vecchia password]
  - #link(<uc24>)[UC24 - Inserimento della nuova password]
  - #link(<uc25>)[UC25 - Conferma della nuova password]
- *Estensioni:* -
- *Generalizzazioni:* -

=== UC23 - Inserimento della vecchia password <uc23>
- *#g[Attore] principale:* Utente autenticato
- *#g[Attori] secondari:* -
- *Precondizioni:*
  - #link(<uc22>)[UC22] è in esecuzione ed è giunto al passo 2.
  - Il sistema mostra all'utente il campo per inserire la vecchia password.
- *Postcondizioni:*
  - Il sistema ha acquisito la vecchia password inserita dall'utente, che verrà verificata dal servizio di autenticazione tramite #link(<uc22>)[UC22].
- *Trigger:* #link(<uc22>)[UC22] giunge al passo 2 e richiede l'inserimento della vecchia password.
- *Scenario principale:*
  + Il sistema mostra all'utente il campo per l'inserimento della vecchia password nel modulo di modifica della password.
  + L'utente autenticato inserisce la vecchia password nel campo indicato.
  + Il sistema acquisisce il dato inserito nel campo della vecchia password nel modulo di modifica della password.
- *Scenari alternativi:*
  - Al passo 2, se l'utente lascia il campo vuoto, l'errore viene segnalato da #link(<uc22>)[UC22] al passo 6, durante la verifica dei dati.
- *Scenari di errore:* -
- *Inclusioni:* -
- *Estensioni:* -
- *Generalizzazioni:* -

=== UC24 - Inserimento della nuova password <uc24>
- *#g[Attore] principale:* Utente autenticato
- *#g[Attori] secondari:* -
- *Precondizioni:*
  - #link(<uc22>)[UC22] è in esecuzione ed è giunto al passo 3.
  - Il sistema mostra all'utente il campo per la nuova password.
- *Postcondizioni:*
  - Il sistema ha acquisito la nuova password inserita dall'utente, che verrà verificata da #link(<uc22>)[UC22].
- *Trigger:* #link(<uc22>)[UC22] giunge al passo 3 e richiede l'inserimento della nuova password.
- *Scenario principale:*
  + Il sistema mostra il campo per l'inserimento della nuova password nel modulo di modifica della password.
  + L'utente autenticato inserisce la nuova password.
  + Il sistema acquisisce il dato inserito nel campo della nuova password nel modulo di modifica della password. 
- *Scenari alternativi:*
  - Al passo 2, se l'utente lascia il campo vuoto o inserisce una password che non soddisfa i criteri stabiliti, l'errore viene segnalato da #link(<uc22>)[UC22] al passo 6, durante la verifica dei dati.
- *Scenari di errore:* -
- *Inclusioni:* -
- *Estensioni:* -
- *Generalizzazioni:* -

=== UC25 - Conferma della nuova password <uc25>
- *#g[Attore] principale:* Utente autenticato
- *#g[Attori] secondari:* -
- *Precondizioni:*
  - #link(<uc22>)[UC22] è in esecuzione ed è giunto al passo 4.
  - Il sistema mostra all'utente il campo per la conferma della nuova password.
- *Postcondizioni:*
  - Il sistema ha acquisito la conferma della nuova password inserita dall'utente, che verrà confrontata con la nuova password da #link(<uc22>)[UC22].
- *Trigger:* #link(<uc22>)[UC22] giunge al passo 4 e richiede all'utente di inserire di nuovo la nuova password.
- *Scenario principale:*
  + Il sistema mostra all'utente il campo per la conferma della nuova password nel modulo di modifica della password.
  + L'utente autenticato inserisce di nuovo la nuova password.
  + Il sistema acquisisce il dato inserito nel campo di conferma nel modulo di modifica della password. 
- *Scenari alternativi:*
  - Al passo 2, se l'utente lascia il campo vuoto o inserisce una password che non coincide con la nuova password, l'errore viene segnalato da #link(<uc22>)[UC22] al passo 6, durante la verifica dei dati.
- *Scenari di errore:* -
- *Inclusioni:* -
- *Estensioni:* -
- *Generalizzazioni:* -

=== UC26 - Vecchia password errata <uc26>
- *#g[Attore] principale:* Utente autenticato
- *#g[Attori] secondari:* Servizio di autenticazione
- *Precondizioni:*
  - #link(<uc22>)[UC22] è in esecuzione ed è giunto al passo 8.
  - La vecchia password inserita dall'utente non corrisponde a quella attuale dell'account.
- *Postcondizioni:*
  - La password dell'account dell'utente non è stata cambiata. 
  - L'utente può reinserire i dati nel modulo di modifica della password, a partire dal passo 2 di #link(<uc22>)[UC22].
- *Trigger:* Il servizio di autenticazione comunica al sistema che la vecchia password non è corretta. 
- *Scenario principale:*
  + Il servizio di autenticazione interrompe la modifica della password e segnala l'errore al sistema.
  + Il sistema informa l'utente, con un messaggio di errore, che la vecchia password non è corretta.
  + Il sistema ripresenta il modulo di modifica della password e si torna al passo 2 di #link(<uc22>)[UC22].
- *Scenari alternativi:* -
- *Scenari di errore:* -
- *Inclusioni:* -
- *Estensioni:* -
- *Generalizzazioni:* -

=== UC27 - Vecchia e nuova password coincidenti <uc27>
- *#g[Attore] principale:* Utente autenticato
- *#g[Attori] secondari:* Servizio di autenticazione
- *Precondizioni:*
  - #link(<uc22>)[UC22] è in esecuzione ed è giunto al passo 8.
  - La nuova password inserita dall'utente coincide con quella vecchia.
- *Postcondizioni:*
  - La password dell'account dell'utente non è stata cambiata.
  - L'utente può inserire una nuova password diversa, a partire dal passo 3 di #link(<uc22>)[UC22].
- *Trigger:* Il servizio di autenticazione comunica al sistema che la nuova password coincide con la vecchia.
- *Scenario principale:*
  + Il servizio di autenticazione interrompe la modifica della password e segnala l'errore al sistema.
  + Il sistema informa l'utente, con un messaggio di errore, che la nuova password deve essere diversa da quella vecchia.
  + Il sistema ripresenta il modulo di modifica della password e si torna al passo 3 di #link(<uc22>)[UC22].
- *Scenari alternativi:* -
- *Scenari di errore:* -
- *Inclusioni:* -
- *Estensioni:* -
- *Generalizzazioni:* -

#pagebreak(weak: true)

=== UC28 - Attivazione dell'autenticazione a più fattori (MFA) <uc28>
#figure(
  placeholder("UC28-UC29"),
  kind: image,
  caption: [Diagramma dei #g[casi d'uso] UC28 e UC29],
) <fig_uc7>

- *#g[Attore] principale:* Utente autenticato
- *#g[Attori] secondari:* Servizio di autenticazione
- *Precondizioni:*
  - L'utente è autenticato nell'applicazione.
  - L'utente si trova nella sezione di gestione del proprio profilo o delle impostazioni di sicurezza dell'account.
  - L'autenticazione a più fattori non è attualmente attiva sull'account dell'utente.
- *Postcondizioni:*
  - L'autenticazione a più fattori è attiva sull'account dell'utente presso il servizio di autenticazione.
  - La verifica a più fattori viene richiesta a partire dal successivo accesso (#link(<uc8>)[UC8]).
- *Trigger:* L'utente autenticato seleziona l'opzione per attivare l'autenticazione a più fattori nelle impostazioni del proprio account.
- *Scenario principale:*
  + Il sistema avvia la procedura di configurazione della MFA tramite il servizio di autenticazione.
  + Il servizio di autenticazione genera i parametri di configurazione del secondo fattore e li trasmette al sistema.
  + Il sistema mostra all'utente le istruzioni per configurare il secondo fattore e richiede l'inserimento di un codice di verifica per completare l'attivazione.
  + L'utente configura il secondo fattore, inserisce il codice di verifica ricevuto e conferma l'attivazione.
  + Il sistema verifica che il campo del codice di verifica sia compilato e lo invia al servizio di autenticazione.
  + Il servizio di autenticazione verifica la validità del codice, attiva la MFA sull'account e comunica l'esito positivo al sistema.
  + Il sistema aggiorna lo stato della MFA nelle impostazioni dell'account e informa l'utente che l'autenticazione a più fattori è stata attivata.
- *Scenari alternativi:*
  - Al passo 5, se il campo del codice di verifica è vuoto, il sistema segnala l'errore lasciando la MFA disattivata e si torna al passo 4.
  - Al passo 6, se il codice di verifica inserito è errato o scaduto, il servizio di autenticazione rifiuta l'attivazione e comunica l'esito negativo al sistema, che segnala l'errore lasciando la MFA disattivata e permette all'utente di riprovare dal passo 4.
- *Scenari di errore:*
  - Al passo 1 o al passo 6, se si verifica un errore di comunicazione con il servizio di autenticazione, il sistema informa l'utente con un messaggio di errore e lascia la MFA disattivata.
- *Inclusioni:* -
- *Estensioni:* -
- *Generalizzazioni:* -

=== UC29 - Disattivazione dell'autenticazione a più fattori (MFA) <uc29>
- *#g[Attore] principale:* Utente autenticato
- *#g[Attori] secondari:* Servizio di autenticazione
- *Precondizioni:*
  - L'utente è autenticato nell'applicazione.
  - L'utente si trova nella sezione di gestione del proprio profilo o delle impostazioni di sicurezza dell'account.
  - L'autenticazione a più fattori è attualmente attiva sull'account dell'utente.
- *Postcondizioni:*
  - L'autenticazione a più fattori è disattivata sull'account dell'utente presso il servizio di autenticazione.
  - La verifica a più fattori non viene più richiesta a partire dal successivo accesso (#link(<uc8>)[UC8]).
- *Trigger:* L'utente autenticato seleziona l'opzione per disattivare l'autenticazione a più fattori nelle impostazioni del proprio account.
- *Scenario principale:*
  + Il sistema verifica che l'utente non ricopra un ruolo professionale per il quale la MFA è obbligatoria.
  + Il sistema chiede all'utente di confermare l'operazione inserendo la propria password e un codice del secondo fattore di verifica.
  + L'utente inserisce le credenziali richieste e conferma la disattivazione.
  + Il sistema verifica che i campi delle credenziali siano compilati e invia la richiesta al servizio di autenticazione.
  + Il servizio di autenticazione verifica la validità delle credenziali, disattiva la MFA sull'account e comunica l'esito positivo al sistema.
  + Il sistema aggiorna lo stato della MFA nelle impostazioni dell'account e informa l'utente che l'autenticazione a più fattori è stata disattivata.
- *Scenari alternativi:*
  - Al passo 4, se i campi delle credenziali sono vuoti, il sistema segnala l'errore senza disattivare la MFA e si torna al passo 3.
  - Al passo 5, se le credenziali di conferma inserite non sono corrette, il servizio di autenticazione comunica l'esito negativo al sistema, che informa l'utente con un messaggio di errore mantenendo la MFA attiva e permette di riprovare dal passo 3.
- *Scenari di errore:*
  - Al passo 1, se l'utente ricopre un ruolo professionale per il quale la MFA è obbligatoria, il sistema impedisce la disattivazione, mantiene la MFA attiva e mostra un messaggio di errore.
  - Al passo 5, se si verifica un errore di comunicazione con il servizio di autenticazione, il sistema informa l'utente con un messaggio di errore e lascia la MFA attiva.
- *Inclusioni:* -
- *Estensioni:* -
- *Generalizzazioni:* -

#pagebreak(weak: true)

=== UC30 - Richiesta di esportazione dei dati personali <uc30>
#figure(
  placeholder("UC30-UC32"),
  kind: image,
  caption: [Diagramma dei #g[casi d'uso] UC30, UC31 e UC32],
) <fig_uc8>

- *#g[Attore] principale:* Utente autenticato
- *#g[Attori] secondari:* -
- *Precondizioni:*
  - L'utente è autenticato nell'applicazione.
- *Postcondizioni:*
  - Il sistema ha creato un file con i dati personali del profilo dell'utente e lo ha reso disponibile per lo scaricamento.
- *Trigger:* L'utente autenticato seleziona l'opzione per esportare i propri dati personali dalle impostazioni dell'account.
- *Scenario principale:*
  + Il sistema mostra un riepilogo dell'operazione di esportazione dei dati personali del profilo e chiede conferma all'utente.
  + L'utente autenticato conferma la richiesta.
  + Il sistema raccoglie i dati personali del profilo dell'utente e li salva in un file scaricabile.
  + Il sistema rende disponibile il file e ne avvia lo scaricamento sul dispositivo dell'utente.
- *Scenari alternativi:* -
- *Scenari di errore:*
  - Al passo 3, se si verifica un errore durante la creazione del file, il sistema informa l'utente che l'esportazione non è andata a buon fine e gli permette di riprovare.
- *Inclusioni:* -
- *Estensioni:* -
- *Generalizzazioni:* -

=== UC31 - Richiesta di cancellazione dell'account e dei dati personali <uc31>
- *#g[Attore] principale:* Utente autenticato
- *#g[Attori] secondari:* Servizio di autenticazione
- *Precondizioni:*
  - L'utente è autenticato nell'applicazione.
- *Postcondizioni:*
  - L'account dell'utente è stato eliminato dal servizio di autenticazione e i dati personali del profilo sono stati cancellati dal sistema.
  - La #g[sessione] dell'utente è terminata e non è più possibile accedere con le credenziali dell'account eliminato.
- *Trigger:* L'utente seleziona l'opzione di cancellazione del proprio account dalle impostazioni o dalla schermata di riaccettazione del consenso (#link(<uc33>)[UC33]).
- *Scenario principale:*
  + Il sistema avvisa l'utente che l'operazione è irreversibile e chiede di inserire la propria password per confermare.
  + L'utente autenticato inserisce la password e conferma la richiesta di cancellazione.
  + Il sistema verifica che il campo della password sia compilato.
  + Il sistema invia la password al servizio di autenticazione per verificarla.
  + Il servizio di autenticazione conferma che la password è corretta.
  + Il sistema richiede al servizio di autenticazione di eliminare l'account dell'utente.
  + Il servizio di autenticazione elimina l'account e comunica l'esito positivo al sistema.
  + Il sistema cancella i dati personali del profilo dell'utente, termina la #g[sessione] attiva, informa l'utente che l'account è stato cancellato e mostra la schermata di accesso.
- *Scenari alternativi:*
  - Al passo 3, se il campo della password è vuoto, il sistema segnala l'errore e si torna al passo 2.
  - Al passo 5, se la password inserita non è corretta, il servizio di autenticazione comunica l'esito negativo al sistema, che mostra un messaggio di errore senza cancellare l'account e si torna al passo 2.
- *Scenari di errore:*
  - Al passo 7, se si verifica un errore durante l'eliminazione dell'account presso il servizio di autenticazione, il sistema interrompe l'operazione lasciando invariati sia l'account sia i dati del profilo e informa l'utente con un messaggio di errore.
  - Al passo 8, se si verifica un errore durante la cancellazione dei dati del profilo dopo l'eliminazione dell'account, il sistema termina comunque la #g[sessione] attiva (poiché l'account non esiste più), prende in carico il completamento della rimozione dei dati del profilo e mostra la schermata di accesso informando l'utente.
- *Inclusioni:* -
- *Estensioni:* -
- *Generalizzazioni:* -

=== UC32 - Revoca del consenso al trattamento dei dati personali <uc32>
- *#g[Attore] principale:* Utente autenticato
- *#g[Attori] secondari:* -
- *Precondizioni:*
  - L'utente è autenticato nell'applicazione.
  - Il consenso al trattamento dei dati personali è attivo.
- *Postcondizioni:*
  - La revoca del consenso è registrata nel sistema con data e ora di conferma.
  - L'accesso all'applicazione è sospeso fino a quando l'utente non accetta nuovamente l'informativa sulla privacy (#link(<uc33>)[UC33]).
  - La #g[sessione] è terminata e il sistema mostra la schermata di accesso.
- *Trigger:* L'utente autenticato seleziona l'opzione per revocare il consenso dalle impostazioni dell'account.
- *Scenario principale:*
  + Il sistema avvisa l'utente che la revoca comporta la sospensione dell'accesso e la disconnessione, e chiede conferma.
  + L'utente autenticato conferma la revoca del consenso.
  + Il sistema registra la revoca con data e ora e sospende l'accesso all'applicazione.
  + Il sistema termina la #g[sessione] attiva, informa l'utente e mostra la schermata di accesso.
- *Scenari alternativi:* -
- *Scenari di errore:*
  - Al passo 3, se si verifica un errore durante la registrazione, il sistema segnala l'errore e mantiene attivo il consenso.
- *Inclusioni:* -
- *Estensioni:* -
- *Generalizzazioni:* -

=== UC33 - Riaccettazione del consenso al trattamento dei dati personali <uc33>
#figure(
  placeholder("UC33"),
  kind: image,
  caption: [Diagramma del #g[caso d'uso] UC33],
) <fig_uc9>

- *#g[Attore] principale:* Utente
- *#g[Attori] secondari:* -
- *Precondizioni:*
  - L'utente ha superato la verifica delle credenziali in #link(<uc8>)[UC8].
  - Il consenso al trattamento dei dati personali risulta revocato (#link(<uc32>)[UC32]).
- *Postcondizioni:*
  - Il nuovo consenso al trattamento dei dati è salvato nel sistema con data e ora di conferma.
  - L'accesso all'applicazione è ripristinato.
- *Trigger:* Dopo la verifica delle credenziali in #link(<uc8>)[UC8], il sistema rileva il consenso revocato e mostra la schermata di riaccettazione.
- *Scenario principale:*
  + Il sistema informa l'utente della revoca e mostra l'informativa sulla privacy, insieme alle opzioni per esportare i dati o cancellare l'account.
  + L'utente legge e accetta nuovamente l'informativa sulla privacy.
  + L'utente conferma l'accettazione.
  + Il sistema salva il nuovo consenso con data e ora, ripristina l'accesso all'applicazione e informa l'utente.
- *Scenari alternativi:*
  - Al passo 2, l'utente può esportare i propri dati personali (#link(<uc30>)[UC30]) prima di riaccettare il consenso.
- *Scenari di errore:*
  - Al passo 2, se l'utente sceglie di cancellare l'account, il sistema avvia la cancellazione (#link(<uc31>)[UC31]).
  - Al passo 2, se l'utente rifiuta e sceglie di uscire, il sistema termina la #g[sessione] e ripresenta la schermata di accesso.
  - Al passo 4, se si verifica un errore nel salvataggio, il sistema segnala l'errore e mantiene sospeso l'accesso.
- *Inclusioni:* -
- *Estensioni:*
  - #link(<uc30>)[UC30 - Richiesta di esportazione dei dati personali]
- *Generalizzazioni:* -

#pagebreak(weak: true)

=== UC34 - Visualizzazione dell'elenco dei documenti del paziente <uc34>
#figure(
  image("/assets/use_cases/UC-visualizzazione-documenti.png", width: 100%),
  caption: [Diagramma dei #g[casi d'uso] UC34, UC35, UC36, UC37, UC38, UC39, UC40, UC41, UC42 e UC43],
) <fig_uc10>

- *#g[Attore] principale:* Membro della rete di cura
- *#g[Attori] secondari:* -
- *Precondizioni:*
  - L'utente è autenticato nell'applicazione e fa parte della rete di cura del paziente selezionato.
- *Postcondizioni:*
  - Il sistema mostra all'utente la vista dell'elenco del #g[Fascicolo Digitale] del paziente, contenente i soli documenti per i quali l'utente ha permessi di lettura.
- *Trigger:* L'utente autenticato apre la sezione del #g[Fascicolo Digitale] del paziente.
- *Scenario principale:*
  + Il sistema recupera i documenti del paziente presenti nel #g[Fascicolo Digitale] per i quali l'utente ha permessi di lettura.
  + Per ogni documento recuperato, il sistema mostra i dati principali nella lista (#link(<uc35>)[UC35]).
- *Scenari alternativi:*
  - Al passo 1, se non ci sono documenti visibili all'utente nel #g[Fascicolo Digitale], il sistema mostra la vista dell'elenco vuota con un messaggio informativo, senza proseguire al passo 2.
  - Al passo 2, l'utente può cercare dei documenti tramite parola chiave (#link(<uc36>)[UC36]).
  - Al passo 2, l'utente può filtrare l'elenco dei documenti per categoria (#link(<uc37>)[UC37]).
  - Al passo 2, l'utente può filtrare l'elenco dei documenti per intervallo di date (#link(<uc38>)[UC38]).
  - Al passo 2, l'utente può filtrare l'elenco per vedere solo i documenti segnati come preferiti (#link(<uc39>)[UC39]).
  - Al passo 2, l'utente può filtrare l'elenco per vedere solo i nuovi documenti (#link(<uc40>)[UC40]).
  - Al passo 2, l'utente può ordinare l'elenco dei documenti per data di caricamento (#link(<uc41>)[UC41]).
  - Al passo 2, l'utente può ordinare l'elenco dei documenti per data di scadenza (#link(<uc42>)[UC42]).
  - Al passo 2, l'utente può ordinare l'elenco dei documenti per titolo (#link(<uc43>)[UC43]).
- *Scenari di errore:*
  - Al passo 1, se si verifica un errore nel recupero dei documenti dal #g[Fascicolo Digitale], il sistema mostra un messaggio di errore senza caricare l'elenco.
- *Inclusioni:*
  - #link(<uc35>)[UC35 - Visualizzazione dei dati principali di un documento in elenco]
- *Estensioni:*
  - #link(<uc36>)[UC36 - Ricerca di documenti per parola chiave]
  - #link(<uc37>)[UC37 - Filtraggio dei documenti per categoria]
  - #link(<uc38>)[UC38 - Filtraggio dei documenti per data]
  - #link(<uc39>)[UC39 - Filtraggio dei soli documenti preferiti]
  - #link(<uc40>)[UC40 - Filtraggio dei nuovi documenti]
  - #link(<uc41>)[UC41 - Ordinamento dei documenti per data di caricamento]
  - #link(<uc42>)[UC42 - Ordinamento dei documenti per data di scadenza]
  - #link(<uc43>)[UC43 - Ordinamento dei documenti per titolo]
- *Generalizzazioni:* -

=== UC35 - Visualizzazione dei dati principali di un documento in elenco <uc35>
- *#g[Attore] principale:* Membro della rete di cura
- *#g[Attori] secondari:* -
- *Precondizioni:*
  - #link(<uc34>)[UC34] è in esecuzione ed è presente almeno un documento visibile all'utente nel #g[Fascicolo Digitale] del paziente.
- *Postcondizioni:*
  - L'utente visualizza la riga riepilogativa del documento nell'elenco, senza aprirne il file.
- *Trigger:* #link(<uc34>)[UC34] giunge al passo 2 e richiede di mostrare ciascun documento nell'elenco.
- *Scenario principale:*
  + Il sistema mostra le informazioni principali che identificano il documento nella lista.
  + Il sistema indica se il documento è segnato tra i preferiti dell'utente.
- *Scenari alternativi:* -
- *Scenari di errore:* -
- *Inclusioni:* -
- *Estensioni:* -
- *Generalizzazioni:* -

=== UC36 - Ricerca di documenti per parola chiave <uc36>
- *#g[Attore] principale:* Membro della rete di cura
- *#g[Attori] secondari:* -
- *Precondizioni:*
  - #link(<uc34>)[UC34] è in esecuzione e l'utente sta visualizzando l'elenco dei documenti del paziente.
- *Postcondizioni:*
  - L'elenco visualizzato in #link(<uc34>)[UC34] è aggiornato e mostra solo i documenti visibili all'utente che corrispondono alla parola chiave cercata.
- *Trigger:* L'utente autenticato avvia una ricerca per parola chiave nell'elenco dei documenti del #g[Fascicolo Digitale].
- *Scenario principale:*
  + L'utente autenticato inserisce il testo da cercare nella barra di ricerca e conferma.
  + Il sistema individua tra i documenti visibili all'utente quelli che corrispondono alla parola chiave inserita e aggiorna l'elenco.
- *Scenari alternativi:*
  - Al passo 2, se nessun documento visibile all'utente corrisponde alla parola chiave cercata, il sistema aggiorna la vista mostrando un elenco vuoto e un messaggio informativo.
- *Scenari di errore:* -
- *Inclusioni:* -
- *Estensioni:* -
- *Generalizzazioni:* -

=== UC37 - Filtraggio dei documenti per categoria <uc37>
- *#g[Attore] principale:* Membro della rete di cura
- *#g[Attori] secondari:* -
- *Precondizioni:*
  - #link(<uc34>)[UC34] è in esecuzione e l'utente sta visualizzando l'elenco dei documenti del paziente.
- *Postcondizioni:*
  - L'elenco visualizzato in #link(<uc34>)[UC34] è aggiornato e mostra solo i documenti visibili all'utente che appartengono alla categoria scelta.
- *Trigger:* L'utente autenticato applica un filtro per categoria sull'elenco dei documenti.
- *Scenario principale:*
  + L'utente autenticato sceglie una delle categorie disponibili nel filtro.
  + Il sistema filtra i documenti visibili all'utente in base alla categoria scelta e aggiorna l'elenco.
- *Scenari alternativi:*
  - Al passo 2, se nessun documento visibile all'utente appartiene alla categoria scelta, il sistema aggiorna la vista mostrando un elenco vuoto e un messaggio informativo.
- *Scenari di errore:* -
- *Inclusioni:* -
- *Estensioni:* -
- *Generalizzazioni:* -

=== UC38 - Filtraggio dei documenti per data <uc38>
- *#g[Attore] principale:* Membro della rete di cura
- *#g[Attori] secondari:* -
- *Precondizioni:*
  - #link(<uc34>)[UC34] è in esecuzione e l'utente sta visualizzando l'elenco dei documenti del paziente.
- *Postcondizioni:*
  - L'elenco visualizzato in #link(<uc34>)[UC34] è aggiornato e mostra solo i documenti visibili all'utente compresi nell'intervallo di date scelto.
- *Trigger:* L'utente autenticato applica un filtro per intervallo di date sull'elenco dei documenti.
- *Scenario principale:*
  + L'utente autenticato seleziona la data di inizio e la data di fine dell'intervallo e conferma il filtro.
  + Il sistema controlla che l'intervallo di date sia valido, filtra i documenti visibili all'utente e aggiorna l'elenco.
- *Scenari alternativi:*
  - Al passo 2, se nessun documento visibile all'utente rientra nell'intervallo di date scelto, il sistema aggiorna la vista mostrando un elenco vuoto e un messaggio informativo.
  - Al passo 2, se la data di inizio è successiva alla data di fine, il sistema segnala l'errore senza applicare il filtro e si torna al passo 1.
- *Scenari di errore:* -
- *Inclusioni:* -
- *Estensioni:* -
- *Generalizzazioni:* -

=== UC39 - Filtraggio dei soli documenti preferiti <uc39>
- *#g[Attore] principale:* Membro della rete di cura
- *#g[Attori] secondari:* -
- *Precondizioni:*
  - #link(<uc34>)[UC34] è in esecuzione e l'utente sta visualizzando l'elenco dei documenti del paziente.
- *Postcondizioni:*
  - L'elenco visualizzato in #link(<uc34>)[UC34] è aggiornato e mostra solo i documenti visibili all'utente segnati come preferiti.
- *Trigger:* L'utente autenticato attiva il filtro rapido dei documenti preferiti.
- *Scenario principale:*
  + Il sistema seleziona tra i documenti visibili all'utente quelli segnati come preferiti.
  + Il sistema aggiorna l'elenco mostrando solo i documenti preferiti.
- *Scenari alternativi:*
  - Al passo 2, se l'utente non ha alcun documento visibile segnato come preferito, il sistema aggiorna la vista mostrando un elenco vuoto e un messaggio informativo.
- *Scenari di errore:* -
- *Inclusioni:* -
- *Estensioni:* -
- *Generalizzazioni:* -

=== UC40 - Filtraggio dei nuovi documenti <uc40>
- *#g[Attore] principale:* Membro della rete di cura
- *#g[Attori] secondari:* -
- *Precondizioni:*
  - #link(<uc34>)[UC34] è in esecuzione e l'utente sta visualizzando l'elenco dei documenti del paziente.
- *Postcondizioni:*
  - L'elenco visualizzato in #link(<uc34>)[UC34] è aggiornato e mostra solo i nuovi documenti visibili all'utente.
- *Trigger:* L'utente attiva il filtro rapido dei nuovi documenti.
- *Scenario principale:*
  + Il sistema seleziona tra i documenti visibili all'utente quelli contrassegnati come nuovi.
  + Il sistema aggiorna l'elenco mostrando solo i nuovi documenti.
- *Scenari alternativi:*
  - Al passo 2, se non sono presenti nuovi documenti visibili all'utente, il sistema aggiorna la vista mostrando un elenco vuoto e un messaggio informativo.
- *Scenari di errore:* -
- *Inclusioni:* -
- *Estensioni:* -
- *Generalizzazioni:* -

=== UC41 - Ordinamento dei documenti per data di caricamento <uc41>
- *#g[Attore] principale:* Membro della rete di cura
- *#g[Attori] secondari:* -
- *Precondizioni:*
  - #link(<uc34>)[UC34] è in esecuzione e l'utente sta visualizzando l'elenco dei documenti del paziente.
- *Postcondizioni:*
  - L'elenco visualizzato in #link(<uc34>)[UC34] è aggiornato e mostra i documenti visibili ordinati per data di caricamento in senso crescente o decrescente, mantenendo eventuali filtri attivi.
- *Trigger:* L'utente seleziona l'ordinamento per data di caricamento sull'elenco dei documenti.
- *Scenario principale:*
  + L'utente sceglie l'ordine crescente o decrescente.
  + Il sistema ordina i documenti visibili per data di caricamento secondo l'ordine scelto, mantenendo eventuali filtri attivi, e aggiorna l'elenco.
- *Scenari alternativi:* -
- *Scenari di errore:* -
- *Inclusioni:* -
- *Estensioni:* -
- *Generalizzazioni:* -

=== UC42 - Ordinamento dei documenti per data di scadenza <uc42>
- *#g[Attore] principale:* Membro della rete di cura
- *#g[Attori] secondari:* -
- *Precondizioni:*
  - #link(<uc34>)[UC34] è in esecuzione e l'utente sta visualizzando l'elenco dei documenti del paziente.
- *Postcondizioni:*
  - L'elenco visualizzato in #link(<uc34>)[UC34] è aggiornato e mostra i documenti visibili ordinati per data di scadenza in senso crescente o decrescente, mantenendo eventuali filtri attivi.
- *Trigger:* L'utente seleziona l'ordinamento per data di scadenza sull'elenco dei documenti.
- *Scenario principale:*
  + L'utente sceglie l'ordine crescente o decrescente.
  + Il sistema ordina i documenti visibili per data di scadenza secondo l'ordine scelto, mantenendo eventuali filtri attivi, e aggiorna l'elenco.
- *Scenari alternativi:*
  - Al passo 2, eventuali documenti privi di data di scadenza vengono posizionati in coda all'elenco.
- *Scenari di errore:* -
- *Inclusioni:* -
- *Estensioni:* -
- *Generalizzazioni:* -

=== UC43 - Ordinamento dei documenti per titolo <uc43>
- *#g[Attore] principale:* Membro della rete di cura
- *#g[Attori] secondari:* -
- *Precondizioni:*
  - #link(<uc34>)[UC34] è in esecuzione e l'utente sta visualizzando l'elenco dei documenti del paziente.
- *Postcondizioni:*
  - L'elenco visualizzato in #link(<uc34>)[UC34] è aggiornato e mostra i documenti visibili ordinati alfabeticamente per titolo in senso crescente o decrescente, mantenendo eventuali filtri attivi.
- *Trigger:* L'utente seleziona l'ordinamento per titolo sull'elenco dei documenti.
- *Scenario principale:*
  + L'utente sceglie l'ordine crescente o decrescente.
  + Il sistema ordina i documenti visibili per titolo secondo l'ordine scelto, mantenendo eventuali filtri attivi, e aggiorna l'elenco.
- *Scenari alternativi:* -
- *Scenari di errore:* -
- *Inclusioni:* -
- *Estensioni:* -
- *Generalizzazioni:* -

#pagebreak(weak: true)

=== UC44 - Caricamento di un documento nel Fascicolo Digitale <uc44>
#figure(
  image("/assets/use_cases/UC-gestione-documenti.png", width: 100%),
  caption: [Diagramma dei #g[casi d'uso] UC44, UC45, UC46, UC47, UC48 e UC49],
) <fig_uc11>

- *#g[Attore] principale:* Membro della rete di cura
- *#g[Attori] secondari:* -
- *Precondizioni:*
  - L'utente è autenticato nell'applicazione, fa parte della rete di cura del paziente selezionato e ha i permessi per caricare documenti nel #g[Fascicolo Digitale].
- *Postcondizioni:*
  - Il nuovo documento e le informazioni inserite sono salvati nel #g[Fascicolo Digitale] del paziente e sono inizialmente visibili solo all'utente che lo ha caricato e al #g[Caregiver] del paziente (#g[Privacy by Default]).
- *Trigger:* L'utente autenticato seleziona l'opzione per caricare un nuovo documento nel #g[Fascicolo Digitale] del paziente.
- *Scenario principale:*
  + Il sistema mostra il modulo di caricamento del documento.
  + L'utente autenticato allega il file, inserisce le informazioni richieste sul documento ed eventuali note aggiuntive e conferma il caricamento.
  + Il sistema verifica che il file rispetti i formati e la dimensione massima ammessi e che i campi obbligatori siano compilati.
  + Il sistema salva il documento e le informazioni associate nel #g[Fascicolo Digitale] del paziente, rendendolo inizialmente visibile solo all'utente che lo ha caricato e al #g[Caregiver] del paziente.
  + Il sistema informa l'utente che il documento è stato caricato e mostra l'elenco aggiornato dei documenti.
- *Scenari alternativi:*
  - Al passo 3, se manca il file, il formato non è supportato, il file supera la dimensione massima consentita oppure mancano dei campi obbligatori, il sistema non carica il documento, segnala l'errore e si torna al passo 2.
- *Scenari di errore:*
  - Al passo 4, se si verifica un errore durante il salvataggio del file, il sistema informa l'utente che il caricamento non è andato a buon fine e gli permette di riprovare.
- *Inclusioni:* -
- *Estensioni:* -
- *Generalizzazioni:* -

=== UC45 - Apertura e consultazione di un documento <uc45>
- *#g[Attore] principale:* Membro della rete di cura
- *#g[Attori] secondari:* -
- *Precondizioni:*
  - L'utente è autenticato nell'applicazione e visualizza a schermo il riferimento a un documento del #g[Fascicolo Digitale] su cui ha permessi di lettura.
- *Postcondizioni:*
  - Il sistema apre il documento selezionato mostrandone il contenuto e tutte le informazioni associate.
- *Trigger:* L'utente autenticato seleziona il documento per aprirlo.
- *Scenario principale:*
  + Il sistema recupera dal #g[Fascicolo Digitale] il file del documento e tutte le informazioni associate.
  + Il sistema apre e mostra a schermo il contenuto del documento insieme ai relativi dettagli.
- *Scenari alternativi:* -
- *Scenari di errore:*
  - Al passo 1 o al passo 2, se si verifica un errore nel recupero o nell'apertura del file, il sistema mostra un messaggio di errore e riporta l'utente alla schermata precedente.
- *Inclusioni:* -
- *Estensioni:* -
- *Generalizzazioni:* -

=== UC46 - Scaricamento di un documento <uc46>
- *#g[Attore] principale:* Membro della rete di cura
- *#g[Attori] secondari:* -
- *Precondizioni:*
  - L'utente è autenticato nell'applicazione e ha selezionato un documento del #g[Fascicolo Digitale] su cui ha permessi di lettura.
- *Postcondizioni:*
  - Il sistema ha reso disponibile il file del documento selezionato e ne ha avviato lo scaricamento sul dispositivo dell'utente.
- *Trigger:* L'utente autenticato seleziona l'opzione per scaricare il documento.
- *Scenario principale:*
  + Il sistema recupera il file dal #g[Fascicolo Digitale], lo rende disponibile e ne avvia lo scaricamento sul dispositivo dell'utente.
- *Scenari alternativi:* -
- *Scenari di errore:*
  - Al passo 1, se si verifica un errore nel recupero del file o nell'avvio dello scaricamento, il sistema segnala l'errore all'utente permettendogli di riprovare.
- *Inclusioni:* -
- *Estensioni:* -
- *Generalizzazioni:* -

=== UC47 - Aggiunta di un documento ai preferiti <uc47>
- *#g[Attore] principale:* Membro della rete di cura
- *#g[Attori] secondari:* -
- *Precondizioni:*
  - L'utente è autenticato nell'applicazione e ha selezionato un documento del #g[Fascicolo Digitale] su cui ha permessi di lettura.
  - Il documento non è già segnato come preferito dall'utente.
- *Postcondizioni:*
  - Il documento è segnato tra i preferiti dell'utente ed è ritrovabile tramite il filtro rapido dei documenti preferiti (#link(<uc39>)[UC39]).
- *Trigger:* L'utente autenticato seleziona l'opzione per aggiungere il documento ai preferiti.
- *Scenario principale:*
  + Il sistema aggiunge il documento all'elenco dei preferiti dell'utente per quel paziente.
  + Il sistema aggiorna l'icona del documento per indicare che è tra i preferiti.
- *Scenari alternativi:* -
- *Scenari di errore:*
  - Al passo 1, se si verifica un errore nel salvataggio della preferenza, il sistema mostra un messaggio di errore e lascia invariato lo stato del documento.
- *Inclusioni:* -
- *Estensioni:* -
- *Generalizzazioni:* -

=== UC48 - Rimozione di un documento dai preferiti <uc48>
- *#g[Attore] principale:* Membro della rete di cura
- *#g[Attori] secondari:* -
- *Precondizioni:*
  - L'utente è autenticato nell'applicazione e ha selezionato un documento del #g[Fascicolo Digitale] su cui ha permessi di lettura.
  - Il documento è segnato come preferito dall'utente.
- *Postcondizioni:*
  - Il documento non è più tra i preferiti dell'utente, ma resta salvato nel #g[Fascicolo Digitale].
- *Trigger:* L'utente autenticato seleziona l'opzione per rimuovere il documento dai preferiti.
- *Scenario principale:*
  + Il sistema rimuove il documento dall'elenco dei preferiti dell'utente per quel paziente.
  + Il sistema aggiorna l'icona del documento per indicare che non è più tra i preferiti.
- *Scenari alternativi:* -
- *Scenari di errore:*
  - Al passo 1, se si verifica un errore durante l'aggiornamento, il sistema mostra un messaggio di errore e mantiene il documento tra i preferiti.
- *Inclusioni:* -
- *Estensioni:* -
- *Generalizzazioni:* -

=== UC49 - Gestione della condivisione e visibilità di un documento <uc49>
- *#g[Attore] principale:* Membro della rete di cura
- *#g[Attori] secondari:* -
- *Precondizioni:*
  - L'utente è autenticato nell'applicazione e ha selezionato un documento presente nel #g[Fascicolo Digitale] del paziente.
  - L'utente ha i permessi per modificare la visibilità del documento.
- *Postcondizioni:*
  - I permessi di visibilità del documento sono aggiornati nel sistema, attivando o revocando subito l'accesso per i membri della rete di cura selezionati.
- *Trigger:* L'utente autenticato seleziona l'opzione di condivisione e gestione della visibilità del documento.
- *Scenario principale:*
  + Il sistema mostra l'elenco dei membri della rete di cura del paziente per i quali l'utente può gestire la condivisione, indicando per ciascuno il ruolo e se ha accesso al documento.
  + L'utente autenticato abilita o rimuove la visibilità del documento per i membri desiderati.
  + L'utente conferma le modifiche.
  + Il sistema salva i nuovi permessi di visibilità sul documento, rendendoli subito attivi, e informa l'utente che la modifica è stata salvata.
- *Scenari alternativi:* -
- *Scenari di errore:*
  - Al passo 1, se nella rete di cura del paziente non ci sono altri membri per i quali modificare la visibilità del documento, il sistema mostra un messaggio informativo e interrompe l'operazione senza apportare modifiche.
  - Al passo 4, se si verifica un errore durante il salvataggio dei permessi, il sistema mostra un messaggio di errore e mantiene le impostazioni di visibilità precedenti.
- *Inclusioni:* -
- *Estensioni:* -
- *Generalizzazioni:* -

#pagebreak(weak: true)

=== UC50 - Caricamento di una nuova versione di un documento <uc50>
#figure(
  image("/assets/use_cases/UC-storico-documenti.png", width: 100%),
  caption: [Diagramma dei #g[casi d'uso] UC50, UC51, UC52 e UC53],
) <fig_uc12>

- *#g[Attore] principale:* Membro della rete di cura
- *#g[Attori] secondari:* -
- *Precondizioni:*
  - L'utente è autenticato nell'applicazione e ha i permessi per aggiornare il documento selezionato nel #g[Fascicolo Digitale].
- *Postcondizioni:*
  - Il nuovo file è salvato come versione attuale del documento, mentre le versioni precedenti restano conservate nello storico.
- *Trigger:* L'utente autenticato seleziona l'opzione per caricare una nuova versione di un documento esistente.
- *Scenario principale:*
  + Il sistema mostra il modulo per caricare una nuova versione del documento selezionato.
  + L'utente autenticato allega il nuovo file, aggiunge eventuali note sull'aggiornamento e conferma il caricamento.
  + Il sistema verifica che il file rispetti i formati e la dimensione massima consentiti.
  + Il sistema sposta la versione precedente nello storico, salva il nuovo file come versione attuale insieme ai dati del caricamento e informa l'utente che il documento è stato aggiornato.
- *Scenari alternativi:*
  - Al passo 3, se manca il file, il formato non è supportato o il file supera la dimensione massima consentita, il sistema non aggiorna il documento, segnala l'errore e si torna al passo 2.
- *Scenari di errore:*
  - Al passo 4, se si verifica un errore durante il salvataggio della nuova versione, il sistema mostra un messaggio di errore e mantiene invariata la versione attuale.
- *Inclusioni:* -
- *Estensioni:* -
- *Generalizzazioni:* -

=== UC51 - Consultazione dello storico delle versioni di un documento <uc51>
- *#g[Attore] principale:* Membro della rete di cura
- *#g[Attori] secondari:* -
- *Precondizioni:*
  - L'utente è autenticato nell'applicazione e ha selezionato un documento del #g[Fascicolo Digitale] su cui ha permessi di lettura.
- *Postcondizioni:*
  - Il sistema mostra all'utente l'elenco ordinato per data di tutte le versioni salvate per il documento selezionato.
- *Trigger:* L'utente autenticato seleziona l'opzione per vedere lo storico delle versioni del documento.
- *Scenario principale:*
  + Il sistema recupera l'elenco delle versioni salvate per il documento selezionato, ordinandole per data di caricamento.
  + Per ciascuna versione presente nello storico, il sistema ne mostra le informazioni principali (#link(<uc52>)[UC52]).
- *Scenari alternativi:* -
- *Scenari di errore:*
  - Al passo 1, se si verifica un errore nel recupero dello storico delle versioni, il sistema mostra un messaggio di errore senza caricare l'elenco.
- *Inclusioni:*
  - #link(<uc52>)[UC52 - Visualizzazione della singola versione nello storico]
- *Estensioni:* -
- *Generalizzazioni:* -

=== UC52 - Visualizzazione della singola versione nello storico <uc52>
- *#g[Attore] principale:* Membro della rete di cura
- *#g[Attori] secondari:* -
- *Precondizioni:*
  - #link(<uc51>)[UC51] è in esecuzione ed è presente almeno una versione salvata per il documento selezionato.
- *Postcondizioni:*
  - L'utente visualizza le informazioni della singola versione all'interno dello storico.
- *Trigger:* #link(<uc51>)[UC51] giunge al passo 2 e richiede di mostrare ciascuna versione presente nello storico.
- *Scenario principale:*
  + Il sistema mostra il numero della versione e le informazioni relative al suo caricamento.
- *Scenari alternativi:* -
- *Scenari di errore:* -
- *Inclusioni:* -
- *Estensioni:* -
- *Generalizzazioni:* -

=== UC53 - Aggiornamento del registro degli accessi di un documento <uc53>
- *#g[Attore] principale:* Membro della rete di cura
- *#g[Attori] secondari:* -
- *Precondizioni:*
  - L'utente è autenticato nell'applicazione, ha i permessi sul documento e ha appena completato un'operazione di lettura o scrittura.
- *Postcondizioni:*
  - Una nuova voce è registrata nel registro degli accessi del documento.
- *Trigger:* Il sistema rileva il completamento di un'operazione di lettura o scrittura sul documento da parte dell'utente.
- *Scenario principale:*
  + Il sistema raccoglie i dati dell'operazione eseguita, inclusi l'utente, il tipo di operazione, il documento coinvolto e l'istante temporale.
  + Il sistema aggiunge la nuova voce nella tabella del registro degli accessi del documento.
- *Scenari alternativi:* -
- *Scenari di errore:*
  - Al passo 2, se si verifica un errore durante la registrazione dell'accesso, il sistema segnala l'anomalia e lascia invariato il registro.
- *Inclusioni:* -
- *Estensioni:* -
- *Generalizzazioni:* -

#pagebreak(weak: true)

=== UC54 - Consultazione del registro degli accessi di un documento <uc54>
#figure(
  image("/assets/use_cases/UC-consultazione-registro-accessi.png", width: 100%),
  caption: [Diagramma del #g[caso d'uso] UC54],
) <fig_uc13>

- *#g[Attore] principale:* #g[Caregiver]
- *#g[Attori] secondari:* -
- *Precondizioni:*
  - L'utente è autenticato nell'applicazione e ha selezionato un documento presente nel #g[Fascicolo Digitale] del paziente.
- *Postcondizioni:*
  - Il sistema mostra all'utente l'elenco ordinato cronologicamente delle operazioni eseguite sul documento.
- *Trigger:* L'utente seleziona l'opzione per consultare il registro degli accessi del documento.
- *Scenario principale:*
  + Il sistema recupera le voci del registro degli accessi associate al documento selezionato, ordinandole cronologicamente.
  + Il sistema mostra l'elenco degli accessi indicando per ciascuna voce l'utente, l'operazione eseguita e l'istante temporale.
- *Scenari alternativi:*
  - Al passo 1, se non sono ancora presenti accessi registrati per il documento, il sistema mostra un elenco vuoto con un messaggio informativo.
- *Scenari di errore:*
  - Al passo 1, se si verifica un errore nel recupero del registro degli accessi, il sistema mostra un messaggio di errore senza caricare l'elenco.
- *Inclusioni:* -
- *Estensioni:* -
- *Generalizzazioni:* -

#pagebreak(weak: true)

=== UC55 - Modifica dei metadati di un documento <uc55>
#figure(
  image("/assets/use_cases/UC-modifiche-tag-documenti.png", width: 100%),
  caption: [Diagramma dei #g[casi d'uso] UC55, UC56, UC57, UC58, UC59, UC60, UC61 e UC62],
) <fig_uc14>

- *#g[Attore] principale:* #g[Caregiver]
- *#g[Attori] secondari:* -
- *Precondizioni:*
  - L'utente è autenticato nell'applicazione e ha selezionato un documento presente nel #g[Fascicolo Digitale] del paziente.
- *Postcondizioni:*
  - I metadati aggiornati del documento sono salvati nel #g[Fascicolo Digitale].
- *Trigger:* L'utente seleziona l'opzione per modificare i metadati del documento.
- *Scenario principale:*
  + Il sistema mostra il modulo di modifica con i metadati attuali del documento.
  + L'utente modifica le informazioni desiderate e conferma il salvataggio.
  + Il sistema verifica che i campi obbligatori siano compilati e in un formato valido.
  + Il sistema salva i nuovi metadati del documento nel #g[Fascicolo Digitale] e informa l'utente dell'avvenuto aggiornamento.
- *Scenari alternativi:*
  - Al passo 2, l'utente può aggiungere uno o più tag al documento (#link(<uc56>)[UC56]).
  - Al passo 2, l'utente può rimuovere uno o più tag dal documento (#link(<uc57>)[UC57]).
  - Al passo 3, se mancano dei campi obbligatori o i dati inseriti non sono validi, il sistema non salva le modifiche, segnala l'errore e si torna al passo 2.
- *Scenari di errore:*
  - Al passo 4, se si verifica un errore durante il salvataggio dei metadati, il sistema mostra un messaggio di errore e mantiene i dati precedenti.
- *Inclusioni:* -
- *Estensioni:*
  - #link(<uc56>)[UC56 - Aggiunta di un tag ad un documento]
  - #link(<uc57>)[UC57 - Rimozione di un tag da un documento]
- *Generalizzazioni:* -

=== UC56 - Aggiunta di un tag ad un documento <uc56>
- *#g[Attore] principale:* #g[Caregiver]
- *#g[Attori] secondari:* -
- *Precondizioni:*
  - #link(<uc55>)[UC55] è in esecuzione ed è presente almeno un tag disponibile per il paziente.
- *Postcondizioni:*
  - Uno o più tag selezionati sono associati al documento nel #g[Fascicolo Digitale].
- *Trigger:* L'utente seleziona l'opzione per aggiungere uno o più tag durante la modifica dei metadati del documento.
- *Scenario principale:*
  + Il sistema mostra l'elenco dei tag disponibili per il paziente, evidenziando quelli già associati al documento.
  + L'utente seleziona uno o più tag da associare al documento e conferma.
  + Il sistema associa i tag selezionati al documento, mantenendo eventuali altri tag già presenti.
- *Scenari alternativi:* -
- *Scenari di errore:*
  - Al passo 3, se si verifica un errore durante l'associazione, il sistema mostra un messaggio di errore e lascia invariati i tag del documento.
- *Inclusioni:* -
- *Estensioni:* -
- *Generalizzazioni:* -

=== UC57 - Rimozione di un tag da un documento <uc57>
- *#g[Attore] principale:* #g[Caregiver]
- *#g[Attori] secondari:* -
- *Precondizioni:*
  - #link(<uc55>)[UC55] è in esecuzione ed è presente almeno un tag associato al documento.
- *Postcondizioni:*
  - Uno o più tag selezionati sono rimossi dal documento nel #g[Fascicolo Digitale].
- *Trigger:* L'utente seleziona l'opzione per rimuovere uno o più tag durante la modifica dei metadati del documento.
- *Scenario principale:*
  + Il sistema mostra l'elenco dei tag attualmente associati al documento.
  + L'utente seleziona uno o più tag da rimuovere e conferma.
  + Il sistema rimuove l'associazione dei tag selezionati dal documento, mantenendo eventuali altri tag già presenti.
- *Scenari alternativi:* -
- *Scenari di errore:*
  - Al passo 3, se si verifica un errore durante la rimozione dell'associazione, il sistema mostra un messaggio di errore e lascia invariati i tag del documento.
- *Inclusioni:* -
- *Estensioni:* -
- *Generalizzazioni:* -

=== UC58 - Visualizzazione dei tag associati al paziente <uc58>
- *#g[Attore] principale:* #g[Caregiver]
- *#g[Attori] secondari:* -
- *Precondizioni:*
  - L'utente è autenticato nell'applicazione e si trova nel #g[Fascicolo Digitale] di un paziente.
- *Postcondizioni:*
  - Il sistema mostra all'utente l'elenco dei tag associati al paziente.
- *Trigger:* L'utente accede alla sezione di gestione dei tag.
- *Scenario principale:*
  + Il sistema recupera i tag associati al paziente.
  + Il sistema mostra l'elenco dei tag disponibili.
- *Scenari alternativi:*
  - Al passo 1, se non sono presenti tag associati al paziente, il sistema mostra un elenco vuoto con un messaggio informativo, senza proseguire al passo 2.
  - Al passo 2, l'utente può creare un nuovo tag (#link(<uc59>)[UC59]).
  - Al passo 2, l'utente può modificare un tag esistente (#link(<uc60>)[UC60]).
  - Al passo 2, l'utente può eliminare un tag esistente (#link(<uc61>)[UC61]).
- *Scenari di errore:*
  - Al passo 1, se si verifica un errore nel recupero dei tag, il sistema mostra un messaggio di errore senza caricare l'elenco.
- *Inclusioni:* -
- *Estensioni:*
  - #link(<uc59>)[UC59 - Creazione di un tag]
  - #link(<uc60>)[UC60 - Modifica di un tag]
  - #link(<uc61>)[UC61 - Eliminazione di un tag]
- *Generalizzazioni:* -

=== UC59 - Creazione di un tag <uc59>
- *#g[Attore] principale:* #g[Caregiver]
- *#g[Attori] secondari:* -
- *Precondizioni:*
  - #link(<uc58>)[UC58] è in esecuzione e l'utente sta visualizzando la gestione dei tag del paziente.
- *Postcondizioni:*
  - Il nuovo tag è salvato nel sistema ed è disponibile per essere associato ai documenti del paziente.
- *Trigger:* Durante #link(<uc58>)[UC58], l'utente seleziona l'opzione per creare un nuovo tag.
- *Scenario principale:*
  + Il sistema mostra il modulo per l'inserimento del nuovo tag.
  + L'utente inserisce il nome del tag e conferma la creazione.
  + Il sistema verifica che il nome inserito sia valido e non sia già presente tra i tag del paziente.
  + Il sistema salva il nuovo tag e lo rende disponibile nell'elenco dei tag.
- *Scenari alternativi:*
  - Al passo 3, se il campo è vuoto o esiste già un tag con lo stesso nome, il sistema segnala l'errore e si torna al passo 2.
- *Scenari di errore:*
  - Al passo 4, se si verifica un errore durante il salvataggio, il sistema mostra un messaggio di errore senza creare il tag.
- *Inclusioni:* -
- *Estensioni:* -
- *Generalizzazioni:* -

=== UC60 - Modifica di un tag <uc60>
- *#g[Attore] principale:* #g[Caregiver]
- *#g[Attori] secondari:* -
- *Precondizioni:*
  - #link(<uc58>)[UC58] è in esecuzione e l'utente sta visualizzando la gestione dei tag del paziente.
- *Postcondizioni:*
  - Le modifiche al tag sono salvate e aggiornate per tutti i documenti a cui è associato.
- *Trigger:* #link(<uc58>)[UC58] ha raggiunto il passo 2 e l'utente seleziona l'opzione per modificare un tag esistente.
- *Scenario principale:*
  + Il sistema mostra il modulo di modifica con i dati attuali del tag.
  + L'utente modifica il nome del tag e conferma il salvataggio.
  + Il sistema verifica che il nuovo nome sia valido e non coincida con un altro tag già esistente.
  + Il sistema salva il tag e aggiorna la visualizzazione su tutti i documenti associati.
- *Scenari alternativi:*
  - Al passo 3, se il campo è vuoto o il nome è già utilizzato da un altro tag, il sistema segnala l'errore e si torna al passo 2.
- *Scenari di errore:*
  - Al passo 4, se si verifica un errore durante l'aggiornamento, il sistema mostra un messaggio di errore e mantiene i dati precedenti del tag.
- *Inclusioni:* -
- *Estensioni:* -
- *Generalizzazioni:* -

=== UC61 - Eliminazione di un tag <uc61>
- *#g[Attore] principale:* #g[Caregiver]
- *#g[Attori] secondari:* -
- *Precondizioni:*
  - #link(<uc58>)[UC58] è in esecuzione e l'utente sta visualizzando la gestione dei tag del paziente.
- *Postcondizioni:*
  - Il tag è eliminato dal sistema e rimosso da tutti i documenti a cui era associato.
- *Trigger:* #link(<uc58>)[UC58] ha raggiunto il passo 2 e l'utente seleziona l'opzione per eliminare un tag.
- *Scenario principale:*
  + Il sistema chiede all'utente conferma dell'eliminazione del tag.
  + L'utente conferma l'operazione.
  + Il sistema elimina il tag e lo rimuove da tutti i documenti a cui era associato.
  + Il sistema informa l'utente che il tag è stato eliminato.
- *Scenari alternativi:*
  - Al passo 2, se l'utente annulla l'operazione, il sistema mantiene il tag e torna a #link(<uc58>)[UC58].
- *Scenari di errore:*
  - Al passo 3, se si verifica un errore durante l'eliminazione, il sistema mostra un messaggio di errore e lascia invariato il tag.
- *Inclusioni:* -
- *Estensioni:* -
- *Generalizzazioni:* -

=== UC62 - Filtraggio per tag <uc62>
- *#g[Attore] principale:* #g[Caregiver]
- *#g[Attori] secondari:* -
- *Precondizioni:*
  - #link(<uc34>)[UC34] è in esecuzione e l'utente sta visualizzando l'elenco dei documenti del paziente.
- *Postcondizioni:*
  - L'elenco visualizzato in #link(<uc34>)[UC34] è aggiornato e mostra solo i documenti associati ai tag selezionati.
- *Trigger:* L'utente applica un filtro per tag sull'elenco dei documenti.
- *Scenario principale:*
  + L'utente seleziona uno o più tag tra quelli disponibili nel filtro e conferma.
  + Il sistema filtra i documenti visibili in base ai tag selezionati e aggiorna l'elenco.
- *Scenari alternativi:*
  - Al passo 2, se nessun documento è associato ai tag selezionati, il sistema aggiorna la vista mostrando un elenco vuoto e un messaggio informativo.
- *Scenari di errore:* -
- *Inclusioni:* -
- *Estensioni:* -
- *Generalizzazioni:* -

#pagebreak(weak: true)

=== UC63 - Eliminazione di un documento <uc63>
#figure(
  image("/assets/use_cases/UC-eliminazione-documenti.png", width: 100%),
  caption: [Diagramma dei #g[casi d'uso] UC63 e UC64],
) <fig_uc15>

- *#g[Attore] principale:* #g[Caregiver]
- *#g[Attori] secondari:* -
- *Precondizioni:*
  - L'utente è autenticato nell'applicazione e ha selezionato un documento presente nel #g[Fascicolo Digitale] del paziente.
- *Postcondizioni:*
  - Il documento selezionato e le relative versioni sono eliminati dal #g[Fascicolo Digitale].
- *Trigger:* L'utente seleziona l'opzione per eliminare il documento.
- *Scenario principale:*
  + Il sistema chiede all'utente conferma dell'eliminazione del documento.
  + L'utente conferma l'operazione.
  + Il sistema elimina il documento dal #g[Fascicolo Digitale].
  + Il sistema informa l'utente e aggiorna l'elenco dei documenti.
- *Scenari alternativi:*
  - Al passo 2, se l'utente annulla l'operazione, il sistema non elimina il documento e torna alla schermata precedente.
- *Scenari di errore:*
  - Al passo 3, se si verifica un errore durante l'eliminazione, il sistema mostra un messaggio di errore e mantiene il documento nel #g[Fascicolo Digitale].
- *Inclusioni:* -
- *Estensioni:* -
- *Generalizzazioni:* -

=== UC64 - Eliminazione di più documenti selezionati <uc64>
- *#g[Attore] principale:* #g[Caregiver]
- *#g[Attori] secondari:* -
- *Precondizioni:*
  - L'utente è autenticato nell'applicazione e sta visualizzando l'elenco dei documenti del paziente (#link(<uc34>)[UC34]).
- *Postcondizioni:*
  - Tutti i documenti selezionati e le relative versioni sono eliminati dal #g[Fascicolo Digitale].
- *Trigger:* L'utente seleziona più documenti dall'elenco e avvia l'eliminazione multipla.
- *Scenario principale:*
  + Il sistema chiede all'utente conferma dell'eliminazione dei documenti selezionati.
  + L'utente conferma l'operazione.
  + Il sistema elimina i documenti selezionati dal #g[Fascicolo Digitale].
  + Il sistema informa l'utente e aggiorna l'elenco.
- *Scenari alternativi:*
  - Al passo 2, se l'utente annulla l'operazione, il sistema non elimina alcun documento e torna all'elenco.
- *Scenari di errore:*
  - Al passo 3, se si verifica un errore durante l'eliminazione, il sistema segnala l'errore e mantiene i documenti nel #g[Fascicolo Digitale].
- *Inclusioni:* -
- *Estensioni:* -
- *Generalizzazioni:* -

#pagebreak(weak: true)

#set list(marker: [•])

= Requisiti

In questa sezione vengono elencati i #g[requisiti] individuati durante l'attività di analisi a partire dal #g[Capitolato] d'appalto, dai #g[casi d'uso] e dai colloqui con l'azienda proponente.

Ogni #g[requisito] è identificato da un codice univoco secondo il formalismo:
#align(center)[
  *`R[Importanza][Tipo][Numero]`*
]
dove:
- *Importanza* assume uno dei seguenti valori:
  - *`O`* (*Obbligatorio*): #g[requisito] irrinunciabile per il soddisfacimento delle richieste del committente;
  - *`D`* (*Desiderabile*): #g[requisito] non strettamente necessario per l'#g[MVP], ma dal valore aggiunto riconosciuto e auspicato dalla proponente;
  - *`F`* (*Facoltativo* / *Opzionale*): #g[requisito] opzionale o evolutivo, la cui realizzazione è subordinata al completamento dei #g[requisiti] obbligatori e agli accordi con la proponente.
- *Tipo* assume uno dei seguenti valori:
  - *`F`* (*Funzionale*): descrive una funzionalità o un comportamento osservabile che il sistema deve mettere a disposizione;
  - *`Q`* (*Qualità*): specifica gli attributi qualitativi, prestazionali, architetturali, di sicurezza e di usabilità del prodotto e del processo;
  - *`V`* (*Vincolo*): definisce restrizioni normative, di dominio o tecnologiche a cui il sistema deve attenersi.
- *Numero*: identificativo intero progressivo all'interno di ciascuna combinazione di importanza e tipo.

La colonna *Fonti* indica l'origine di ciascun #g[requisito]:
- *#g[Capitolato]*: #g[Capitolato] d'appalto C5 e relativo _Allegato 1 -- Suggerimenti architetturali_;
- *VE 2026-10-23*: Verbale esterno dell'incontro con la proponente del 2026-10-23;
- *Interno*: #g[requisito] individuato dal gruppo durante l'attività di analisi, da confermare con la proponente.

Per facilitarne la consultazione, i #g[requisiti] di ciascuna tabella sono raggruppati per area funzionale. L'#g[attore] *Utente* indica un qualsiasi utente autenticato della piattaforma, indipendentemente dal ruolo.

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
  [ROF1], [L'utente non autenticato deve potersi registrare alla piattaforma fornendo i propri dati anagrafici, un indirizzo e-mail e una password.], [#g[Capitolato]],
  [ROF2], [L'utente non autenticato deve potersi autenticare alla piattaforma tramite le proprie credenziali.], [#g[Capitolato]],
  [ROF3], [Il sistema deve richiedere un secondo fattore di autenticazione (MFA) agli utenti con ruolo professionale (#g[Care Navigator], professionista sanitario, struttura clinica, ente pubblico o scolastico).], [#g[Capitolato]],
  [ROF4], [L'utente deve poter terminare la propria #g[sessione] (_logout_).], [Interno],
  [ROF5], [L'utente non autenticato deve poter recuperare l'accesso al proprio account tramite una procedura di reimpostazione della password inviata via e-mail.], [Interno],
  [ROF6], [L'utente deve poter visualizzare e modificare i dati del proprio profilo e la propria password.], [Interno],
  [RDF1], [Il #g[Caregiver] deve poter attivare facoltativamente l'autenticazione a più fattori sul proprio account.], [#g[Capitolato]],

  area[Consensi e diritti sui dati personali],
  [ROF7], [Al primo accesso, l'utente deve prendere visione dell'informativa sul trattamento dei dati e prestare un consenso esplicito al trattamento dei dati sanitari prima di poter utilizzare la piattaforma.], [#g[Capitolato]],
  [ROF8], [Il #g[Caregiver] deve poter visualizzare i consensi prestati per ciascun #g[attore] della rete di cura e revocarli in qualsiasi momento.], [#g[Capitolato]],
  [ROF9], [L'utente deve poter richiedere l'esportazione dei propri dati personali in un formato strutturato e leggibile.], [#g[Capitolato]],
  [ROF10], [L'utente deve poter richiedere la cancellazione del proprio account e dei dati personali associati.], [#g[Capitolato]],

  area[Rete di cura e permessi],
  [ROF11], [Il #g[Caregiver] deve poter creare il profilo del paziente indicandone i dati anagrafici e la patologia, alla quale il sistema associa il #g[Disease Pack] corrispondente.], [#g[Capitolato]],
  [ROF12], [Il #g[Caregiver] deve poter modificare i dati anagrafici del paziente.], [Interno],
  [ROF13], [Il #g[Caregiver] deve poter invitare un nuovo #g[attore] nella rete di cura del paziente specificandone il ruolo (#g[Care Navigator], professionista sanitario, struttura clinica, ente pubblico o scolastico).], [#g[Capitolato] \ VE 2026-10-23],
  [ROF14], [L'#g[attore] invitato deve poter accettare o rifiutare l'invito a entrare nella rete di cura di un paziente.], [Interno],
  [ROF15], [L'utente deve poter visualizzare l'elenco degli #g[attori] della rete di cura del paziente con il rispettivo ruolo.], [#g[Capitolato]],
  [ROF16], [Il #g[Caregiver] deve poter rimuovere un #g[attore] dalla rete di cura del paziente; il sistema deve revocargli immediatamente l'accesso a tutti i dati del paziente.], [Interno],
  [ROF17], [Il sistema deve consentire a ciascun #g[attore] l'accesso ai soli dati dei pazienti della cui rete di cura fa parte, limitatamente alle operazioni ammesse dal proprio ruolo e agli attributi della singola risorsa.], [#g[Capitolato]],
  [ROF18], [Il professionista sanitario deve poter accedere ai documenti relativi agli esami da lui richiesti per il paziente e a quelli che il #g[Caregiver] ha esplicitamente condiviso con lui.], [VE 2026-10-23],
  [ROF19], [L'ente pubblico o scolastico deve poter consultare, in sola lettura, esclusivamente i documenti che il #g[Caregiver] ha esplicitamente condiviso con lui.], [#g[Capitolato] \ VE 2026-10-23],
  [ROF20], [L'utente che fa parte della rete di cura di più pazienti deve poter selezionare il paziente su cui operare.], [Interno],
  [ROF21], [L'utente deve poter visualizzare una #g[dashboard] del paziente che riepiloghi, nei limiti dei propri permessi, le prossime scadenze, le attività da completare e i documenti caricati di recente.], [#g[Capitolato]],
  [RDF2], [L'utente deve poter inviare messaggi testuali diretti agli altri #g[attori] della rete di cura del paziente.], [VE 2026-10-23],
  [RDF3], [L'utente deve poter allegare a un messaggio un documento del fascicolo, che il destinatario può aprire solo se autorizzato a visualizzarlo.], [VE 2026-10-23],
  [RFF1], [L'amministratore di sistema deve poter configurare i permessi associati ai ruoli e definire nuovi tipi di #g[attore] senza modificare il codice della piattaforma.], [VE 2026-10-23],

  area[Fascicolo digitale],
  [ROF22], [L'utente autorizzato deve poter caricare un documento nel fascicolo del paziente indicandone la tipologia (referto, piano terapeutico, #g[PAI], #g[PEI], certificazione amministrativa o scolastica).], [#g[Capitolato]],
  [ROF23], [Il sistema deve associare a ogni documento i relativi metadati: titolo, tipologia, data del documento, data di caricamento e autore del caricamento.], [Interno],
  [ROF24], [L'utente deve poter visualizzare l'elenco dei documenti del paziente a cui ha accesso, filtrandoli per tipologia e per data.], [Interno],
  [ROF25], [L'utente deve poter visualizzare e scaricare un documento a cui ha accesso.], [#g[Capitolato]],
  [ROF26], [Il #g[Caregiver] deve poter stabilire, per ciascun documento, quali #g[attori] della rete di cura sono autorizzati a visualizzarlo, e modificare tale scelta in qualsiasi momento.], [#g[Capitolato] \ VE 2026-10-23],
  [ROF27], [L'utente autorizzato deve poter caricare una nuova versione di un documento; il sistema deve conservare tutte le versioni precedenti.], [#g[Capitolato]],
  [ROF28], [L'utente deve poter consultare lo storico delle versioni di un documento a cui ha accesso.], [#g[Capitolato]],
  [ROF29], [L'utente deve poter eliminare un documento da lui caricato.], [Interno],
  [ROF30], [Il professionista sanitario deve poter caricare nel fascicolo del paziente la documentazione clinica di propria competenza.], [#g[Capitolato]],

  area[Fasi della patologia, checklist e timeline],
  [ROF31], [Il sistema deve associare a ogni paziente una fase clinica corrente, scelta tra quelle definite dal #g[Disease Pack] della sua patologia.], [#g[Capitolato]],
  [ROF32], [Il #g[Care Navigator] deve poter aggiornare la fase clinica corrente del paziente.], [VE 2026-10-23],
  [ROF33], [All'impostazione di una nuova fase clinica, il sistema deve proporre le attività previste dai template del #g[Disease Pack] per quella fase; le attività diventano effettive solo dopo la conferma del #g[Caregiver] o della struttura clinica.], [#g[Capitolato] \ VE 2026-10-23],
  [ROF34], [L'utente deve poter visualizzare la checklist delle attività del paziente con lo stato di ciascuna (da completare, completata).], [#g[Capitolato]],
  [ROF35], [L'utente autorizzato deve poter segnare un'attività come completata o riportarla allo stato da completare.], [#g[Capitolato]],
  [ROF36], [Il #g[Caregiver] e il #g[Care Navigator] devono poter aggiungere manualmente un'attività alla checklist del paziente.], [Interno],
  [ROF37], [Il #g[Caregiver] e il #g[Care Navigator] devono poter modificare o eliminare un'attività della checklist.], [Interno],
  [ROF38], [L'utente deve poter visualizzare la timeline di cura del paziente, ossia la rappresentazione cronologica delle fasi, delle attività e delle scadenze passate e future.], [#g[Capitolato]],
  [ROF39], [Il #g[Care Navigator] deve poter monitorare lo stato di avanzamento delle attività e delle scadenze di tutti i pazienti che segue.], [#g[Capitolato]],

  area[Scadenze e notifiche],
  [ROF40], [L'utente autorizzato deve poter inserire manualmente una scadenza indicandone titolo, categoria (clinica, amministrativa, scolastica), data ed eventuale descrizione.], [#g[Capitolato] \ VE 2026-10-23],
  [ROF41], [L'utente autorizzato deve poter modificare o eliminare una scadenza.], [Interno],
  [ROF42], [L'utente deve poter visualizzare l'elenco delle scadenze del paziente in ordine cronologico, con evidenza di quelle imminenti e di quelle superate.], [#g[Capitolato]],
  [ROF43], [L'utente autorizzato deve poter segnare una scadenza come completata; il sistema deve quindi annullare i promemoria non ancora inviati.], [#g[Capitolato]],
  [ROF44], [Il sistema deve pianificare automaticamente, per ogni scadenza, più promemoria a intervalli prestabiliti (ad esempio 30, 7 e 1 giorno prima).], [#g[Capitolato]],
  [ROF45], [Il sistema deve inviare i promemoria tramite notifiche push sui dispositivi dell'utente.], [#g[Capitolato]],
  [ROF46], [Il sistema deve inviare i promemoria tramite e-mail.], [#g[Capitolato]],
  [ROF47], [Il sistema deve inviare una segnalazione al #g[Care Navigator] quando una scadenza viene superata senza che sia stata segnata come completata.], [#g[Capitolato]],
  [ROF48], [Il sistema deve proporre le scadenze previste dai template del #g[Disease Pack] per la fase clinica del paziente; le scadenze diventano effettive solo dopo conferma umana.], [#g[Capitolato]],
  [RDF4], [L'utente deve poter scegliere i canali (push, e-mail) attraverso cui ricevere i promemoria.], [Interno],
  [RDF5], [L'utente deve poter consultare all'interno dell'applicazione l'elenco delle notifiche ricevute.], [Interno],

  area[Assistente conversazionale],
  [ROF49], [L'utente deve poter porre domande in linguaggio naturale all'assistente virtuale tramite un'interfaccia di chat.], [#g[Capitolato]],
  [ROF50], [L'assistente deve generare le risposte basandosi esclusivamente sui documenti della base di conoscenza del #g[Disease Pack] associato al paziente.], [#g[Capitolato] \ VE 2026-10-23],
  [ROF51], [Ogni risposta dell'assistente deve riportare i riferimenti ai documenti da cui sono tratte le informazioni, consentendo all'utente di aprirli.], [#g[Capitolato] \ VE 2026-10-23],
  [ROF52], [Se non trova fonti pertinenti alla domanda, l'assistente deve dichiarare di non disporre dell'informazione e invitare l'utente a contattare il proprio #g[Care Navigator], senza formulare ipotesi.], [#g[Capitolato]],
  [ROF53], [Se l'utente chiede informazioni su documenti a cui l'assistente non ha accesso, l'assistente deve dichiarare il proprio limite senza inventare dati.], [VE 2026-10-23],
  [ROF54], [L'assistente deve rifiutare di fornire indicazioni diagnostiche o terapeutiche, rinviando l'utente al personale sanitario.], [#g[Capitolato]],
  [ROF55], [L'interfaccia dell'assistente deve mostrare un avviso che ne chiarisca la natura informativa e l'impossibilità di sostituire il parere del personale sanitario.], [#g[Capitolato]],
  [ROF56], [Il sistema deve consentire l'uso dell'assistente in relazione a un paziente solo agli utenti che fanno parte della sua rete di cura.], [#g[Capitolato]],
  [RDF6], [Ogni risposta dell'assistente deve poter mostrare, oltre al riferimento, l'estratto del documento da cui proviene l'informazione.], [VE 2026-10-23],
  [RDF7], [L'utente deve poter consultare la cronologia delle proprie conversazioni con l'assistente.], [Interno],
  [RDF8], [L'assistente deve poter proporre tappe e attività coerenti con la fase clinica del paziente, che diventano effettive solo dopo conferma umana.], [VE 2026-10-23],
  [RFF2], [L'assistente deve poter rispondere a domande sui documenti del fascicolo del paziente, accedendo esclusivamente ai documenti di quel paziente che l'utente è autorizzato a visualizzare.], [VE 2026-10-23],
  [RFF3], [L'assistente deve poter attingere, oltre al #g[Disease Pack], a fonti esterne validate concordate con la proponente e con l'associazione.], [VE 2026-10-23],

  area[Estrazione automatica di informazioni],
  [RFF4], [Il sistema deve estrarre automaticamente dai documenti caricati (es. referti, #g[PAI], #g[PEI]) scadenze, farmaci, dosaggi e sintomi.], [#g[Capitolato]],
  [RFF5], [L'utente deve poter registrare una nota vocale o testuale, dalla quale il sistema estrae automaticamente scadenze, farmaci, dosaggi e sintomi.], [#g[Capitolato]],
  [RFF6], [Il sistema deve presentare all'utente le informazioni estratte automaticamente, permettendogli di confermarle, correggerle o scartarle; solo le informazioni confermate vengono salvate.], [#g[Capitolato]],
  [RFF7], [Il sistema deve generare, a partire dai piani #g[PAI] e #g[PEI] caricati, una proposta di checklist e di promemoria adattata alla fase clinica del paziente, soggetta a conferma umana.], [#g[Capitolato]],
  [RFF8], [Le scadenze estratte e confermate devono essere registrate nel sistema con la relativa pianificazione dei promemoria.], [VE 2026-10-23],

  area[Funzionalità evolutive],
  [RFF9], [L'utente deve poter visualizzare su una mappa i centri clinici e i servizi territoriali più vicini alla propria posizione.], [#g[Capitolato] \ VE 2026-10-23],
  [RFF10], [L'utente deve poter filtrare le strutture della mappa per tipologia di servizio e consultarne i dettagli (indirizzo, contatti, servizi offerti).], [Interno],
  [RFF11], [L'amministratore di sistema deve poter inserire, modificare ed eliminare le strutture mostrate sulla mappa.], [VE 2026-10-23],
  [RFF12], [L'utente deve poter porre domande all'assistente tramite la voce.], [#g[Capitolato]],
  [RFF13], [L'utente deve poter ascoltare la risposta dell'assistente tramite sintesi vocale.], [#g[Capitolato]],
  [RFF14], [Il sistema deve suggerire proattivamente le prossime tappe cliniche o burocratiche sulla base dell'evoluzione tipica della patologia; i suggerimenti diventano effettivi solo dopo conferma umana.], [#g[Capitolato]],

  area[Disease Pack e amministrazione],
  [ROF57], [L'amministratore di sistema deve poter caricare nella piattaforma un #g[Disease Pack] contenente fasi della patologia, template di checklist e scadenze, documenti della base di conoscenza, vocabolari clinici e istruzioni per l'assistente.], [#g[Capitolato] \ VE 2026-10-23],
  [ROF58], [Il sistema deve indicizzare i documenti del #g[Disease Pack] nella base di conoscenza dell'assistente, conservandone i metadati di provenienza (fonte, data, versione, validatore).], [#g[Capitolato]],
  [ROF59], [Il sistema deve aggiungere le istruzioni del #g[Disease Pack] al contesto di ogni domanda posta all'assistente.], [#g[Capitolato] \ VE 2026-10-23],
  [ROF60], [Il sistema deve impedire la modifica del #g[Disease Pack] a tutti gli utenti diversi dall'amministratore di sistema.], [VE 2026-10-23],

  area[Audit],
  [ROF61], [Il sistema deve registrare ogni accesso in lettura o in modifica ai dati del paziente, indicando l'utente, l'operazione, la risorsa coinvolta e l'istante.], [#g[Capitolato]],
  [RDF9], [Il #g[Caregiver] deve poter consultare il registro degli accessi ai dati del paziente.], [Interno],
)

== Requisiti di qualità

#tabella_requisiti(
  area[Usabilità e accessibilità],
  [ROQ1], [L'interfaccia deve adottare un design empatico e intuitivo, con layout e componenti che trasmettano chiarezza e calma, e fornire un riscontro visivo immediato a ogni azione dell'utente.], [#g[Capitolato]],
  [ROQ2], [L'interfaccia deve rispettare le linee guida di accessibilità WCAG 2.1 al livello AA.], [#g[Capitolato]],
  [ROQ3], [Le funzionalità di uso frequente (consultazione delle scadenze, apertura della chat con l'assistente, caricamento di un documento) devono essere raggiungibili con al massimo tre interazioni dalla schermata principale.], [#g[Capitolato]],
  [ROQ4], [L'interfaccia e le risposte dell'assistente devono essere in lingua italiana.], [Interno],
  [RDQ1], [L'interfaccia deve adattarsi alle dimensioni dello schermo di smartphone, tablet e computer.], [#g[Capitolato]],

  area[Affidabilità dell'assistente],
  [ROQ5], [La qualità delle risposte dell'assistente deve essere misurata su un insieme di domande e risposte attese, validato dalla proponente e dall'associazione, e raggiungere una soglia di correttezza da concordare con la proponente.], [#g[Capitolato]],
  [ROQ6], [Il sistema deve verificare, prima di mostrarla all'utente, che ogni risposta dell'assistente sia supportata dalle fonti recuperate, scartando le risposte non fondate.], [#g[Capitolato]],
  [ROQ7], [Il sistema deve filtrare le domande poste all'assistente, bloccando i temi non ammessi e i dati personali non necessari.], [#g[Capitolato]],
  [RDQ2], [La risposta dell'assistente deve essere mostrata progressivamente, man mano che viene generata.], [#g[Capitolato]],

  area[Sicurezza],
  [ROQ8], [Tutte le comunicazioni tra client e servizi devono essere cifrate con protocollo TLS 1.3.], [#g[Capitolato]],
  [ROQ9], [Tutti i dati memorizzati (documenti, #g[database], indice vettoriale, log) devono essere cifrati a riposo con algoritmo AES-256.], [#g[Capitolato]],
  [ROQ10], [Il client non deve contenere logica di autorizzazione né chiavi di accesso ai servizi di #g[intelligenza artificiale]; le credenziali dei servizi devono essere conservate in un gestore di segreti e non nel codice.], [#g[Capitolato]],
  [ROQ11], [I log del sistema, compresi quelli delle interazioni con i modelli linguistici, non devono contenere dati personali in chiaro, oppure devono contenerli in forma pseudonimizzata.], [#g[Capitolato]],
  [ROQ12], [Il registro degli accessi ai dati del paziente deve essere immutabile: le voci registrate non devono poter essere modificate né eliminate.], [#g[Capitolato]],
  [RDQ3], [Le chiavi di cifratura devono essere gestite dal fornitore del servizio, ruotate periodicamente e separate per tipologia di dato.], [#g[Capitolato]],
  [RDQ4], [Il sistema deve proteggersi dagli attacchi web più comuni e limitare il numero di richieste accettate per singolo client.], [#g[Capitolato]],

  area[Architettura e manutenibilità],
  [ROQ13], [Il supporto a una nuova patologia deve richiedere esclusivamente la realizzazione di un nuovo #g[Disease Pack], senza modifiche al codice del _core_.], [#g[Capitolato] \ VE 2026-10-23],
  [ROQ14], [Il _core_ del sistema deve essere indipendente dalla patologia e separato dai servizi di #g[intelligenza artificiale] e dai #g[Disease Pack].], [#g[Capitolato]],
  [ROQ15], [Il sistema deve garantire alta disponibilità e adattarsi automaticamente al carico, contenendo i costi in assenza di utilizzo.], [#g[Capitolato]],
  [ROQ16], [Il sistema deve raccogliere in modo centralizzato log, metriche e allarmi di tutti i componenti.], [#g[Capitolato]],
  [ROQ17], [L'infrastruttura deve essere definita tramite codice versionato (IaC), così da poter ricreare in modo riproducibile gli ambienti di sviluppo, test e dimostrazione.], [#g[Capitolato]],
  [RDQ5], [L'accesso ai servizi esterni (in particolare ai modelli linguistici) deve avvenire tramite interfacce che ne permettano la sostituzione senza modificare la logica applicativa.], [#g[Capitolato]],
  [RDQ6], [Le regole di autorizzazione devono essere espresse in forma dichiarativa e separate dal codice applicativo.], [#g[Capitolato]],
  [RDQ7], [Devono essere configurati allarmi che segnalino il superamento delle soglie di spesa dei servizi cloud.], [#g[Capitolato]],

  area[Processo e documentazione],
  [ROQ18], [Lo sviluppo del prodotto e della documentazione deve rispettare quanto definito nelle _Norme di Progetto_.], [Interno],
  [ROQ19], [Il prodotto deve essere accompagnato da un _Manuale Utente_ che ne descriva l'utilizzo per ciascun tipo di #g[attore].], [Interno],
  [ROQ20], [Il prodotto deve essere accompagnato da una _Specifica Tecnica_ che ne descriva l'architettura e le scelte progettuali.], [Interno],
)

== Requisiti di vincolo

#tabella_requisiti(
  area[Vincoli normativi e di dominio],
  [ROV1], [Il sistema deve trattare i dati personali in conformità al #g[GDPR], applicando i principi di #g[Privacy by Design] e #g[Privacy by Default], con particolare riguardo ai dati sanitari di minori (art. 9).], [#g[Capitolato]],
  [ROV2], [Durante la fase di analisi deve essere redatta una valutazione d'impatto sulla protezione dei dati (DPIA, art. 35 #g[GDPR]).], [#g[Capitolato]],
  [ROV3], [Tutti i dati devono essere memorizzati ed elaborati all'interno dell'Unione Europea, comprese le richieste ai modelli linguistici.], [#g[Capitolato]],
  [ROV4], [Il sistema non deve prendere decisioni autonome sul percorso di cura del paziente: ogni contenuto proposto dall'#g[intelligenza artificiale] deve essere confermato da un essere umano prima di diventare effettivo.], [#g[Capitolato] \ VE 2026-10-23],
  [ROV5], [L'assistente deve limitarsi a funzioni di orientamento, organizzazione e informazione, così da non ricadere nella disciplina dei dispositivi medici (MDR) e dei sistemi di #g[intelligenza artificiale] ad alto rischio (_EU AI Act_).], [#g[Capitolato]],
  [ROV6], [I dati dei pazienti non devono essere utilizzati per addestrare modelli di #g[intelligenza artificiale].], [#g[Capitolato]],
  [ROV7], [Il prodotto deve includere il solo #g[Disease Pack] della #g[Sindrome di Sanfilippo], i cui contenuti sono forniti dall'associazione Sanfilippo Fighters e considerati già validati.], [VE 2026-10-23],
  [ROV8], [Lo sviluppo e il collaudo devono avvenire esclusivamente con dati fittizi (#g[Mock data]), senza utilizzare dati di pazienti reali.], [VE 2026-10-23],

  area[Vincoli tecnologici],
  [ROV9], [Il #g[front-end] deve essere fruibile su iOS, Android e Web a partire da un'unica base di codice.], [#g[Capitolato]],
  [ROV10], [L'autenticazione deve basarsi sugli standard OAuth2 e OIDC, adottando per le applicazioni il flusso _Authorization Code_ con PKCE.], [#g[Capitolato]],
  [ROV11], [Il sistema deve operare entro i servizi e i limiti di consumo dell'account #g[AWS] messo a disposizione dalla proponente.], [VE 2026-10-23],
  [RDV1], [Il #g[front-end] deve essere realizzato con #g[Flutter] o React Native.], [#g[Capitolato]],
  [RDV2], [Il #g[back-end] deve adottare un'architettura cloud native e serverless (es. AWS Lambda, Amazon API Gateway).], [#g[Capitolato]],
  [RDV3], [I modelli linguistici devono essere integrati tramite servizi di #g[intelligenza artificiale] gestiti (es. #g[Amazon Bedrock], OpenAI o modelli open source di HuggingFace).], [#g[Capitolato]],
  [RDV4], [L'infrastruttura deve essere distribuita in una regione #g[AWS] europea (eu-south-1 Milano o eu-central-1 Francoforte).], [#g[Capitolato]],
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