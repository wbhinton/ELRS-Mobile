// ignore_for_file: deprecated_member_use

// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Swedish (`sv`).
class AppLocalizationsSv extends AppLocalizations {
  AppLocalizationsSv([String locale = 'sv']) : super(locale);

  @override
  String get bindingPhraseLabel => 'Bindningsfras';

  @override
  String get networkSsidLabel => 'WiFi SSID';

  @override
  String get flashingButtonLabel => 'Flash';

  @override
  String get flashingStatusLocating => 'Hittar firmware';

  @override
  String get flashingStatusUnpacking => 'Packar upp firmware';

  @override
  String get flashingStatusDownloading => 'Laddar ner firmware';

  @override
  String get flashingStatusBuilding => 'Bygger firmware';

  @override
  String get flashingStatusUploading => 'Laddar upp till enhet';

  @override
  String get flashingStatusFinalizing => 'Skriver till enhet – Vänligen vänta';

  @override
  String get flashDeviceLabel => 'Flashenhet';

  @override
  String get deviceConfigLabel => 'Enhetskonfiguration';

  @override
  String get firmwareManagerLabel => 'Firmwarehanterare';

  @override
  String get settingsLabel => 'Inställningar';

  @override
  String get helpSupportLabel => 'Hjälp & support';

  @override
  String get noDeviceFoundLabel => 'Ingen enhet hittades';

  @override
  String get retryLabel => 'Försök igen';

  @override
  String get noDeviceFoundHint =>
      'Anslut till enhetens WiFi-hotspot eller samma WiFi-nätverk som den.';

  @override
  String get wifiSettingsLabel => 'WiFi-inställningar';

  @override
  String get enterIpAddressLabel => 'Ange IP-adress';

  @override
  String get connectHelpLink => 'Så här ansluter du';

  @override
  String get connectHelpTitle => 'Anslut till din enhet';

  @override
  String get connectHelpStep1 =>
      'Sätt enheten i WiFi-läge. En mottagare startar WiFi av sig själv cirka 60 sekunder efter uppstart om ingen sändare ansluter till den. För en sändare öppnar du ExpressLRS Lua-skriptet på radion, väljer WiFi Connectivity och sedan Enable WiFi.';

  @override
  String get connectHelpStep2 =>
      'Om enheten har blixtrats med ditt hem-WiFi-uppgifter ansluter den till ditt hem-WiFi. Håll din telefon på samma nätverk så hittar appen enheten av sig själv.';

  @override
  String get connectHelpStep3 =>
      'Anslut annars till enhetens egen WiFi-hotspot: \"ExpressLRS RX\" för en mottagare eller \"ExpressLRS TX\" för en sändare, med lösenordet \"expresslrs\".';

  @override
  String get connectHelpStep4 =>
      'Hittas den fortfarande inte? Ange enhetens IP-adress. På enhetens egna hotspot är den 10.0.0.1.';

  @override
  String get wifiSettingsUnavailable =>
      'Kunde inte öppna WiFi-inställningar. Öppna dem från telefonens inställningar för att ansluta till enhetens hotspot.';

  @override
  String get manualConnectionLabel => 'Manuell anslutning';

  @override
  String get manualIpOverrideLabel => 'Manuell IP-åsidosättning';

  @override
  String get connectLabel => 'Anslut';

  @override
  String get cancelLabel => 'Avbryt';

  @override
  String get matchedLabel => 'Matchad';

  @override
  String get mismatchLabel => 'Ej matchad';

  @override
  String connectedLabel(String ip) {
    return 'Ansluten: $ip';
  }

  @override
  String get default24GHzDomainLabel => 'Standard 2,4 GHz-domän';

  @override
  String get defaultSubGHzDomainLabel => 'Standard Sub-GHz-domän';

  @override
  String get globalBindingPhraseLabel => 'Global bindningsfras';

  @override
  String get homeWifiSsidLabel => 'Hem-WiFi-SSID';

  @override
  String get homeWifiPasswordLabel => 'Hem-WiFi-lösenord';

  @override
  String get manageCachedFirmwareLabel => 'Hantera cachad firmware';

  @override
  String get downloadOrDeleteOfflineFirmwareLabel =>
      'Ladda ner eller ta bort offline firmware';

  @override
  String get maxCachedVersionsLabel => 'Maximalt antal cachade versioner';

  @override
  String get clearFirmwareCacheLabel => 'Rensa firmware-cache';

  @override
  String get deleteAllDownloadedFirmwareFilesLabel =>
      'Ta bort alla nedladdade firmware-filer';

