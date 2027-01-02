#import "../Verbali/template.typ": *

#show: verbale.with(
  titolo: "Norme di Progetto",
  data: "2026-12-17",
  versione: "0.4.1",
  redattore: ("Mattia Pasquato", "Mattia Scomparin", "Carlo Nardin", "Giacomo Ravazzolo", "Godwin Agbleze"),
  verificatore: ("Mattia Scomparin", "Nikola Miljanovic", "Mattia Pasquato", "Carlo Nardin"),
  destinatari: ("Gruppo DeadlockGuild", "Prof. Tullio Vardanega", "Prof. Riccardo Cardin"),
  registro_modifiche: (
    ([0.4.1], [2026-12-30], [Mattia Scomparin], [Carlo Nardin], [- Corretto nome del progetto]),
    ([0.4.0], [2026-12-17], [Godwin Agbleze], [Mattia Pasquato], [- Aggiunta sezione filtro per ruolo]),
    ([0.3.3], [2026-12-14], [Giacomo Ravazzolo], [Mattia Pasquato], [- Correzioni minori]),
    ([0.3.2], [2026-12-12], [Giacomo Ravazzolo], [Mattia Pasquato], [- Correzioni occorrenze dei termini presenti nel glossario]),
    ([0.3.1], [2026-12-02], [Carlo Nardin], [Nikola Miljanovic], [- Correzioni minori]),
    ([0.3.0], [2026-12-01], [Carlo Nardin], [Nikola Miljanovic], [
    - Revisione sezioni 1 (Introduzione) e 2.1 (Fornitura)
    - Stesura sezioni 2.2 (Sviluppo), 3 (Processi di supporto) e 4 (Processi organizzativi)]),
    ([0.2.2], [2026-11-22], [Mattia Scomparin], [Nikola Miljanovic], [- Corretta formattazione del rimando al glossario]),
    ([0.2.1], [2026-11-21], [Mattia Pasquato], [Mattia Scomparin], [- Sistemazioni typesetting minori e rimozione sezione "Documentazione fornita" non ancora definita]),
    ([0.2.0], [2026-11-19], [Mattia Pasquato], [Mattia Scomparin], [- Prima stesura sezioni 1 e 2]),
    ([0.1.0], [2026-11-16], [Mattia Pasquato], [Mattia Scomparin], [- Struttura generale del documento e introduzione]),
  ),
)

// Funzione di utilità per indicare i termini presenti nel Glossario
#let g(term) = [#term#sub[*G*]]


= Introduzione

== Scopo del documento
Il documento di _Norme di Progetto_ definisce e raccoglie le regole, le convenzioni, le procedure e gli strumenti che costituiscono il #g[WoW] (_Way of Working_) adottato dal gruppo *DeadlockGuild* durante lo svolgimento del progetto didattico.

Disporre di un insieme di norme condiviso e documentato offre al gruppo un riferimento comune da rispettare, permettendo a tutti i componenti di operare con uniformità e di portare a termine il progetto secondo criteri di #g[efficacia] ed #g[efficienza]. Poiché il modo di lavorare del gruppo evolve con l'avvio di nuove fasi e si affina con l'esperienza maturata sul campo, il documento segue un approccio *iterativo e incrementale*: viene sia esteso con nuove sezioni lungo il #g[ciclo di vita del software], sia rivisto sulle parti già redatte sulla base delle decisioni e delle retrospettive interne, fino al consolidamento delle #g[Baseline] di progetto.

