---
title: "Användarguide"
slug: sv/user_guide
sidebar:
  order: 1
---

ELRS Mobile blixtrar och konfigurerar ExpressLRS-mottagare (RX) och sändare (TX) från din telefon, över Wi-Fi, utan bärbar dator och utan internetanslutning på fältet. Det fungerar med ESP-baserad hårdvara (ESP8285, ESP32, ESP32-C3, ESP32-S3) och ExpressLRS 3.3.x- och 4.x-firmware. Det blixtrar även ExpressLRS Backpacks: TX, VRx, Timer och AAT. Se [Supported Hardware](/supported_hardware) för alla kompatibla enheter.

Arbetsflödet har två halvor: ladda ner firmware medan du har internet och flasha sedan var som helst.

---

## Installation

| Plattform | Var man hittar den |
| :--- | :--- |
| Android | [Google Play](https://play.google.com/store/apps/details?id=io.datarx.elrsmobile) |
| iPhone och iPad | [App Store](https://apps.apple.com/us/app/elrs-mobile/id6760490014) |
| Android, utan Google Play | [Direktnedladdning av APK](https://cdn.elrsmobile.com/ELRS-Mobile-latest.apk), [GitHub Releases](https://github.com/wbhinton/ELRS-Mobile/releases) eller [GitHub Store](https://github.com/OpenHub-Store/Github-Store) |

Butiksversionerna uppdateras via Google Play och App Store. APK-filen för direktnedladdning söker efter en ny version en gång om dagen och erbjuder sig att ladda ner den; du kan också söka när som helst från **Inställningar → Om & Juridiskt → Sök efter uppdateringar**, hoppa över en version eller bli påmind senare. Dina inställningar och profiler behålls när du installerar en uppdatering.

Vill du ha nya funktioner tidigt? Gå med i [Google Play beta](https://play.google.com/apps/testing/io.datarx.elrsmobile) eller [TestFlight beta](https://testflight.apple.com/join/jwU1WrpX).

Vid första start visar appen en kort ansvarsfriskrivning. Att flasha firmware innebär alltid en viss risk för din hårdvara; acceptera detta för att fortsätta.

---

## Snabbstart: Flasha din första enhet

### Steg 1: Ladda ner firmware (hemma)

1. Öppna **Firmware Manager** på instrumentpanelen.
2. Tryck på nedladdningsikonen bredvid den ExpressLRS-version du vill ha. Endast version 3.3.0 och senare visas: de är de första med den enhetliga firmware som ELRS Mobile bygger på.
3. När nedladdningen är klar visas versionen som **Klar för offline-användning**. Firmware och de hårdvarudefinitioner den behöver lagras nu på din telefon.

Ladda ner firmware på ditt hem-Wi-Fi eller mobildata. Du kan inte ladda ner medan din telefon är ansluten till en mottagares eller sändares Wi-Fi-hotspot, eftersom det nätverket inte har något internet.

Firmware Manager har två flikar: **RX/TX** för mottagar- och sändarfirmware, och **Backpack** för [Backpack-firmware](#flasha-en-backpack). Huvudet visar hur många versioner du har lagrat i förhållande till din gräns. Gränsen gäller för varje flik för sig, så nedladdning av en Backpack-utgåva tar aldrig bort mottagarfirmware. Ändra detta under **Inställningar → App & Lagring → Max cachade versioner**, och ta bort versioner du inte längre behöver.

### Steg 2: Anslut till din enhet

1. Slå på din mottagare eller sändare och vänta tills den startar sin Wi-Fi-hotspot. Som standard sker detta 60 sekunder efter uppstart om den inte har anslutit till sin partner. Sändare kan också starta Wi-Fi från ExpressLRS Lua-skriptet på din radio.
2. Anslut till nätverket **ExpressLRS RX** eller **ExpressLRS TX** på din telefon. Lösenordet är `expresslrs`.
3. Öppna ELRS Mobile. Instrumentpanelen hittar enheten automatiskt och visar dess produktnamn, firmwareversion, mål och regleringsdomän.

Om instrumentpanelen visar **Ingen enhet hittades**, tryck på **Försök igen**. Om din enhet är ansluten till ett annat nätverk (till exempel ansluten till ditt hem-Wi-Fi), tryck på kugghjulsikonen på enhetskortet och ange dess IP-adress.

Enheter som kör firmware äldre än 3.1 upptäcks också, så att du kan uppgradera dem till en aktuell utgåva.

### Steg 3: Flasha

1. Tryck på **Flasha enhet** på instrumentpanelen.
2. Kontrollera målet. Appen förhandsväljer det mål som matchar den anslutna enheten när den kan det; annars väljer du Enhetstyp, Enhetsleverantör, Reglering & Frekvens och Enhetsmål.
3. Välj firmwareversion. Versioner som du har ladda ner är märkta med **(Cachad)**. Om hårdvaran behöver en nyare version än den du har, meddelar appen detta och erbjuder sig att ladda ner en kompatibel.
4. Kontrollera firmwarealternativen: flashningsprofil, bindningsfras, Wi-Fi-nätverk och lösenord, regleringsdomän och intervall för automatisk Wi-Fi-aktivering.
5. Tryck på **Flasha**.

Förloppsindikatorn följer varje steg: letar upp och packar upp din nedladdade firmware, bygger den med dina inställningar, laddar upp den och **Skriver till enhet — Vänta** medan enheten installerar den och startar om. När enheten bekräftar ser du **Flashning lyckades! Enheten startar om**, och instrumentpanelen återansluter när den är tillbaka.

---

## Flasha en Backpack

En ExpressLRS Backpack är ett separat Wi-Fi-chip som sitter bredvid en sändare, glasögon, en race-timer eller en antennspårare, med sin egen firmware. ELRS Mobile flashar alla fyra typerna över Backpacks egna Wi-Fi-hotspot, offline, på samma sätt som den flashar mottagare:

| Backpack-typ | Finns i |
| :--- | :--- |
| TX Backpack | Radioapparater och TX-moduler |
| VRx Backpack | FPV-glasögon och videomottagare, såsom HDZero Goggles |
| Timer Backpack | RotorHazard race-timers |
| AAT Backpack | Antennspårare |

Backpack-utgåvor från 1.5.0 och framåt stöds.

### Steg 1: Ladda ner Backpack-firmware (hemma)

Öppna fliken **Backpack** i **Firmware Manager** och tryck på nedladdningsikonen bredvid den Backpack-utgåva du vill ha.

### Steg 2: Starta Backpacks Wi-Fi

Varje Backpack-typ startar sin hotspot på olika sätt. Appen visar också dessa steg: på flashningsskärmen växlar du till **Backpack**, väljer din **Backpack-typ** och trycker på **Hur ansluter jag till min Backpack?**

- **TX Backpack:** Slå på radion med TX-modulen installerad. Öppna **WiFi Connectivity** i ExpressLRS Lua-skriptet och välj **Enable Backpack WiFi**. Anslut till **ExpressLRS TX Backpack**.
- **VRx Backpack:** Slå på glasögonen eller videomottagaren och den radio som dess TX är bunden till. Öppna **WiFi Connectivity** i Lua-skriptet och välj **Enable VRx WiFi**. Anslut till **ExpressLRS VRx Backpack**.
- **Timer Backpack:** När timern är påslagen öppnar du inställningarna för ExpressLRS Backpack-plugin i RotorHazard och väljer **Start Backpack WiFi**. Anslut till **ExpressLRS Timer Backpack**.
- **AAT Backpack:** Slå på spåraren och tryck en gång på knappen på AAT Backpack. Dess skärm visar "Wifi mode". Anslut till **ExpressLRS AAT Backpack**.

Lösenordet är `expresslrs`. Gå tillbaka till ELRS Mobile: den hittar Backpacken automatiskt, och instrumentpanelen visar att en Backpack är ansluten.

:::caution[TX Backpack: anslut till Backpackens nätverk]
En sändare kan starta två hotspots. **ExpressLRS TX** tillhör själva sändaren och kan inte uppdatera Backpacken; anslut till **ExpressLRS TX Backpack**.
:::

### Steg 3: Flasha

1. Tryck på **Flasha enhet** på instrumentpanelen. Omkopplaren **RX/TX | Backpack** högst upp är inställd på **Backpack** när en Backpack är ansluten.
2. Välj Backpack-typ, leverantör och produkt. Om appen kan avgöra vilken Backpack som är ansluten fyller den i dessa åt dig.
3. Välj en nedladdad Backpack-version.
4. Kontrollera alternativen. Din bindningsfras, ditt Wi-Fi-nätverk och lösenord samt intervallet för automatisk Wi-Fi-aktivering från den aktiva flashningsprofilen inbyggs i Backpacks firmware, precis som ExpressLRS Web Flasher gör.
5. Tryck på **Flasha** och vänta på bekräftelsen innan du stänger av strömmen.

---

## Säkerhetskontroller

Appen kontrollerar dina val före flashning och stoppar om något ser fel ut.

:::danger[Inkompatibelt chip]
Firmware för ett chip kan aldrig köras på ett annat (till exempel ESP32-firmware på en ESP8285-mottagare). Appen blockerar flashningen och talar om vilket chip var och en är. Välj ett mål för din enhets chip.
:::

:::caution[Målmatchning felaktig]
Om det valda målet inte matchar den produkt enheten rapporterar kommer du att se **Target Mismatch**. Kontrollera ditt val först. Om du är säker på att det är rätt (till exempel vid återställning efter en misslyckad flash eller byte till en nyare måldefinition), tryck på **Force Flash**.
:::

:::danger[Backpack- eller mottagarfirmware på fel enhet]
Backpack-firmware skulle göra en mottagare eller sändare oanvändbar, och mottagar- eller sändarfirmware skulle göra detsamma med en Backpack. Appen känner igen vilken typ av enhet som är ansluten och vilken Backpack-typ det är, och blockerar firmware som är avsedd för något annat. Anslut till rätt enhets hotspot eller växla inställningen **RX/TX | Backpack**.
:::

:::note[Backpack på fabriksfirmware]
Många Backpacks som fortfarande har sin fabriksfirmware rapporterar ett eget mål namn (en RadioMaster Pockets rapporterar `DUPLETX_TX_BACKPACK`). När appen inte känner igen namnet förklarar den detta i stället för att varna för en felaktig matchning, och ber dig bekräfta din hårdvara innan du flashar.
:::

:::note[Ingen bindningsfras]
Att flasha utan bindningsfras fungerar, men enheten kommer endast att binda med standardfrasen (tom). Appen frågar innan den fortsätter.
:::

:::caution[Flashning ej bekräftad]
Om enheten kopplas bort innan den bekräftar flashningen (den förlorade strömmen, startade om eller Wi-Fi-länken bröts) kan appen inte avgöra om uppdateringen slutfördes. Den visar en bärnstensfärgad varning i stället för att rapportera framgång. Återanslut och kontrollera firmwareversionen på instrumentpanelen; om den inte har ändrats, flasha igen.
:::

---

## Flashningsprofiler

En flashningsprofil sparar en bindningsfras, hem-Wi-Fi-nätverk och lösenord, standardregleringsdomäner och intervall för automatisk Wi-Fi-aktivering under ett namn. Använd en per flotta eller radiouppsättning och växla mellan dem med ett tryck.

Hantera profiler under **Inställningar → Profiler & Nätverk**:

- **Lägg till:** tryck på **+**, skriv ett namn och tryck på **Lägg till**.
- **Byt:** välj en profil från listan **Flashningsprofil**. Den finns också tillgänglig på flashningsskärmen.
- **Redigera:** ändra valfritt fält; den aktiva profilen sparas automatiskt.
- **Ta bort:** markera profilen och tryck på ta bort-ikonen. Du behåller alltid minst en profil.

Bindningsfraser och Wi-Fi-lösenord lagras i din telefons krypterade säkra lagring.

---

## Enhetskonfiguration

Tryck på **Enhetskonfig** på instrumentpanelen för att öppna den anslutna enhetens egna ExpressLRS-inställningssida i appen. Använd den för att ändra Wi-Fi- och bindningsinställningar, modellmatchning, seriell protokoll, PWM-utgångsmappning och andra enhetsalternativ. Appen håller sidan låst till din enhet.

---

## Inställningar

| Sektion | Vad som finns där |
| :--- | :--- |
| Profiler & Nätverk | Flashningsprofiler, bindningsfras, hem-Wi-Fi-nätverk och lösenord, standardregleringsdomäner för 2,4 GHz och sub-GHz |
| App & Lagring | Max cachade versioner (räknas separat för RX/TX- och Backpack-firmware), Firmware Manager, rensa firmware-cachen, appens språk, anonym användningsanalys (på som standard; stäng av med **Dela analys**) |
| Avancerat & Felsökning | Expertläge och dess verktyg (nedan) |
| Om & Juridiskt | Appversion, juridisk information och licens, stöd utvecklingen och **Sök efter uppdateringar** i APK-filen för direktnedladdning |

Ändra appens språk från Inställningar eller språknappen i det övre fältet. ELRS Mobile finns tillgängligt på 18 språk.

---

## Expertläge

Aktivera **Inställningar → Avancerat & Felsökning → Expertläge** för att låsa upp:

- **STM32-mål.** Äldre STM32-baserad hårdvara kan inte flashas över Wi-Fi, och endast ExpressLRS 3.3.x stöder det. Appen bygger firmware med dina inställningar så att du kan flasha den från en PC med en STLink eller Betaflight-passthrough.
- **Ladda ner binärfil.** Spara den byggda firmware-filen i stället för att flasha den, för manuell flashning eller granskning.
- **Exportera ELRS Lua-skript.** Spara `elrs.lua` för EdgeTX- och OpenTX-radioapparater.
- **Skicka felsökningsrapport.** Skicka enhetsinformation och apploggar för att hjälpa till att åtgärda en bugg. Bindningsfraser och Wi-Fi-lösenord inkluderas aldrig.

---

## Felsökning

**Instrumentpanelen kan inte hitta min enhet.** Se till att din telefon fortfarande är ansluten till enhetens Wi-Fi-nätverk; vissa telefoner lämnar nätverk som inte har något internet. På Android håller ELRS Mobile sin trafik på det Wi-Fi-nätverket även utan internet. Tryck på **Försök igen** eller ange IP-adressen från kugghjulsikonen (`10.0.0.1` på enhetens egna hotspot).

**Min Backpack hittas inte.** Kontrollera att din telefon har anslutit till Backpackens egna nätverk (till exempel **ExpressLRS TX Backpack**, inte **ExpressLRS TX**), och att Backpackens Wi-Fi fortfarande är på. Om det tog tid ut, starta Wi-Fi igen enligt beskrivningen i [Flasha en Backpack](#flasha-en-backpack).

**Jag kan inte ladda ner firmware.** Koppla bort från enhetens hotspot och använd ett nätverk med internet.

**Min enhet svarar inte efter en misslyckad flashning.** Håll in BOOT-knappen medan du ansluter den via USB för att gå in i bootloader-läge, och flasha sedan om med [ExpressLRS Web Flasher](https://expresslrs.org/flasher). Wi-Fi-kompatibla enheter kan också återställas genom att hålla in BOOT i 60 sekunder för att starta Wi-Fi-hotspoten. Skärmen **Hjälp & Support** i appen har dessa steg, en FAQ och länkar till ExpressLRS Discord.

**Mina profiler försvann efter uppdatering.** Att uppdatera direkt från v1.0.43 eller äldre till v1.0.45 eller nyare kan inte överföra sparade profiler, bindningsfraser och Wi-Fi-inställningar över en lagringsuppgradering. Appen talar om detta en gång; mata in dem igen i Inställningar.

---

Utvecklare kan verifiera den firmware som ELRS Mobile bygger med [Firmware Validation Tools](/firmware-validation).

<!-- source_hash: 10d9cc3f7808305916c3a6b90e645851 -->