  @override
  String get clearLabel => 'RENSA';

  @override
  String get appVersionLabel => 'Appversion';

  @override
  String get legalLicenseLabel => 'Juridiskt & licens';

  @override
  String get standardDisclaimerAndGplv3Label =>
      'Standardfriskrivning och GPLv3-licens';

  @override
  String get supportDevelopmentLabel => 'Stöd utvecklingen';

  @override
  String get supportDevelopmentSubtitle => 'Stöd utvecklaren via Ko-fi';

  @override
  String get shareAnalyticsLabel => 'Dela analysdata';

  @override
  String get shareAnalyticsSubtitle =>
      'Hjälp till att förbättra appen genom att dela anonym användningsdata';

  @override
  String get expertModeLabel => 'Expertläge';

  @override
  String get expertModeSubtitle =>
      'Aktivera avancerad firmware-hantering och nedladdning';

  @override
  String get exportLuaPackageLabel => 'Export ExpressLRS Lua Scripts';

  @override
  String get exportLuaPackageSubtitle =>
      'For EdgeTX 2.12.1 or newer and ExpressLRS 3.5.4 or newer';

  @override
  String get exportLegacyLuaLabel => 'Export Legacy elrs.lua';

  @override
  String get exportLegacyLuaSubtitle =>
      'For older EdgeTX, OpenTX, or radios low on memory';

  @override
  String get submitDebugReportLabel => 'Skicka debug-rapport till Sentry';

  @override
  String get submitDebugReportSubtitle =>
      'Hjälp oss att åtgärda buggar genom att dela anonyma systemloggar';

  @override
  String get clearFirmwareCacheTitle => 'Rensa firmware-cache?';

  @override
  String get clearFirmwareCacheMessage =>
      'Detta kommer att ta bort alla nedladdade firmware-zip-filer. Du måste ladda ner dem igen om du vill flasha offline.';

  @override
  String get clearAllLabel => 'RENSA ALLT';

  @override
  String get submitDebugReportTitle => 'Skicka debug-rapport';

  @override
  String get submitDebugReportMessage =>
      'Detta kommer att skicka din enhetsinformation och apploggar till Sentry för felsökning. Ingen personlig information som bindningsfraser eller WiFi-lösenord kommer att inkluderas.';

  @override
  String get describeIssueHint => 'Beskriv problemet du upplever...';

  @override
  String get proceedLabel => 'Fortsätt';

  @override
  String get submittingReportProgress => 'Skickar rapport…';

  @override
  String get saveLabel => 'Spara';

  @override
  String get notSetLabel => 'Ej inställt';

  @override
  String get languageOverrideLabel => 'Språk';

  @override
  String get languageOverrideSystemDefault => 'Systemstandard';

  @override
  String get legalNoticeSectionTitle => 'Juridisk information';

  @override
  String get legalNoticeSectionText =>
      'ELRS Mobile är ett gratis och öppen källkods (FOSS) projekt utvecklat oberoende av Weston Hinton. Detta projekt är inte en officiell produkt från ExpressLRS LLC och stöds, godkänns eller certifieras inte officiellt av ExpressLRS utvecklingsteam.';

  @override
  String get trademarkNoticeSectionTitle => 'Information om varumärken';

  @override
  String get trademarkNoticeSectionText =>
      'ExpressLRS och ExpressLRS-logotypen är varumärken som tillhör ExpressLRS LLC. Användning av dessa märken sker endast i beskrivande syfte och för kompatibilitet. För den officiella ExpressLRS-konfiguratorn och dokumentationen, besök expresslrs.org.';

  @override
  String get officialSupportSectionTitle => 'Officiellt stöd';

  @override
  String get officialSupportSectionText =>
      'Stöd det officiella ExpressLRS-projektet: ';

  @override
  String get donateOpenCollectiveLabel => 'Donera via Open Collective';

  @override
  String get softwareLicenseSectionTitle => 'Programvarulicens';

  @override
  String get gplv3NoticeText =>
      'Detta projekt är licensierat under GNU General Public License v3.0.';

  @override
  String get tabFlashingGuide => 'Guide för flashning';

  @override
  String get tabFaq => 'Vanliga frågor';

  @override
  String get tabResources => 'Resurser';

  @override
  String get resourceCommunitySupport => 'Gemenskap & Support';

  @override
  String get resourceDiscordCommunity => 'Discord-gemenskap';

  @override
  String get resourceJoinDiscord => 'Gå med i ELRS Discord';

