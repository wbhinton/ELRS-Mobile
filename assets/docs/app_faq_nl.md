# Walkthrough

## Phase 1: Caching Firmware
1. **Connect to the Internet:** Zorg ervoor dat je telefoon is verbonden met internet (bijv. thuiswifi of mobiel netwerk).
2. **Open Firmware Manager:** Navigeer naar de Firmware Manager in de app.
3. **Download Release:** Tik op het downloadpictogram naast je gewenste ExpressLRS-release. Dit slaat de vereiste firmwaretargets en hardwaredefinities veilig op je telefoon op voor 100% offline gebruik.
4. **Backpack Firmware:** Om een Backpack te flashen, open je het tabblad **Backpack** in de Firmware Manager en download je op dezelfde manier een Backpack-release.

## Phase 2: Connecting to Your Device
1. **Power on Device:** Schakel je ExpressLRS Receiver (RX) of Transmitter (TX) in.
2. **Wait for Hotspot:** Wacht tot het apparaat de Wi-Fi Hotspot-modus opstart (aangegeven door een snel knipperende led).
3. **Connect to Hotspot:** Verbind de wifi van je telefoon met het netwerk `ExpressLRS RX` of `ExpressLRS TX` met het wachtwoord `expresslrs`.
* **Note:** ELRS Mobile handelt geforceerde routering automatisch af, zodat je telefoon niet stilletjes terugschakelt naar 5G/LTE.

## Phase 3: Flashing Firmware
1. **Navigate to Flash Device:** Selecteer **Flash Device** vanuit het hoofd-dashboard.
2. **Target Selection:** Gebruik de onder elkaar hangende vervolgkeuzemenu's om de leverancier en het specifieke hardwaretarget te selecteren.
3. **Version Selection:** Kies een beschikbare firmwareversie uit je offline repository.
4. **Configuration & Profiles:** Kies of maak een **Flashing Profile** (bijv. "My Quads", "Race Spec") om je aangepaste inloggegevens te laden. De applicatie onthoudt het Wi-Fi SSID, Wi-Fi-wachtwoord, Binding Phrase, Regulatory Domain en Auto-On-intervallen in deze benoemde profielen, zodat je ze niet opnieuw hoeft in te voeren wanneer je wisselt tussen verschillende setups.
5. **Build & Flash:** Tik op **FLASH**. Het systeem past de binary aan met je lokale inloggegevens en uploadt deze.
* **Crucial:** Wacht altijd op de succesbevestiging en totdat de led van het apparaat weer begint te knipperen voordat je de stekker loskoppelt!

## Flashing a Backpack
1. **Download Backpack Firmware:** Download, terwijl je online bent, een Backpack-release (1.5.0 of nieuwer) via het tabblad **Backpack** van de Firmware Manager.
2. **Start the Backpack's Wi-Fi:** Elk type Backpack start zijn hotspot op een andere manier. Schakel op het Flash-scherm over naar **Backpack**, kies je **Backpack Type** en tik op **How do I connect to my Backpack?** voor de stappen.
3. **Join the Backpack's Hotspot:** Verbind je telefoon met het eigen netwerk van de Backpack (bijvoorbeeld `ExpressLRS TX Backpack`) met het wachtwoord `expresslrs`. De app zoekt de Backpack en schakelt het Flash-scherm over naar de Backpack-modus.
4. **Select Target and Version:** Kies de leverancier en het product van je Backpack, en een gedownloade Backpack-versie.
5. **Flash:** Tik op **FLASH**. Je binding phrase, wifi-netwerk en -wachtwoord en de wifi auto-on-interval uit het actieve profiel worden ingebouwd in de Backpack-firmware, net zoals de ExpressLRS Web Flasher dat doet.

---

# FAQ

## Do I need an internet connection or cellular service to flash firmware?
Nee. ELRS Mobile beschikt over **100% Offline Flashing**. Zolang je de firmwareversie eerder hebt gedownload via de Firmware Manager terwijl je verbonden was met thuiswifi, kan de app de firmware volledig offline samenstellen en flashen.

## Can I flash my ExpressLRS Backpack with ELRS Mobile?
Ja. ELRS Mobile flasht alle vier de Backpack-typen via wifi: **TX Backpacks** (ingebouwd in veel zenders en TX-modules), **VRx Backpacks** (brillen en video-ontvangers, zoals HDZero Goggles), **Timer Backpacks** (RotorHazard race timers) en **AAT Backpacks** (antennetrackers). Backpack-releases vanaf 1.5.0 worden ondersteund, en net als receiver-firmware kunnen deze thuis worden gedownload en offline op het veld worden geflasht.

## How do I put my Backpack into Wi-Fi mode?
Elke Backpack opent zijn eigen hotspot met het wachtwoord `expresslrs`:
* **TX Backpack:** Open in het ExpressLRS Lua-script op je zender **WiFi Connectivity** en kies **Enable Backpack WiFi**. Maak verbinding met `ExpressLRS TX Backpack`.
* **VRx Backpack:** Terwijl de bril of video-ontvanger aan staat en is gebonden met je TX, open je **WiFi Connectivity** in het Lua-script en kies je **Enable VRx WiFi**. Maak verbinding met `ExpressLRS VRx Backpack`.
* **Timer Backpack:** Open in RotorHazard de instellingen van de ExpressLRS Backpack-plugin en kies **Start Backpack WiFi**. Maak verbinding met `ExpressLRS Timer Backpack`.
* **AAT Backpack:** Druk eenmaal op de knop op de AAT Backpack tot het scherm "Wifi mode" toont. Maak verbinding met `ExpressLRS AAT Backpack`.

**Note:** Maak voor een TX Backpack geen verbinding met `ExpressLRS TX`. Dat netwerk behoort toe aan de zender zelf en kan de Backpack niet bijwerken.

