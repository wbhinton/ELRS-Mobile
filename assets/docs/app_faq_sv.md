# Genomgång

## Fas 1: Mellanlagra (cachelagra) firmware
1. **Anslut till internet:** Se till att din telefon är ansluten till internet (t.ex. hemmets wifi eller mobilnätverk).
2. **Öppna Firmware Manager:** Gå till Firmware Manager i appen.
3. **Ladda ner version:** Tryck på nedladdningsikonen bredvid önskad ExpressLRS-version. Detta lagrar de nödvändiga firmware-målen och hårdvarudefinitionerna säkert på din telefon för 100 % offline-användning.
4. **Backpack-firmware:** För att flasha en Backpack öppnar du fliken **Backpack** i Firmware Manager och laddar ner en Backpack-version på samma sätt.

## Fas 2: Ansluta till din enhet
1. **Slå på enheten:** Slå på din ExpressLRS-mottagare (RX) eller sändare (TX).
2. **Vänta på hotspot:** Vänta tills enheten går in i Wi-Fi Hotspot Mode (indikeras av en LED-lampa som blinkar snabbt).
3. **Anslut till hotspot:** Anslut telefonens wifi till nätverket `ExpressLRS RX` eller `ExpressLRS TX` med lösenordet `expresslrs`.
* **Obs:** ELRS Mobile hanterar tvingad routning internt, vilket säkerställer att din telefon inte i tysthet växlar tillbaka till 5G/LTE.

## Fas 3: Flasha firmware
1. **Gå till Flash Device:** Välj **Flash Device** från huvudpanelen.
2. **Val av mål:** Använd de fallande menyerna för att välja tillverkare och specifikt hårdvarumål.
3. **Versionsval:** Välj en tillgänglig firmware-version från ditt offlinerepoteor.
4. **Konfiguration och profiler:** Välj eller skapa en **Flashing Profile** (t.ex. "Mina Quads", "Race Spec") för att läsa in dina anpassade inloggningsuppgifter. Appen sparar Wi-Fi SSID, Wi-Fi-lösenord, Binding Phrase, Regulatory Domain och Auto-On-intervall i dessa namngivna profiler så att du inte behöver ange dem igen när du växlar mellan olika inställningar.
5. **Bygg och flasha:** Tryck på **FLASH**. Systemet korrigerar binärfilen med dina lokala inloggningsuppgifter och laddar upp den.
* **Viktigt:** Vänta alltid på bekräftelsen om lyckad flashning och tills enhetens LED-lampa börjar blinka igen innan du drar ur sladden!

## Flasha en Backpack
1. **Ladda ner Backpack-firmware:** Medan du är ansluten till internet laddar du ner en Backpack-version (1.5.0 eller nyare) från fliken **Backpack** i Firmware Manager.
2. **Starta Backpacks wifi:** Varje Backpack-typ startar sin hotspot på olika sätt. På Flash-skärmen växlar du till **Backpack**, väljer din **Backpack Type** och trycker på **How do I connect to my Backpack?** för instruktioner.
3. **Anslut till Backpacks hotspot:** Anslut din telefon till Backpacks egna nätverk (till exempel `ExpressLRS TX Backpack`) med lösenordet `expresslrs`. Appen hittar Backpacken och växlar Flash-skärmen till Backpack-läge.
4. **Välj mål och version:** Välj tillverkare och produkt för din Backpack samt en nedladdad Backpack-version.
5. **Flasha:** Tryck på **FLASH**. Din bindningsfras, ditt wifi-nätverk och lösenord samt wifi auto-on-intervall från den aktiva profilen bakas in i Backpack-firmwaren, precis som med ExpressLRS Web Flasher.

---

# FAQ

## Behöver jag en internetanslutning eller mobildata för att flasha firmware?
Nej. ELRS Mobile har stöd för **100 % offlineflashning**. Så länge du tidigare har laddat ner firmware-versionen via Firmware Manager när du var ansluten till hemmets wifi, kan appen dynamiskt sammanställa och flasha firmwaren helt offline.

## Kan jag flasha min ExpressLRS Backpack med ELRS Mobile?
Ja. ELRS Mobile flashar alla fyra Backpack-typer över wifi: **TX Backpacks** (inbyggda i många sändare och TX-moduler), **VRx Backpacks** (glasögon och videomottagare, såsom HDZero Goggles), **Timer Backpacks** (RotorHazard race-timers) och **AAT Backpacks** (antenntrackers). Backpack-versioner från 1.5.0 och framåt stöds, och precis som mottagarfirmware kan de laddas ner hemma och flashas offline ute på fältet.

## Hur sätter jag min Backpack i wifi-läge?
Varje Backpack ansluter till sin egen hotspot med lösenordet `expresslrs`:
* **TX Backpack:** I ExpressLRS Lua-skriptet på din sändare öppnar du **WiFi Connectivity** och väljer **Enable Backpack WiFi**. Anslut till `ExpressLRS TX Backpack`.
* **VRx Backpack:** Med glasögonen eller videomottagaren påslagna och bundna till din sändare öppnar du **WiFi Connectivity** i Lua-skriptet och väljer **Enable VRx WiFi**. Anslut till `ExpressLRS VRx Backpack`.
* **Timer Backpack:** I RotorHazard öppnar du inställningarna för ExpressLRS Backpack-pluginen och väljer **Start Backpack WiFi**. Anslut till `ExpressLRS Timer Backpack`.
* **AAT Backpack:** Tryck på knappen på AAT Backpack en gång tills skärmen visar "Wifi mode". Anslut till `ExpressLRS AAT Backpack`.

