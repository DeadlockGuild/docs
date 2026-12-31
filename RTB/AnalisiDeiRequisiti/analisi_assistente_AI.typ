//parte iniziale necessaria per la compilazione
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
  #text(size: 14pt)[Data: 2026-12-14] \
  #text(size: 14pt)[Versione: 0.3.4]
  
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

=== UC5 - Autenticazione dell'utente <uc5>
#figure(
  image("/assets/use_cases/UC5-UC8.png", width: 100%),
  caption: [Diagramma dei #g[casi d'uso] UC5, UC6, UC7 e UC8],
) <fig_uc2>

- *#g[Attore] principale:* Utente non autenticato
- *#g[Attori] secondari:* Servizio di autenticazione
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
  + Il sistema #g[verifica] che i campi siano compilati e in un formato valido.
  + Il sistema invia le credenziali al servizio di autenticazione, che #g[verifica] che corrispondano a un account esistente.
  + Il sistema richiede all'utente il secondo fattore di #g[verifica].
  + L'utente inserisce il secondo fattore di #g[verifica].
  + Il servizio di autenticazione #g[verifica] il secondo fattore e conferma l'identità dell'utente.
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
- *#g[Attori] secondari:* -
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
  - Al passo 2, se l'utente lascia il campo vuoto o inserisce un indirizzo email non valido, l'errore viene segnalato da #link(<uc5>)[UC5] al passo 5, durante la #g[verifica] dei dati.
- *Inclusioni:* -
- *Estensioni:* -
- *Generalizzazioni:* -

=== UC7 - Inserimento password durante l'autenticazione <uc7>
- *#g[Attore] principale:* Utente non autenticato
- *#g[Attori] secondari:* -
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
  - Al passo 2, se l'utente lascia il campo vuoto o inserisce una password che non rispetta i criteri richiesti, l'errore viene segnalato da #link(<uc5>)[UC5] al passo 5, durante la #g[verifica] dei dati.
- *Inclusioni:* -
- *Estensioni:* -
- *Generalizzazioni:* -

=== UC8 - Autenticazione fallita <uc8>
- *#g[Attore] principale:* Utente non autenticato
- *#g[Attori] secondari:* Servizio di autenticazione
- *Precondizioni:*
  - #link(<uc5>)[UC5] è in esecuzione.
  - La #g[verifica] dell'identità dell'utente non ha avuto esito positivo (credenziali non corrispondenti o secondo fattore di autenticazione non superato).
- *Postcondizioni:*
  - L'utente non è stato autenticato e non ha accesso alla piattaforma.
  - Il sistema presenta il modulo di accesso.
- *Trigger:* Il servizio di autenticazione segnala che la #g[verifica] dell'identità non ha avuto esito positivo.
- *Scenario principale:*
  + Il servizio di autenticazione comunica al sistema l'esito negativo della #g[verifica].
  + Il sistema mostra all'utente un messaggio di errore generico, senza indicare quale dato sia errato.
  + Il sistema ripresenta il modulo di accesso.
- *Scenari alternativi:* -
- *Inclusioni:* -
- *Estensioni:* -
- *Generalizzazioni:* -

//Quello che viene poi aggiunto nel registro delle modifiche quando verrà sistemato il file con l'analisi
[0.x.y], [2026-12-31], [Giacomo Ravazzolo], [Carlo Nardin], [
- Scrittura dei casi d'uso dell'Assistente conversazionale da UCx1 a UCx11 con relativi diagrammi],

//Frase che viene aggiunta alla sezione 3.2 degli attori
*Servizio di #g[Intelligenza Artificiale]*: servizio esterno utilizzato dal sistema per consentire all'Assistente conversazionale di rispondere al #g[caregiver], supportandolo nella ricerca e nella comprensione delle informazioni.

=== UCx1 - Visualizzazione apertura Assistente conversazionale <ucx1>
#figure(
  image("/assets/use_cases/UC-assistente-AI.png", width: 100%),
  caption: [Diagramma dei #g[casi d'uso] UCx1, UCx2, UCx3, UCx4, UCx5 e UCx6],
) <fig_ucx1>

