---
title: "Uživatelská příručka"
slug: cs/user_guide
sidebar:
  order: 1
---

Aplikace ELRS Mobile slouží k nahrávání firmwaru a konfiguraci přijímačů (RX) i vysílacích modulů (TX) systému ExpressLRS přímo z vašeho telefonu přes Wi-Fi, a to bez nutnosti použití notebooku či připojení k internetu v terénu. Funguje s hardwarem založeným na čipech ESP (ESP8285, ESP32, ESP32-C3, ESP32-S3) a s firmwary ExpressLRS verze 3.3.x a 4.x. Dokáže také aktualizovat moduly ExpressLRS Backpack: TX, VRx, Timer a AAT. Seznam všech kompatibilních zařízení naleznete v sekci [Podporovaný hardware](/supported_hardware).

Pracovní postup se skládá ze dvou částí: stažení firmwaru v době, kdy jste připojeni k internetu, a jeho následné nahrání odkudkoliv.

---

## Instalace

| Platforma | Kde aplikaci získat |
| :--- | :--- |
| Android | [Google Play](https://play.google.com/store/apps/details?id=io.datarx.elrsmobile) |
| iPhone a iPad | [App Store](https://apps.apple.com/us/app/elrs-mobile/id6760490014) |
| Android (bez Google Play) | [Přímé stažení APK](https://cdn.elrsmobile.com/ELRS-Mobile-latest.apk), [GitHub Releases](https://github.com/wbhinton/ELRS-Mobile/releases) nebo [GitHub Store](https://github.com/OpenHub-Store/Github-Store) |

Verze z oficiálních obchodů se aktualizují automaticky přes Google Play a App Store. APK stažené přímo kontroluje dostupnost nové verze jednou denně a nabídne její stažení; aktualizaci můžete také kdykoliv zkontrolovat v nabídce **Nastavení → O aplikaci a právní informace → Zkontrolovat aktualizace**, verzi přeskočit nebo se nechat upozornit později. Vaše nastavení a profily zůstanete při instalaci aktualizace zachovány.

Chcete nové funkce vyzkoušet přednostně? Připojte se k [beta verzi na Google Play](https://play.google.com/apps/testing/io.datarx.elrsmobile) nebo k [beta verzi přes TestFlight](https://testflight.apple.com/join/jwU1WrpX).

Při prvním spuštění aplikace zobrazí krátké upozornění. Nahrávání firmwaru vždy nese určité riziko pro váš hardware; pro pokračování je nutné toto upozornění přijmout.

---

## Rychlý start: nahrání firmwaru do vašeho prvního zařízení

### Krok 1: Stažení firmwaru (doma)

1. Na hlavní obrazovce (Dashboard) otevřete **Správce firmwaru** (Firmware Manager).
2. Klepněte na ikonu stahování vedle požadované verze ExpressLRS. Zobrazeny jsou pouze verze 3.3.0 a novější: tyto verze jako první přinesly jednotný firmware, na kterém je aplikace ELRS Mobile postavena.
3. Po dokončení stahování se u verze zobrazí text **Připraveno pro použití offline**. Firmware a potřebné definice hardwaru jsou nyní uloženy ve vašem telefonu.

Firmware stahujte na domácí Wi-Fi síti nebo pomocí mobilních dat. Stahování nelze provést, pokud je váš telefon připojen k Wi-Fi hotspotu přijímače nebo vysílače, protože tato síť nemá přístup k internetu.

Správce firmwaru má dvě zálohy/karty: **RX/TX** pro firmware přijímačů a vysílačů a **Backpack** pro [firmware Backpacku](#nahrání-firmwaru-do-modulu-backpack). V záhlaví vidíte, kolik verzí máte uloženo vzhledem k vašemu limitu. Limit platí pro každou kartu zvlášť, takže stažení verze pro Backpack nikdy neodstraní firmware přijímače. Limit můžete změnit v nabídce **Nastavení → Aplikace a úložiště → Maximální počet uložených verzí** a nepotřebné verze zde můžete mazat.

### Krok 2: Připojení k zařízení

1. Zapněte přijímač nebo vysílač a vyčkejte, než spustí svůj Wi-Fi hotspot. Ve výchozím nastavení k tomu dochází 60 sekund po zapnutí, pokud se zařízení nepropojilo se svým protějškem. Vysílače mohou Wi-Fi spustit také přímo z Lua skriptu ExpressLRS ve vašem rádiu.
2. V telefonu se připojte k síti **ExpressLRS RX** nebo **ExpressLRS TX**. Heslo je `expresslrs`.
3. Otevřete aplikaci ELRS Mobile. Hlavní panel (Dashboard) zařízení automaticky vyhledá a zobrazí jeho název, verzi firmwaru, cílovou platformu (target) a regulační doménu.

Pokud hlavní panel zobrazuje **Žádné zařízení nenalezeno**, klepněte na **Opakovat**. Pokud je vaše zařízení připojeno k jiné síti (například k vaší domácí Wi-Fi), klepněte na ikonu ozubeného kola na kartě zařízení a zadejte jeho IP adresu.

Detekována jsou i zařízení se starším firmwaran (starším než 3.1), což vám umožní provést jejich aktualizaci na aktuální verzi.

### Krok 3: Nahrání firmwaru (Flash)

1. Na hlavní obrazovce klepněte na **Nahrát do zařízení** (Flash Device).
2. Zkontrolujte cílovou platformu (target). Aplikace se snaží předem vybrat target odpovídající připojenému zařízení; v opačném případě vyberte Typ zařízení, Výrobce zařízení, Regulační oblast a frekvenci a Cílovou platformu zařízení.
3. Zvolte verzi firmwaru. Verze, které jste již stáhli, jsou označeny jako **(V mezipaměti / Cached)**. Pokud hardware vyžaduje novější verzi, než jakou máte k dispozici, aplikace vás na to upozorní a nabídne stažení kompatibilní verze.
4. Zkontrolujte možnosti firmwaru: profil nahrávání, párovací frázi (binding phrase), název a heslo Wi-Fi sítě, regulační doménu a interval automatického spuštění Wi-Fi.
5. Klepněte na **Nahrát** (Flash).

Ukazatel průběhu vás provede jednotlivými kroky: vyhledání a rozbalení staženého firmwaru, jeho sestavení s vašimi nastaveními, nahrání do zařízení a hlášení **Zápis do zařízení – prosím vyčkejte**, během kterého zařízení firmware instaluje a restartuje se. Jakmile zařízení operaci potvrdí, uvidíte hlášení **Nahrání úspěšné! Zařízení se restartuje** a hlavní panel se po opětovném spuštění zařízení automaticky připojí.

---

## Nahrání firmwaru do modulu Backpack

Modul ExpressLRS Backpack je samostatný Wi-Fi čip, který funguje po boku vysílače, brýlí FPV, časomíry pro závody dronů nebo anténního trackeru a má svůj vlastní firmware. ELRS Mobile dokáže aktualizovat všechny čtyři typy přes vlastní Wi-Fi hotspot modulu v offline režimu, a to stejným způsobem jako přijímače:

| Typ Backpacku | Kde se nachází |
| :--- | :--- |
| TX Backpack | Rádiové vysílače a TX moduly |
| VRx Backpack | FPV brýle a video přijímače, například HDZero Goggles |
| Timer Backpack | Časomíry RotorHazard |
| AAT Backpack | Anténní trackery (AAT) |

Podporovány jsou verze Backpack od verze 1.5.0 výše.

### Krok 1: Stažení firmwaru Backpacku (doma)

Ve **Správci firmwaru** otevřete záložku **Backpack** a klepněte na ikonu stahování vedle požadované verze Backpacku.

### Krok 2: Spuštění Wi-Fi modulu Backpack

Každý typ Backpacku spouští svůj hotspot odlišným způsobem. A tyto kroky vám aplikace také připomene: na obrazovce pro nahrávání firmwaru přepněte na záložku **Backpack**, vyberte **Typ Backpacku** a klepněte na **Jak se připojit k mému Backpacku?**

- **TX Backpack:** Zapněte rádio s nainstalovaným TX modulem. V Lua skriptu ExpressLRS otevřete **WiFi Connectivity** a zvolte **Enable Backpack WiFi**. Připojte se k síti **ExpressLRS TX Backpack**.
- **VRx Backpack:** Zapněte brýle nebo video přijímač a rádio, se kterým jsou spárovány. V Lua skriptu otevřete **WiFi Connectivity** a zvolte **Enable VRx WiFi**. Připojte se k síti **ExpressLRS VRx Backpack**.
- **Timer Backpack:** Se zapnutou časomírou otevřete nastavení doplňku ExpressLRS Backpack v systému RotorHazard a vyberte **Start Backpack WiFi**. Připojte se k síti **ExpressLRS Timer Backpack**.
- **AAT Backpack:** Zapněte tracker a stiskněte tlačítko na AAT Backpacku jednou. Na jeho obrazovce se zobrazí „Wifi mode“. Připojte se k síti **ExpressLRS AAT Backpack**.

Heslo je `expresslrs`. Vraťte se do aplikace ELRS Mobile: zařízení Backpack automaticky vyhledá a na hlavním panelu se zobrazí informace o jeho připojení.

:::caution[TX Backpack: připojte se k síti Backpacku]
Vysílač může spustit dva hotspoty. Síť **ExpressLRS TX** patří samotnému vysílači a nelze přes ni aktualizovat Backpack; musíte se připojit k síti **ExpressLRS TX Backpack**.
:::

### Krok 3: Nahrání firmwaru

1. Na hlavní obrazovce klepněte na **Nahrát do zařízení** (Flash Device). Přepínač **RX/TX | Backpack** nahoře se po připojení Backpacku automaticky přepne na **Backpack**.
2. Vyberte typ Backpacku, výrobce a produkt. Pokud aplikace dokáže rozpoznat připojený Backpack sama, tyto údaje vyplní za vás.
3. Vyberte staženou verzi firmwaru Backpacku.
4. Zkontrolujte nastavení. Vaše párovací fráze, název a heslo Wi-Fi sítě a interval automatického spuštění Wi-Fi z aktivního profilu pro nahrávání se automaticky promítnou do firmwaru Backpacku, stejně jako to dělá nástroj ExpressLRS Web Flasher.
5. Klepněte na **Nahrát** (Flash) a před odpojením napájení vyčkejte na potvrzení.

---

## Bezpečnostní kontroly

Aplikace před samotným nahráváním prověřuje vaše volby a v případě nesrovnalostí proces zastaví.

:::danger[Nekompatibilní čip]
Firmware určený pro jeden typ čipu nelze nikdy spustit na jiném čipu (například firmware pro ESP32 na přijímači ESP8285). Aplikace nahrávání zablokuje a informuje vás, o jaké čipy se jedná. Zvolte správnou cílovou platformu pro čip vašeho zařízení.
:::

:::caution[Nesoulad cílové platformy (Target mismatch)]
Pokud vybraná cílová platforma neodpovídá produktu, který zařízení hlásí, zobrazí se varování **Nesoulad cílové platformy**. Nejprve zkontrolujte svůj výběr. Pokud jste si jisti, že je správný (například při zotavování ze špatného firmwaru nebo přechodu na novější definici targetu), klepněte na **Vynutit nahrání** (Force Flash).
:::

:::danger[Firmware Backpacku nebo přijímače v nesprávném zařízení]
Firmware určený pro Backpack by zanechal přijímač nebo vysílač nefunkční, a totéž by platilo obráceně. Aplikace rozpozná, jaký typ zařízení je připojen a jaký typ Backpacku používáte, a zablokuje firmware určený pro cokoliv jiného. Připojte se k hotspotu správného zařízení nebo přepněte nastavení **RX/TX | Backpack**.
:::

:::note[Backpack s továrním firmwarem]
Mnoho modulů Backpack, které mají stále tovární firmware, hlásí vlastní specifický název cílové platformy (například RadioMaster Pocket hlásí `DUPLETX_TX_BACKPACK`). Pokud aplikace tento název nezná, vysvětlí situaci namísto varování o nesouladu a požádá vás o potvrzení hardwaru před nahráním firmwaru.
:::

:::note[Chybějící párovací fráze]
Nahrání firmwaru bez párovací fráze je možné, ale zařízení se bude párovat pouze za použití výchozí (prázdné) fráze. Aplikace si před pokračováním vyžádá vaše potvrzení.
:::

:::caution[Nahrání nebylo potvrzeno]
Pokud se zařízení odpojí dříve, než stihne potvrdit dokončení aktualizace (došlo k výpadku napájení, restartu nebo přerušení Wi-Fi spojení), aplikace nedokáže ověřit, zda byl proces úspěšný. Namísto hlášení o úspěchu se zobrazí oranžové varování. Znovu se připojte a zkontrolujte verzi firmwaru na hlavní obrazovce; pokud se nezměnila, spusťte nahrávání znovu.
:::

---

## Profily pro nahrávání (Flashing Profiles)

Profil pro nahrávání ukládá párovací frázi, název a heslo domácí Wi-Fi sítě, výchozí regulační domény a interval automatického spuštění Wi-Fi pod jedním názvem. Vytvořte si jeden profil pro každou flotilu nebo rádiovou sestavu a přepínejte mezi nimi jedním klepnutím.

Profily můžete spravovat v nabídce **Nastavení → Profily a síť**:

- **Přidat:** klepněte na **+**, zadejte název a klepněte na **Přidat**.
- **Přepnout:** vyberte profil ze seznamu **Profil pro nahrávání**. Dostupný je také přímo na obrazovce pro nahrávání.
- **Upravit:** změňte libovolné pole; aktivní profil se uloží automaticky.
- **Smazat:** vyberte profil a klepněte na ikonu smazání. V aplikaci vždy musí zůstat alespoň jeden profil.

Párovací fráze a hesla k Wi-Fi jsou uložena v šifrovaném zabezpečeném úložišti vašeho telefonu.

---

## Konfigurace zařízení

Na hlavní obrazovce klepněte na **Konfigurace zařízení** (Device Config) pro otevření stránky nastavení ExpressLRS připojeného zařízení přímo v aplikaci. Odtud můžete měnit nastavení Wi-Fi a párování, funkci Model Match, sériový protokol, mapování výstupů PWM a další parametry zařízení. Aplikace udržuje tuto stránku uzamčenou pro vaše konkrétní zařízení.

---

## Nastavení

| Sekce | Co zde najdete |
| :--- | :--- |
| Profily a síť | Profily pro nahrávání, párovací fráze, název a heslo domácí Wi-Fi sítě, výchozí regulační domény pro 2.4 GHz a sub-GHz |
| Aplikace a úložiště | Maximální počet uložených verzí (počítá se zvlášť pro firmware RX/TX a Backpack), Správce firmwaru, vymazání mezipaměti firmwaru, jazyk aplikace, anonymní analytika používání (ve výchozím zapnuto; lze vypnout pomocí **Sdílet analýzu**) |
| Pokročilé a ladění | Režim pro experty a související nástroje (viz níže) |
| O aplikaci a právní informace | Verze aplikace, právní upozornění a licence, podpora vývoje a možnost **Zkontrolovat aktualizace** v APK staženém napřímo |

Jazyk aplikace lze změnit v Nastavení nebo pomocí tlačítka jazyka v horním panelu. Aplikace ELRS Mobile je dostupná v 18 jazycích.

---

## Režim pro experty (Expert Mode)

Zapnutím volby **Nastavení → Pokročilé a ladění → Režim pro experty** zpřístupníte tyto funkce:

- **Cíle pro STM32 (STM32 targets).** Starší hardware postavený na čipech STM32 nelze aktualizovat přes Wi-Fi a podporuje jej pouze ExpressLRS verze 3.3.x. Aplikace sestaví firmware s vaším nastavením tak, abyste jej mohli nahrát z počítače pomocí programátoru STLink nebo přes průchozí režim (passthrough) v aplikaci Betaflight.
- **Stáhnout binární soubor (Download Binary).** Uložení sestaveného souboru firmwaru namísto jeho okamžitého nahrání – vhodné pro ruční flashování nebo audit.
- **Exportovat Lua skript pro ELRS.** Uložení souboru `elrs.lua` pro vysílače s operačním systémem EdgeTX a OpenTX.
- **Odeslat protokol o chybě (Submit Debug Report).** Odeslání informací o zařízení a protokolů aplikace za účelem nápovědy při řešení problému. Párovací fráze a hesla k Wi-Fi nejsou nikdy součástí odesílaných dat.

---

## Řešení problémů

**Hlavní panel nemůže najít moje zařízení.** Ujistěte se, že váš telefon je stále připojen k Wi-Fi síti zařízení; některé telefony automaticky opouštějí sítě, které nemají přístup k internetu. V systému Android udržuje ELRS Mobile síťový provoz na této Wi-Fi síti i bez připojení k internetu. Klepněte na **Opakovat** nebo zadejte IP adresu získanou z ikony ozubeného kola (na vlastním hotspotu zařízení je to `10.0.0.1`).

**Můj Backpack nebyl nalezen.** Zkontrolujte, zda se váš telefon připojil ke správné síti Backpacku (například **ExpressLRS TX Backpack**, nikoliv **ExpressLRS TX**) a zda je Wi-Fi síť Backpacku stále aktivní. Pokud uplynul časový limit, spusťte Wi-Fi znovu podle popisu v sekci [Nahrání firmwaru do modulu Backpack](#nahrání-firmwaru-do-modulu-backpack).

**Nemohu stáhnout firmware.** Odpojte se od hotspotu zařízení a použijte síť s přístupem k internetu.

**Moje zařízení nereaguje po neúspěšném nahrání firmwaru.** Podržte tlačítko BOOT během připojování zařízení přes USB, čímž jej přepnete do režimu zaváděče (bootloader), a poté proveďte opětovné nahrání pomocí nástroje [ExpressLRS Web Flasher](https://expresslrs.org/flasher). Zařízení podporující Wi-Fi lze také obnovit podržením tlačítka BOOT po dobu 60 sekund pro spuštění Wi-Fi hotspotu. Obrazovka **Nápověda a podpora** v aplikaci obsahuje tyto kroky, časté dotazy (FAQ) a odkazy na Discord komunity ExpressLRS.

**Moje profily po aktualizaci zmizely.** Přímá aktualizace ze starších verzí v1.0.43 (či starších) na verzi v1.0.45 (či novější) nemůže přenést uložené profily, párovací fráze a nastavení Wi-Fi přes změnu struktury úložiště. Aplikace vás na tuto skutečnost jednou upozorní; zadejte prosím svá nastavení v Nastavení znovu.

---

Vývojáři mohou ověřit firmware sestavený aplikací ELRS Mobile pomocí nástroje [Nástroje pro ověření firmwaru](/firmware-validation).

<!-- source_hash: 10d9cc3f7808305916c3a6b90e645851 -->