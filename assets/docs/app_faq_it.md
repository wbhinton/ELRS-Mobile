# Guida

## Fase 1: Memorizzazione della cache del Firmware
1. **Connettiti a Internet:** Assicurati che il tuo telefono sia connesso a internet (ad es. Wi-Fi domestico o rete mobile).
2. **Apri il Firmware Manager:** Vai su Firmware Manager nell'applicazione.
3. **Scarica la Release:** Tocca l'icona di download accanto alla release di ExpressLRS desiderata. Questo memorizza in modo sicuro nella cache del tuo telefono i target di firmware e le definizioni hardware richieste per l'uso offline al 100%.
4. **Firmware del Backpack:** Per aggiornare un Backpack, apri la scheda **Backpack** nel Firmware Manager e scarica una release del Backpack nello stesso modo.

## Fase 2: Connessione al Dispositivo
1. **Accendi il Dispositivo:** Accendi il tuo Ricevitore (RX) o Trasmettitore (TX) ExpressLRS.
2. **Attendi l'Hotspot:** Attendi che il dispositivo entri in modalità Wi-Fi Hotspot (indicato da un LED lampeggiante rapido).
3. **Connettiti all'Hotspot:** Connetti il Wi-Fi del tuo telefono alla rete `ExpressLRS RX` o `ExpressLRS TX` usando la password `expresslrs`.
* **Nota:** ELRS Mobile gestisce nativamente il routing forzato, assicurando che il tuo telefono non passi silenziosamente al 5G/LTE.

## Fase 3: Flash del Firmware
1. **Vai su Flash Device:** Dalla Dashboard principale, seleziona **Flash Device**.
2. **Selezione del Target:** Usa i menu a tendina a cascata per selezionare il produttore e lo specifico target hardware.
3. **Selezione della Versione:** Scegli una versione firmware disponibile dal tuo repository offline.
4. **Configurazione e Profili:** Scegli o crea un **Flashing Profile** (ad es. "My Quads", "Race Spec") per caricare le tue credenziali personalizzate. L'applicazione memorizza permanentemente il Wi-Fi SSID, la Password Wi-Fi, la Binding Phrase, il Dominio Normativo (Regulatory Domain) e gli intervalli di Auto-On in questi profili denominati, così non dovrai reinserirli quando passi da una configurazione all'altra.
5. **Compila e Flash (Build & Flash):** Tocca **FLASH**. Il sistema applica le patch al file binario con le tue credenziali locali e lo carica.
* **Fondamentale:** Attendi sempre la conferma di successo e che il LED del dispositivo riprenda a lampeggiare prima di scollegarlo!

## Flash di un Backpack
1. **Scarica il Firmware del Backpack:** Mentre sei online, scarica una release del Backpack (1.5.0 o successiva) dalla scheda **Backpack** del Firmware Manager.
2. **Avvia il Wi-Fi del Backpack:** Ogni tipo di Backpack avvia il suo hotspot in modo diverso. Nella schermata Flash, passa a **Backpack**, seleziona il tuo **Backpack Type** e tocca **How do I connect to my Backpack?** per visualizzare i passaggi.
3. **Collegati all'Hotspot del Backpack:** Connetti il tuo telefono alla rete del Backpack (ad esempio `ExpressLRS TX Backpack`) con la password `expresslrs`. L'app trova il Backpack e commuta la schermata Flash in modalità Backpack.
4. **Seleziona Target e Versione:** Scegli il produttore e il prodotto del tuo Backpack e una versione scaricata del Backpack.
5. **Flash:** Tocca **FLASH**. La tua binding phrase, la rete Wi-Fi con relativa password e l'intervallo di auto-accensione Wi-Fi del profilo attivo vengono integrati nel firmware del Backpack, proprio come fa l'ExpressLRS Web Flasher.

---

# FAQ

