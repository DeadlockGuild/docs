#import "template_piano_di_qualifica.typ": *

#show: piano_qualifica.with(
  titolo: "Piano di Qualifica",
  data: "2026-12-31",
  versione: "0.1.0",
  uso: "Esterno",
  redattore: "Carlo Nardin",
  verificatore: "Mattia Pasquato",
  destinatari: ("Gruppo DeadlockGuild", "Prof. Tullio Vardanega", "Prof. Riccardo Cardin"),
  registro_modifiche: (
    ([0.1.0], [2026-12-31], [Carlo Nardin], [Mattia Pasquato], [
      - Prima stesura: struttura del documento, introduzione e riferimenti
    ]),
  ),
)

= Introduzione

== Scopo del documento
Il _Piano di Qualifica_ descrive come il gruppo *DeadlockGuild* controlla, misura e migliora nel tempo la qualità dei processi e del prodotto nel progetto *RareCare*. Nel lavoro di ingegneria del software la qualifica unisce due attività complementari: la #g[verifica] (accertare che lo svolgimento delle attività di sviluppo rispetti le specifiche senza introdurre errori) e la #g[validazione] (accertare che il prodotto finale corrisponda ai bisogni reali della proponente e degli utenti).

Le regole operative (come si svolgono i controlli e quali formule si usano per le metriche) fanno parte del modo di lavorare (#g[WoW]) definito nelle _Norme di Progetto_. Questo documento applica quelle regole al progetto e si concentra su quattro punti:
- gli *obiettivi quantitativi di qualità* per i processi e per il software, espressi con soglie accettabili e ottimali;
- la strategia di *#g[verifica]* statica e dinamica sui prodotti intermedi fino alle #g[baseline] associate alle #g[milestone] di progetto, e di *#g[validazione]* sul prodotto finale;
- il *cruscotto di valutazione della qualità*, che raccoglie le misure rilevate finora e ne commenta l'andamento rispetto alle soglie;
- le *iniziative di automiglioramento* emerse dalle retrospettive, organizzate come lista di azioni concrete con obiettivi verificabili e scadenze.

== Scopo del prodotto
*RareCare* (#g[Capitolato] C5) è una soluzione software multipiattaforma dotata di un assistente virtuale basato su #g[Intelligenza Artificiale], proposta da *Miriade Srl* con il coinvolgimento dell'associazione *Sanfilippo Fighters* per supportare la gestione quotidiana delle malattie rare ad alta complessità assistenziale. Nella fase iniziale il prodotto si concentra sulla *#g[Sindrome di Sanfilippo]* (Mucopolisaccaridosi di tipo III), una patologia neurodegenerativa progressiva che comporta la perdita graduale delle capacità cognitive, motorie e relazionali.

Nello scenario attuale (_AS-IS_) le famiglie affrontano spesso isolamento e servizi poco comunicanti. I #g[Caregiver] devono coordinare da soli informazioni e documenti tra centri clinici specialistici, pediatri, terapisti, scuole, servizi sociali ed enti amministrativi, con un forte carico organizzativo ed emotivo.

Il prodotto punta a facilitare il passaggio verso uno scenario _TO-BE_ basato su un percorso assistenziale integrato e accessibile, affiancando il lavoro del *#g[Care Navigator]* (con funzioni di #g[_case manager_]). La piattaforma offre un punto di riferimento unico con un #g[Fascicolo Digitale] per gestire in modo sicuro documenti, scadenze, checklist operative e comunicazioni tra i membri della rete di cura. A questi strumenti si aggiunge un assistente conversazionale basato su architettura #g[RAG] e alimentato dalle sole fonti validate del #g[Disease Pack].

== Glossario
Per evitare ambiguità su termini tecnici, acronimi e parole specifiche del progetto, il gruppo redige e mantiene un _Glossario_ esterno. I termini in esso definiti sono contrassegnati nel corpo del testo, a ogni loro occorrenza, con la lettera *G* posta a pedice (ad esempio: #g[Termine]).

== Maturità e miglioramenti del documento
Il _Piano di Qualifica_ viene aggiornato a ogni #g[sprint] lungo tutto il progetto: il gruppo inserisce nel cruscotto le nuove misure, controlla gli scostamenti dalle soglie e aggiorna lo stato delle azioni correttive. Le metriche di prodotto e i test verranno aggiunti man mano che avanzano l'analisi, la progettazione e la codifica verso la #g[RTB] e la #g[PB].

== Riferimenti

=== Riferimenti normativi
- *Norme di Progetto* \
  #link("https://deadlockguild.github.io/docs/pdf/RTB/NormeDiProgetto/norme_di_progetto.pdf")
- *Regolamento del progetto didattico* (ultimo accesso: 2026-12-27) \
  #link("https://www.math.unipd.it/~tullio/IS-1/2026/Dispense/PD1.pdf")
- *Capitolato d'appalto C5 -- RareCare: Piattaforma AI per la raccolta dati e il supporto decisionale nelle malattie rare*, Miriade Srl (ultimo accesso: 2026-12-27) \
  #link("https://www.math.unipd.it/~tullio/IS-1/2026/Progetto/C5-RareCare.pdf")
- *Preventivo Costi e Dichiarazione Impegni* \
  #link("https://deadlockguild.github.io/docs/pdf/Candidatura/ValutazioneCostiOre/preventivo_costi_dichiarazione_impegni.pdf")

=== Riferimenti informativi
- *Glossario* \
  #link("https://deadlockguild.github.io/docs/pdf/RTB/Glossario/glossario.pdf")
- *Piano di Progetto* \
  #link("https://deadlockguild.github.io/docs/pdf/RTB/PianoDiProgetto/piano_di_progetto.pdf")
- *Analisi dei Requisiti* \
  #link("https://deadlockguild.github.io/docs/pdf/RTB/AnalisiDeiRequisiti/analisi_dei_requisiti.pdf")
- *Standard ISO/IEC 12207:1995* (ultimo accesso: 2026-12-27) \
  #link("https://www.math.unipd.it/~tullio/IS-1/2009/Approfondimenti/ISO_12207-1995.pdf")
- *Standard ISO/IEC 25010:2011 -- SQuaRE: System and software quality models* (ultimo accesso: 2026-12-27) \
  #link("https://iso25000.com/index.php/en/iso-25000-standards/iso-25010")
- *T04 -- Gestione di progetto* (ultimo accesso: 2026-12-27) \
  #link("https://www.math.unipd.it/~tullio/IS-1/2026/Dispense/T04.pdf")
- *T05 -- Analisi dei requisiti* (ultimo accesso: 2026-12-27) \
  #link("https://www.math.unipd.it/~tullio/IS-1/2026/Dispense/T05.pdf")
- *T07 -- Qualità del software* (ultimo accesso: 2026-12-27) \
  #link("https://www.math.unipd.it/~tullio/IS-1/2026/Dispense/T07.pdf")
- *T08 -- Qualità di processo* (ultimo accesso: 2026-12-27) \
  #link("https://www.math.unipd.it/~tullio/IS-1/2026/Dispense/T08.pdf")
- *T09 -- Verifica e validazione: introduzione* (ultimo accesso: 2026-12-27) \
  #link("https://www.math.unipd.it/~tullio/IS-1/2026/Dispense/T09.pdf")
- *T10 -- Verifica e validazione: analisi statica* (ultimo accesso: 2026-12-27) \
  #link("https://www.math.unipd.it/~tullio/IS-1/2026/Dispense/T10.pdf")
- *T11 -- Verifica e validazione: analisi dinamica* (ultimo accesso: 2026-12-27) \
  #link("https://www.math.unipd.it/~tullio/IS-1/2026/Dispense/T11.pdf")
