---
title: "Gebruikershandleiding"
slug: nl/user_guide
sidebar:
  order: 1
---

Met ELRS Mobile kun je ExpressLRS ontvangers (RX) en zenders (TX) flashen en configureren vanaf je telefoon, via Wi-Fi, zonder laptop en zonder internetverbinding op het veld. Het werkt met op ESP gebaseerde hardware (ESP8285, ESP32, ESP32-C3, ESP32-S3) en ExpressLRS 3.3.x en 4.x firmware. Het flasht ook ExpressLRS Backpacks: TX, VRx, Timer en AAT. Zie [Ondersteunde Hardware](/supported_hardware) voor elk compatibel apparaat.

De workflow bestaat uit twee helften: download de firmware terwijl je internet hebt, en flash daarna waar je maar wilt.

---

## Installatie

| Platform | Waar te verkrijgen |
| :--- | :--- |
| Android | [Google Play](https://play.google.com/store/apps/details?id=io.datarx.elrsmobile) |
| iPhone en iPad | [App Store](https://apps.apple.com/us/app/elrs-mobile/id6760490014) |
| Android, zonder Google Play | [Directe APK-download](https://cdn.elrsmobile.com/ELRS-Mobile-latest.apk), [GitHub Releases](https://github.com/wbhinton/ELRS-Mobile/releases), of [GitHub Store](https://github.com/OpenHub-Store/Github-Store) |

De store-versies worden bijgewerkt via Google Play en de App Store. De direct gedownloade APK controleert eens per dag op een nieuwe release en biedt aan om deze te downloaden; je kunt ook op elk moment controleren via **Instellingen → Over & Juridisch → Controleren op updates**, een versie overslaan of later worden herinnerd. Je instellingen en profielen blijven behouden wanneer je een update installeert.

Wil je nieuwe functies vroegtijdig uitproberen? Neem deel aan de [Google Play bèta](https://play.google.com/apps/testing/io.datarx.elrsmobile) of de [TestFlight bèta](https://testflight.apple.com/join/jwU1WrpX).

Bij de eerste start toont de app een korte disclaimer. Het flashen van firmware brengt altijd enig risico met zich mee voor je hardware; accepteer dit om door te gaan.

---

## Snelle start: je eerste apparaat flashen

### Stap 1: Firmware downloaden (thuis)

1. Open **Firmware Manager** op het Dashboard.
2. Tik op het downloadpictogram naast de gewenste ExpressLRS-versie. Alleen versies 3.3.0 en newer worden vermeld: dit zijn de eersten met de uniforme firmware waarop ELRS Mobile is gebouwd.
3. Wanneer het downloaden is voltooid, wordt de versie weergegeven als **Gereed voor offline gebruik**. De firmware en de benodigde hardwaredefinities zijn nu op je telefoon opgeslagen.

Download firmware via je thuis-Wi-Fi of mobiele data. Je kunt niet downloaden terwijl je telefoon is verbonden met de Wi-Fi-hotspot van een ontvanger of zender, omdat dat netwerk geen internet heeft.

De Firmware Manager heeft twee tabbladen: **RX/TX** voor ontvanger- en zenderfirmware, en **Backpack** voor [Backpack-firmware](#een-backpack-flashen). De header toont hoeveel versies je hebt opgeslagen ten opzichte van je limiet. De limiet geldt apart voor elk tabblad, dus het downloaden van een Backpack-release verwijdert nooit ontvangerfirmware. Wijzig dit in **Instellingen → App & Opslag → Max. gecachete versies**, en verwijder versies die je niet meer nodig hebt.

### Stap 2: Verbinden met je apparaat

1. Schakel je ontvanger of zender in en wacht tot deze zijn Wi-Fi-hotspot start. Standaard gebeurt dit 60 seconden na het inschakelen als er geen verbinding is gemaakt met de gekoppelde partner. Zenders kunnen Wi-Fi ook starten vanuit het ExpressLRS Lua-script op je radio.
2. Maak op je telefoon verbinding met het netwerk **ExpressLRS RX** of **ExpressLRS TX**. Het wachtwoord is `expresslrs`.
3. Open ELRS Mobile. Het Dashboard vindt het apparaat automatisch en toont de productnaam, firmwareversie, target en het regelgevend domein.

Als het Dashboard **Geen apparaat gevonden** toont, tik dan op **Opnieuw proberen**. Als je apparaat zich op een ander netwerk bevindt (bijvoorbeeld verbonden met je thuis-Wi-Fi), tik dan op het tandwielpictogram op de apparaatkaart en voer het IP-adres in.

Apparaten met firmware ouder dan 3.1 worden ook gedetecteerd, zodat je ze kunt bijwerken naar een huidige release.

### Stap 3: Flashen

1. Tik op het Dashboard op **Apparaat flashen**.
2. Controleer de target. De app selecteert vooraf de target die overeenkomt met het verbonden apparaat indien mogelijk; kies anders Apparaattype, Apparaatleverancier, Regelgeving & Frequentie en Apparaattarget.
3. Kies de firmwareversie. Versies die je hebt gedownload zijn gemarkeerd als **(Gecached)**. Als de hardware een nieuwere versie vereist dan je hebt, geeft de app dit aan en biedt deze aan om een compatibele te downloaden.
4. Controleer de firmware-opties: flashprofiel, bindingsphrase, Wi-Fi-netwerk en -wachtwoord, regelgevend domein en Wi-Fi auto-on interval.
5. Tik op **Flash**.

De voortgangsbalk volgt elke stap: het lokaliseren en uitpakken van je gedownloade firmware, het bouwen ervan met jouw instellingen, het uploaden, en **Schrijven naar apparaat — Even geduld** terwijl het apparaat deze installeert en herstart. Wanneer het apparaat bevestigt, zie je **Flashen geslaagd! Apparaat wordt opnieuw opgestart**, en maakt het Dashboard opnieuw verbinding zodra het weer online is.

---

## Een Backpack flashen

Een ExpressLRS Backpack is een aparte Wi-Fi-chip die zich naast een zender, bril, racetimer of antennetracker bevindt, met een eigen firmware. ELRS Mobile flasht alle vier de typen via de eigen Wi-Fi-hotspot van de Backpack, offline, op dezelfde manier als het ontvangers flasht:

| Backpack-type | Gevonden in |
| :--- | :--- |
| TX Backpack | Radio's en TX-modules |
| VRx Backpack | FPV-brillen en video-ontvangers, zoals HDZero Goggles |
| Timer Backpack | RotorHazard-racetimers |
| AAT Backpack | Antennetrackers |

Backpack-releases vanaf 1.5.0 worden ondersteund.

### Stap 1: Backpack-firmware downloaden (thuis)

Open in **Firmware Manager** het tabblad **Backpack** en tik op het downloadpictogram naast de gewenste Backpack-release.

### Stap 2: De Wi-Fi van de Backpack starten

Elk Backpack-type start zijn hotspot op een andere manier. De app toont deze stappen ook: schakel op het flash-scherm over naar **Backpack**, kies je **Backpack-type** en tik op **Hoe maak ik verbinding met mijn Backpack?**

- **TX Backpack:** Schakel je radio in met de TX-module geïnstalleerd. Open in het ExpressLRS Lua-script **WiFi Connectivity** en kies **Enable Backpack WiFi**. Maak verbinding met **ExpressLRS TX Backpack**.
- **VRx Backpack:** Schakel de bril of video-ontvanger in, en de radio waarmee de TX is gebonden. Open in het Lua-script **WiFi Connectivity** en kies **Enable VRx WiFi**. Maak verbinding met **ExpressLRS VRx Backpack**.
- **Timer Backpack:** Open, terwijl de timer is ingeschakeld, de instellingen van de ExpressLRS Backpack-plugin in RotorHazard en kies **Start Backpack WiFi**. Maak verbinding met **ExpressLRS Timer Backpack**.
- **AAT Backpack:** Schakel de tracker in en druk eenmaal op de knop op de AAT Backpack. Het scherm toont "Wifi mode". Maak verbinding met **ExpressLRS AAT Backpack**.

Het wachtwoord is `expresslrs`. Keer terug naar ELRS Mobile: de app vindt de Backpack automatisch en het Dashboard toont dat er een Backpack is verbonden.

:::caution[TX Backpack: verbind met het netwerk van de Backpack]
Een zender kan twee hotspots starten. **ExpressLRS TX** hoort bij de zender zelf en kan de Backpack niet bijwerken; maak verbinding met **ExpressLRS TX Backpack**.
:::

### Stap 3: Flashen

1. Tik op het Dashboard op **Apparaat flashen**. De **RX/TX | Backpack** schakelaar bovenaan staat ingesteld op **Backpack** wanneer er een Backpack is verbonden.
2. Kies het Backpack-type, de leverancier en het product. Als de app kan detecteren welke Backpack is verbonden, vult deze dit automatisch voor je in.
3. Kies een gedownloade Backpack-versie.
4. Controleer de opties. Je bindingsphrase, Wi-Fi-netwerk en -wachtwoord, en Wi-Fi auto-on interval van het actieve flashprofiel zijn ingebouwd in de Backpack-firmware, net zoals de ExpressLRS Web Flasher dat doet.
5. Tik op **Flash** en wacht op de bevestiging voordat je het apparaat uitschakelt.

---

## Veiligheidscontroles

De app controleert je keuzes voor het flashen en stopt als er iets niet in orde lijkt.

:::danger[Incompatibele chip]
Firmware voor de ene chip kan nooit op een andere draaien (bijvoorbeeld ESP32-firmware op een ESP8285-ontvanger). De app blokkeert de flash en vertelt je om welke chip het gaat. Kies een target voor de chip van je apparaat.
:::

:::caution[Target-mismatch]
Als de geselecteerde target niet overeenkomt met het product dat het apparaat rapporteert, zie je **Target Mismatch**. Controleer eerst je selectie. Als je zeker weet dat deze juist is (bijvoorbeeld bij het herstellen van een mislukte flash of het overstappen naar een nieuwere target-definitie), tik dan op **Force Flash** (Geforceerd flashen).
:::

:::danger[Backpack- of ontvangerfirmware op het verkeerde apparaat]
Backpack-firmware zou een ontvanger of zender onbruikbaar maken, en ontvanger- of zenderfirmware zou hetzelfde doen met een Backpack. De app herkent welk type apparaat is verbonden en welk Backpack-type, en blokkeert firmware die voor iets anders is bedoeld. Maak verbinding met de hotspot van het juiste apparaat, of wijzig de **RX/TX | Backpack** instelling.
:::

:::note[Backpack op fabrieksfirmware]
Veel Backpacks die nog op hun fabrieksfirmware draaien, rapporteren een eigen target-naam (die van een RadioMaster Pocket rapporteert `DUPLETX_TX_BACKPACK`). Wanneer de app de naam niet herkent, legt deze dit uit in plaats van te waarschuwen voor een mismatch, en vraagt je om je hardware te bevestigen voor het flashen.
:::

:::note[Geen bindingsphrase]
Flashen zonder bindingsphrase werkt, maar het apparaat zal alleen binden met de standaard (lege) phrase. De app vraagt om bevestiging voordat doorgegaan wordt.
:::

:::caution[Flash niet bevestigd]
Als het apparaat de verbinding verbreekt voordat de flash is bevestigd (stroomuitval, herstart of wegvallen van de Wi-Fi-verbinding), kan de app niet bepalen of de update is voltooid. De app toont een gele waarschuwing in plaats van succes te melden. Maak opnieuw verbinding en controleer de firmwareversie op het Dashboard; als deze niet is gewijzigd, flash dan opnieuw.
:::

---

## Flashprofielen

Een flashprofiel slaat een bindingsphrase, thuis-Wi-Fi-netwerk en -wachtwoord, standaard regelgevende domeinen en Wi-Fi auto-on interval op onder een naam. Gebruik er één per vloot of radio-opstelling, en schakel met één tik tussen profielen.

Beheer profielen in **Instellingen → Profielen & Netwerk**:

- **Toevoegen:** tik op **+**, typ een naam en tik op **Toevoegen**.
- **Wisselen:** kies een profiel uit de lijst **Flashprofiel**. Dit is ook beschikbaar op het flash-scherm.
- **Bewerken:** wijzig een veld; het actieve profiel wordt automatisch opgeslagen.
- **Verwijderen:** selecteer het profiel en tik op het verwijderpictogram. Je behoudt altijd ten minste één profiel.

Bindingsphrases en Wi-Fi-wachtwoorden worden opgeslagen in de versleutelde beveiligde opslag van je telefoon.

---

## Apparaatconfiguratie

Tik op het Dashboard op **Apparaatconfiguratie** om de eigen ExpressLRS-instellingenpagina van het verbonden apparaat in de app te openen. Gebruik deze om Wi-Fi- en bindingsinstellingen, model match, seriële protocol, PWM-uitgangstoewijzing en andere apparaatopties te wijzigen. De app houdt de pagina gekoppeld aan jouw apparaat.

---

## Instellingen

| Sectie | Wat is er te vinden |
| :--- | :--- |
| Profielen & Netwerk | Flashprofielen, bindingsphrase, thuis-Wi-Fi-netwerk en -wachtwoord, standaard 2,4 GHz en sub-GHz regelgevende domeinen |
| App & Opslag | Max. gecachete versies (apart geteld voor RX/TX- en Backpack-firmware), Firmware Manager, cache wissen, app-taal, anonieme gebruiksanalysering (standaard ingeschakeld; uit te schakelen via **Analytische gegevens delen**) |
| Geavanceerd & Debug | Expertmodus en bijbehorende tools (hieronder) |
| Over & Juridisch | App-versie, juridische kennisgeving en licentie, ontwikkeling ondersteunen, en **Controleren op updates** in de direct gedownloade APK |

Wijzig de app-taal via Instellingen of de taal-knop in de bovenste balk. ELRS Mobile is beschikbaar in 18 talen.

---

## Expertmodus

Schakel **Instellingen → Geavanceerd & Debug → Expertmodus** in om het volgende te ontgrendelen:

- **STM32 targets.** Oudere op STM32 gebaseerde hardware kan niet via Wi-Fi worden geflashed, en alleen ExpressLRS 3.3.x ondersteunt dit. De app bouwt de firmware met jouw instellingen zodat je deze vanaf een pc kunt flashen met een STLink of Betaflight passthrough.
- **Binary downloaden.** Sla het gebouwde firmwarebestand op in plaats van het direct te flashen, voor handmatig flashen of controleren.
- **ELRS Lua-script exporteren.** Sla `elrs.lua` op voor EdgeTX- en OpenTX-radio's.
- **Debug-rapport indienen.** Stuur apparaatinformatie en app-logboeken op om te helpen bij het oplossen van een bug. Bindingsphrases en Wi-Fi-wachtwoorden worden nooit meegezonden.

---

## Probleemoplossing

**Het Dashboard kan mijn apparaat niet vinden.** Zorg ervoor dat je telefoon nog steeds is verbonden met het Wi-Fi-netwerk van het apparaat; sommige telefoons verlaten netwerken die geen internet hebben. Op Android houdt ELRS Mobile het verkeer op dat Wi-Fi-netwerk, zelfs zonder internet. Tik op **Opnieuw proberen** of voer het IP-adres van het tandwielpictogram in (`10.0.0.1` op de eigen hotspot van het apparaat).

**Mijn Backpack wordt niet gevonden.** Controleer of je telefoon verbinding heeft gemaakt met het eigen netwerk van de Backpack (bijvoorbeeld **ExpressLRS TX Backpack**, niet **ExpressLRS TX**), en of de Wi-Fi van de Backpack nog is ingeschakeld. Als er een time-out is opgetreden, start de Wi-Fi dan opnieuw zoals beschreven in [Een Backpack flashen](#een-backpack-flashen).

**Ik kan geen firmware downloaden.** Verbreek de verbinding met de hotspot van het apparaat en gebruik een netwerk met internet.

**Mijn apparaat reageert niet na een mislukte flash.** Houd de BOOT-knop ingedrukt terwijl je het apparaat via USB aansluit om de bootloader-modus te openen, en flash daarna opnieuw met de [ExpressLRS Web Flasher](https://expresslrs.org/flasher). Apparaten die Wi-Fi ondersteunen kunnen ook worden hersteld door de BOOT-knop 60 seconden ingedrukt te houden om de Wi-Fi-hotspot te starten. Het **Hulp & Ondersteuning** scherm in de app bevat deze stappen, een FAQ en links naar de ExpressLRS Discord.

**Mijn profielen zijn verdwenen na een update.** Direct bijwerken van v1.0.43 of ouder naar v1.0.45 of newer kan opgeslagen profielen, bindingsphrases en Wi-Fi-instellingen niet meenemen over een opslagupgrade heen. De app meldt dit eenmalig; voer ze opnieuw in bij Instellingen.

---

Ontwikkelaars kunnen de firmware die ELRS Mobile bouwt verifiëren met de [Firmware Validation Tools](/firmware-validation).

<!-- source_hash: 10d9cc3f7808305916c3a6b90e645851 -->