## The app says my device is not a Backpack (or not a receiver/transmitter).
Een Backpack is een afzonderlijke wifi-chip met eigen firmware. Backpack-firmware zou een receiver of transmitter onbruikbaar maken, en receiver/transmitter-firmware zou hetzelfde doen met een Backpack, dus de app weigert om het verkeerde bestand naar het verkeerde apparaat te sturen. De app controleert ook of de firmware bestemd is voor het verbonden Backpack-type. Zorg ervoor dat je telefoon is verbonden met de juiste hotspot en dat de schakelaar **RX/TX | Backpack** en het Backpack Type overeenkomen met het apparaat dat je flasht.

## My Backpack reports a target name the app doesn't recognise.
Veel Backpacks die nog op hun fabrieksfirmware draaien, rapporteren een eigen targetnaam, dus dit komt veel voor bij de eerste flash. De app vraagt je om dit te bevestigen in plaats de flash te blokkeren. Controleer of de geselecteerde leverancier en het product je daadwerkelijke hardware zijn en ga daarna verder.

## What are Flashing Profiles and how do I use them?
Met Flashing Profiles kun je meerdere flashconfiguraties opslaan en ertussen schakelen (bijv. "My Quads", "Stock / Factory Reset", "Race Spec"). Elk profiel slaat veilig zijn eigen binding phrase, Wi-Fi SSID, Wi-Fi-wachtwoord, regulatory domains en Wi-Fi auto-on-interval op.

Om ze te gebruiken:
1. Tik op het **+** (Toevoegen) pictogram naast het vervolgkeuzemenu "Flashing Profile" in de kaart **Configuration Options**.
2. Geef je nieuwe profiel een naam en pas de instellingen aan. Wijzigingen worden direct automatisch opgeslagen.
3. Selecteer een willekeurig profiel uit het vervolgkeuzemenu om alle parameters automatisch te wisselen.
4. Om een profiel te verwijderen, selecteer je het en tik je op het prullenbak-/verwijderpictogram (je moet ten minste twee profielen hebben om er een te kunnen verwijderen).

## I get a "Not enough space" error when flashing my ESP8285 receiver.
ESP8285-chips (zoals te vinden op veel AIO-boards) hebben slechts 1 MB aan totale fysieke opslag. Rechtstreeks bijwerken naar een major release (zoals van 3.x naar 4.x) via wifi kan ervoor zorgen dat de dual-partition-ruimte vol raakt, omdat het binnenkomende bestand te groot is om te unpakken naast de momenteel actieve firmware. 

**How to fix:** Flasht je receiver eerst naar een tussenliggende versie (zoals **3.6.3**). Zodra deze op de slankere 3.6.3-firmware draait, heb je voldoende partitieruimte om succesvol te flashen naar je gewenste 4.0-target. Schakel alternatief **Expert Mode** in bij Instellingen, sla de samengestelde binary lokaal op en flasht deze handmatig via een bekabelde Betaflight Passthrough-verbinding.

## Where do I find the ExpressLRS Lua script for my radio?
ELRS Mobile heeft het universele, versie-onafhankelijke Lua-script direct ingebouwd! Om het te verkrijgen:
1. Ga naar **Settings** en schakel **Expert Mode** in.
2. Tik op **Export ELRS Lua Script**.
3. Hiermee wordt `elrs.lua` direct opgeslagen in de lokale opslag van je telefoon. Schakel je zender in en sluit hem aan op je telefoon via USB. Zorg ervoor dat je de modus "USB Storage" selecteert op je zender en breng het bestand over naar je `SCRIPTS/TOOLS`-map met behulp van de bestandsbeheerder van je telefoon. 

**Note:** Je moet eventuele eerdere versies van het elrs.lua-script (bijv. elrs_v2.lua, elrs_v3.lua, enz.) van de SD-kaart van je zender verwijderen voordat je het nieuwe script gebruikt.

## What if a flash fails and my device becomes unresponsive?
Als je apparaat niet meer reageert na een mislukte flash, kun je het eenvoudig herstellen:
1. Houd de BOOT-knop op het apparaat ingedrukt terwijl je de USB-kabel aansluit om naar de bootloader-modus te gaan.
2. Gebruik een computer en de ExpressLRS Web Flasher om het apparaat opnieuw te flashen via een bekabelde USB/UART-verbinding.
3. Voor apparaten met wifi-functionaliteit kun je ook de BOOT-knop ingedrukt houden...

**Note:** Er staat een videolink op het tabblad Resources die laat zien hoe je dit doet.

## Can I save the firmware file to my phone without flashing it?
Ja. Door naar **Settings** te gaan en **Expert Mode** in te schakelen, ontgrendel je de mogelijkheid om de samengestelde firmware-binary direct op te slagen in de lokale opslag van je mobiele apparaat in plaats van deze direct Over-The-Air (OTA) te flashen.

Dit is met name handig als je het apparaat handmatig wilt flashen met een dedicated hardwareprogrammeur (zoals een STLink- of FTDI-adapter).

## I am getting a "Target Mismatch" error. What should I do?
Een target mismatch-fout treedt op wanneer het hardwaretarget dat je in de app hebt geselecteerd niet overeenkomt met het target van de firmware die momenteel op het apparaat draait.

Om accidentele schade te voorkomen, waarschuwt de app je als er een mismatch wordt gedetecteerd. Als je echter zeker weet dat het geselecteerde target correct is (bijvoorbeeld als je een apparaat omzet naar een andere firmwarevariant of een eerdere incorrecte flash corrigeert), kun je tikken op **FORCE FLASH** in het mismatch-dialoogvenster om de controle te negeren en door te gaan met de flash.

<!-- source_hash: b979e04d58b9307fc2389f7a85824aee -->