## Ho bisogno di una connessione internet o di un servizio cellulare per installare il firmware?
No. ELRS Mobile offre il **Flash Offline al 100%**. Finché hai precedentemente scaricato la versione del firmware tramite il Firmware Manager mentre eri connesso al Wi-Fi domestico, l'app può assemblare dinamicamente e installare il firmware completamente offline.

## Posso aggiornare il mio ExpressLRS Backpack con ELRS Mobile?
Sì. ELRS Mobile aggiorna tutti e quattro i tipi di Backpack tramite Wi-Fi: **TX Backpacks** (integrati in molte radio e moduli TX), **VRx Backpacks** (visori e ricevitori video, come gli HDZero Goggles), **Timer Backpacks** (cronometri per gare RotorHazard) e **AAT Backpacks** (antenna tracker). Le release del Backpack dalla 1.5.0 in poi sono supportate e, proprio come il firmware dei ricevitori, possono essere scaricate a casa e installate offline al campo di volo.

## Come metto il mio Backpack in modalità Wi-Fi?
Ogni Backpack si collega al proprio hotspot con la password `expresslrs`:
* **TX Backpack:** Nello script Lua di ExpressLRS sulla tua radio, apri **WiFi Connectivity** e seleziona **Enable Backpack WiFi**. Connettiti a `ExpressLRS TX Backpack`.
* **VRx Backpack:** Con i visori o il ricevitore video accesi e associati (bound) al tuo TX, apri **WiFi Connectivity** nello script Lua e seleziona **Enable VRx WiFi**. Connettiti a `ExpressLRS VRx Backpack`.
* **Timer Backpack:** In RotorHazard, apri le impostazioni del plugin ExpressLRS Backpack e seleziona **Start Backpack WiFi**. Connettiti a `ExpressLRS Timer Backpack`.
* **AAT Backpack:** Premi il pulsante sul Backpack AAT una volta, finché lo schermo non mostra "Wifi mode". Connettiti a `ExpressLRS AAT Backpack`.

**Nota:** Per un TX Backpack, non connetterti a `ExpressLRS TX`. Quella rete appartiene al trasmettitore stesso e non può aggiornare il Backpack.

## L'app dice che il mio dispositivo non è un Backpack (o non è un ricevitore/trasmettitore).
Un Backpack è un chip Wi-Fi separato con il proprio firmware. Il firmware di un Backpack lascerebbe inutilizzabile un ricevitore o un trasmettitore, e il firmware di un ricevitore/trasmettitore farebbe lo stesso a un Backpack, quindi l'app rifiuta di inviare l'uno o l'altro al dispositivo sbagliato. Verifica inoltre che il firmware corrispondi al tipo di Backpack connesso. Assicurati che il tuo telefono sia connesso all'hotspot corretto e che l'interruttore **RX/TX | Backpack** e il Backpack Type corrispondano al dispositivo che stai aggiornando.

## Il mio Backpack segnala un nome di target che l'app non riconosce.
Molti Backpack ancora con il firmware di fabbrica restituiscono un nome di target proprio, quindi questo è comune al primo flash. L'app ti chiede di confermare invece di bloccare l'aggiornamento. Controlla che il produttore e il prodotto selezionati corrispondano al tuo vero hardware, quindi procedi.

## Cosa sono i Flashing Profiles e come si usano?
I Flashing Profiles ti consentono di salvare e alternare più configurazioni di flash (ad es. "My Quads", "Stock / Factory Reset", "Race Spec"). Ogni profilo memorizza in modo sicuro la propria binding phrase, l'SSID Wi-Fi, la password Wi-Fi, i domini normativi e l'intervallo di auto-accensione Wi-Fi.

Per usarli:
1. Tocca l'icona **+** (Aggiungi) accanto al menu a tendina "Flashing Profile" nella scheda **Configuration Options**.
2. Dai un nome al tuo nuovo profilo e personalizza le impostazioni. Le modifiche vengono salvate automaticamente all'istante.
3. Seleziona qualsiasi profilo dal menu a tendina per scambiare automaticamente tutti i parametri.
4. Per eliminare un profilo, selezionalo e tocca l'icona del cestino/eliminazione (è necessario avere almeno due profil per poterne eliminare uno).