== Scopo del prodotto
Il progetto ha come obiettivo la realizzazione di *RareCare* (#g[Capitolato] C5), un applicativo multipiattaforma dotato di assistente virtuale basato su #g[Intelligenza Artificiale], proposto dall'azienda *Miriade Srl* per supportare la gestione delle malattie rare e complesse, a partire dalla *#g[Sindrome di Sanfilippo]* (Mucopolisaccaridosi di tipo III).

Il sistema mira a superare la frammentazione informativa e organizzativa che le famiglie dei pazienti si trovano ad affrontare, affiancando la figura del *#g[Care Navigator]* con un insieme di strumenti integrati: un hub collaborativo per la rete di cura, un #g[Fascicolo Digitale] cifrato, la gestione delle scadenze e delle Smart Checklist per fase clinica, e un assistente conversazionale basato su architettura #g[RAG] e su fonti documentali verificate.

== Glossario
Al fine di evitare ambiguità terminologiche e incomprensioni relative a vocaboli tecnici, acronimi e concetti di dominio derivanti dall'uso del linguaggio naturale, il gruppo redige e mantiene un _Glossario_ esterno. I termini in esso definiti sono contrassegnati nel corpo del testo, a ogni loro occorrenza, con la lettera *G* posta a pedice (ad esempio: #g[Termine]), escludendo i titoli di sezione, i riferimenti bibliografici, i frammenti di codice e i verbali interni ed esterni.

== Riferimenti

=== Riferimenti normativi
- *Regolamento del progetto didattico* (ultimo accesso: 2026-11-30) \
  #link("https://www.math.unipd.it/~tullio/IS-1/2026/Dispense/PD1.pdf")

- *Standard ISO/IEC 12207:1995* (ultimo accesso: 2026-11-30) \
  #link("https://www.math.unipd.it/~tullio/IS-1/2009/Approfondimenti/ISO_12207-1995.pdf")

- *Capitolato d'appalto C5 -- RareCare: Piattaforma AI per la raccolta dati e il supporto decisionale nelle malattie rare*, Miriade Srl (ultimo accesso: 2026-11-30) \
  #link("https://www.math.unipd.it/~tullio/IS-1/2026/Progetto/C5-RareCare.pdf")

- *Preventivo Costi e Dichiarazione Impegni* \
  #link("https://deadlockguild.github.io/docs/pdf/Candidatura/ValutazioneCostiOre/preventivo_costi_dichiarazione_impegni.pdf")


=== Riferimenti informativi
- *Glossario* \
  #link("https://deadlockguild.github.io/docs/pdf/RTB/Glossario/glossario.pdf")

- *T02 -- Processi di ciclo di vita* (ultimo accesso: 2026-12-01) \
  #link("https://www.math.unipd.it/~tullio/IS-1/2026/Dispense/T02.pdf")

- *T04 -- Gestione di progetto* (ultimo accesso: 2026-12-01) \
  #link("https://www.math.unipd.it/~tullio/IS-1/2026/Dispense/T04.pdf")

#pagebreak()


= Processi primari
Lo standard internazionale *ISO/IEC 12207:1995* regola i processi del #g[ciclo di vita del software] e ne individua cinque come primari, ossia fondamentali per la realizzazione e la gestione di un prodotto software: Acquisizione, Fornitura, Sviluppo, Gestione operativa e Manutenzione. Data la natura didattica del progetto, il gruppo si occupa unicamente dei processi di *Fornitura* e di *Sviluppo*.

== Fornitura

=== Scopo e descrizione
Il processo di fornitura comprende le attività e i compiti con cui il gruppo fornitore (*DeadlockGuild*) instaura e mantiene un rapporto collaborativo con l'azienda proponente (*Miriade Srl*) e con i committenti (*Prof. Tullio Vardanega* e *Prof. Riccardo Cardin*). In particolare, il fornitore concorda con la proponente, tramite accordo formale, i vincoli e i #g[requisiti] del progetto, esaminando le richieste ricevute e valutandone la fattibilità. Sulla base di tale accordo, pianifica le attività: analizza e consolida i #g[requisiti], stabilisce il modello di #g[ciclo di vita del software] e controlla i processi di sviluppo, garantendo la qualità in relazione allo stato di avanzamento del progetto. Il processo copre l'intero arco del progetto, dalla fase preliminare di valutazione dei #g[capitolati] e presentazione dell'offerta di candidatura fino alla #g[verifica] dei risultati parziali nella revisione intermedia (#g[RTB]) e del prodotto finale in sede di revisione conclusiva (#g[PB] e collaudo).

=== Comunicazioni con la proponente
Per garantire interazioni ordinate, tempestive e tracciabili con l'azienda proponente *Miriade Srl* e gli #g[stakeholder], il gruppo adotta le seguenti modalità di comunicazione:
- *Posta elettronica*: l'indirizzo ufficiale del gruppo (`deadlockguild.unipd@gmail.com`) viene utilizzato per le comunicazioni formali, come la richiesta di incontri, l'invio di domande e la condivisione dei verbali esterni per l'approvazione;
- *#g[SAL]*: incontri in videoconferenza su *Google Meet*, organizzati periodicamente o su richiesta del gruppo, per presentare i progressi, chiarire eventuali dubbi e mantenere l'allineamento con la proponente;
- *Verbali esterni*: ogni incontro decisionale o di allineamento con la proponente viene documentato in un verbale esterno, sottoposto al referente aziendale per la #g[verifica] e la firma di approvazione prima della pubblicazione sul sito documentale. Per le sessioni a carattere puramente formativo non viene redatto un verbale esterno formale, ma se ne riportano gli esiti rilevanti nei verbali interni e nei documenti di analisi.

=== Strumenti
- *Gmail*: servizio di posta elettronica utilizzato per gestire le comunicazioni formali tramite l'indirizzo ufficiale del gruppo;
- *Google Meet*: piattaforma di videoconferenza impiegata sia per gli incontri esterni con la proponente sia per le riunioni interne del gruppo;
- *#g[Typst]*: sistema di composizione tipografica utilizzato per redigere tutta la documentazione di progetto;
- *#g[GitHub]*: piattaforma utilizzata per ospitare e gestire la #g[repository] di progetto;
- *#g[GitHub Pages]*: servizio utilizzato per esporre il sito web della documentazione, rendendolo consultabile da tutti.

== Sviluppo
Il processo di sviluppo comprende le attività tecniche volte alla realizzazione del prodotto software: analisi dei #g[requisiti], progettazione e codifica. Allo stato attuale sono normate le attività di analisi dei #g[requisiti]; le regole di progettazione e le convenzioni di codifica verranno aggiunte una volta definito lo stack tecnologico.

=== Analisi dei requisiti
L'attività di analisi dei #g[requisiti] è svolta dagli *Analisti* con l'obiettivo di tradurre le esigenze espresse nel #g[capitolato] e negli incontri con la proponente e gli #g[stakeholder] in #g[requisiti] software chiari, atomici, non ambigui, verificabili e tracciabili, raccolti nel documento di _Analisi dei #g[Requisiti]_.

Per identificare in modo univoco ciascun #g[requisito] è adottata la seguente codifica:
#align(center)[
  *`R[Importanza][Tipo][Numero]`*
]
dove i campi assumono i seguenti valori:
- *Importanza*:
  - `O` (*Obbligatorio*): #g[requisito] irrinunciabile per soddisfare le richieste minime previste dagli accordi;
  - `D` (*Desiderabile*): #g[requisito] non strettamente indispensabile per il rilascio minimo, ma dal valore aggiunto riconosciuto e auspicato dalla proponente;
  - `F` (*Facoltativo* / *Opzionale*): #g[requisito] opzionale la cui implementazione è subordinata al completamento dei #g[requisiti] obbligatori e alla disponibilità di risorse;
