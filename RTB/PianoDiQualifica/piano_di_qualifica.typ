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
      - Obiettivi di qualità di processo e di prodotto
      - Strategia di testing: livelli e struttura delle specifiche di test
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


#pagebreak()


= Obiettivi di qualità

La qualità di un progetto software dipende sia da come si lavora sia dalle caratteristiche del prodotto realizzato. Per valutarla in modo oggettivo e ripetibile, il gruppo adotta un insieme di metriche quantitative identificate da due prefissi:
- *`MPC-<SIGLA>`* per le metriche relative alla *qualità di processo*;
- *`MPD-<SIGLA>`* per le metriche relative alla *qualità di prodotto*.

Per ciascuna metrica sono fissate due soglie di riferimento:
- *Valore accettabile*: soglia minima richiesta per considerare adeguato il processo o il prodotto. Scendere sotto questo valore segnala un problema da analizzare in retrospettiva e correggere con azioni dedicate;
- *Valore ottimale*: risultato ideale a cui puntare, scelto bilanciando costi e benefici delle attività di controllo.

Le formule di calcolo e gli strumenti di misura di ogni metrica sono definiti nella sezione sull'accertamento della qualità delle _Norme di Progetto_.

== Qualità di processo
Gli obiettivi di processo seguono la suddivisione di *ISO/IEC 12207:1995* adottata nelle _Norme di Progetto_ (processi primari, di supporto e organizzativi) per controllare #g[efficacia] ed #g[efficienza] del #g[WoW] e guidarne il miglioramento continuo (*PDCA*).

=== Processi primari

==== Fornitura
Per controllare tempi e costi rispetto agli impegni assunti nel _#g[Preventivo] Costi e Dichiarazione Impegni_, il processo di fornitura usa il metodo _Earned Value Management_ (EVM). A ogni chiusura di #g[sprint] il gruppo rileva cinque valori cumulati in euro:
- *Budget at Completion (`BAC`)*: tetto massimo vincolante del progetto, fissato in candidatura a *11.220,00 €*;
- *Planned Value (`PV`)*: valore a #g[preventivo] di tutto il lavoro che il gruppo aveva pianificato di completare entro la fine dello #g[sprint]\;
- *Earned Value (`EV`)*: valore a #g[preventivo] del solo lavoro effettivamente concluso entro la fine dello #g[sprint] (non quanto si è speso, ma quanto valeva a #g[preventivo] ciò che è stato chiuso);
- *Actual Cost (`AC`)*: costo reale delle ore produttive svolte dal gruppo fino alla data del #g[consuntivo]\;
- *Estimate to Complete (`ETC`)*: stima del costo ancora necessario per completare il lavoro residuo.

Su queste grandezze sono fissati tre indicatori con le relative soglie:
- *`MPC-EAC` -- Estimate at Completion*: stima aggiornata del costo finale del progetto (`AC + ETC`). Il vincolo di candidatura impone di non superare mai il `BAC`. Come valore ottimale la stima resta tra il 95% e il 100% del budget, così da mantenersi aderente all'impegno preventivato;
- *`MPC-SV` -- Schedule Variance*: confronta quanto lavoro è stato davvero concluso (`EV`) rispetto a quanto era pianificato (`PV`), espresso in percentuale. Un valore negativo indica ritardo sui tempi, `0%` indica allineamento al piano e un valore positivo indica anticipo;
- *`MPC-CV` -- Cost Variance*: confronta quanto valeva a #g[preventivo] il lavoro concluso (`EV`) rispetto a quanto è costato davvero (`AC`), espresso in percentuale. Un valore positivo indica che stiamo spendendo meno del previsto per le attività completate (buona #g[efficienza]), mentre un valore negativo indica costi superiori alle stime.

==== Sviluppo
Per capire quanto l'analisi è stabile e ridurre il rischio di modifiche tardive durante progettazione e codifica, il gruppo misura quanto cambiano i #g[requisiti] nel tempo:
- *`MPC-ISR` -- Indice di Stabilità dei #g[Requisiti]*: percentuale di #g[requisiti] rimasti invariati (né aggiunti, né modificati, né rimossi) rispetto allo #g[sprint] precedente. L'indice deve raggiungere almeno la soglia accettabile prima della #g[RTB] e mantenersi stabile durante lo sviluppo verso la #g[PB].

#figure(
  kind: table,
  supplement: [Tabella],
  tabella_pdq(
    (1.1fr, 2.4fr, 1.9fr, 1.6fr),
    (center + horizon, left + horizon, center + horizon, center + horizon),
    ([Codice], [Nome metrica], [Valore accettabile], [Valore ottimale]),
    [`MPC-EAC`], [Estimate at Completion], [`EAC` ≤ 11.220 €], [10.659 € ≤ `EAC` ≤ 11.220 €],
    [`MPC-SV`], [Schedule Variance], [≥ -10%], [≥ 0%],
    [`MPC-CV`], [Cost Variance], [≥ -5%], [≥ 0%],
    [`MPC-ISR`], [Indice di Stabilità dei #g[Requisiti]], [≥ 75%], [100%],
  ),
  caption: [Obiettivi di qualità per i processi primari (Fornitura e Sviluppo)]
)

=== Processi di supporto

==== Documentazione
Per mantenere i documenti chiari, scorrevoli e privi di refusi sono fissate due metriche:
- *`MPC-IG` -- Indice Gulpease*: misura la leggibilità di un testo italiano su una scala da 0 a 100 in base alla lunghezza di parole e frasi. Un valore di almeno 40 indica una lettura adeguata anche per testi tecnici e ricchi di termini specialistici; da 60 in su la lettura diventa molto scorrevole;
- *`MPC-CO` -- Correttezza ortografica*: numero di errori ortografici o refusi rimasti in un documento sottoposto a #g[verifica] e pubblicato. L'obiettivo è azzerarli prima di ogni integrazione nel #g[branch] `main`.