  @override
  String get resourceGithubRepo => 'GitHub-arkiv';

  @override
  String get resourceFlashRecovery => 'Återställning efter flashning';

  @override
  String get resourceDeviceUnresponsiveInfo =>
      'Om din enhet verkar inte svara efter en misslyckad flashning:';

  @override
  String get resourceRecoveryStep1 =>
      'Håll in BOOT-knappen medan du ansluter via USB för att gå in i bootloader-läge.';

  @override
  String get resourceRecoveryStep2 =>
      'Använd ELRS Web Flasher på expresslrs.org/flasher för att flasha om via USB/UART.';

  @override
  String get resourceRecoveryStep3 =>
      'För WiFi-kompatibla enheter, håll in BOOT i 60 sekunder för att aktivera WiFi Hotspot-återställningsläge.';

  @override
  String get resourceRecoveryStep4 =>
      'Gå med i #help på ELRS Discord — gemenskapen kan oftast återställa vilken enhet som helst.';

  @override
  String get resourceBardwellGuideRecommended =>
      'Joshua Bardwells \'unbricking\'-guide rekommenderas starkt:';

  @override
  String get resourceWebFlasherButton => 'Webb-flasher';

  @override
  String get resourceRecoveryVideoButton => 'Återställningsvideo';

  @override
  String get resourceLegalLiability => 'Juridik & Ansvar';

  @override
  String get resourceLiabilityDisclaimerText =>
      'ELRS Mobile tillhandahålls i befintligt skick, utan någon form av garanti. Utvecklarna är inte ansvariga för någon skada, dataförlust eller icke-fungerande hårdvara som uppstår till följd av användningen av denna applikation, inklusive men inte begränsat till \"bricked\" mottagare, sändare eller flygkontroller.\n\nGenom att använda denna app accepterar du fullt ansvar för din hårdvara.';

  @override
  String get resourceViewFullDisclaimerButton =>
      'Visa fullständig friskrivning';

  @override
  String get disclaimerTitle => 'Använd på egen risk';

  @override
  String get disclaimerHeader =>
      'ELRS Mobile tillhandahålls i befintligt skick, utan någon form av garanti.';

  @override
  String get disclaimerLiability =>
      'Utvecklarna är inte ansvariga för någon skada, dataförlust eller icke-fungerande hårdvara som uppstår till följd av användningen av denna applikation, inklusive men inte begränsat till \"bricked\" mottagare, sändare eller flygkontroller.';

  @override
  String get disclaimerAgreement =>
      'Genom att använda denna app bekräftar du att du förstår riskerna med att flasha anpassad firmware och accepterar fullt ansvar för din hårdvara.';

  @override
  String get disclaimerVerification =>
      'Verifiera alltid mål- och firmware-versionen innan du flashar. Spara en kopia av din ursprungliga firmware om möjligt.';

  @override
  String get disclaimerUnderstand => 'Jag förstår';

  @override
  String get optionsTitle => 'Firmware-alternativ';

  @override
  String get optionsSubtitle => 'Konfigurera bindning och nätverksuppgifter.';

  @override
  String get wifiPasswordLabel => 'WiFi-lösenord';

  @override
  String get wifiOnIntervalLabel => 'Wi-Fi Automatisk på-intervall';

  @override
  String get regulatoryDomainLabel => 'Regulatoriskt område';

  @override
  String get regulatoryDomainSubGhzLabel => 'Regleringsdomän (900/433MHz)';

  @override
  String get regulatoryDomain2400Label => 'Regleringsdomän (2.4GHz)';

  @override
  String get regDomainIsm => 'ISM (2.4GHz)';

  @override
  String get regDomainEuLbt => 'EU CE (2.4GHz LBT)';

  @override
  String get regDomainAu915 => 'AU (915MHz)';

  @override
  String get regDomainFcc915 => 'FCC (915MHz)';

  @override
  String get regDomainEu868 => 'EU (868MHz)';

  @override
  String get regDomainIn866 => 'IN (866MHz)';

  @override
  String get regDomainAu433 => 'AU (433MHz)';

  @override
  String get regDomainEu433 => 'EU (433MHz)';

  @override
  String get regDomainUs433 => 'US (433MHz)';

  @override
  String get regDomainUs433Wide => 'US Wide (433MHz)';

  @override
  String get regDomainTh920 => 'TH (920MHz)';

  @override
  String get regDomainBr915 => 'BR (915MHz)';

  @override
  String get flashingStatusSaved => 'Firmware sparad';

  @override
  String get flashErrorNoTarget => 'Vänligen välj en målenhet.';