- *#g[Attore] principale:* #g[Caregiver]
- *#g[Attori] secondari:* Servizio di #g[Intelligenza Artificiale]
- *Precondizioni:* 
  - Il #g[caregiver] è autenticato nella piattaforma con una #g[sessione] attiva e abilitato alla funzionalità di Assistente conversazionale. 
- *Postcondizioni:*
  - Il #g[caregiver] visualizza la schermata dedicata all'Assistente conversazionale, vuota se è il primo accesso della #g[sessione] o con la conversazione già avviata nella #g[sessione] corrente.
  - La conversazione è attiva e pronta a ricevere un messaggio.
- *Trigger:* Il #g[caregiver] seleziona l'opzione per accedere all'Assistente conversazionale.
- *Scenario principale:*
  + Il sistema verifica che la #g[sessione] del #g[caregiver] sia ancora valida.
  + Il sistema invia una richiesta al servizio di #g[Intelligenza Artificiale] per verificarne la disponibilità.
  + Il servizio di #g[Intelligenza Artificiale] conferma al sistema di essere attivo e disponibile.
  + Il sistema mostra al #g[caregiver] l'interfaccia dell'Assistente conversazionale pronta per l'inserimento di un messaggio.
- *Scenari alternativi:* -
- *Scenari di errore:* 
  - Al passo 1, se la #g[sessione] è scaduta, il sistema nega l'accesso all'Assistente conversazionale e reindirizza il #g[caregiver] al #g[caso d'uso] di autenticazione (#link(<uc5>)[UC5]).
  - Al passo 2, se il servizio di #g[Intelligenza Artificiale] non è disponibile o non risponde, il sistema mostra un messaggio informativo e mantiene il #g[caregiver] nella schermata precedente impedendo l'apertura della chat.
- *Inclusioni:* -
- *Estensioni:* -
- *Generalizzazioni:* -

=== UCx2 - Visualizzazione conversazione Assistente conversazionale <ucx2>
- *#g[Attore] principale:* #g[Caregiver]
- *#g[Attori] secondari:* Servizio di #g[Intelligenza Artificiale]
- *Precondizioni:* 
  - Il #g[caregiver] è autenticato nella piattaforma e con una #g[sessione] attiva.
  - Il #g[caregiver] visualizza la schermata dell'Assistente conversazionale aperta e pronta.
- *Postcondizioni:*
  - Il messaggio del #g[caregiver] e dell'Assistente conversazionale sono visibili nella chat.
  - La chat con l'Assistente conversazionale resta aperta e pronta per un nuovo messaggio.
  - La conversazione è salvata e aggiornata nella cronologia.
- *Trigger:* Il #g[caregiver] desidera inviare un messaggio all'Assistente conversazionale.
- *Scenario principale:*
  + Il #g[caregiver] inserisce nell'apposito campo il testo del messaggio che desidera inviare.
  + Il #g[caregiver] verifica il testo del messaggio e gli eventuali documenti allegati.
  + Il #g[caregiver] invia il messaggio, ed eventuali documenti.
  + Il sistema verifica che il contenuto del messaggio e i documenti allegati siano nel formato valido.
  + Il sistema inoltra la richiesta al servizio di #g[Intelligenza Artificiale].
  + Il servizio di #g[Intelligenza Artificiale] elabora la risposta e la restituisce al sistema insieme agli eventuali documenti e fonti di riferimento.
  + Il sistema permette la visualizzazione nella chat della risposta dell'Assistente conversazionale con gli eventuali documenti e fonti di riferimento.
  + Il sistema salva la conversazione nella cronologia.
