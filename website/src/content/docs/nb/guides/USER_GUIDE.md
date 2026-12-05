---
title: "Brukerhåndbok"
slug: nb/user_guide
sidebar:
  order: 1
---

ELRS Mobile flasher og konfigurerer ExpressLRS-mottakere (RX) og -sendere (TX) fra telefonen din, via Wi-Fi, uten en bærbar datamaskin og uten internettforbindelse i feltet. Den fungerer med ESP-basert maskinvare (ESP8285, ESP32, ESP32-C3, ESP32-S3) og ExpressLRS 3.3.x- og 4.x-fastvare. Den flasher også ExpressLRS Backpacks: TX, VRx, Timer og AAT. Se [Støttet maskinvare](/supported_hardware) for alle kompatible enheter.

Arbeidsflyten har to deler: Last ned fastvare mens du har internett, og flasher deretter hvor som helst.

---

## Installasjon

| Plattform | Hvor du får den |
| :--- | :--- |
| Android | [Google Play](https://play.google.com/store/apps/details?id=io.datarx.elrsmobile) |
| iPhone og iPad | [App Store](https://apps.apple.com/us/app/elrs-mobile/id6760490014) |
| Android, uten Google Play | [Direkte APK-nedlasting](https://cdn.elrsmobile.com/ELRS-Mobile-latest.apk), [GitHub Releases](https://github.com/wbhinton/ELRS-Mobile/releases) eller [GitHub Store](https://github.com/OpenHub-Store/Github-Store) |

Butikkversjonene oppdateres gjennom Google Play og App Store. APK-en for direkte nedlasting sjekker etter en ny versjon en gang om dagen og tilbyr å laste den ned; du kan også sjekke når som helst fra **Innstillinger → Om og juridisk → Se etter oppdateringer**, hoppe over en versjon eller bli påmint senere. Innstillingene og profilene dine beholdes når du installerer en oppdatering.

Vil du ha nye funksjoner tidlig? Bli med i [Google Play-betaen](https://play.google.com/apps/testing/io.datarx.elrsmobile) eller [TestFlight-betaen](https://testflight.apple.com/join/jwU1WrpX).

Ved første oppstart viser appen en kort ansvarsfraskrivelse. Flashing av fastvare medfører alltid en viss risiko for maskinvaren din; godta den for å fortsette.

---

## Hurtigstart: Flashe din første enhet

### Trinn 1: Last ned fastvare (hjemme)

1. På dashbordet åpner du **Fastvarebehandler**.
2. Trykk på nedlastingsikonet ved siden av ExpressLRS-versjonen du vil ha. Bare versjon 3.3.0 og nyere er oppført: de er de første med den enhetlige fastvaren som ELRS Mobile bygger på.
3. Når nedlasting er fullført, viser versjonen **Klar for offlinesbruk**. Fastvaren og maskinvaredefinisjonene den trenger, lagres nå på telefonen din.

Last ned fastvare på ditt Wi-Fi-nettverk hjemme eller mobildata. Du kan ikke laste ned mens telefonen er koblet til et Wi-Fi-hotspot for mottakeren eller senderen, fordi det nettverket ikke har internett.

Fastvarebehandleren har to faneblader: **RX/TX** for mottaker- og senderfastvare, og **Backpack** for [Backpack-fastvare](#flashe-en-backpack). Toppteksten viser hvor mange versjoner du har lagret i forhold til grensen din. Grensen gjelder for hver fane for seg, så nedlasting av en Backpack-utgivelse fjerner aldri mottakerfastvare. Endre det i **Innstillinger → App og lagring → Maks. bufrede versjoner**, og slett versjoner du ikke lenger trenger.

### Trinn 2: Koble til enheten din

1. Slå på mottakeren eller senderen, og vent til den starter sitt Wi-Fi-hotspot. Som standard skjer dette 60 sekunder etter oppstart hvis den ikke har koblet seg til partneren sin. Sendere kan også starte Wi-Fi fra ExpressLRS Lua-skriptet på radioen din.
2. På telefonen din, koble til **ExpressLRS RX**- eller **ExpressLRS TX**-nettverket. Passordet er `expresslrs`.
3. Åpne ELRS Mobile. Dashbordet finner enheten automatisk og viser produktnavn, fastvareversjon, mål og regulatorisk domene.

Hvis dashbordet viser **Ingen enhet funnet**, trykker du på **Prøv igjen**. Hvis enheten din er på et annet nettverk (for eksempel koblet til hjemme-Wi-Fi-en din), trykker du på girikonet på enhetskortet og skriver inn IP-adressen dens.

Enheter som kjører fastvare eldre enn 3.1, oppdages også, slik at du kan oppgradere dem til en aktuell utgivelse.

### Trinn 3: Flashe

1. På dashbordet trykker du på **Flashe enhet**.
2. Sjekk målet (target). Appen forhåndsvelger målet som samsvarer med den tilkoblede enheten når den kan det; ellers velger du enhetstype, enhetsleverandør, regelverk og frekvens, og enhetsmål.
3. Velg fastvareversjon. Versjoner du har lastet ned, er merket **(Bufret)**. Hvis maskinvaren trenger en nyere versjon enn den du har, sier appen fra og tilbyr å laste ned en kompatibel enhet.
4. Sjekk fastvarealternativene: flasheprofil, tilknytningsfrase (binding phrase), Wi-Fi-nettverk og passord, regulatorisk domene og intervall for automatisk påslåing av Wi-Fi.
5. Trykk på **Flashe**.

Fremdriftslinjen følger hvert trinn: finne og pakke ut den nedlastede fastvaren, bygge den med innstillingene dine, laste den opp, og **Skriver til enhet — Vennligst vent** mens enheten installerer den og starter på nytt. Når enheten bekrefter, vil du se **Flashing vellykket! Enheten starter på nytt**, og dashbordet kobler seg til igjen når den er tilbake.

---

## Flashe en Backpack

En ExpressLRS Backpack er en separat Wi-Fi-brikke som sitter ved siden av en sender, briller, et racetimer eller en antennesporer, med sin egen fastvare. ELRS Mobile flasher alle fire typer over Backpacks eget Wi-Fi-hotspot, offline, på samme måte som den flasher mottakere:

| Backpack-type | Finnes i |
| :--- | :--- |
| TX Backpack | Radioer og TX-moduler |
| VRx Backpack | FPV-briller og videomottakere, som HDZero Goggles |
| Timer Backpack | RotorHazard-racetimere |
| AAT Backpack | Antennesporere |

Backpack-utgivelser fra 1.5.0 og utover støttes.

### Trinn 1: Last ned Backpack-fastvare (hjemme)

I **Fastvarebehandler**, åpne **Backpack**-fanen og trykk på nedlastingsikonet ved siden av Backpack-utgivelsen du vil ha.

### Trinn 2: Start Backpacks Wi-Fi

Hver Backpack-type starter sin hotspot på forskjellige måter. Appen viser disse trinnene også: på flasheskjermen bytter du til **Backpack**, velger din **Backpack-type** og trykker på **Hvordan kobler jeg til min Backpack?**

- **TX Backpack:** Slå på radioen med TX-modulen installert. I ExpressLRS Lua-skriptet åpner du **WiFi Connectivity** og velger **Enable Backpack WiFi**. Koble til **ExpressLRS TX Backpack**.
- **VRx Backpack:** Slå på brillene eller videomottakeren, og radioen hvis TX den er bundet til. I Lua-skriptet åpner du **WiFi Connectivity** og velger **Enable VRx WiFi**. Koble til **ExpressLRS VRx Backpack**.
- **Timer Backpack:** Med timeren slått på, åpner du innstillingene for ExpressLRS Backpack-pluginen i RotorHazard og velger **Start Backpack WiFi**. Koble til **ExpressLRS Timer Backpack**.
- **AAT Backpack:** Slå på trackeren og trykk én gang på knappen på AAT Backpack. Skjermen viser «Wifi mode». Koble til **ExpressLRS AAT Backpack**.

Passordet er `expresslrs`. Gå tilbake til ELRS Mobile: den finner Backpack automatisk, og dashbordet viser at en Backpack er tilkoblet.

:::caution[TX Backpack: koble til Backpacks nettverk]
En sender kan starte to hotspots. **ExpressLRS TX** tilhører selve senderen og kan ikke oppdatere Backpack; koble til **ExpressLRS TX Backpack**.
:::

### Trinn 3: Flashe

1. På dashbordet trykker du på **Flashe enhet**. **RX/TX | Backpack**-bryteren øverst er satt til **Backpack** når en Backpack er tilkoblet.
2. Velg Backpack-type, leverandør og produkt. Hvis appen kan se hvilken Backpack som er tilkoblet, fyller den ut disse for deg.
3. Velg en nedlastet Backpack-versjon.
4. Sjekk alternativene. Din tilknytningsfrase, Wi-Fi-nettverk og passord, og intervall for automatisk påslåing av Wi-Fi fra den aktive flasheprofilen bakes inn i Backpack-fastvaren, slik ExpressLRS Web Flasher gjør.
5. Trykk på **Flashe** og vent på bekreftelsen før du slår av strømmen.

---

## Sikkerhetskontroller

Appen sjekker valgene dine før flashing og stopper hvis noe ser feil ut.

:::danger[Inkompatibel brikke]
Fastvare for én brikke kan aldri kjøre på en annen (for eksempel ESP32-fastvare på en ESP8285-mottaker). Appen blokkerer flashingen og forteller deg hvilken brikke hver enkelt er. Velg et mål for enhetens brikke.
:::

:::caution[Målavvik (Target mismatch)]
Hvis det valgte målet ikke samsvarer med produktet enheten rapporterer, vil du se **Målavvik**. Sjekk valget ditt først. Hvis du er sikker på at det riktig (for eksempel gjenoppretting etter en feilaktig flashing eller bytte til en nyere måldefinisjon), trykker du på **Tving flashing**.
:::

:::danger[Backpack- eller mottakerfastvare på feil enhet]
Backpack-fastvare ville gjort en mottaker eller sender ubrukelig, og mottaker- eller senderfastvare ville gjort det samme med en Backpack. Appen gjenkjenner hvilken type enhet som er tilkoblet, og hvilken Backpack-type, og blokkerer fastvare ment for noe annet. Koble til riktig enhets hotspot, eller endre **RX/TX | Backpack**-innstillingen.
:::

:::note[Backpack på fabrikkfastvare]
Mange Backpacks som fremdeles er på sin fabrikkfastvare, rapporterer et målnavn for seg selv (en RadioMaster Pocket-en rapporterer `DUPLETX_TX_BACKPACK`). Når appen ikke gjenkjenner navnet, forklarer den dette i stedet for å advare om et avvik, og ber deg bekrefte maskinvaren din før flashing.
:::

:::note[Ingen tilknytningsfrase]
Flashing uten en tilknytningsfrase fungerer, men enheten vil bare knyttes til ved hjelp av standardfrasen (tom). Appen spør før den fortsetter.
:::

:::caution[Flashing ikke bekreftet]
Hvis enheten kobles fra før den bekrefter flashingen (den mistet strømmen, startet på nytt eller Wi-Fi-forbindelsen falt ut), kan ikke appen si om oppdateringen ble fullført. Den viser en gul advarsel i stedet for å rapportere suksess. Koble til igjen og sjekk fastvareversjonen på dashbordet; hvis den ikke har endret seg, flasher du på nytt.
:::

---

## Flasheprofiler

En flasheprofil lagrer en tilknytningsfrase, Wi-Fi-nettverk og passord hjemme, standard regulatoriske domener og intervall for automatisk påslåing av Wi-Fi under et navn. Bruk én per flåte eller radiosett, og bytt mellom dem med ett trykk.

Administrer profiler i **Innstillinger → Profiler og nettverk**:

- **Legg til:** trykk på **+**, skriv inn et navn, og trykk på **Legg til**.
- **Bytt:** velg en profil fra listen **Flasheprofil**. Den er også tilgjengelig på flasheskjermen.
- **Rediger:** endre et hvilket som helst felt; den aktive profilen lagres automatisk.
- **Slett:** velg profilen og trykk på sletteikonet. Du beholder alltid minst én profil.

Tilknytningsfraser og Wi-Fi-passord lagres i telefonens krypterte sikre lagring.

---

## Enhetskonfigurasjon

På dashbordet trykker du på **Enhetskonfigurasjon** for å åpne den tilkoblede enhetens egne ExpressLRS-innstillingsside inne i appen. Bruk den til å endre Wi-Fi- og tilknytningsinnstillinger, modelltilpasning (model match), serielprotokoll, PWM-utgangskartlegging og andre enhetsalternativer. Appen holder siden låst til enheten din.

---

## Innstillinger

| Seksjon | Hva som finnes der |
| :--- | :--- |
| Profiler og nettverk | Flasheprofiler, tilknytningsfrase, Wi-Fi-nettverk og passord hjemme, standard 2,4 GHz- og sub-GHz-reguleringdomener |
| App og lagring | Maks. bufrede versjoner (telt separat for RX/TX- og Backpack-fastvare), Fastvarebehandler, tøm fastvarebufferen, app-språk, anonym bruksanalyse (på som standard; slå av med **Del analyse**) |
| Avansert og feilsøking | Ekspertmodus og dens verktøy (nedenfor) |
| Om og juridisk | Appversjon, juridisk merknad og lisens, støtt utvikling, og **Se etter oppdateringer** i APK-en for direkte nedlasting |

Endre app-språket fra Innstillinger eller språkknappen i topplinjen. ELRS Mobile er tilgjengelig på 18 språk.

---

## Ekspertmodus

Slå på **Innstillinger → Avansert og feilsøking → Ekspertmodus** for å låse opp:

- **STM32-mål.** Eldre STM32-basert maskinvare kan ikke flashe over Wi-Fi, og bare ExpressLRS 3.3.x støtter det. Appen bygger fastvaren med innstillingene dine slik at du kan flashe den fra en PC med en STLink- eller Betaflight-gjennomgang (passthrough).
- **Last ned binærfil.** Lagre den bygde fastvarefilen i stedet for å flashe den, for manuell flashing eller revisjon.
- **Eksporter ELRS Lua-skript.** Lagre `elrs.lua` for EdgeTX- og OpenTX-radioer.
- **Send inn feilsøkingsrapport.** Send enhetsinformasjon og app-logger for å hjelpe med å fikse en feil. Tilknytningsfraser og Wi-Fi-passord inkluderes aldri.

---

## Feilsøking

**Dashbordet finner ikke enheten min.** Kontroller at telefonen din fremdeles er koblet til enhetens Wi-Fi-nettverk; noen telefoner forlater nettverk som ikke har internett. På Android holder ELRS Mobile trafikken sin på det Wi-Fi-nettverket selv uten internett. Trykk på **Prøv igjen**, eller skriv inn IP-adressen fra girikonet (`10.0.0.1` på enhetens eget hotspot).

**Min Backpack blir ikke funnet.** Kontroller at telefonen din koblet til Backpacks eget nettverk (for eksempel **ExpressLRS TX Backpack**, ikke **ExpressLRS TX**), og at Backpacks Wi-Fi fremdeles er på. Hvis den tidsavbrøt, starter du Wi-Fi på nytt som beskrevet i [Flashe en Backpack](#flashe-en-backpack).

**Jeg kan ikke laste ned fastvare.** Koble fra enhetens hotspot og bruk et nettverk med internett.

**Enheten min svarer ikke etter en mislykkede flashing.** Hold inne BOOT-knappen mens du plugger den inn via USB for å gå inn i oppstartslastermodus (bootloader), og flashe deretter på nytt med [ExpressLRS Web Flasher](https://expresslrs.org/flasher). Wi-Fi-kompatible enheter kan også gjenopprettes ved å holde BOOT inne i 60 sekunder for å starte Wi-Fi-hotspotet. **Hjelp og støtte**-skjermen i appen har disse trinnene, en FAQ og lenker til ExpressLRS Discord.

**Profilene mine forsvant etter oppdatering.** Oppdatering direkte fra v1.0.43 eller eldre til v1.0.45 eller nyere kan ikke overføre lagrede profiler, tilknytningsfraser og Wi-Fi-innstillinger på tvers av en lagringsoppgradering. Appen forteller deg det én gang; skriv dem inn igjen i Innstillinger.

---

Utviklere kan bekrefte fastvaren ELRS Mobile bygger med [Firmware Validation Tools](/firmware-validation).

<!-- source_hash: 10d9cc3f7808305916c3a6b90e645851 -->