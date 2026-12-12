#import "template_glossario.typ": *

#show: glossario.with(
  titolo: "Glossario",
  data: "2026-12-12",
  versione: "0.4.0",
  uso: "Interno",
  redattore: ("Nikola Miljanovic", "Giacomo Ravazzolo"),
  verificatore: ("Mattia Scomparin", "Mattia Pascquato"),
  destinatari: ("Gruppo DeadlockGuild", "Prof. Tullio Vardanega", "Prof. Riccardo Cardin"),
  registro_modifiche: (
    ([0.4.0], [2026-12-12], [Giacomo Ravazzolo], [Mattia Pasquato], [- Aggiunto i termini "Design Sprint", "Disease Pack", "Document Repository", "Efficacia", "Efficienza", "Fascicolo Digitale", "Flutter", "GDPR", "GitHub Actions", "Intelligenza Artificiale", "LLM" e "Machine Learning"]),
    ([0.3.0], [2026-12-11], [Giacomo Ravazzolo], [Mattia Pasquato], [- Aggiunto i termini "AI", "Amazon Bedrock", "Amazon Cognito", "API", "Attore", "Audit log", "AWS", "Baseline", "Capitolato", "Caregiver", "Care Navigator", "Casi d'uso", "Ciclo di vita del software", "Codice OTP" e "Consuntivo"]),
    ([0.2.0], [2026-11-18], [Nikola Miljanovic], [Mattia Scomparin], [- Correzioni di stile e di struttura del template del glossario]),
    ([0.1.0], [2026-11-17], [Nikola Miljanovic], [Mattia Scomparin], [
    - Prima stesura del glossario 
    - Aggiunto i termini "Backlog", "Back-end", "Branch", "Dashboard", "Database", "Diagramma di Gantt", "Front-end", "Git", "GitHub", "GitHub Pages", "PoC", "Sprint", "Typst" e "WoW"]),
  ),
)

= Introduzione

== Scopo del documento

Il presente documento raccoglie e definisce in modo chiaro e formale il significato dei termini, degli acronimi, delle abbreviazioni e delle espressioni legate al dominio d’uso che compaiono all'interno della documentazione di progetto.

== Convenzione tipografica

Per segnalare immediatamente la presenza di una definizione, all'interno degli altri documenti di progetto ogni termine incluso in questo glossario è contrassegnato da una lettera "*G*" posta a pedice (ad esempio: termine#sub[*G*]).

La notazione a pedice viene applicata, di norma, alla prima occorrenza del termine all'interno di ciascun documento.

== Struttura del documento

Le voci sono organizzate in ordine alfabetico. Per ogni termine viene fornita la definizione nel contesto del progetto, segnalando all'occorrenza, sinonimi, acronimi e riferimenti a voci correlate.

#pagebreak()

= Glossario

== A

#voce([AI], [Acronimo di #emph[Artificial Intelligence]. Per la definizione, si rimanda alla voce Intelligenza Artificiale.])

#voce([Amazon Bedrock], [Servizio completamente gestito di AWS che permette di integrare nelle applicazioni modelli di intelligenza artificiale generativa tramite API, senza doverne gestire l'infrastruttura. Dà accesso a modelli di diversi fornitori a seconda della disponibilità nella regione AWS scelta, e consente di personalizzare le risposte con i propri dati.])

#voce([Amazon Cognito], [Servizio cloud di AWS per la gestione degli accessi degli utenti alle applicazioni web e mobile. Si occupa di registrazione, login sicuro, autenticazione a due fattori e gestione dei permessi. Funziona come server di autenticazione e autorizzazione: verifica l'identità degli utenti e rilascia token di accesso che permettono di riconoscerli dopo il login.])

#voce([API], [Acronimo di #emph[Application Programming Interface]. Interfaccia che permette a software diversi di comunicare e scambiarsi dati in modo standardizzato, seguendo regole e protocolli condivisi. Consente di accedere a funzionalità o dati di un'applicazione, un servizio o una piattaforma, facilitando l'integrazione tra sistemi diversi.])

#voce([Attore], [Ruolo che una persona o un sistema esterno (come un altro software o un dispositivo) assume interagendo con il sistema per raggiungere un proprio obiettivo, scambiando informazioni, comandi o dati.])

#voce([Audit log], [Cronologia digitale sicura e non modificabile in cui il sistema registra automaticamente ogni azione o modifica rilevante compiuta dagli utenti o dal software, indicando cosa è stato fatto, chi l'ha eseguito, quando e da dove. Serve a ricostruire la sequenza degli eventi e a fornire prove in caso di controlli o problemi di sicurezza.])