- *Tipo*:
  - `F` (*Funzionale*): descrive una funzionalità o un comportamento osservabile messo a disposizione dal sistema;
  - `Q` (*Qualità*): specifica attributi qualitativi, prestazionali, architetturali, di sicurezza o di usabilità;
  - `V` (*Vincolo*): definisce restrizioni normative, di dominio o tecnologiche imposte al progetto;
- *Numero*: identificativo intero progressivo univoco all'interno di ciascuna combinazione di importanza e tipo.

Ogni #g[requisito] deve indicare esplicitamente la propria fonte di origine (_#g[Capitolato]_, _Verbali esterni_, _Verbali interni_, #g[_Casi d'Uso_]) per consentirne il tracciamento completo. I termini clinici, normativi e tecnici introdotti durante l'analisi vengono censiti nel _Glossario_; qualora un acronimo o vocabolo sia già definito nella sezione _Acronimi_ del #g[Capitolato] C5, il gruppo adotta fedelmente tale definizione per mantenere piena coerenza con la proponente.


#pagebreak()


= Processi di supporto

== Documentazione

=== Scopo e ciclo di vita dei documenti
Il processo di documentazione assicura che tutti gli artefatti testuali prodotti dal gruppo siano uniformi per struttura, formattazione, chiarezza linguistica e tracciabilità.