- *Scenari alternativi:* 
  - Al passo 1, se il #g[caregiver] desidera allegare uno o più documenti condivisi del #g[fascicolo digitale] viene eseguito #link(<ucx3>)[UCx3].
  - Al passo 2, se il #g[caregiver] decide di rimuovere uno o più documenti allegati prima dell'invio, il sistema li elimina dal messaggio in composizione mantenendo il resto del contenuto e torna al passo 1.
  - Al passo 4, se il contenuto del messaggio è vuoto e non ci sono documenti allegati, il sistema non inoltra nessuna richiesta al servizio esterno di #g[Intelligenza Artificiale] e ritorna al passo 1.
  - Al passo 4, se la dimensione dei file allegati supera quella massima, il sistema segnala al #g[caregiver] l'errore con un messaggio informativo e torna al passo 2 mantenendo il contenuto del messaggio e i file allegati.
  - Al passo 4, se il #g[caregiver] non ha autorizzato la condivisione di uno o più documenti con l'Assistente conversazionale, il sistema segnala l'errore con un messaggio informativo e  torna al passo 2 mantenendo il contenuto del messaggio e i file allegati.
  - Al passo 6, se il servizio di #g[Intelligenza Artificiale] restituisce un messaggio predefinito per assenza di fonti nel #g[Disease Pack] o per una violazione dei guardrails, il sistema mostra tale messaggio al #g[caregiver] e termina il #g[caso d'uso].
  - Al passo 7, se il #g[caregiver] desidera aprire gli eventuali documenti forniti dall'Assistente conversazionale insieme alla risposta viene eseguito #link(<ucx4>)[UCx4].
- *Scenari di errore:* 
  - Al passo 4, se la #g[sessione] è scaduta, il sistema nega l'accesso all'Assistente conversazionale e reindirizza il #g[caregiver] al #g[caso d'uso] di autenticazione (#link(<uc5>)[UC5]).
  - Al passo 5, se il servizio di #g[Intelligenza Artificiale] non è disponibile o non risponde, il sistema mostra un messaggio di errore informativo, mantiene il #g[caregiver] nella schermata della chat e il #g[caso d'uso] termina senza generare la risposta.
  - Al passo 8, se il sistema non riesce a salvare o aggiornare la conversazione nella cronologia, mostra un messaggio di errore informativo al #g[caregiver] mantenendo visibile lo scambio nella chat attiva, e il #g[caso d'uso] termina.
- *Inclusioni:* -
- *Estensioni:* 
  - #link(<ucx3>)[UCx3 - Allegare documento per l'Assistente conversazionale]
  - #link(<ucx4>)[UCx4 - Visualizzazione documenti allegati nella risposta dall'Assistente conversazionale]
- *Generalizzazioni:* -

=== UCx3 - Allegare documento per l'Assistente conversazionale <ucx3>
- *#g[Attore] principale:* #g[Caregiver]
- *#g[Attori] secondari:* -
- *Precondizioni:* 
  - Il #g[caregiver] è autenticato.
  - #link(<ucx2>)[UCx2] è in esecuzione ed è giunto al passo 1.
- *Postcondizioni:*
  - I documenti selezionati risultano allegati al messaggio in composizione e sono visibili nella schermata della chat.
- *Trigger:* Il #g[caregiver] desidera allegare uno o più documenti del #g[fascicolo digitale] al messaggio.
- *Scenario principale:*
  + Il sistema mostra al #g[caregiver] i documenti disponibili all'interno del proprio #g[fascicolo digitale].
  + Il #g[caregiver] seleziona uno o più documenti da allegare al messaggio.
  + Il #g[caregiver] conferma la selezione.
  + Il sistema allega i documenti selezionati al messaggio in composizione e li rende visibili nella chat.
- *Scenari alternativi:* 
  - Al passo 1, se non sono presenti documenti nel #g[fascicolo digitale], il sistema mostra un messaggio informativo al #g[caregiver], non allega alcun documento e il #g[caso d'uso] termina.
  - Al passo 3, se il #g[caregiver] conferma senza aver selezionato alcun documento, il sistema non allega nulla e mantiene aperta la selezione in attesa di una scelta, tornando al passo 2.
- *Scenari di errore:* 
  - Al passo 1, se il sistema non riesce a recuperare i documenti del #g[fascicolo digitale], mostra un messaggio di errore informativo e il #g[caso d'uso] termina.
- *Inclusioni:* -
- *Estensioni:* -
- *Generalizzazioni:* -

=== UCx4 - Visualizzazione documenti allegati nella risposta dall'Assistente conversazionale <ucx4>
- *#g[Attore] principale:* #g[Caregiver]
- *#g[Attori] secondari:* -
- *Precondizioni:* 
  - Il #g[caregiver] è autenticato.
  - #link(<ucx2>)[UCx2] è in esecuzione ed è giunto al passo 7.