  @override
  String get flashErrorNoVersion => 'Vänligen välj en firmwareversion.';

  @override
  String get flashErrorNoDevice =>
      'Kan inte flasha: ingen ELRS-enhet ansluten.';

  @override
  String flashErrorDomainNeedsVersion(String domain, String version) {
    return '$domain needs ExpressLRS $version or newer. Choose a newer firmware version or another regulatory domain.';
  }

  @override
  String flashErrorChipMismatch(String targetChip, String deviceChip) {
    return 'Inkompatibelt chip: denna firmware är byggd för $targetChip, men den anslutna enheten är $deviceChip. Välj ett mål för samma chip.';
  }

  @override
  String get flashModeRxTx => 'RX/TX';

  @override
  String get flashModeBackpack => 'Ryggsäck';

  @override
  String get deviceKindRxTx => 'mottagare eller sändare';

  @override
  String get deviceKindBackpack => 'Ryggsäck';

  @override
  String get deviceKindTxBackpack => 'Sändarryggsäck';

  @override
  String get deviceKindVrxBackpack => 'VRx-ryggsäck';

  @override
  String get deviceKindTimerBackpack => 'Timerryggsäck';

  @override
  String get deviceKindAatBackpack => 'AAT-ryggsäck';

  @override
  String get flashErrorBackpackFirmwareOnRxTx =>
      'Den anslutna enheten är en mottagare eller sändare, inte en ryggsäck. Ryggsäcksfirmware är endast till för det separata ryggsäckswifi-chippet och skulle göra enheten obrukbar. Anslut till ryggsäckens egna hotspot eller byt till mottagar-/sändarfirmware.';

  @override
  String flashErrorRxTxFirmwareOnBackpack(String kind) {
    return 'Den anslutna enheten är en $kind, inte en mottagare eller sändare. En ryggsäck är ett separat wifi-chip med egen firmware, och mottagar-/sändarfirmware skulle göra den obrukbar. Byt till ryggsäcksfirmware eller anslut till din mottagares eller sändares egna hotspot.';
  }

  @override
  String flashErrorWrongBackpackType(String found, String expected) {
    return 'Den anslutna enheten är en $found, men denna firmware är för en $expected. Varje ryggsäckstyp kör endast sin egen firmware. Välj den firmware som matchar den anslutna enheten.';
  }

  @override
  String get backpackTypeLabel => 'Ryggsäckstyp';

  @override
  String get backpackConnectHelpLink => 'Hur ansluter jag till min ryggsäck?';

  @override
  String backpackConnectTitle(String kind) {
    return 'Anslut till din $kind';
  }

  @override
  String get backpackConnectStepTx1 =>
      'Slå på din sändare med TX-modulen installerad.';

  @override
  String get backpackConnectStepTx2 =>
      'Öppna WiFi Connectivity i ExpressLRS Lua-skriptet på radion och välj sedan Enable Backpack WiFi.';

  @override
  String get backpackConnectStepTx3 =>
      'Anslut din telefon till WiFi-nätverket \"ExpressLRS TX Backpack\" med lösenordet \"expresslrs\". Anslut inte till \"ExpressLRS TX\": det kan inte uppdatera ryggsäcken (Backpack).';

  @override
  String get backpackConnectStepTx4 =>
      'Gå tillbaka till den här appen. Ryggsäcken (Backpack) hittas automatiskt.';

  @override
  String get backpackConnectStepVrx1 =>
      'Slå på dina FPV-glasögon eller videomottagare och din radio med TX-modulen installerad. Ryggsäcken (Backpack) måste vara bunden till den sändaren (TX).';

  @override
  String get backpackConnectStepVrx2 =>
      'Öppna WiFi Connectivity i ExpressLRS Lua-skriptet på radion och välj sedan Enable VRx WiFi.';

  @override
  String get backpackConnectStepVrx3 =>
      'Anslut din telefon till WiFi-nätverket \"ExpressLRS VRx Backpack\" med lösenordet \"expresslrs\".';

  @override
  String get backpackConnectStepVrx4 =>
      'Gå tillbaka till den här appen. Ryggsäcken (Backpack) hittas automatiskt.';

  @override
  String get backpackConnectStepTimer1 =>
      'Se till att din tidtagare med Timer Backpack är påslagen.';

  @override
  String get backpackConnectStepTimer2 =>
      'Öppna inställningarna för ExpressLRS Backpack-pluginet i RotorHazard och välj Start Backpack WiFi.';