Ogni documento (o suo aggiornamento) segue un ciclo di vita strutturato in quattro fasi:
1. *Pianificazione*: l'attività di stesura o modifica viene aperta sotto forma di _Issue_ su #g[GitHub] e inserita nella #g[*Project Board*], individuando chi ricopre il ruolo di autore (*Redattore*) e chi è incaricato del controllo (*Verificatore*);
2. *Redazione*: il redattore lavora su un #g[branch] secondario dedicato, scrivendo il contenuto in linguaggio *#g[Typst]* nel rispetto dei template e delle convenzioni stabilite nel presente capitolo;
3. *#g[Verifica]*: conclusa la stesura, l'autore apre una _Pull Request_ e sottopone il lavoro al verificatore (sempre distinto dal redattore), che richiede eventuali correzioni oppure approva la revisione;
4. *Approvazione e pubblicazione*: superata la #g[verifica], l'attività passa nello stato `Ready for release`. Per i rilasci ufficiali spetta al *Responsabile* dello #g[sprint] corrente l'approvazione finale, l'integrazione nel #g[branch] principale `main` e la pubblicazione sul sito documentale (aggiornando il relativo collegamento nella pagina indice in caso di nuovo documento).

=== Struttura comune dei documenti
Tutti i documenti utilizzano template *#g[Typst]* condivisi che garantiscono automaticamente un'impaginazione uniforme articolata in: *Frontespizio* (con metadati su versione, data, uso, redattori, verificatori e destinatari), *Registro delle modifiche* (compilato in *ordine cronologico decrescente*, dalla versione più recente in alto alla prima stesura in basso), *Indice* automatico e *Corpo del documento* suddiviso in sezioni numerate gerarchicamente (`1.`, `1.1.`, `1.1.1.`).

=== Struttura e regole dei verbali
I verbali documentano gli incontri interni del team e le riunioni esterne con la proponente, articolandosi nelle seguenti sezioni:
1. *Informazioni generali* e *Ordine del giorno*: riportano data, orario, durata, partecipanti e punti previsti in discussione;
2. *Discussione*: resoconto sintetico e formale organizzato per temi. Le *Decisioni* deliberate vengono messe in risalto in un apposito riquadro e identificate da un codice *`Dn`* (es. `D1`, `D2`) con *numerazione unica e progressiva* condivisa tra verbali interni ed esterni. Vengono codificate come decisioni esclusivamente le delibere concrete, verificabili e chiudibili, escludendo semplici pareri informali;
3. *Tracciamento Azioni*: tabella che collega ciascuna decisione `Dn` della riunione alle attività operative che ne derivano (escludendo la issue di redazione del verbale stesso), indicando _Decisione_, _Azioni associate_, _Issue_, _Assegnatario_, _Verificatore_ e _Scadenza_. Per le issue collocate in #g[Backlog] in attesa di assegnazione in uno #g[sprint] successivo, i campi _Assegnatario_, _Verificatore_ e _Scadenza_ riportano la dicitura «Da definire»;
4. *Tracciamento Decisioni Precedenti* (nei soli verbali interni): riepiloga lo stato (`In Corso` o `Completato`) delle azioni aperte nelle riunioni precedenti;
5. *Approvazione* (nei soli verbali esterni): formula di conferma corredata dalla firma del referente dell'azienda proponente.

=== Convenzioni di nomenclatura e formattazione
Per mantenere ordine nella #g[repository] e coerenza visiva nei testi, il gruppo rispetta le seguenti convenzioni:
- *Nomenclatura dei file*:
  - *Verbali interni*: `VI_AAAA-MM-GG.typ` (es. `VI_2026-11-26.typ`);
  - *Verbali esterni*: `VE_proponente_AAAA-MM-GG.typ` (es. `VE_Miriade_2026-11-17.typ`);
  - *Altri documenti*: nomi in lettere minuscole secondo lo stile `snake_case`, separando le parole con il carattere underscore `_` (es. `analisi_requisiti.typ`, `glossario.typ`);