- *Postcondizioni:*
  - Il #g[caregiver] ha visualizzato il contenuto del documento selezionato.
- *Trigger:* Il #g[caregiver] seleziona uno dei documenti forniti dall'Assistente conversazionale nella risposta per visualizzarlo.
- *Scenario principale:*
  + Il sistema recupera il documento selezionato e lo mostra a schermo al #g[caregiver].
  + Il #g[caregiver] consulta il documento selezionato.
  + Il #g[caregiver] richiede la chiusura della visualizzazione del documento.
  + Il sistema chiude il documento e riporta la visualizzazione alla schermata della chat.
- *Scenari alternativi:* -
- *Scenari di errore:* 
  - Al passo 1, se il sistema non riesce ad aprire o recuperare il documento selezionato dal #g[caregiver], mostra un messaggio di errore informativo e il #g[caso d'uso] termina.
- *Inclusioni:* -
- *Estensioni:* -
- *Generalizzazioni:* -

=== UCx5 - Avvio nuova conversazione con l'Assistente conversazionale <ucx5>
- *#g[Attore] principale:* #g[Caregiver]
- *#g[Attori] secondari:* -
- *Precondizioni:* 
  - Il #g[caregiver] è autenticato nella piattaforma e con una #g[sessione] attiva.
  - Il #g[caregiver] visualizza la schermata dell'Assistente conversazionale.
- *Postcondizioni:*
  - Il #g[caregiver] visualizza una nuova conversazione vuota nell'Assistente conversazionale, pronta per l'invio del primo messaggio.
- *Trigger:* Il #g[caregiver] seleziona l'opzione per iniziare una nuova conversazione con l'Assistente conversazionale.
- *Scenario principale:*
  + Il sistema inizializza una nuova conversazione vuota per il #g[caregiver].
  + Il sistema mostra a schermo la nuova conversazione vuota nell'Assistente conversazionale, pronta per l'inserimento di un messaggio.
- *Scenari alternativi:* -
- *Scenari di errore:* 
  - Al passo 1, se la #g[sessione] è scaduta, il sistema reindirizza il #g[caregiver] al #g[caso d'uso] di autenticazione (#link(<uc5>)[UC5]).
- *Inclusioni:* -
- *Estensioni:* -
- *Generalizzazioni:* -

=== UCx6 - Visualizzazione chiusura Assistente conversazionale <ucx6>
- *#g[Attore] principale:* #g[Caregiver]
- *#g[Attori] secondari:* -
- *Precondizioni:* 
  - Il #g[caregiver] è autenticato nella piattaforma con una #g[sessione] attiva.
  - L'interfaccia dell'Assistente conversazionale è attualmente aperta.
- *Postcondizioni:*
  - L'interfaccia dell'Assistente conversazionale è chiusa.
  - Il #g[caregiver] visualizza la schermata precedente dell'applicazione.
- *Trigger:* Il #g[caregiver] seleziona l'opzione per chiudere l'Assistente conversazionale.
- *Scenario principale:*
  + Il sistema verifica che la #g[sessione] del #g[caregiver] sia ancora valida.
  + Il sistema chiude l'interfaccia dell'Assistente conversazionale.
  + Il sistema riporta il #g[caregiver] alla schermata precedente dell'applicazione.
- *Scenari alternativi:* -
- *Scenari di errore:* 
  - Al passo 1, se la #g[sessione] è scaduta, il sistema chiude l'accesso alla chat e reindirizza il #g[caregiver] al #g[caso d'uso] di autenticazione (#link(<uc5>)[UC5]).
- *Inclusioni:* -
- *Estensioni:* -
- *Generalizzazioni:* -

=== UCx7 - Visualizzazione cronologia conversazioni Assistente conversazionale <ucx7>
#figure(
  image("/assets/use_cases/UC-cronologia-AI.png", width: 70%),
  caption: [Diagramma dei #g[casi d'uso] UCx7, UCx8, UCx9, UCx10 e UCx11],
) <fig_ucx1>

- *#g[Attore] principale:* #g[Caregiver]
- *#g[Attori] secondari:* -
- *Precondizioni:* 
  - Il #g[caregiver] è autenticato nella piattaforma e con una #g[sessione] attiva.
  - Il #g[caregiver] visualizza la schermata dell'Assistente conversazionale.