  @override
  String get backpackConnectStepTimer3 =>
      'Anslut din telefon till WiFi-nätverket \"ExpressLRS Timer Backpack\" med lösenordet \"expresslrs\".';

  @override
  String get backpackConnectStepTimer4 =>
      'Gå tillbaka till den här appen. Ryggsäcken (Backpack) hittas automatiskt.';

  @override
  String get backpackConnectStepAat1 => 'Slå på din antennstabilisator.';

  @override
  String get backpackConnectStepAat2 =>
      'Tryck på knappen på AAT Backpack en gång. Dess skärm visar \"Wifi mode\".';

  @override
  String get backpackConnectStepAat3 =>
      'Anslut till WiFi-nätverket \"ExpressLRS AAT Backpack\" med lösenordet \"expresslrs\" på din telefon.';

  @override
  String get backpackConnectStepAat4 =>
      'Gå tillbaka till den här appen. Backpack hittas automatiskt.';

  @override
  String get backpackFlashErrorUnconfirmed =>
      'Backpack frånskildes innan uppdateringen bekräftades, så den kanske inte har slutförts. Anslut till Backpacks WiFi-hotspot igen och kontrollera dess firmwareversion på instrumentpanelen. Om den inte har ändrats, uppdatera igen.';

  @override
  String get targetUnverifiedTitle => 'Målet ej verifierat';

  @override
  String get targetUnverifiedMessage =>
      'Backpack rapporterade inte vilken firmware den kör, så det valda målet kan inte kontrolleras. Fortsätt endast om du är säker på att det är rätt mål.';

  @override
  String get flashAnywayLabel => 'Uppdatera ändå';

  @override
  String get flashErrorOfflineFlash =>
      'Ingen internetåtkomst för att hämta saknade filer. Vänligen koppla från ELRS-enheten, ladda ner denna firmware via Firmwarehanteraren för att slutföra din cache, och försök igen.';

  @override
  String get flashErrorOfflineDownload =>
      'Ingen internetåtkomst. Du kan inte ladda ner firmware medan du är ansluten till ELRS-enhetens hotspot. Vänligen koppla från, ladda ner denna version via Firmwarehanteraren, och försök igen.';

  @override
  String get flashErrorFlashFailed => 'Flashning misslyckades.';

  @override
  String get flashErrorUnconfirmed =>
      'Enheten kopplades bort innan flashningen bekräftades, så den kanske inte har slutförts. Detta händer om den tappar ström eller startar om mitt under flashningen, och ibland vid en svag WiFi-länk efter en lyckad flashning. Kontrollera firmwareversionen i Enhetskonfiguration, och flasha igen om den inte har ändrats.';

  @override
  String get flashErrorDownloadFailed =>
      'Nedladdning av firmware misslyckades.';

  @override
  String get flashErrorDeviceAddressMissing =>
      'Anslutningen till enheten förlorades, så firmanwaren skickades inte. Vänta tills enheten visas som ansluten igen och försök sedan igen. Om den inte återansluter, anslut till enhetens WiFi-hotspot igen eller kontrollera att den är på ditt WiFi-nätverk.';

  @override
  String get flashErrorInvalidImage =>
      'Firmware-filen klarade inte säkerhetskontrollen och skickades inte till enheten. Radera den här versionen i Firmware-hanteraren, ladda ner den igen och försök igen.';

  @override
  String get flashErrorWrongMagicByte =>
      'Enheten avvisade denna firmware eftersom den inte är byggd för enhetens chip. Inget skrevs, och enheten fungerar fortfarande. Kontrollera att det valda målet matchar din hårdvara exakt och försök sedan igen.';

  @override
  String get flashErrorNotEnoughSpace =>
      'Fastprogramvaran är större än det tillgängliga utrymmet på enheten, så enheten nekade den. Ingenting skrevs. Kontrollera att det valda målet matchar din maskinvara. Om det gör det, flaska enheten med ExpressLRS Configurator via USB eller EdgeTX-passthrough i stället.';

  @override
  String get flashErrorUploadInterrupted =>
      'Anslutningen bröts under uppladdningen, så inget installerades och enheten har fortfarande sin gamla fastprogramvara. Enheten fastnar halvvägs genom uppdateringen tills den startas om: dra ut strömmen eller batteriet, sätt i det igen, återanslut och flaska sedan igen.';

  @override
  String get validationSsidTooLong => 'SSID måste vara 32 tecken eller mindre';

  @override
  String get validationPasswordTooShort =>
      'Lösenordet måste vara minst 8 tecken';