- *Formato delle date*: tutte le date presenti nei nomi dei file, nei metadati e nelle tabelle seguono lo standard ISO 8601 *`AAAA-MM-GG`*;
- *Stile tipografico*:
  - *Font*: `Atkinson Hyperlegible Next` per il corpo del testo e i grassetti; `Montserrat` per i titoli principali del frontespizio e le intestazioni delle voci del _Glossario_;
  - *Grassetto* (`*testo*`) e *Corsivo* (`_testo_`): impiegati per conferire diversi livelli di enfasi al testo;
  - *Monospace* (`` `testo` ``): impiegato per nomi di file, cartelle, #g[branch], stati tecnici o codici identificativi;
  - *Collegamenti ipertestuali*: formattati in grassetto nel colore arancione istituzionale (`#c85815`). I riferimenti a risorse web esterne soggette a variazione devono riportare la *data di ultimo accesso*;
  - *Riferimenti al Glossario*: ogni occorrenza nel corpo del testo di un termine censito nel _Glossario_ viene contrassegnata tramite la funzione `#g[termine]`, che appone la lettera *G* in grassetto a pedice (`termine`#sub[*G*]), escludendo i verbali interni ed esterni.

=== Strumenti di supporto alla redazione
Oltre agli strumenti generali elencati nella sezione 2.1.3, per agevolare la produzione documentale il gruppo utilizza:
- *Generatore a modulo per i verbali interni*: applicativo web interno che permette di precompilare tramite interfaccia _form_ lo scheletro dei verbali interni, riducendo i tempi di stesura;
- *Template per il Diario di Bordo*: modello condiviso per preparare le slide delle presentazioni periodiche in aula.

== Gestione della configurazione

=== Organizzazione della repository
Il controllo versione e l'archiviazione condivisa degli artefatti avvengono tramite *#g[Git]* e un'organizzazione dedicata su *#g[GitHub]*. La #g[repository] `docs` è organizzata nelle seguenti directory principali:
- `Candidatura/`: raccoglie la documentazione e i verbali prodotti durante la fase di candidatura;
- `RTB/`: contiene i sorgenti `.typ`, i template e i verbali relativi alla #g[RTB]\;
- `Tools/`: ospita gli strumenti web interni sviluppati dal gruppo;
- `assets/`: conserva i loghi, i font tipografici e le firme di approvazione dei verbali esterni;
- `website/`: contiene i file HTML e CSS che strutturano il sito documentale pubblicato su #g[GitHub Pages].

=== Gestione dei branch, commit e Pull Request
Per proteggere la stabilità del materiale pubblicato sono stabilite le seguenti regole operative:
1. *Protezione del #g[branch] principale*: il #g[branch] `main` contiene esclusivamente documenti e file verificati e approvati. Non è consentito effettuare commit o push diretti su `main`;
2. *Creazione dei #g[branch] di lavoro*: ogni attività viene svolta su un #g[branch] secondario dedicato, generato direttamente a partire dalla rispettiva _Issue_ su #g[GitHub] mantenendo la nomenclatura automatica proposta dalla piattaforma (`<numero-issue>-<titolo-issue>`), così da conservare un legame immediato e privo di ambiguità con la task;
3. *Commit*: i messaggi di commit devono essere brevi, chiari e descrittivi delle modifiche effettivamente introdotte, evitando diciture generiche;
4. *Integrazione tramite Pull Request*: completata l'attività sul #g[branch] di lavoro, l'autore apre una _Pull Request_ verso `main` collegandola alla issue associata e assegnando come _Reviewer_ il *Verificatore* incaricato. Eventuali conflitti con `main` devono essere risolti prima dell'unione (_merge_), che avviene solo dopo l'esito positivo della compilazione automatica, la revisione del verificatore e l'approvazione finale del *Responsabile*.

=== Versionamento della documentazione
I documenti soggetti a ciclo di vita adottano uno schema di #g[versionamento] a tre cifre nella forma:
#align(center)[
  *`X.Y.Z`*
]
dove il significato dei contatori è il seguente:
- *`X` (_Major_)*: identifica il rilascio ufficiale del documento approvato dal *Responsabile*. Durante la prima stesura e #g[verifica] interna il contatore rimane pari a `0` (`0.Y.Z`) e passa a `1` (`1.0.0`) alla prima approvazione ufficiale del Responsabile; viene successivamente incrementato (`2.0.0`, ecc.) solo in presenza di revisioni strutturali sostanziali o del rilascio per una nuova fase di progetto, e non per semplici integrazioni o correzioni su un documento già approvato;
- *`Y` (_Minor_)*: viene incrementato per l'aggiunta di nuove sezioni o modifiche rilevanti al contenuto sottoposte a #g[verifica] (es. da `0.2.0` a `0.3.0`, oppure da `1.0.0` a `1.1.0`);
- *`Z` (_Patch_)*: viene incrementato per correzioni minori, refusi ortografici o sistemazioni formali sottoposte a #g[verifica] (es. da `0.2.1` a `0.2.2`, oppure da `1.0.1` a `1.0.2`).