- *Postcondizioni:*
  - Il #g[caregiver] visualizza la schermata della cronologia con l'elenco delle conversazioni salvate.
- *Trigger:* Il #g[caregiver] desidera visualizzare la cronologia delle conversazioni con l'Assistente conversazionale.
- *Scenario principale:*
  + Il sistema recupera l'elenco delle conversazioni salvate nella cronologia del #g[caregiver].
  + Il sistema mostra a schermo l'elenco delle conversazioni recuperate.
- *Scenari alternativi:*
  - Al passo 2, se la cronologia è vuota (non sono presenti conversazioni salvate), il sistema mostra la schermata della cronologia con un messaggio informativo al #g[caregiver] e il #g[caso d'uso] termina.
- *Scenari di errore:* 
  - Al passo 1, se la #g[sessione] è scaduta, il sistema nega l'accesso alla cronologia e reindirizza il #g[caregiver] al #g[caso d'uso] di autenticazione (#link(<uc5>)[UC5]).
  - Al passo 1, se il sistema non riesce a recuperare l'elenco delle conversazioni dalla cronologia, mostra un messaggio di errore informativo e il #g[caso d'uso] termina.
- *Inclusioni:* -
- *Estensioni:* -
- *Generalizzazioni:* -

=== UCx8 - Visualizzazione di una conversazione dalla cronologia <ucx8>
- *#g[Attore] principale:* #g[Caregiver]
- *#g[Attori] secondari:* -
- *Precondizioni:* 
  - Il #g[caregiver] è autenticato nella piattaforma e con una #g[sessione] attiva.
  - Il #g[caregiver] visualizza la schermata della cronologia delle conversazioni con l'Assistente conversazionale.
  - Nella cronologia è presente almeno una conversazione salvata.
- *Postcondizioni:*
  - La conversazione selezionata dal #g[caregiver] è visualizzata nella schermata dell'Assistente conversazionale ed è pronta per essere consultata o proseguita.
- *Trigger:* Il #g[caregiver] seleziona una conversazione dall'elenco della cronologia per aprirla.
- *Scenario principale:*
  + Il sistema recupera i messaggi e i contenuti della conversazione selezionata dal #g[caregiver].
  + Il sistema mostra a schermo la conversazione selezionata all'interno dell'Assistente conversazionale.
- *Scenari alternativi:* -
- *Scenari di errore:* 
  - Al passo 1, se la #g[sessione] è scaduta, il sistema nega l'accesso e reindirizza il #g[caregiver] al #g[caso d'uso] di autenticazione (#link(<uc5>)[UC5]).
  - Al passo 1, se il sistema non riesce a recuperare la conversazione selezionata, mostra un messaggio di errore informativo e il #g[caso d'uso] termina.
- *Inclusioni:* -
- *Estensioni:* -
- *Generalizzazioni:* -

=== UCx9 - Eliminazione di una conversazione dalla cronologia <ucx9>
- *#g[Attore] principale:* #g[Caregiver]
- *#g[Attori] secondari:* -
- *Precondizioni:* 
  - Il #g[caregiver] è autenticato nella piattaforma e con una #g[sessione] attiva.
  - Il #g[caregiver] visualizza la schermata della cronologia delle conversazioni con l'Assistente conversazionale.
  - Nella cronologia è presente almeno una conversazione salvata.
- *Postcondizioni:*
  - La conversazione selezionata non è più presente nell'elenco della cronologia.
  - Il #g[caregiver] visualizza la schermata della cronologia aggiornata.
- *Trigger:* Il #g[caregiver] seleziona l'opzione per eliminare una conversazione dall'elenco della cronologia.
- *Scenario principale:*
  + Il sistema chiede al #g[caregiver] di confermare l'eliminazione della conversazione selezionata.
  + Il #g[caregiver] conferma l'eliminazione.
  + Il sistema elimina la conversazione selezionata dalla cronologia.
  + Il sistema aggiorna e mostra al #g[caregiver] la schermata della cronologia senza la conversazione eliminata.
- *Scenari alternativi:*
  - Al passo 2, se il #g[caregiver] non conferma o annulla l'eliminazione, il sistema non elimina alcuna conversazione, mantiene invariata la cronologia e il #g[caso d'uso] termina.