  @override
  String get validationPasswordTooLong => 'Lösenordet får vara högst 63 tecken';

  @override
  String get targetMismatchTitle => 'Mål matchar inte';

  @override
  String targetMismatchNamedMessage(
    String deviceProduct,
    String selectedProduct,
  ) {
    return 'Enheten rapporterar att den är en $deviceProduct, men du valde $selectedProduct.\n\nDetta kan vara helt i sin ordning: en enhet med fabriksfirmware eller äldre firmware rapporterar ibland ett tidigare namn för samma maskinvara, och vissa produkter har bytt namn.\n\nOm du är säker på att det valda målet är din maskinvara installerar \"Tvinga flas adecuado\" (eller Tvinga flas) ändå. Om det är fel mål kanske enheten inte fungerar som den ska förrän den flashas igen med rätt mål, vilket kan kräva en USB- eller passthrough-anslutning.';
  }

  @override
  String get targetMismatchUnnamedMessage =>
      'Det fastprogramvarumål du har valt skiljer sig från det som enheten rapporterar.\n\nDetta kan vara helt i sin ordning: en enhet med fabriksfirmware eller äldre firmware rapporterar ibland ett tidigare namn för samma maskinvara, och vissa produkter har bytt namn.\n\nOm du är säker på att det valda målet är din maskinvara installerar \"Tvinga flasning\" det ändå. Om det är fel mål kanske enheten inte fungerar som den ska förrän den flashas igen med rätt mål, vilket kan kräva en USB- eller passthrough-anslutning.';

  @override
  String backpackTargetMismatchMessage(
    String deviceTarget,
    String selectedProduct,
  ) {
    return 'Ryggsäcken (Backpack) kör fastprogramvarumålet $deviceTarget, men du valde $selectedProduct. Att flaska fel mål kan göra ryggsäcken obrukbar. Är du säker på att du vill tvinga fram flasning?';
  }

  @override
  String backpackTargetMismatchUnknownDeviceMessage(String selectedProduct) {
    return 'Ryggsäcken nekade denna fasta programvara eftersom den inte matchar hårdvaran den körs på. Du valde $selectedProduct. Att flassa fel måltavla kan göra ryggsäcken obrukbar. Är du säker på att du vill tvinga fram en flasning?';
  }

  @override
  String backpackTargetUnrecognisedMessage(
    String deviceTarget,
    String selectedProduct,
  ) {
    return 'Denna ryggsäck rapporterar firmware-målet $deviceTarget, vilket appen inte känner igen. Ryggsäckar som fortfarande har sin fabriksmjukvara rapporterar ofta ett eget namn, så detta är vanligt vid den första flasningen. Säkerställ att $selectedProduct är din hårdvara innan du flashar.';
  }

  @override
  String get forceFlashLabel => 'Tvinga flashning';

  @override
  String get useConnectedDeviceLabel => 'Använd ansluten enhet';

  @override
  String connectedDeviceTargetHint(String targetName) {
    return 'Ansluten enhet: $targetName';
  }

  @override
  String targetAutoUpdatedSnackbar(String targetName) {
    return 'Mål inställt på $targetName för den anslutna enheten';
  }

  @override
  String get noBindPhraseTitle => 'Ingen bindningsfras';

  @override
  String get noBindPhraseMessage =>
      'Ingen bindningsfras angiven. Fortsätt med standard (tom)?';

  @override
  String get flashSuccessSnackbar => 'Flashning slutförd!';

  @override
  String get firmwareSavedSnackbar => 'Firmware sparad!';

  @override
  String get flashSuccessMessage => 'Flashning lyckades! Enheten startas om.';

  @override
  String get stm32OtaWarning =>
      'STM32-mål valt: OTA-flashning stöds inte för denna maskinvara. Du kan bygga och spara denna firmware lokalt för att flasha manuellt via STLink eller Betaflight Passthrough.';

  @override
  String get downloadBinaryLabel => 'Ladda ner binärfil';

  @override
  String get waitingForDeviceLabel => 'Väntar på enhet...';

  @override
  String get otaUnavailableLabel => 'OTA OTILLGÄNGLIG';

  @override
  String get doneLabel => 'KLAR';

  @override
  String get targetSelectionTitle => 'Val av målenhet';

  @override
  String get deviceTypeLabel => 'Enhetstyp';

  @override
  String get deviceVendorLabel => 'Tillverkare';

  @override
  String get regulatoryFrequencyLabel => 'Reglering & Frekvens';

  @override
  String get deviceTargetLabel => 'Enhetsmodell';

