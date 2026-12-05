---
title: "Manuale utente"
slug: it/user_guide
sidebar:
  order: 1
---

ELRS Mobile aggiorna e configura i ricevitori (RX) e i trasmettitori (TX) ExpressLRS direttamente dal tuo telefono, tramite Wi-Fi, senza bisogno di un computer portatile o di una connessione internet al campo di volo. Funziona con hardware basato su ESP (ESP8285, ESP32, ESP32-C3, ESP32-S3) e firmware ExpressLRS 3.3.x e 4.x. Aggiorna inoltre gli ExpressLRS Backpack: TX, VRx, Timer e AAT. Consulta la sezione [Hardware supportato](/supported_hardware) per l'elenco di tutti i dispositivi compatibili.

Il flusso di lavoro si divide in due parti: scarica il firmware quando hai una connessione internet, quindi procedi all'aggiornamento ovunque ti trovi.

---

## Installazione

| Piattaforma | Dove trovarla |
| :--- | :--- |
| Android | [Google Play](https://play.google.com/store/apps/details?id=io.datarx.elrsmobile) |
| iPhone e iPad | [App Store](https://apps.apple.com/us/app/elrs-mobile/id6760490014) |
| Android, senza Google Play | [Download diretto APK](https://cdn.elrsmobile.com/ELRS-Mobile-latest.apk), [Release su GitHub](https://github.com/wbhinton/ELRS-Mobile/releases) o [GitHub Store](https://github.com/OpenHub-Store/Github-Store) |

Le versioni degli store si aggiornano tramite Google Play e l'App Store. La versione scaricata tramite APK diretto controlla la presenza di nuove release una volta al giorno e offre la possibilità di scaricarla; puoi anche verificare in qualsiasi momento da **Impostazioni → Informazioni e note legali → Verifica aggiornamenti**, saltare una versione o ricevere un promemoria più tardi. Le tue impostazioni e i tuoi profili vengono mantenuti quando installi un aggiornamento.

Vuoi provare le nuove funzionalità in anteprima? Unisciti alla [beta di Google Play](https://play.google.com/apps/testing/io.datarx.elrsmobile) o alla [beta di TestFlight](https://testflight.apple.com/join/jwU1WrpX).

Al primo avvio, l'app mostra una breve nota di esclusione di responsabilità. L'aggiornamento del firmware comporta sempre un certo rischio per l'hardware; accettalo per continuare.

---

## Guida rapida: aggiornare il tuo primo dispositivo

### Passaggio 1: Scaricare il firmware (a casa)

1. Dalla schermata principale (Dashboard), apri **Gestione firmware** (Firmware Manager).
2. Tocca l'icona di download accanto alla versione di ExpressLRS che desideri. Vengono elencate solo le versioni dalla 3.3.0 in poi: sono le prime a includere il firmware unificato su cui si basa ELRS Mobile.
3. Al termine del download, la versione mostrerà la dicitura **Pronto per l'uso offline**. Il firmware e le definizioni hardware necessarie sono ora salvati sul tuo telefono.

Scarica il firmware utilizzando la rete Wi-Fi domestica o i dati mobili. Non è possibile scaricare file mentre il telefono è connesso all'hotspot Wi-Fi di un ricevitore o di un trasmettitore, poiché quella rete non dispone di accesso a internet.

Il gestore del firmware ha due schede: **RX/TX** per il firmware di ricevitori e trasmettitori, e **Backpack** per il [firmware dei Backpack](#aggiornare-un-backpack). L'intestazione mostra quante versioni hai memorizzato rispetto al limite consentito. Il limite si applica separatamente a ciascuna scheda, pertanto il download di una release per Backpack non rimuove mai il firmware del ricevitore. Puoi modificarlo in **Impostazioni → App e memoria → Versioni massime memorizzate**, ed eliminare le versioni che non ti servono più.

### Passaggio 2: Connettersi al dispositivo

1. Accendi il ricevitore o il trasmettitore e attendi che si avvii il relativo hotspot Wi-Fi. Per impostazione predefinita, ciò avviene 60 secondi dopo l'accensione se non si è connesso al dispositivo associato. I trasmettitori possono anche avviare il Wi-Fi dallo script Lua di ExpressLRS presente sulla radio.
2. Sul tuo telefono, connettiti alla rete **ExpressLRS RX** o **ExpressLRS TX**. La password è `expresslrs`.
3. Apri ELRS Mobile. La Dashboard troverà automaticamente il dispositivo e ne mostrerà il nome del prodotto, la versione del firmware, il target e il dominio normativo.

Se la Dashboard mostra **Nessun dispositivo trovato**, tocca **Riprova**. Se il dispositivo si trova su una rete diversa (ad esempio, è connesso alla rete Wi-Fi di casa), tocca l'icona a forma di ingranaggio sulla scheda del dispositivo e inserisci il suo indirizzo IP.

Vengono rilevati anche i dispositivi con firmware precedente alla versione 3.1, in modo da poterli aggiornare a una release recente.

### Passaggio 3: Aggiornare (Flash)

1. Dalla Dashboard, tocca **Aggiorna dispositivo** (Flash Device).
2. Verifica il target. L'app pre-seleziona automaticamente il target corrispondente al dispositivo connesso quando possibile; in caso contrario, seleziona manualmente Tipo di dispositivo, Produttore, Dominio normativo e frequenza, e Target del dispositivo.
3. Scegli la versione del firmware. Le versioni che hai scaricato sono contrassegnate con **(Memorizzata nella cache)**. Se l'hardware richiede una versione più recente rispetto a quella in tuo possesso, l'app lo segnalerà e offrirà la possibilità di scaricarne una compatibile.
4. Controlla le opzioni del firmware: profilo di aggiornamento, frase di associazione (binding phrase), rete Wi-Fi e password, dominio normativo e intervallo di accensione automatica del Wi-Fi.
5. Tocca **Aggiorna** (Flash).

La barra di avanzamento seguirà ogni fase: individuazione e decompilazione del firmware scaricato, compilazione con le tue impostazioni, caricamento e **Scrittura sul dispositivo — Attendere prego** mentre il dispositivo installa l'aggiornamento e si riavvia. Quando il dispositivo confermerà l'operazione, visualizzerai **Aggiornamento completato! Riavvio del dispositivo in corso**, e la Dashboard si riconnetterà non appena il dispositivo sarà pronto.

---

## Aggiornare un Backpack

Un ExpressLRS Backpack è un chip Wi-Fi separato integrato insieme a un trasmettitore, a degli occhiali FPV, a un timer per gare o a un antenna tracker, dotato di un proprio firmware. ELRS Mobile aggiorna tutti e quattro i tipi sfruttando l'hotspot Wi-Fi del Backpack stesso, offline, esattamente come fa per i ricevitori:

| Tipo di Backpack | Trovato in |
| :--- | :--- |
| TX Backpack | Radio e moduli TX |
| VRx Backpack | Occhiali FPV e ricevitori video, come gli occhiali HDZero |
| Timer Backpack | Timer per gare RotorHazard |
| AAT Backpack | Antenna tracker |

Sono supportate le release di Backpack a partire dalla versione 1.5.0.

### Passaggio 1: Scaricare il firmware del Backpack (a casa)

In **Gestione firmware**, apri la scheda **Backpack** e tocca l'icona di download accanto alla release del Backpack desiderata.

### Passaggio 2: Avviare il Wi-Fi del Backpack

Ciascun tipo di Backpack avvia il proprio hotspot in modo differente. L'app mostra queste istruzioni anche a schermo: nella schermata di aggiornamento, passa a **Backpack**, seleziona il tuo **Tipo di Backpack** e tocca **Come posso connettermi al mio Backpack?**

- **TX Backpack:** Accendi la radio con il modulo TX installato. Nello script Lua di ExpressLRS, apri **WiFi Connectivity** e seleziona **Enable Backpack WiFi**. Connettiti a **ExpressLRS TX Backpack**.
- **VRx Backpack:** Accendi gli occhiali o il ricevitore video e la radio a cui il trasmettitore è associato. Nello script Lua, apri **WiFi Connectivity** e seleziona **Enable VRx WiFi**. Connettiti a **ExpressLRS VRx Backpack**.
- **Timer Backpack:** Con il timer acceso, apri le impostazioni del plugin ExpressLRS Backpack in RotorHazard e seleziona **Start Backpack WiFi**. Connettiti a **ExpressLRS Timer Backpack**.
- **AAT Backpack:** Accendi il tracker e premi una volta il pulsante sul Backpack AAT. Lo schermo mostrerà la dicitura "Wifi mode". Connettiti a **ExpressLRS AAT Backpack**.

La password è `expresslrs`. Torna a ELRS Mobile: l'applicazione troverà automaticamente il Backpack e la Dashboard indicherà che il Backpack è connesso.

:::caution[TX Backpack: connettiti alla rete del Backpack]
Un trasmettitore può avviare due hotspot. **ExpressLRS TX** appartiene al trasmettitore stesso e non può aggiornare il Backpack; assicurati di connetterti a **ExpressLRS TX Backpack**.
:::

### Passaggio 3: Aggiornare (Flash)

1. Dalla Dashboard, tocca **Aggiorna dispositivo**. L'interruttore **RX/TX | Backpack** in alto sarà impostato su **Backpack** quando un Backpack è connesso.
2. Scegli il tipo di Backpack, il produttore e il modello. Se l'app è in grado di rilevare quale Backpack è connesso, compilerà questi campi automaticamente.
3. Scegli una versione del Backpack precedentemente scaricata.
4. Controlla le opzioni. La tua frase di associazione, la rete Wi-Fi con relativa password e l'intervallo di accensione automatica del Wi-Fi definiti nel profilo di aggiornamento attivo verranno integrati nel firmware del Backpack, esattamente come avviene con il tool di flashing Web di ExpressLRS.
5. Tocca **Aggiorna** e attendi la conferma prima di spegnere il dispositivo.

---

## Controlli di sicurezza

L'app verifica le tue scelte prima di procedere con l'aggiornamento e si interrompe se rileva qualcosa di anomalo.

:::danger[Chip incompatibile]
Il firmware destinato a un determinato chip non può mai essere eseguito su un altro (ad esempio, il firmware per ESP32 su un ricevitore ESP8285). L'app blocca l'aggiornamento e indica a quale chip appartiene ciascun componente. Assicurati di selezionare un target adatto al chip del tuo dispositivo.
:::

:::caution[Disomogeneità del target]
Se il target selezionato non corrisponde al prodotto segnalato dal dispositivo, vedrai il messaggio **Target non corrispondente**. Verifica la tua selezione. Se sei assolutamente certo che sia corretta (ad esempio, durante il recupero da un aggiornamento errato o il passaggio a una nuova definizione di target), tocca **Forza aggiornamento**.
:::

:::danger[Firmware per Backpack o ricevitore sul dispositivo errato]
Il firmware di un Backpack renderebbe inutilizzabile un ricevitore o un trasmettitore, e viceversa. L'app riconosce quale tipo di dispositivo è connesso e di quale Backpack si tratta, bloccando il firmware destinato ad altri scopi. Connettiti all'hotspot del dispositivo corretto o modifica l'impostazione **RX/TX | Backpack**.
:::

:::note[Backpack con firmware di fabbrica]
Molti Backpack ancora dotati del firmware originale di fabbrica restituiscono un nome di target proprietario (quello di un RadioMaster Pocket segnala ad esempio `DUPLETX_TX_BACKPACK`). Quando l'app non riconosce il nome, fornisce questa spiegazione anziché emettere un avviso di disomogeneità e ti chiede di confermare l'hardware prima di procedere con l'aggiornamento.
:::

:::note[Nessuna frase di associazione]
L'aggiornamento senza una frase di associazione è possibile, ma il dispositivo si collegherà utilizzando esclusivamente la frase predefinita (vuota). L'app chiederà conferma prima di continuare.
:::

:::caution[Aggiornamento non confermato]
Se il dispositivo si disconnette prima di confermare l'avvenuto aggiornamento (perché ha perso alimentazione, si è riavviato o il collegamento Wi-Fi è caduto), l'app non può stabilire se l'installazione sia andata a buon fine. In questo caso viene mostrato un avviso di colore ambra anziché l'esito positivo. Riconnettiti e verifica la versione del firmware sulla Dashboard; se non è cambiata, ripeti l'aggiornamento.
:::

---

## Profili di aggiornamento

Un profilo di aggiornamento memorizza sotto un unico nome una frase di associazione, la rete Wi-Fi domestica e la relativa password, i domini normativi predefiniti e l'intervallo di accensione automatica del Wi-Fi. Utilizza un profilo per ciascuna flotta o configurazione radio e passa dall'uno all'altro con un solo tocco.

Gestisci i profili in **Impostazioni → Profili e rete**:

- **Aggiungi:** tocca **+**, digita un nome e tocca **Aggiungi**.
- **Cambia profilo:** seleziona un profilo dall'elenco **Profilo di aggiornamento**. È disponibile anche direttamente nella schermata di aggiornamento.
- **Modifica:** modifica qualsiasi campo; il profilo attivo verrà salvato automaticamente.
- **Elimina:** seleziona il profilo e tocca l'icona del cestino. È necessario mantenere sempre almeno un profilo attivo.

Le frasi di associazione e le password delle reti Wi-Fi vengono archiviate nell'archivio protetto e crittografato del telefono.

---

## Configurazione del dispositivo

Dalla Dashboard, tocca **Configurazione dispositivo** (Device Config) per aprire la pagina delle impostazioni ExpressLRS del dispositivo connesso direttamente all'interno dell'app. Usala per modificare le impostazioni di Wi-Fi e associazione, il model match (corrispondenza modello), il protocollo seriale, la mappatura delle uscite PWM e altre opzioni del dispositivo. L'app mantiene la pagina sincronizzata esclusivamente con il tuo dispositivo.

---

## Impostazioni

| Sezione | Contenuto |
| :--- | :--- |
| Profili e rete | Profili di aggiornamento, frase di associazione, rete Wi-Fi domestica e password, domini normativi predefiniti a 2.4 GHz e sub-GHz |
| App e memoria | Versioni massime memorizzate nella cache (conteggiate separatamente per il firmware RX/TX e Backpack), Gestione firmware, svuota la cache del firmware, lingua dell'app, dati di utilizzo anonimi (attivi per impostazione predefinita; disattivabili tramite **Condividi dati analitici**) |
| Avanzate e debug | Modalità esperto e relativi strumenti (descritti di seguito) |
| Informazioni e note legali | Versione dell'app, note legali e licenza, supporto allo sviluppo e **Verifica aggiornamenti** per l'APK scaricato direttamente |

Puoi cambiare la lingua dell'app dalle Impostazioni o utilizzando l'apposito pulsante della lingua nella barra superiore. ELRS Mobile è disponibile in 18 lingue.

---

## Modalità esperto

Attiva l'opzione **Impostazioni → Avanzate e debug → Modalità esperto** per sbloccare:

- **Target STM32.** I vecchi hardware basati su STM32 non possono essere aggiornati via Wi-Fi e solo ExpressLRS 3.3.x supporta questa modalità. L'app compila il firmware con le tue impostazioni in modo da poterlo installare da un PC tramite un adattatore STLink o il pass-through di Betaflight.
- **Scarica file binario.** Salva il file del firmware compilato anziché installarlo direttamente, utile per un'installazione manuale o per verifiche.
- **Esporta script Lua ELRS.** Salva il file `elrs.lua` per radio EdgeTX e OpenTX.
- **Invia report di debug.** Invia informazioni sul dispositivo e log dell'applicazione per contribuire alla risoluzione di un bug. Le frasi di associazione e le password Wi-Fi non vengono mai incluse.

---

## Risoluzione dei problemi

**La Dashboard non riesce a trovare il mio dispositivo.** Assicurati che il telefono sia ancora connesso alla rete Wi-Fi del dispositivo; alcuni telefoni abbandonano le reti prive di accesso a internet. Su Android, ELRS Mobile mantiene il traffico su quella rete Wi-Fi anche in assenza di internet. Tocca **Riprova** o inserisci l'indirizzo IP ricavato dall'icona a forma di ingranaggio (`10.0.0.1` sull'hotspot del dispositivo).

**Il mio Backpack non viene trovato.** Verifica che il telefono si sia connesso alla rete specifica del Backpack (ad esempio **ExpressLRS TX Backpack** anziché **ExpressLRS TX**) e che il Wi-Fi del Backpack sia ancora attivo. Se la connessione è scaduta per timeout, riavvia il Wi-Fi come descritto nella sezione [Aggiornare un Backpack](#aggiornare-un-backpack).

**Non riesco a scaricare il firmware.** Disconnettiti dall'hotspot del dispositivo e utilizza una rete dotata di connessione a internet.

**Il mio dispositivo non risponde più dopo un aggiornamento fallito.** Tieni premuto il pulsante BOOT mentre lo colleghi tramite cavo USB per accedere alla modalità bootloader, quindi ripeti l'aggiornamento utilizzando il [tool Web Flasher di ExpressLRS](https://expresslrs.org/flasher). I dispositivi dotati di Wi-Fi possono anche essere recuperati tenendo premuto il pulsante BOOT per 60 secondi per avviare l'hotspot Wi-Fi. La schermata **Aiuto e supporto** all'interno dell'app contiene questi passaggi, una sezione FAQ e i collegamenti al server Discord di ExpressLRS.

**I miei profili sono scomparsi dopo un aggiornamento.** L'aggiornamento diretto dalla versione v1.0.43 o precedente alla v1.0.45 o successiva non consente di trasferire i profili salvati, le frasi di associazione e le impostazioni Wi-Fi a causa di un aggiornamento della struttura di archiviazione. L'app ti avviserà una sola volta; sarà necessario reinserire i dati nelle Impostazioni.

---

Gli sviluppatori possono verificare il firmware compilato da ELRS Mobile utilizzando gli [strumenti di validazione del firmware](/firmware-validation).

<!-- source_hash: 10d9cc3f7808305916c3a6b90e645851 -->