L'incremento di un indice comporta l'azzeramento di tutti gli indici posti alla sua destra (ad esempio, il passaggio da `0.2.2` a un nuovo incremento di contenuto porta alla versione `0.3.0`, e la prima approvazione del Responsabile produce la versione `1.0.0`).

=== Gestione delle Issue e Project Board
Il coordinamento operativo di tutte le task avviene tramite *#g[GitHub] Issues* e la #g[*Project Board*] dell'organizzazione:
- *Regola di tracciabilità e compilazione*: ogni compito da svolgere deve corrispondere a una _Issue_ su #g[GitHub] ed essere inserito nella #g[*Project Board*]. Le issue devono avere un titolo specifico e una descrizione chiara dell'obiettivo atteso, evitando tuttavia checklist di controllo troppo minuziose che guiderebbero il verificatore limitandone l'autonomia. Ogni issue riporta nella Board _Assegnatario_, _Verificatore_, il campo *Ruolo* (che identifica il ruolo di progetto competente per la task) e i campi temporali *Start Date* (data di inizio) e *Due Date* (data di scadenza), stimati sulla singola attività evitando di far coincidere automaticamente tutte le scadenze con l'ultimo giorno dello #g[sprint]\;
- *Viste della #g[Project Board]*: la Board mette a disposizione tre viste complementari:
  1. *Tutte le issue*: panoramica completa delle attività di progetto;
  2. *Issue per singolo utente*: vista filtrata sui carichi assegnati a ciascun componente;
  3. *Roadmap di progetto*: disposizione temporale delle attività lungo gli #g[sprint]\;
  4. *Issue per singolo ruolo*: vista filtrata sui carichi assegnati a ciascun ruolo;
- *Colonne e stati di avanzamento*: il flusso di una issue sulla #g[Project Board] attraversa sei colonne:
  - #g[`Backlog`]: deposito delle attività future o individuate in corso d'opera ma non ancora assegnate allo #g[sprint] attivo;
  - `Todo`: attività pianificate e assegnate per lo #g[sprint] corrente, non ancora iniziate;
  - `In Progress`: attività attualmente in lavorazione da parte dell'assegnatario sul relativo #g[branch]\;
  - `Ready for test`: attività concluse dall'autore e sottoposte a #g[verifica] tramite _Pull Request_;
  - `Ready for release`: attività verificate con esito positivo dal verificatore, in attesa del controllo finale e dell'approvazione al rilascio del *Responsabile*;
  - `Done`: attività approvate dal Responsabile, integrate in `main` e concluse;
- *Gestione delle nuove issue a #g[sprint] avviato*: le attività che emergono durante lo svolgimento di uno #g[sprint] vengono gestite in base a urgenza e impatto:
  - le task *non urgenti* vengono inserite in #g[`Backlog`] e possono essere spostate in `Todo` nello #g[sprint] corrente solo se un componente che ricopre il ruolo competente ha già portato a termine tutti i propri compiti pianificati;
  - le task *urgenti e di rapida esecuzione* vengono inserite direttamente in `Todo` qualora siano sostenibili senza generare ritardi sulle altre attività;
  - le task *urgenti ma onerose* entrano nello #g[sprint] corrente spostando contestualmente in #g[`Backlog`] altre attività meno prioritarie, così da mantenere sostenibile il carico complessivo.

=== Automazioni CI/CD
La #g[repository] integra una #g[pipeline] automatizzata basata su *#g[GitHub Actions]* a supporto della compilazione e del rilascio:
- all'apertura o all'aggiornamento di una _Pull Request_ verso `main`, il #g[workflow] compila tutti i sorgenti #g[Typst] per accertare l'assenza di errori sintattici e genera un artefatto scaricabile di anteprima per la #g[verifica];
- a ogni integrazione sul #g[branch] `main`, il #g[workflow] rigenera i PDF aggiornati e pubblica automaticamente il sito documentale e gli strumenti web su *#g[GitHub Pages]*.

== Verifica