## Ricevo un errore di "Spazio insufficiente" ("Not enough space") quando aggiorno il mio ricevitore ESP8285.
I chip ESP8285 (come quelli presenti su molte schede AIO) hanno solo 1MB di memoria fisica totale. L'aggiornamento diretto a una major release (come dalla 3.x alla 4.x) tramite Wi-Fi può esaurire lo spazio della doppia partizione perché il file in arrivo è troppo grande per essere estratto insieme al firmware attualmente in esecuzione.

**Come risolverlo:** Per prima cosa, installa sul tuo ricevitore una versione intermedia (come la **3.6.3**). Una volta eseguito il firmware più leggero 3.6.3, avrai abbastanza spazio di partizione per installare con successo il target 4.0 desiderato. In alternativa, abilita **Expert Mode** nelle Impostazioni, salva il file binario compilato localmente ed eseguine il flash manualmente tramite una connessione cablata Betaflight Passthrough.

## Dove trovo lo script ExpressLRS Lua per la mia radio?
ELRS Mobile include lo script Lua universale indipendente dalla versione direttamente integrato! Per ottenerlo:
1. Vai su **Settings** e attiva **Expert Mode**.
2. Tocca **Export ELRS Lua Script**.
3. Questo salverà `elrs.lua` direttamente nella memoria locale del tuo telefono. Accendi la tua radio e collegala al telefono tramite USB, assicurati di selezionare la modalità "USB Storage" sulla tua radio e trasferisci il file nella tua cartella `SCRIPTS/TOOLS` usando il file manager del tuo telefono.

**Nota:** Devi eliminare qualsiasi versione precedente dello script elrs.lua (ad es. elrs_v2.lua, elrs_v3.lua, ecc.) dalla scheda SD della tua radio prima di usare il nuovo script.

## Cosa succede se un flash fallisce e il mio dispositivo non risponde più?
Se il tuo dispositivo non risponde dopo un aggiornamento fallito, puoi ripristinarlo facilmente:
1. Tieni premuto il pulsante BOOT sul dispositivo mentre lo colleghi tramite USB per entrare in modalità bootloader.
2. Usa un computer e l'ExpressLRS Web Flasher per reinstallare il firmware sul dispositivo tramite una connessione cablata USB/UART.
3. Per i dispositivi con funzionalità Wi-Fi, puoi anche tenere premuto il pulsante BOOT.

**Nota:** C'è un collegamento video nella scheda Risorse che mostra come farlo.

## Posso salvare il file del firmware sul mio telefono senza installarlo?
Sì. Andando in **Settings** e abilitando **Expert Mode**, sblocchi la possibilità di salvare il file binario del firmware assemblato direttamente nella memoria locale del tuo dispositivo mobile invece di installarlo immediatamente Over-The-Air (OTA).

Questo è particolarmente utile se desideri aggiornare il dispositivo manualmente utilizzando un programmatore hardware dedicato (come un adattatore STLink o FTDI).

## Ricevo un errore "Target Mismatch". Cosa devo fare?
Un errore di mancata corrispondenza del target (target mismatch) si verifica quando il target hardware selezionato nell'app non corrisponde al target del firmware attualmente in esecuzione sul dispositivo.

Per prevenire danni accidentali, l'app ti avviserà se viene rilevata una mancata corrispondenza. Tuttavia, se sei sicuro che il target selezionato sia corretto (ad esempio, se stai convertendo un dispositivo in una variante di firmware diversa o correggendo un precedente flash errato), puoi toccare **FORCE FLASH** nella finestra di dialogo di errore per ignorare il controllo e procedere con l'aggiornamento.

<!-- source_hash: b979e04d58b9307fc2389f7a85824aee -->