#voce([AWS], [Acronimo di #emph[Amazon Web Services]. Piattaforma di cloud computing di Amazon, che offre l'infrastruttura di calcolo e di archiviazione dati necessaria al sistema. Permette di usare risorse informatiche su richiesta, pagando solo in base al consumo effettivo e senza dover gestire direttamente l'hardware.])

== B

#voce([Back-end], [Logica operativa di un prodotto software. Si occupa di elaborare le richieste dell'interfaccia, gestire la persistenza dei dati, controllare gli accessi e comunicare con eventuali servizi esterni.])

#voce([Backlog], [Elenco ordinato e aggiornato di tutte le attività, funzionalità o correzioni che devono essere realizzate per un progetto software.])

#voce([Baseline], [Versione di un prodotto di progetto (come requisiti, documentazione o codice) formalmente revisionata e approvata, che diventa il riferimento stabile per il lavoro successivo e può essere modificata solo tramite procedure formali di controllo delle modifiche. Viene definita al raggiungimento di una milestone, e ogni nuova baseline comprende la precedente più i nuovi risultati ottenuti.])

#voce([Branch], [Linea di sviluppo parallela e indipendente all'interno di un sistema di controllo versione (es. Git). Creando un nuovo branch è possibile lavorare su una nuova funzionalità o effettuare correzioni in un ambiente isolato, senza alterare il codice principale del progetto.])

== C

#voce([Capitolato], [Documento tecnico-amministrativo fornito dalla proponente, che descrive ciò che viene richiesto per realizzare il progetto: requisiti, modalità di esecuzione e standard qualitativi da rispettare.])

#voce([Caregiver], [Persona che si prende cura di un familiare o di un'altra persona non autosufficiente, fornendo assistenza quotidiana e supporto pratico, emotivo e sociale.])

#voce([Care Navigator], [Figura professionale dell'ambito socio-sanitario che guida e orienta il paziente e la sua famiglia lungo l'intero percorso di cura e assistenza, aiutandoli a trovare i servizi medici e sociali di cui hanno bisogno. È detto anche case manager.])

#voce([Casi d'uso], [Insieme di scenari (sequenze di azioni) che hanno in comune uno scopo finale (obiettivo) per un utente (attore).])

#voce([Ciclo di vita del software], [Insieme delle fasi attraverso cui passa un software dalla sua ideazione fino al ritiro definitivo, comprendendo sviluppo, uso e dismissione. Il prodotto attraversa stati successivi che indicano il suo grado di maturazione, e il passaggio da uno stato al successivo avviene tramite attività svolte dal team con un obiettivo preciso.])

#voce([Codice OTP], [Acronimo di #emph[One Time Password]. Codice numerico o alfanumerico generato in modo casuale, valido per un solo utilizzo e per un tempo limitato. Viene usato per verificare l'identità di una persona e aumentare la sicurezza dei servizi online.])

#voce([Consuntivo], [Rendiconto di quanto è stato effettivamente speso o utilizzato in un dato periodo di attività, in termini di costi, ore di lavoro e risorse. Riporta le attività completate e gli obiettivi raggiunti, e viene confrontato con il preventivo per capire come sta avanzando il progetto.])

== D

#voce([Dashboard], [Interfaccia grafica centralizzata che raccoglie e visualizza in forma sintetica dati, metriche e indicatori di stato di un sistema. Permette di monitorare l'andamento delle operazioni principali e rilevare tempestivamente eventuali anomalie.])

#voce([Database], [Raccolta strutturata di dati memorizzati in modo permanente su un sistema informatico, progettata per permettere l'accesso, la gestione e l'aggiornamento rapido delle informazioni.])

#voce([Design Sprint], [Workshop intensivo e collaborativo tra il team di progetto e l'azienda proponente, finalizzato a comprendere il contesto in cui si opera, mappare i flussi e i processi esistenti e allineare gli obiettivi.])

#voce([Diagramma di Gantt], [Strumento grafico usato nella gestione dei progetti per pianificare e monitorare le attività nel tempo. Permette di visualizzare istantaneamente scadenze, sovrapposizioni e dipendenze tra le diverse fasi del lavoro.])

#voce([Disease Pack], [Pacchetto di configurazione e contenuti non di codice dedicato a una specifica patologia. Raccoglie in modo strutturato tutto ciò che la riguarda: il modello delle fasi tipiche, i template di checklist con le relative scadenze, la base documentale (linee guida e fonti validate) e i vocabolari clinici con le relative codifiche.])