- *Scenari di errore:* 
  - Al passo 3, se la #g[sessione] è scaduta, il sistema non elimina la conversazione e reindirizza il #g[caregiver] al #g[caso d'uso] di autenticazione (#link(<uc5>)[UC5]).
  - Al passo 3, se il sistema non riesce a eliminare la conversazione per un errore interno, mostra un messaggio di errore informativo, mantiene invariata la cronologia e il #g[caso d'uso] termina.
- *Inclusioni:* -
- *Estensioni:* -
- *Generalizzazioni:* -

=== UCx10 - Rinomina di una conversazione della cronologia <ucx10>
- *#g[Attore] principale:* #g[Caregiver]
- *#g[Attori] secondari:* -
- *Precondizioni:* 
  - Il #g[caregiver] è autenticato nella piattaforma e con una #g[sessione] attiva.
  - Il #g[caregiver] visualizza la schermata della cronologia delle conversazioni con l'Assistente conversazionale.
  - Nella cronologia è presente almeno una conversazione salvata.
- *Postcondizioni:*
  - La conversazione selezionata presenta il nuovo titolo salvato nella cronologia.
  - Il #g[caregiver] visualizza la schermata della cronologia aggiornata.
- *Trigger:* Il #g[caregiver] seleziona l'opzione per rinominare una conversazione dall'elenco della cronologia.
- *Scenario principale:*
  + Il sistema mostra al #g[caregiver] un campo di testo per modificare il titolo della conversazione selezionata.
  + Il #g[caregiver] inserisce il nuovo titolo desiderato.
  + Il #g[caregiver] conferma la modifica.
  + Il sistema verifica che il nuovo titolo non sia vuoto e abbia un formato valido.
  + Il sistema salva il nuovo titolo della conversazione nella cronologia.
  + Il sistema aggiorna e mostra al #g[caregiver] la schermata della cronologia con il titolo modificato.
- *Scenari alternativi:*
  - Al passo 3, se il #g[caregiver] non conferma la modifica, il sistema lascia invariato il titolo della conversazione e il #g[caso d'uso] termina.
  - Al passo 4, se il nuovo titolo inserito è vuoto o non valido, il sistema mostra un messaggio informativo e torna al passo 2 senza salvare la modifica.
- *Scenari di errore:* 
  - Al passo 5, se la #g[sessione] è scaduta, il sistema non salva il nuovo titolo e reindirizza il #g[caregiver] al #g[caso d'uso] di autenticazione (#link(<uc5>)[UC5]).
  - Al passo 5, se il sistema non riesce a salvare il nuovo titolo per un errore interno, mostra un messaggio di errore informativo, mantiene il titolo precedente e il #g[caso d'uso] termina.
- *Inclusioni:* -
- *Estensioni:* -
- *Generalizzazioni:* -

=== UCx11 - Chiusura cronologia conversazioni Assistente conversazionale <ucx11>
- *#g[Attore] principale:* #g[Caregiver]
- *#g[Attori] secondari:* -
- *Precondizioni:* 
  - Il #g[caregiver] è autenticato nella piattaforma e con una #g[sessione] attiva.
  - Il #g[caregiver] visualizza la schermata della cronologia delle conversazioni con l'Assistente conversazionale.
- *Postcondizioni:*
  - La schermata della cronologia è chiusa.
  - Il #g[caregiver] visualizza la schermata dell'Assistente conversazionale pronta per essere utilizzata.
- *Trigger:* Il #g[caregiver] seleziona l'opzione per chiudere la cronologia delle conversazioni con l'Assistente conversazionale.
- *Scenario principale:*
  + Il sistema chiude la schermata della cronologia.
  + Il sistema mostra al #g[caregiver] la schermata dell'Assistente conversazionale pronta per essere utilizzata.
- *Scenari alternativi:* -
- *Scenari di errore:* 
  - Al passo 1, se la #g[sessione] è scaduta, il sistema reindirizza il #g[caregiver] al #g[caso d'uso] di autenticazione (#link(<uc5>)[UC5]).
- *Inclusioni:* -
- *Estensioni:* -
- *Generalizzazioni:* -
