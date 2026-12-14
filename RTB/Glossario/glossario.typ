#import "template_glossario.typ": *

#show: glossario.with(
  titolo: "Glossario",
  data: "2026-12-14",
  versione: "0.5.2",
  uso: "Interno",
  redattore: ("Nikola Miljanovic", "Giacomo Ravazzolo"),
  verificatore: ("Mattia Scomparin", "Mattia Pasquato"),
  destinatari: ("Gruppo DeadlockGuild", "Prof. Tullio Vardanega", "Prof. Riccardo Cardin"),
  registro_modifiche: (
    ([0.5.2], [2026-12-14], [Giacomo Ravazzolo], [Mattia Pasquato], [- Correzioni minori]),
    ([0.5.1], [2026-12-13], [Giacomo Ravazzolo], [Mattia Pasquato], [
    - Correzioni minori
    - Aggiunto il termine "Case manager", sostituito "Codice OTP" con "OTP"]),
    ([0.5.0], [2026-12-12], [Giacomo Ravazzolo], [Mattia Pasquato], [- Aggiunti i termini "Milestone", "Mock data", "Mockup", "MVP", "NER", "NLP", "PB", "PAI", "PEI", "Project Board", "Privacy by Design", "Privacy by Default", "Pipeline", "Preventivo", "Requisiti", "RTB", "RAG", "Repository", "Sindrome di Sanfilippo", "Stakeholder", "SAL", "Sessione", "UML", "Verifica", "Validazione", "Versionamento" e "Workflow"]),
    ([0.4.0], [2026-12-12], [Giacomo Ravazzolo], [Mattia Pasquato], [- Aggiunti i termini "Design Sprint", "Disease Pack", "Document Repository", "Efficacia", "Efficienza", "Fascicolo Digitale", "Flutter", "GDPR", "GitHub Actions", "Intelligenza Artificiale", "LLM" e "Machine Learning"]),
    ([0.3.0], [2026-12-11], [Giacomo Ravazzolo], [Mattia Pasquato], [- Aggiunti i termini "AI", "Amazon Bedrock", "Amazon Cognito", "API", "Attore", "Audit log", "AWS", "Baseline", "Capitolato", "Caregiver", "Care Navigator", "Casi d'uso", "Ciclo di vita del software", "Codice OTP" e "Consuntivo"]),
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

La notazione a pedice viene applicata ad ogni occorrenza del termine all'interno di ciascun documento.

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

#voce([Care Navigator], [Figura professionale dell'ambito socio-sanitario che guida e orienta il paziente e la sua famiglia lungo l'intero percorso di cura e assistenza, aiutandoli a trovare i servizi medici e sociali di cui hanno bisogno.])

#voce([Case manager], [Professionista sanitario o assistente sociale con formazione specifica che prende in carico una persona con bisogni complessi. Ne valuta le esigenze, definisce il piano di cura e assistenza e ne monitora l'attuazione, garantendo la collaborazione tra i professionisti coinvolti e la continuità delle cure.])

#voce([Casi d'uso], [Insieme di scenari (sequenze di azioni) che hanno in comune uno scopo finale (obiettivo) per un utente (attore).])

#voce([Ciclo di vita del software], [Insieme delle fasi attraverso cui passa un software dalla sua ideazione fino al ritiro definitivo, comprendendo sviluppo, uso e dismissione. Il prodotto attraversa stati successivi che indicano il suo grado di maturazione, e il passaggio da uno stato al successivo avviene tramite attività svolte dal team con un obiettivo preciso.])

#voce([Consuntivo], [Rendiconto di quanto è stato effettivamente speso o utilizzato in un dato periodo di attività, in termini di costi, ore di lavoro e risorse. Riporta le attività completate e gli obiettivi raggiunti, e viene confrontato con il preventivo per capire come sta avanzando il progetto.])

== D

#voce([Dashboard], [Interfaccia grafica centralizzata che raccoglie e visualizza in forma sintetica dati, metriche e indicatori di stato di un sistema. Permette di monitorare l'andamento delle operazioni principali e rilevare tempestivamente eventuali anomalie.])

#voce([Database], [Raccolta strutturata di dati memorizzati in modo permanente su un sistema informatico, progettata per permettere l'accesso, la gestione e l'aggiornamento rapido delle informazioni.])

#voce([Design Sprint], [Workshop intensivo e collaborativo tra il team di progetto e l'azienda proponente, finalizzato ad approfondire l'ecosistema e i flussi degli utenti per coglierne i bisogni e tradurli in requisiti e in una prima bozza delle interfacce.])

#voce([Diagramma di Gantt], [Strumento grafico usato nella gestione dei progetti per pianificare e monitorare le attività nel tempo. Permette di visualizzare istantaneamente scadenze, sovrapposizioni e dipendenze tra le diverse fasi del lavoro.])

#voce([Disease Pack], [Pacchetto di configurazione e contenuti non di codice dedicato a una specifica patologia. Raccoglie in modo strutturato tutto ciò che la riguarda: il modello delle fasi tipiche, i template di checklist con le relative scadenze, la base documentale (linee guida e fonti validate) e i vocabolari clinici con le relative codifiche.])

#voce([Document Repository], [Archivio digitale sicuro in cui vengono conservati i documenti clinici e amministrativi (come referti, piani terapeutici e certificazioni), che possono essere facilmente recuperati e condivisi con altri sistemi nel rispetto della privacy.])

== E

#voce([Efficacia],[Capacità di un'attività o di un sistema di raggiungere l'obiettivo prefissato, soddisfacendo le aspettative attese.])

#voce([Efficienza],[Capacità di raggiungere l'obiettivo impiegando il minor numero possibile di risorse, come tempo, costi o energia.])

== F

#voce([Fascicolo Digitale], [Servizio che raccoglie e presenta all'utente, in forma organizzata, i documenti che lo riguardano (come referti, piani terapeutici e certificazioni) conservati in uno o più archivi. Permette di consultarli, di gestire il consenso al loro utilizzo e di condividerli in modo controllato, nel rispetto della normativa sulla privacy.])

#voce([Flutter], [Framework open source di Google che permette di sviluppare applicazioni per dispositivi diversi partendo da un unico codice sorgente scritto in Dart. In questo modo si scrive il programma una sola volta e lo si può usare su più piattaforme.])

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

#voce([Milestone], [Traguardo di avanzamento fissato in una data precisa del calendario di progetto, entro la quale ci si aspetta di aver raggiunto un determinato livello di avanzamento. Il raggiungimento degli obiettivi previsti è associato alla realizzazione di una baseline.])

#voce([Mock data], [Dati fittizi ma realistici, costruiti con la stessa struttura e lo stesso formato di quelli reali, usati per simulare situazioni concrete senza ricorrere a dati autentici o sensibili. Sono utili soprattutto per sviluppo, test e dimostrazioni di un'applicazione.]) 

#voce([Mockup], [Rappresentazione visiva statica e ad alta fedeltà di un prodotto o di un'interfaccia, che mostra l'aspetto finale prima che venga sviluppato. Non include le funzionalità complete dell'originale ma serve a presentare e a valutare l'idea prima della realizzazione.]) 

#voce([MVP], [Acronimo di #emph[Minimum Viable Product]. Versione del prodotto completa e funzionante, ma limitata alle sole funzionalità essenziali per rispondere ai requisiti minimi. È già sufficiente per essere utilizzata e testata, e permette di verificare se risponde a ciò che la proponente si aspetta.])

== N

#voce([NER], [Acronimo di #emph[Named Entity Recognition]. Tecnica dell'NLP che individua e classifica automaticamente nel testo parole o espressioni chiave, dette entità nominate (come date, nomi di persone o concetti clinici), assegnando a ciascuna una categoria.])

#voce([NLP], [Acronimo di #emph[Natural Language Processing]. Campo dell'intelligenza artificiale che permette ai computer di comprendere, interpretare, analizzare e generare il linguaggio umano naturale, rendendo possibile l'interazione tra persone e macchine.])

== O

#voce([OTP], [Acronimo di #emph[One-Time Password]. Codice numerico o alfanumerico generato in modo casuale, valido per un solo utilizzo e per un tempo limitato. Viene usato per verificare l'identità di una persona e aumentare la sicurezza dei servizi online.])

== P

#voce([PAI], [Acronimo di #emph[Piano Assistenziale Individualizzato]. Documento socio-sanitario che definisce il progetto di cura e assistenza personalizzato per un paziente. Serve a coordinare gli interventi clinici e assistenziali in base ai suoi bisogni specifici.])

#voce([PB], [Acronimo di #emph[Product Baseline]. Milestone che segna la configurazione tecnica definitiva e approvata del prodotto software, pronto per il rilascio finale e l'accettazione. Al raggiungimento di questa milestone il team presenta un prodotto funzionante (MVP) che soddisfa i requisiti minimi concordati, accompagnato da documentazione tecnica e test.])

#voce([PEI], [Acronimo di #emph[Piano Educativo Individualizzato]. Documento che descrive la programmazione educativa e didattica prevista per gli alunni con disabilità. Serve a garantire l'inclusione scolastica e a favorire lo sviluppo delle potenzialità degli studenti con disabilità certificata.])

#voce([Pipeline], [Sequenza ordinata di fasi o componenti software collegati in cascata, in cui l'output di ciascun elemento diventa l'input di quello successivo.])

#voce([PoC], [Acronimo di #emph[Proof of Concept]. Prototipo realizzato in tempi brevi e con risorse limitate. Serve a dimostrare che un'idea, una tecnologia o un'architettura software sia effettivamente realizzabile dal punto di vista tecnico prima di entrare nello sviluppo definitivo.])

#voce([Preventivo], [Stima preliminare dei costi, delle risorse e dell'impegno orario necessari per realizzare le attività di un progetto, fatta prima dell'inizio del lavoro. Indica quanto ci si aspetta di consumare e permette di aggiornare la pianificazione futura.])

#voce([Privacy by Default], [Principio del GDPR (art. 25) secondo cui, per impostazione predefinita, i dati personali vengono trattati solo per quanto e per il tempo strettamente necessari, con accesso limitato a chi ha davvero bisogno di vederli.])

#voce([Privacy by Design], [Principio secondo cui la protezione dei dati personali va integrata fin dalla fase di progettazione di sistemi, servizi, prodotti o processi, prima che inizi qualsiasi trattamento. È previsto dall'art. 25 del GDPR e richiede misure tecniche e organizzative adeguate.])

#voce([Project Board], [Strumento digitale e condiviso che rappresenta visivamente lo stato delle attività di un progetto. Permette al team di pianificare i compiti, assegnare le responsabilità e monitorare avanzamenti, priorità e blocchi in modo intuitivo.])

// == Q

== R

#voce([RAG], [Acronimo di #emph[Retrieval-Augmented Generation]. Tecnica che combina il recupero di informazioni da una base di conoscenza esterna, come una raccolta di documenti aggiornati, con un modello linguistico generativo, che le utilizza per produrre risposte più precise e affidabili.])

#voce([Repository], [Spazio di archiviazione digitale in cui vengono raccolti i file di un progetto, come codice sorgente, documentazione e risorse. Conserva la cronologia delle modifiche e permette ai membri del team di collaborare in modo ordinato.])

#voce([Requisiti], [Specifiche che descrivono ciò che un sistema software deve fare e le caratteristiche che deve avere (funzionalità, prestazioni, vincoli) per rispondere alle esigenze di utenti e stakeholder. Non coincidono con le richieste iniziali degli stakeholder, ma sono il risultato di un lavoro di analisi che le trasforma in indicazioni precise.])

#voce([RTB], [Acronimo di #emph[Requirements Tecnology Baseline]. Milestone di progetto in cui si verifica la fattibilità tecnologica del sistema e si consolida la baseline dei requisiti analizzati. Viene raggiunta quando i requisiti sono validati e le tecnologie scelte risultano adeguate a soddisfarli.])

== S

#voce([SAL], [Acronimo di #emph[Stato di Avanzamento Lavori]. Momento periodico di verifica in cui si fa il punto su un progetto, confrontando quanto è stato realizzato con quanto pianificato. Serve a controllare che tempi, costi e obiettivi siano rispettati, a discutere cosa è completato, cosa è in corso e cosa potrebbe creare ostacoli, e a intervenire per tempo in caso di ritardi.])

#voce([Sessione], [Intervallo di tempo delimitato durante il quale un utente interagisce con un'applicazione o un sito web. Permette al sistema di riconoscerlo tra una richiesta e l'altra senza chiedere ogni volta di autenticarsi, e termina con il logout o per inattività.])

#voce([Sindrome di Sanfilippo], [Malattia genetica rara, nota anche come mucopolisaccaridosi di tipo III, causata dalla mancanza di un enzima che serve a eliminare una sostanza chiamata eparan solfato. Questa sostanza si accumula nelle cellule e provoca un deterioramento neurologico progressivo, con perdita graduale delle capacità cognitive,  motorie e relazionali richiedendo un'assistenza complessa e continua.])

#voce([Sprint], [Intervallo di tempo fisso e breve (nel contesto del nostro progetto, di 2 settimane) utilizzato nelle metodologie di sviluppo Agile, durante il quale il team si impegna a completare un insieme specifico di attività selezionate dal backlog. Ogni sprint comprende le fasi di pianificazione iniziale, sviluppo, test e revisione finale.])

#voce([Stakeholder], [Persone, gruppi o organizzazioni che hanno un interesse in un progetto e che possono influenzarne le attività e i risultati, oppure esserne influenzati. Sono, ad esempio, gli utenti che useranno il prodotto, il committente che lo acquista, chi ne sostiene i costi di realizzazione e gli enti che ne verificano la qualità.])

== T

#voce([Typst], [Sistema di composizione tipografica moderno e open source basato su markup, nato per semplificare la scrittura professionale di documenti scientifici, tesi e documentazione tecnica.])

== U

#voce([UML], [Acronimo di #emph[Unified Modeling Language]. Linguaggio grafico standard usato in ingegneria del software per analizzare, descrivere e documentare un sistema attraverso diagrammi. Permette di rappresentare visivamente come è fatto il sistema, quali sono i suoi componenti e come interagiscono tra loro.])

== V

#voce([Validazione], [Attività che accerta che il prodotto realizzato corrisponda a ciò che era realmente voluto, cioè che soddisfi le esigenze degli utenti e gli usi previsti.])

#voce([Verifica], [Attività che accerta che il prodotto e i processi di sviluppo rispettino quanto stabilito, cioè che ogni fase produca risultati conformi ai requisiti specificati e non introduca errori.])

#voce([Versionamento], [Processo con cui si salvano e si tengono traccia dei successivi cambiamenti di un software, di un documento o di un file, conservandoli come versioni separate e identificabili. In questo modo si può consultare lo storico delle modifiche e tornare a una versione precedente quando serve, anche dopo il rilascio di versioni più recenti.])

== W

#voce([WoW], [Acronimo di #emph[Way of Working]. Insieme condiviso di regole, pratiche, strumenti e processi che un team di sviluppo definisce e adotta per collaborare in modo organizzato ed efficace.])

#voce([Workflow], [Sequenza ordinata di attività, passaggi e regole che porta un processo dal suo inizio fino al completamento. Descrive come il lavoro procede da una fase all'altra, ad esempio dai requisiti al prodotto funzionante, oppure come un sistema elabora dati e azioni lungo un percorso definito.])

// == X

// == Y

// == Z