==== Accertamento della qualità
Per avere a fine #g[sprint] un quadro immediato sullo stato complessivo della qualità, il gruppo usa una metrica riassuntiva:
- *`MPC-MS` -- Metriche soddisfatte*: percentuale di metriche di base attive nello #g[sprint] corrente (escluso l'indicatore stesso) che raggiungono almeno la rispettiva soglia accettabile.

Con l'avvio dei test verranno aggiunti gli indicatori di copertura e avanzamento della #g[verifica].

#figure(
  kind: table,
  supplement: [Tabella],
  tabella_pdq(
    (1.1fr, 2.5fr, 1.8fr, 1.4fr),
    (center + horizon, left + horizon, center + horizon, center + horizon),
    ([Codice], [Nome metrica], [Valore accettabile], [Valore ottimale]),
    [`MPC-IG`], [Indice Gulpease], [≥ 40], [≥ 60],
    [`MPC-CO`], [Correttezza ortografica], [0 errori], [0 errori],
    [`MPC-MS`], [Metriche soddisfatte], [≥ 80%], [100%],
  ),
  caption: [Obiettivi di qualità per i processi di supporto attivi]
)

=== Processi organizzativi
Il rispetto della pianificazione su #g[sprint] di due settimane dipende da quanto il gruppo stima bene il carico di lavoro e anticipa gli imprevisti:
- *`MPC-VH` -- Varianza dell'impegno orario*: differenza percentuale tra le ore produttive complessive svolte nello #g[sprint] e quelle stimate a #g[preventivo] all'inizio del periodo. Scostamenti forti, in più o in meno, segnalano stime poco realistiche, carichi sbilanciati o blocchi comunicati tardi;
- *`MPC-RI` -- Rischi non preventivati*: numero di rischi verificatisi nello #g[sprint] che non erano stati previsti a inizio periodo nel _Piano di Progetto_. Ogni nuovo rischio emerso viene poi aggiunto alla sezione rischi con le relative contromisure.

#figure(
  kind: table,
  supplement: [Tabella],
  tabella_pdq(
    (1.1fr, 2.5fr, 1.8fr, 1.4fr),
    (center + horizon, left + horizon, center + horizon, center + horizon),
    ([Codice], [Nome metrica], [Valore accettabile], [Valore ottimale]),
    [`MPC-VH`], [Varianza dell'impegno orario], [tra -15% e +15%], [0%],
    [`MPC-RI`], [Rischi non preventivati], [≤ 2 per #g[sprint]], [0 per #g[sprint]],
  ),
  caption: [Obiettivi di qualità per i processi organizzativi]
)

== Qualità di prodotto
Le metriche di qualità del prodotto (`MPD-*`), definite secondo lo standard *ISO/IEC 25010:2011*, verranno inserite con l'avvio del #g[PoC] e della codifica verso la #g[RTB] e la #g[PB].


#pagebreak()


= Strategia di verifica e validazione

Le procedure operative e gli strumenti di #g[verifica] fanno parte del #g[WoW] definito nelle _Norme di Progetto_. Questa sezione descrive invece l'organizzazione dei test sul prodotto *RareCare* e raccoglie le relative specifiche man mano che vengono redatte ed eseguite.

== Livelli di test
Tutte le prove dinamiche sono progettate per essere ripetibili e automatizzate, impiegando esclusivamente *#g[mock data]* sintetici e mai dati reali di pazienti. Le attività di testing si articolano su cinque livelli:
- *Test di Unità (`TU`)*: verificano in isolamento il funzionamento di singole funzioni, metodi o moduli;
- *Test di Integrazione (`TI`)*: verificano la corretta interazione tra i diversi componenti e servizi del sistema;
- *Test di Sistema (`TS`)*: verificano il comportamento complessivo della piattaforma rispetto ai #g[requisiti] funzionali, prestazionali, di sicurezza e di qualità definiti nell'_Analisi dei #g[Requisiti]_;
- *Test di Accettazione (`TA`)*: supportano la #g[validazione] del prodotto finale sui principali flussi utente insieme alla proponente *Miriade Srl*, accertando la corrispondenza ai bisogni del #g[Capitolato]\;
- *Test di Regressione (`TR`)*: rieseguono automaticamente i test già superati a ogni modifica del codice per accertare che gli aggiornamenti non introducano difetti su funzionalità esistenti.

== Specifica e stato dei test
Ogni test avrà un codice univoco (`<TIPO>-<NUMERO>`), una descrizione della prova, il #g[requisito] o modulo di riferimento e lo stato attuale:
- *`NI` (Non Implementato)*: il test è stato specificato, ma non è ancora stato implementato;
- *`I` (Implementato)*: il test è stato codificato nella suite automatica, ma non è ancora stato eseguito sulla versione corrente;
- *`S` (Superato)*: il test è stato eseguito con esito positivo;
- *`NS` (Non Superato)*: il test è stato eseguito ma ha dato esito negativo.

Le tabelle dei *Test di Sistema (`TS`)* e dei *Test di Accettazione (`TA`)*, con il relativo tracciamento sui #g[requisiti], verranno inserite al consolidamento dell'_Analisi dei #g[Requisiti]_ verso la #g[RTB]\; quelle dei test di unità e di integrazione seguiranno con la progettazione e la codifica verso la #g[PB].
