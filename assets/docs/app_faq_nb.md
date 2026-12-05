# Gjennomgang

## Fase 1: Mellomlagring av fastvare (Caching)
1. **Koble til internett:** Sørg for at telefonen din er koblet til internett (f.eks. hjemme-Wi-Fi eller mobilnettverk).
2. **Åpne Firmware Manager:** Gå til Firmware Manager i appen.
3. **Last ned utgivelse:** Trykk på nedlastingsikonet ved siden av din ønskede ExpressLRS-utgivelse. Dette lagrer de nødvendige fastvaremålene og maskinvaredefinisjonene trygt på telefonen din for 100 % offline bruk.
4. **Backpack-fastvare:** For å oppdatere en Backpack, åpne **Backpack**-fanen i Firmware Manager og last ned en Backpack-utgivelse på samme måte.

## Fase 2: Koble til enheten din
1. **Slå på enheten:** Slå på din ExpressLRS Receiver (RX) eller Transmitter (TX).
2. **Vent på hotspot:** Vent til enheten går inn i Wi-Fi Hotspot-modus (indikert av en LED som blinker raskt).
3. **Koble til hotspot:** Koble telefonens Wi-Fi til `ExpressLRS RX`- eller `ExpressLRS TX`-nettverket med passordet `expresslrs`.
* **Merk:** ELRS Mobile håndterer tvungen ruting automatisk, noe som sikrer at telefonen din ikke i stillhet bytter tilbake til 5G/LTE.

## Fase 3: Flashing av fastvare
1. **Gå til Flash Device:** Fra hoveddashbordet velger du **Flash Device**.
2. **Valg av mål (Target):** Bruk rullemenyene til å velge leverandør og spesifikk maskinvaretarget.
3. **Valg av versjon:** Velg en tilgjengelig fastvareversjon fra ditt offline-lager.
4. **Konfigurasjon og profiler:** Velg eller opprett en **Flashing Profile** (f.eks. "Mine quads", "Race Spec") for å laste inn dine egne innstillinger. Appen lagrer Wi-Fi SSID, Wi-Fi-passord, bindingsfrase (Binding Phrase), reguleringsdomene (Regulatory Domain) og auto-på-intervaller i disse navngitte profilene, slik at du slipper å skrive dem inn på nytt når du bytter mellom forskjellige oppsett.
5. **Bygg og flash:** Trykk på **FLASH**. Systemet oppdaterer binærfilen med dine lokale påloggingsinformasjoner og laster den opp.
* **Viktig:** Vent alltid på vellykket bekreftelse og på at LED-lampen på enheten begynner å blinke igjen før du trekker ut strømmen!

## Flashe en Backpack
1. **Last ned Backpack-fastvare:** Mens du er tilkoblet internett, last ned en Backpack-utgivelse (1.5.0 eller nyere) fra **Backpack**-fanen i Firmware Manager.
2. **Start Backpacks Wi-Fi:** Hver Backpack-type starter sin hotspot på forskjellige måter. På Flash-skjermen, bytt til **Backpack**, velg din **Backpack Type**, og trykk på **How do I connect to my Backpack?** for å se trinnene.
3. **Koble til Backpacks hotspot:** Koble telefonen til Backpacks eget nettverk (for eksempel `ExpressLRS TX Backpack`) med passordet `expresslrs`. Appen finner Backpacken og bytter Flash-skjermen til Backpack-modus.
4. **Velg mål og versjon:** Velg leverandør og produkt for din Backpack, samt en nedlastet Backpack-versjon.
5. **Flash:** Trykk på **FLASH**. Bindingsfrasen din, Wi-Fi-nettverk og passord, samt Wi-Fi auto-på-intervallet fra den aktive profilen bakes inn i Backpack-fastvaren, akkurat som med ExpressLRS Web Flasher.

---

# FAQ

## Trenger jeg internettforbindelse eller mobildata for å flashe fastvare?
Nei. ELRS Mobile har støtte for **100 % offline flashing**. Så lenge du tidligere har lastet ned fastvareversjonen via Firmware Manager mens du var på hjemme-Wi-Fi, kan appen dynamisk sette sammen og flashe fastvaren helt uten internett.

## Kan jeg flashe min ExpressLRS Backpack med ELRS Mobile?
Ja. ELRS Mobile flasher alle fire Backpack-typene over Wi-Fi: **TX Backpacks** (innebygd i mange radioer og TX-moduler), **VRx Backpacks** (briller og videomottakere, som f.eks. HDZero Goggles), **Timer Backpacks** (RotorHazard-tidtakere) og **AAT Backpacks** (antennesporere). Backpack-utgivelser fra 1.5.0 og utover støttes, og i likhet med mottakerfastvare kan de lastes ned hjemme og flashes offline ute i feltet.

## Hvordan setter jeg Backpacken i Wi-Fi-modus?
Hver Backpack kobler seg til sin egen hotspot med passordet `expresslrs`:
* **TX Backpack:** I ExpressLRS Lua-skriptet på radioen din, åpne **WiFi Connectivity** og velg **Enable Backpack WiFi**. Koble til `ExpressLRS TX Backpack`.
* **VRx Backpack:** Med brillene eller videomottakeren påslått og bundet til din TX, åpne **WiFi Connectivity** i Lua-skriptet og velg **Enable VRx WiFi**. Koble til `ExpressLRS VRx Backpack`.
* **Timer Backpack:** I RotorHazard, åpne innstillingene for ExpressLRS Backpack-pluginen og velg **Start Backpack WiFi**. Koble til `ExpressLRS Timer Backpack`.
* **AAT Backpack:** Trykk på knappen på AAT Backpack én gang til skjermen viser "Wifi mode". Koble til `ExpressLRS AAT Backpack`.