  @override
  String get noFirmwareDownloadedButton =>
      'Ingen firmware nedladdad. Gå till Firmwarehanteraren';

  @override
  String hardwareRequiresVersion(String version) {
    return 'Hårdvaran kräver v$version eller nyare.';
  }

  @override
  String get downloadCompatibleFirmwareButton =>
      'Ladda ner kompatibel firmware';

  @override
  String get firmwareVersionLabel => 'Firmwareversion';

  @override
  String get firmwareVersionHelper => 'Välj den ELRS-version som ska flashas';

  @override
  String get cachedBadge => '(Sparad lokalt)';

  @override
  String errorLoadingVersions(String error) {
    return 'Fel vid inläsning av versioner: $error';
  }

  @override
  String get flashingProfileLabel => 'Flashningsprofil';

  @override
  String get addProfileTooltip => 'Lägg till profil';

  @override
  String get deleteProfileTooltip => 'Ta bort profil';

  @override
  String get bindingPhraseHelper => 'Din unika bindningsfras';

  @override
  String get addProfileTitle => 'Lägg till flashningsprofil';

  @override
  String get profileNameHint => 'Profilnamn (t.ex. Mina Drönare)';

  @override
  String get addLabel => 'Lägg till';

  @override
  String get deleteProfileTitle => 'Ta bort profil';

  @override
  String deleteProfileMessage(String name) {
    return 'Är du säker på att du vill ta bort profilen \"$name\"?';
  }

  @override
  String get deleteLabel => 'Ta bort';

  @override
  String get settingsCategoryProfilesNetwork => 'Profiler & Nätverk';

  @override
  String get settingsCategoryAppStorage => 'App & Lagring';

  @override
  String get settingsCategoryAdvancedDebug => 'Avancerat & Felsökning';

  @override
  String get settingsCategoryAboutLegal => 'Om & Juridiskt';

  @override
  String get settingsSectionRegulatoryDefaults => 'Regleringsstandarder';

  @override
  String get settingsSectionPreferences => 'Inställningar';

  @override
  String get settingsSectionPowerTools => 'Expertverktyg';

  @override
  String get settingsSectionDiagnostics => 'Diagnostik';

  @override
  String get regDomainUnknown => 'Okänd';