**Obs:** För en TX Backpack ska du inte ansluta till `ExpressLRS TX`. Det nätverket tillhör själva sändaren och kan inte uppdatera Backpacken.

## Appen säger att min enhet inte är en Backpack (eller inte är en mottagare/sändare).
En Backpack är ett separat wifi-chip med egen firmware. Backpack-firmware skulle göra en mottagare eller sändare obrukbar, och mottagar-/sändarfirmware skulle göra samma sak med en Backpack, så appen vägrar att skicka någondera till fel enhet. Den kontrollerar också att firmwaren är avsedd för den anslutna Backpack-typen. Se till att din telefon är ansluten till rätt hotspot och att omkopplaren **RX/TX | Backpack** samt Backpack-typen matchar enheten du flashar.

## Min Backpack rapporterar ett målnamn som appen inte känner igen.
Många Backpacks som fortfarande har sin fabriksfirmware rapporterar ett eget målnamn, så detta är vanligt vid den första flashningen. Appen ber dig att bekräfta i stället för att blockera flashningen. Kontrollera att den tillverkare och produkt du valt är din faktiska hårdvara och fortsätt sedan.

## Vad är Flashing Profiles och hur använder jag dem?
Flashing Profiles låter dig spara och växla mellan flera flashningskonfigurationer (t.ex. "Mina Quads", "Stock / Factory Reset", "Race Spec"). Varje profil lagrar säkert sin egen bindningsfras, Wi-Fi SSID, Wi-Fi-lösenord, regelfrekvensområden och wifi auto-on-intervall.

Så här använder du dem:
1. Tryck på **+**-ikonen (Lägg till) bredvid rullgardinsmenyn "Flashing Profile" i kortet **Configuration Options**.
2. Ge din nya profil ett namn och anpassa inställningarna. Ändringar sparas automatiskt omedelbart.
3. Välj vilken profil som helst i rullgardinsmenyn för att automatiskt växla alla parametrar.
4. För att radera en profil väljer du den och trycker på papperskorgen/ta bort-ikonen (du måste ha minst två profiler för att kunna radera en).

## Jag får ett "Not enough space"-fel när jag flashar min ESP8285-mottagare.
ESP8285-chip (som de som finns på många AIO-kort) har endast 1 MB fysiskt lagringsutrymme totalt. Att uppdatera direkt till en major-version (som från 3.x till 4.x) över wifi kan få slut på utrymme i dubbelpartitionen eftersom den inkommande filen är för stor för att packas upp bredvid den firmware som körs för tillfället.

**Lösning:** Först flashar du din mottagare till en mellanliggande version (som **3.6.3**). När den kör den mer slimmade firmware-versionen 3.6.3 har du tillräckligt med partitionsutrymme för att framgångsrikt flasha till ditt önskade 4.0-mål. Alternativt aktiverar du **Expert Mode** i inställningarna, sparar den byggda binärfilen lokalt och flashar den manuellt via en trådbunden Betaflight Passthrough-anslutning.

## Var hittar jag ExpressLRS Lua-skriptet för min sändare?
ELRS Mobile levereras med det universella, versionsagnostiska Lua-skriptet inbyggt! Gör så här för att få tag på det:
1. Gå till **Settings** och aktivera **Expert Mode**.
2. Tryck på **Export ELRS Lua Script**.
3. Detta sparar `elrs.lua` direkt på din telefons lokala lagringsutrymme. Slå på din sändare och anslut den till din telefon via USB. Se till att välja "USB Storage"-läge på din sändare och överför filen till mappen `SCRIPTS/TOOLS` med hjälp av din telefons filhanterare.

**Obs:** Du måste radera alla tidigare versioner av elrs.lua-skriptet (t.ex. elrs_v2.lua, elrs_v3.lua, etc.) från din sändares SD-kort innan du använder det nya skriptet.

## Vad händer om en flashning misslyckas och min enhet slutar svara?
Om din enhet inte svarar efter en misslyckad flashning kan du enkelt återställa den:
1. Håll in BOOT-knappen på enheten medan du ansluter den via USB för att gå till bootloader-läge.
2. Använd en dator och ELRS Web Flasher för att flasha om enheten via en trådbunden USB/UART-anslutning.
3. För wifi-kompatibla enheter kan du även hålla in BOOT-knappen...

**Obs:** Det finns en videolänk på fliken Resources som visar hur man gör detta.

## Kan jag spara firmware-filen på min telefon utan att flasha den?
Ja. Genom att gå till **Settings** och aktivera **Expert Mode** låser du upp möjligheten att spara den sammanställda firmware-binärfilen direkt på din mobila enhets lokala lagring i stället för att omedelbart flasha den Over-The-Air (OTA).

Detta är särskilt användbart om du vill flasha enheten manuellt med en dedikerad hårdvaruprogrammerare (som en STLink- eller FTDI-adapter).

## Jag får ett "Target Mismatch"-fel. Vad ska jag göra?
Ett målmatchningsfel uppstår när det hårdvarumål du valt i appen inte matchar målet för den firmware som för närvarande körs på enheten.

För att förhindra oavsiktlig skada kommer appen att varna dig om en felmatchning upptäcks. Men om du är säker på att det valda målet är korrekt (till exempel om du konverterar en enhet till en annan firmware-variant eller korrigerar en tidigare felaktig flashning) kan du trycka på **FORCE FLASH** i dialogrutan för felmatchning för att åsidosätta kontrollen och fortsätta med flashningen.

<!-- source_hash: b979e04d58b9307fc2389f7a85824aee -->