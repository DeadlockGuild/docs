= Quello che viene poi aggiunto nel registro delle modifiche quando verrà sistemato il file con l'analisi
[0.x.y], [2026-12-31], [Giacomo Ravazzolo], [Carlo Nardin], [
- Scrittura dei casi d'uso dell'Assistente conversazionale da UCx1 a UCx11 con relativi diagrammi],

= Frase che viene aggiunta alla sezione 3.2 degli attori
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