**Merk:** For en TX Backpack, ikke koble til `ExpressLRS TX`. Det nettverket tilhører selve senderen, og det kan ikke oppdatere Backpacken.

## Appen sier at enheten min ikke er en Backpack (eller ikke en mottaker/sender).
En Backpack er en separat Wi-Fi-brikke med sin egen fastvare. Backpack-fastvare ville gjort en mottaker eller sender ubrukelig, og mottaker-/senderfastvare ville gjort det samme med en Backpack, så appen nekter å sende noen av delene til feil enhet. Den sjekker også at fastvaren er tilpasset den tilkoblede Backpack-typen. Sørg for at telefonen din er koblet til riktig hotspot, og at **RX/TX | Backpack**-bryteren og Backpack-typen samsvarer med enheten du flasher.

## Backpacken min rapporterer et målnavn (target name) som appen ikke kjenner igjen.
Mange Backpacks som fremdeles har fabrikkfastvaren rapporterer sitt eget unike målnavn, så dette er vanlig ved første flashing. Appen ber deg bekrefte i stedet for å blokkere flashingen. Sjekk at leverandøren og produktet du valgte stemmer med maskinvaren din, og fortsett deretter.

## Hva er Flashing Profiles og hvordan bruker jeg dem?
Flashing Profiles lar deg lagre og bytte mellom flere flashing-konfigurasjoner (f.eks. "Mine quads", "Stock / Factory Reset", "Race Spec"). Hver profil lagrer sin egen bindingsfrase, Wi-Fi SSID, Wi-Fi-passord, reguleringsdomener og Wi-Fi auto-på-intervall på en sikker måte.

Slik bruker du dem:
1. Trykk på **+** (Legg til)-ikonet ved siden av "Flashing Profile"-rullemenyen i **Configuration Options**-kortet.
2. Gi den nye profilen et navn og tilpass innstillingene. Endringer lagres automatisk med en gang.
3. Velg en hvilken som helst profil fra rullemenyen for å automatisk bytte alle parametere.
4. For å slette en profil, velg den og trykk på søppelbøtte-/sletteikonet (du må ha minst to profiler for å kunne slette en).

## Jeg får en "Not enough space"-feilmelding når jeg flasher min ESP8285-mottaker.
ESP8285-brikker (som finnes på mange AIO-kort) har bare 1 MB fysisk lagringsplass totalt. Å oppdatere direkte til en større versjon (som fra 3.x til 4.x) over Wi-Fi kan føre til at man går tom for plass på de doble partisjonene fordi den innkommende filen er for stor til å pakkes ut ved siden av den kjørende fastvaren.

**Slik løser du det:** Først flasher du mottakeren din til en mellomliggende versjon (som **3.6.3**). Når den kjører den slankere 3.6.3-fastvaren, vil du ha nok partisjonsplass til å flashe til din ønskede 4.0-target. Alternativt kan du aktivere **Expert Mode** i Innstillinger, lagre den bygde binærfilen lokalt, og flashe den manuelt via en kablet Betaflight Passthrough-tilkobling.

## Hvor finner jeg ExpressLRS Lua-skriptet for radioen min?
ELRS Mobile kommer med det universelle, versjonsuavhengige Lua-skriptet innebygd! Slik får du tak i det:
1. Gå til **Settings** og slå på **Expert Mode**.
2. Trykk på **Export ELRS Lua Script**.
3. Dette lagrer `elrs.lua` direkte på telefonens lokale lagring. Slå på radioen din og koble den til telefonen via USB. Sørg for å velge "USB Storage"-modus på radioen din og overfør filen til `SCRIPTS/TOOLS`-mappen ved hjelp av telefonens filbehandler.

**Merk:** Du må slette alle tidligere versjoner av elrs.lua-skriptet (f.eks. elrs_v2.lua, elrs_v3.lua osv.) fra radioens SD-kort før du bruker det nye skriptet.

## Hva om en flashing mislykkes og enheten min slutter å reagere?
Hvis enheten din ikke reagerer etter en mislykket flashing, kan du enkelt gjenopprette den:
1. Hold BOOT-knappen på enheten mens du kobler den til via USB for å gå inn i oppstartslastermodus (bootloader mode).
2. Bruk en datamaskin og ELRS Web Flasher til å flashe enheten på nytt over en kablet USB/UART-tilkobling.
3. For enheter med Wi-Fi-støtte kan du også holde BOOT-knappen inne...

**Merk:** Det er en videolinker på Ressurser-fanen (Resources Tab) som viser hvordan du gjør dette.

## Kan jeg lagre fastvarefilen på telefonen min uten å flashe den?
Ja. Ved å gå inn i **Settings** og aktivere **Expert Mode**, låser du opp muligheten til å lagre den ferdigbyggede fastvare-binærfilen direkte til mobilenhetens lokale lagring i stedet for å flashe den trådløst (OTA) umiddelbart.

Dette er spesielt nyttig hvis du vil flashe enheten manuelt ved hjelp av en dedikert maskinvareprogrammert (som en STLink- eller FTDI-adapter).

## Jeg får en "Target Mismatch"-feilmelding. Hva bør jeg gjøre?
En target mismatch-feil oppstår når maskinvaremålet du valgte i appen ikke stemmer overens med målet til fastvaren som kjører på enheten fra før.

For å forhindre utilsiktet skade vil appen advare deg hvis det oppdages et avvik. Men hvis du er sikker på at det valgte målet er riktig (for eksempel hvis du konverterer en enhet til en annen fastvarevariant eller retter opp en tidligere feilaktig flashing), kan du trykke på **FORCE FLASH** i dialogboksen for å overstyre sjekken og fortsette med flashingen.

<!-- source_hash: b979e04d58b9307fc2389f7a85824aee -->