=== Flusso di revisione
La #g[verifica] del lavoro svolto avviene tramite _Pull Request_ su #g[GitHub]:
- chi #g[verifica] (*Verificatore*) deve sempre essere una persona diversa da chi ha svolto l'attività;
- se durante il controllo emergono errori, refusi o parti da migliorare, il verificatore li segnala con commenti sulla _Pull Request_; l'autore applica le correzioni sul proprio #g[branch] e richiede un nuovo controllo prima dell'approvazione.

=== Definition of Done
Per stabilire con criteri comuni quando un'attività può dirsi conclusa, lasciando comunque autonomia di controllo al verificatore, il gruppo adotta una *Definition of Done* condivisa. Nessuna issue può essere spostata nella colonna `Done` della #g[Project Board] se non rispetta tutti i punti applicabili riportati di seguito.

*Criteri generali (validi per ogni attività):*
- lo sviluppo o la redazione sono stati svolti su un #g[branch] secondario dedicato e collegato alla relativa issue;
- i file modificati rispettano le convenzioni di nomenclatura e organizzazione della #g[repository] e non introducono conflitti con il #g[branch] di destinazione;
- la compilazione automatica tramite #g[GitHub Actions] è terminata senza errori;
- la _Pull Request_ è stata esaminata e approvata da un *Verificatore* distinto dall'autore e tutte le osservazioni bloccanti sono state risolte;
- il *Responsabile* ha effettuato il controllo finale per il rilascio, eseguendo il merge in `main` e spostando l'attività da `Ready for release` a `Done`.

*Criteri specifici per gli artefatti documentali:*
- il documento utilizza il template #g[Typst] previsto e rispetta le norme tipografiche e strutturali;
- il testo è chiaro, corretto dal punto di vista ortografico e sintattico e privo di refusi, link interrotti o segnaposto provvisori;
- il numero di versione e la tabella del _Registro delle modifiche_ sono aggiornati in modo coerente con l'intervento effettuato;
- tutti i vocaboli appartenenti al _Glossario_ sono contrassegnati con il pedice *G* a ogni occorrenza (ad eccezione dei verbali);
- qualora sia prevista l'esposizione pubblica, il PDF generato risulta correttamente collegato e leggibile sul sito documentale.

=== Verifica dinamica del software
Le procedure e gli strumenti per il testing automatizzato del codice sorgente verranno definiti con l'avvio della progettazione e della codifica, in coordinamento con il _Piano di Qualifica_.

== Accertamento della qualità
Il processo di accertamento della qualità assicura che i processi interni e i prodotti rilasciati soddisfino gli standard attesi dai committenti e dalla proponente. Le metriche adottate e le relative soglie di accettabilità e ottimalità sono definite nel _Piano di Qualifica_.


#pagebreak()


= Processi organizzativi

== Gestione dei processi e pianificazione

=== Organizzazione in Sprint e assegnazione dei ruoli
Il gruppo adotta un modello di lavoro iterativo e incrementale scandito in *#g[Sprint]* della durata fissa di due settimane. All'apertura di ciascuno #g[sprint] il team svolge una sessione di pianificazione in cui definisce gli obiettivi del periodo, seleziona e stima le attività da porre in `Todo` sulla #g[*Project Board*] e assegna i ruoli ai componenti.

Per garantire una gestione ordinata e sostenibile vengono applicate le seguenti regole:
- *Invariabilità e separazione dei ruoli nello #g[sprint]*: il ruolo assegnato a ciascun componente in sede di pianificazione resta fisso per l'intera durata dello #g[sprint]\; non è in alcun caso ammesso cambiare ruolo o svolgere mansioni appartenenti ad altri ruoli a #g[sprint] in corso. In caso di imprevisti o difficoltà sulle scadenze, l'interessato avvisa tempestivamente il gruppo così che il *Responsabile* possa rimodulare priorità e scadenze oppure ridistribuire i compiti unicamente tra membri che ricoprono il medesimo ruolo nello #g[sprint] attivo;
- *Pianificazione tra #g[sprint] successivi*: pur mantenendo come riferimento complessivo il monte ore preventivato nel documento di _Preventivo Costi e Dichiarazione Impegni_, in fase di pianificazione di ogni nuovo #g[sprint] il gruppo adatta la distribuzione delle ore tra i sei ruoli in base alle priorità della fase corrente;
- *Bilanciamento dei carichi*: l'assegnazione dei ruoli all'inizio dello #g[sprint] tiene conto delle disponibilità reali dei membri, degli impegni accademici e delle esigenze degli studenti-lavoratori, evitando di assegnare a entrambi gli studenti-lavoratori lo stesso ruolo nel medesimo #g[sprint].