  @override
  String maxCachedVersionsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count versioner vardera för RX/TX- och ryggsäcks-firmware',
      one: '1 version vardera för RX/TX- och ryggsäcks-firmware',
    );
    return '$_temp0';
  }

  @override
  String editFieldTitle(String field) {
    return 'Redigera $field';
  }

  @override
  String enterFieldHint(String field) {
    return 'Ange $field';
  }

  @override
  String get luaPackageSavedSnackbar =>
      'Scripts saved. Delete elrs.lua from SCRIPTS/TOOLS on the radio\'s SD card, then extract the zip to the root of the card.';

  @override
  String get luaScriptSavedSnackbar => 'elrs.lua sparades till enheten!';

  @override
  String luaScriptSaveFailed(String error) {
    return 'Kunde inte spara skript: $error';
  }

  @override
  String debugReportSubmittedWithId(String eventId) {
    return 'Skickat! Händelse-ID: $eventId…';
  }

  @override
  String get debugReportSubmitted => 'Rapport skickades framgångsrikt!';

  @override
  String debugReportFailed(String error) {
    return 'Kunde inte skicka: $error';
  }

  @override
  String licenseLoadFailed(String error) {
    return 'Fel vid inläsning av licens: $error';
  }

  @override
  String get firmwareErrorLoadFailed => 'Kunde inte ladda firmwareversioner.';

  @override
  String get firmwareErrorOnHotspot =>
      'Kan inte ladda ner firmware när du är ansluten direkt till mottagarens Wi-Fi-hotspot. Koppla ifrån eller använd ett hemmanätverk.';

  @override
  String get firmwareErrorCacheFull =>
      'Cachegränsen har nåtts. Vänligen radera en gammal version.';

  @override
  String get firmwareErrorServerUnreachable =>
      'Kunde inte nå firmware-servern. Kontrollera din internetanslutning.';

  @override
  String get firmwareErrorDownloadInterrupted =>
      'Nedladdningen avbröts: nätverksanslutningen förlorades. Kontrollera din anslutning och försök igen.';

  @override
  String get firmwareErrorDownloadFailed =>
      'Misslyckades med att ladda ner firmware.';

  @override
  String get firmwareErrorDeleteFailed =>
      'Kunde inte radera denna firmwareversion.';

  @override
  String firmwareVersionTitle(String version) {
    return 'Version $version';
  }

  @override
  String get readyForOfflineUse => 'Redo för offlineanvändning';

  @override
  String storageUsedMb(double size) {
    final intl.NumberFormat sizeNumberFormat =
        intl.NumberFormat.decimalPatternDigits(
          locale: localeName,
          decimalDigits: 1,
        );
    final String sizeString = sizeNumberFormat.format(size);

    return 'Lagringsutrymme använt: $sizeString MB';
  }

  @override
  String cachedVersionsOfLimit(int count, int limit) {
    return '$count / $limit Versioner';
  }

  @override
  String get splashTagline => 'OBEROENDE KONFIGURATIONSVERKTYG';

  @override
  String get splashDisclaimer =>
      'Ingen officiell ExpressLRS-produkt.\nKompatibel med 3.3.x/4.x firmware.';

  @override
  String get unknownDeviceName => 'ELRS-enhet';

  @override
  String get unknownIpLabel => 'Okänd IP';

  @override
  String get firmwareBinariesFileType => 'Firmware-binärer';

  @override
  String helpContentLoadFailed(String error) {
    return 'Det gick inte att ladda hjälpinnehåll: $error';
  }

  @override
  String get updateAvailableTitle => 'Uppdatering tillgänglig';

  @override
  String updateAvailableMessage(String version, String currentVersion) {
    return 'Version $version är tillgänglig. Du använder version $currentVersion.';
  }

  @override
  String get updateInstallHint =>
      'Ladda ner den nya APK-filen och öppna den för att installera. Dina inställningar och profiler kommer att behållas.';

  @override
  String get updateDownloadButton => 'Ladda ner';

  @override
  String get updateSkipVersionButton => 'Hoppa över denna version';

  @override
  String get updateLaterButton => 'Senare';

  @override
  String get checkForUpdatesLabel => 'Sök efter uppdateringar';

  @override
  String get updateUpToDateMessage => 'Du använder den senaste versionen.';

  @override
  String get updateCheckFailedMessage =>
      'Kunde inte söka efter uppdateringar. Kontrollera din internetanslutning och försök igen.';

  @override
  String get secureDataLostTitle => 'Sparade inställningar återställda';

  @override
  String get secureDataLostMessage =>
      'Dina sparade flashningsprofiler, bindningsfras och Wi-Fi-inställningar kunde inte överföras från den äldre versionen av appen du uppdaterade ifrån. Vänligen ange dem igen i Inställningar.';

  @override
  String get flashLocalFileLabel => 'Flash Local File';

  @override
  String get localFlashConfirmTitle => 'Flash This File?';

  @override
  String localFlashFileSummary(String fileName, int sizeKb, String chip) {
    return '$fileName\n$sizeKb KB · $chip';
  }

  @override
  String get localFlashChipUnknown => 'Chip not detected';

  @override
  String get localFlashConfirmMessage =>
      'The file is sent to the device exactly as it is. The app adds nothing to it: no binding phrase, Wi-Fi settings, regulatory domain or hardware layout, so anything the device needs must already be built into the file.\n\nOnly flash firmware you built or trust for this exact device. The wrong file can leave the device unusable until it is flashed again over USB or passthrough.';

  @override
  String get localFlashMismatchMessage =>
      'The device reports that this file is built for a different target.\n\nIf you\'re sure the file is right for this hardware, Force Flash installs it anyway. If it\'s the wrong file, the device may not work properly until it is flashed again with the right one, which can need a USB or passthrough connection.';

  @override
  String get localFirmwareUnreadable => 'Couldn\'t read the selected file.';

  @override
  String get localFirmwareEmpty => 'The selected file is empty.';

  @override
  String localFirmwareTooLarge(int maxMb) {
    return 'The selected file is too large to be a firmware image (over $maxMb MB).';
  }

  @override
  String get localFirmwareNotEspImage =>
      'The selected file isn\'t an ESP firmware image (.bin or .bin.gz). STM32 devices can\'t be updated over Wi-Fi.';

  @override
  String get localFirmwareMergedImage =>
      'This is a full flash image that includes the bootloader. Wi-Fi updates need just the firmware image: use the firmware.bin from your build.';

  @override
  String get localFirmwareGzipNotSupported =>
      'This device only accepts uncompressed firmware. Select the .bin file instead of the .gz file.';

  @override
  String localFirmwareChipMismatch(String imageChip, String deviceChip) {
    return 'Incompatible chip: this file is built for $imageChip, but the connected device is $deviceChip.';
  }
}