#voce([Document Repository], [Archivio digitale sicuro in cui vengono conservati i documenti clinici e amministrativi (come referti, piani terapeutici e certificazioni), che possono essere facilmente recuperati e condivisi con altri sistemi nel rispetto della privacy.])

== E

#voce([Efficacia],[Capacità di un'attività o di un sistema di raggiungere l'obiettivo prefissato, soddisfacendo le aspettative attese.])

#voce([Efficienza],[Capacità di raggiungere l'obiettivo impiegando il minor numero possibile di risorse, come tempo, costi o energia.])

== F

#voce([Fascicolo Digitale], [Servizio che raccoglie e presenta all'utente, in forma organizzata, i documenti che lo riguardano (come referti, piani terapeutici e certificazioni) conservati in uno o più repository. Permette di consultarli, di gestire il consenso al loro utilizzo e di condividerli, nel rispetto della normativa sulla privacy.])

#voce([Flutter], [Framework open-source di Google che permette di sviluppare applicazioni per dispositivi diversi partendo da un unico codice sorgente scritto in Dart. In questo modo si scrive il programma una sola volta e lo si può usare su più piattaforme.])

#voce([Front-end], [Parte di un'applicazione web o software visibile all'utente, responsabile della presentazione dei contenuti e della gestione delle interazioni a schermo.])

== G

#voce([GDPR], [Acronimo di #emph[General Data Protection Regulation]. Regolamento dell'Unione Europea (UE 2016/679) che disciplina il trattamento dei dati personali e tutela la privacy delle persone quando organizzazioni e aziende li raccolgono, conservano, usano o condividono.])

#voce([Git], [Sistema di controllo versione distribuito che traccia le modifiche effettuate ai file di un progetto nel tempo, consentendo di ripristinare stati precedenti e coordinare lo sviluppo parallelo tra più persone su rami indipendenti.])

#voce([GitHub], [Piattaforma web per l'hosting remoto di repository che utilizza Git come sistema di controllo versione. Integra funzionalità per lo sviluppo collaborativo, tra cui il tracciamento delle anomalie, la revisione del codice e l'automazione dei flussi di test e rilascio.])

#voce([GitHub Actions], [Strumento di automazione integrato in GitHub che esegue in automatico operazioni ripetitive, come test, build e distribuzione del codice, al verificarsi di determinati eventi nel repository.])

#voce([GitHub Pages], [Servizio di hosting gratuito integrato direttamente in GitHub che permette di pubblicare siti web statici partendo dai file contenuti in una repository.])

// == H

== I

#voce([Intelligenza Artificiale], [Branca dell'informatica che crea sistemi e programmi capaci di svolgere attività che normalmente richiederebbero l'intelligenza umana, come comprendere il linguaggio, riconoscere schemi, imparare dai dati, risolvere problemi e prendere decisioni.])

// == J

// == K

== L

#voce([LLM], [Acronimo di #emph[Large Language Model]. Modello linguistico di grandi dimensioni, addestrato su enormi quantità di dati per comprendere e generare linguaggio naturale in modo coerente con il contesto.])

== M

#voce([Machine Learning], [Sottoinsieme dell'intelligenza artificiale in cui i sistemi imparano a riconoscere schemi a partire dai dati di addestramento e poi fanno previsioni su dati nuovi, senza che ogni regola venga programmata esplicitamente.])

// == N

// == O

== P

#voce([PoC], [Acronimo di #emph[Proof of Concept]. Prototipo realizzato in tempi brevi e con risorse limitate. Serve a dimostrare che un'idea, una tecnologia o un'architettura software sia effettivamente realizzabile dal punto di vista tecnico prima di entrare nello sviluppo definitivo.])

// == Q

// == R

== S

#voce([Sprint], [Intervallo di tempo fisso e breve (nel contesto del nostro progetto, di 2 settimane) utilizzato nelle metodologie di sviluppo Agile, durante il quale il team si impegna a completare un insieme specifico di attività selezionate dal backlog. Ogni sprint comprende le fasi di pianificazione iniziale, sviluppo, test e revisione finale.])

== T

#voce([Typst], [Sistema di composizione tipografica moderno e open source basato su markup, nato per semplificare la scrittura professionale di documenti scientifici, tesi e documentazione tecnica.])

// == U

// == V

== W

#voce([WoW], [Acronimo di #emph[Way of Working]. Insieme condiviso di regole, pratiche, strumenti e processi che un team di sviluppo definisce e adotta per collaborare in modo organizzato ed efficace.])

// == X

// == Y

// == Z