=== Rendicontazione oraria e monitoraggio
Al termine di ogni #g[sprint] viene registrato il #g[consuntivo] orario per ciascun ruolo, confrontando le ore stimate in apertura con le ore effettivamente svolte. Nel conteggio #g[consuntivo] vengono rendicontate esclusivamente le *ore produttive* spese sulle attività di progetto, escludendo il tempo dedicato allo studio individuale preliminare degli strumenti e delle tecnologie.

Il monitoraggio dell'avanzamento si avvale della *#g[Dashboard] web di progetto* (che espone le #g[milestone] stabilite dal gruppo e l'andamento delle ore preventivate ed effettive lungo gli #g[sprint]) e del censimento codificato dei rischi mantenuto e aggiornato nel _Piano di Progetto_.

== Politica di rotazione dei ruoli
In conformità ai sei ruoli previsti dal _Regolamento del progetto didattico_ (*Responsabile*, *Amministratore*, *Analista*, *Progettista*, *Programmatore* e *Verificatore*), il gruppo applica una rotazione sistematica dei ruoli a ogni avvio di #g[sprint]. L'assegnazione viene definita tenendo conto sia delle necessità operative del nuovo periodo sia dello storico dei ruoli già svolti, così da garantire che ogni componente ricopra ciascun ruolo nel corso del progetto. Al cambio di #g[sprint], chi lascia un ruolo allinea i membri subentranti sullo stato delle attività per garantire continuità operativa.

== Coordinamento interno e riunioni

=== Comunicazione interna asincrona
Le comunicazioni interne quotidiane avvengono tramite il gruppo dedicato su *Telegram*, utilizzato per il coordinamento rapido, i sondaggi organizzativi, la segnalazione tempestiva di eventuali ritardi o blocchi sulle task e la condivisione di aggiornamenti operativi.

=== Riunioni interne e Diario di Bordo
Per mantenere un allineamento costante contenendo la durata delle chiamate, il coordinamento sincrono segue queste modalità:
- *Incontro interno settimanale*: è fissato un incontro periodico ogni *giovedì alle ore 18:30* su *Google Meet*, strutturato come riunione snella di controllo della #g[*Project Board*] e delle attività in corso; a fine #g[sprint] la riunione comprende la retrospettiva, il #g[consuntivo] orario e la pianificazione dello #g[sprint] successivo;
- *Incontri interni straordinari*: qualora emergano decisioni urgenti o scadenze ravvicinate, il Responsabile convoca riunioni aggiuntive concordandone l'orario su Telegram;
- *Confronto post-Diario di Bordo*: al termine di ogni sessione in aula dedicata al _Diario di Bordo_, i membri presenti si confrontano direttamente sulle osservazioni e sulle indicazioni generali rivolte dal docente ai gruppi a partire dalle presentazioni svolte, aggiornando poi tramite i canali interni i componenti assenti;
- *Verbalizzazione*: ogni riunione interna ufficiale viene documentata in un verbale interno secondo le regole definite nella sezione 3.1.3.

== Miglioramento e formazione
Il gruppo persegue il miglioramento continuo del proprio #g[WoW] attraverso le retrospettive svolte a conclusione di ogni #g[sprint] (documentate nel _Piano di Progetto_) e l'applicazione delle indicazioni metodologiche rivolte dal committente ai gruppi durante i _Diari di Bordo_ (come avvenuto per la ristrutturazione delle tabelle di tracciamento nei verbali, l'introduzione degli stati #g[`Backlog`] e `Ready for release` sulla #g[Project Board], la marcatura estesa del _Glossario_ e la revisione grafica del _Diario di Bordo_).

Sul piano della formazione, il team affianca allo studio individuale degli strumenti adottati (#g[Typst], #g[Git], #g[GitHub Actions], tecnologie cloud e framework suggeriti nel #g[capitolato]) la produzione di sintetici documenti interni di riferimento condivisi tra tutti i membri (quali la panoramica sui servizi cloud #g[AWS]) e la partecipazione agli incontri di formazione tecnica offerti da *Miriade Srl*.
