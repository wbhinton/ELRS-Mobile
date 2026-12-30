// ignore_for_file: deprecated_member_use

// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Dutch Flemish (`nl`).
class AppLocalizationsNl extends AppLocalizations {
  AppLocalizationsNl([String locale = 'nl']) : super(locale);

  @override
  String get bindingPhraseLabel => 'Bindingszin';

  @override
  String get networkSsidLabel => 'Wifi-SSID';

  @override
  String get flashingButtonLabel => 'Flashen';

  @override
  String get flashingStatusLocating => 'Firmware zoeken';

  @override
  String get flashingStatusUnpacking => 'Firmware uitpakken';

  @override
  String get flashingStatusDownloading => 'Firmware downloaden';

  @override
  String get flashingStatusBuilding => 'Firmware samenstellen';

  @override
  String get flashingStatusUploading => 'Uploaden naar apparaat';

  @override
  String get flashingStatusFinalizing =>
      'Wegschrijven naar apparaat — Even geduld';

  @override
  String get flashDeviceLabel => 'Apparaat flashen';

  @override
  String get deviceConfigLabel => 'Apparaatconfiguratie';

  @override
  String get firmwareManagerLabel => 'Firmwarebeheer';

  @override
  String get settingsLabel => 'Instellingen';

  @override
  String get helpSupportLabel => 'Help en ondersteuning';

  @override
  String get noDeviceFoundLabel => 'Geen apparaat gevonden';

  @override
  String get retryLabel => 'Opnieuw proberen';

  @override
  String get noDeviceFoundHint =>
      'Maak verbinding met de wifi-hotspot van je apparaat of met dezelfde wifi als het apparaat.';

  @override
  String get wifiSettingsLabel => 'Wifi-instellingen';

  @override
  String get enterIpAddressLabel => 'IP-adres invoeren';

  @override
  String get connectHelpLink => 'Verbinding maken';

  @override
  String get connectHelpTitle => 'Verbinden met je apparaat';

  @override
  String get connectHelpStep1 =>
      'Zet het apparaat in de wifi-modus. Een ontvanger start de wifi automatisch ongeveer 60 seconden na het inschakelen als er geen zender mee verbindt. Open voor een zender het ExpressLRS Lua-script op de zender, kies WiFi Connectivity en vervolgens Enable WiFi.';

  @override
  String get connectHelpStep2 =>
      'Als het apparaat is geflasht met je thuis-wifi-gegevens, maakt het verbinding met je thuisnetwerk. Zorg dat je telefoon op hetzelfde netwerk zit en de app vindt het apparaat vanzelf.';

  @override
  String get connectHelpStep3 =>
      'Maak anders verbinding met de eigen wifi-hotspot van het apparaat: \"ExpressLRS RX\" voor een ontvanger of \"ExpressLRS TX\" voor een zender, met het wachtwoord \"expresslrs\".';

  @override
  String get connectHelpStep4 =>
      'Nog steeds niet gevonden? Voer het IP-adres van het apparaat in. Op de hotspot van het apparaat zelf is dit 10.0.0.1.';

  @override
  String get wifiSettingsUnavailable =>
      'Kan wifi-instellingen niet openen. Open deze via de instellingen van je telefoon om verbinding te maken met de hotspot van het apparaat.';

  @override
  String get manualConnectionLabel => 'Handmatige verbinding';

  @override
  String get manualIpOverrideLabel => 'Handmatige IP-overschrijving';

  @override
  String get connectLabel => 'Verbinden';

  @override
  String get cancelLabel => 'Annuleren';

  @override
  String get matchedLabel => 'Overeenkomst';

  @override
  String get mismatchLabel => 'Geen overeenkomst';

  @override
  String connectedLabel(String ip) {
    return 'Verbonden: $ip';
  }

  @override
  String get default24GHzDomainLabel => 'Standaard 2.4GHz-domein';

  @override
  String get defaultSubGHzDomainLabel => 'Standaard Sub-GHz-domein';

  @override
  String get globalBindingPhraseLabel => 'Globale bindingszin';

  @override
  String get homeWifiSsidLabel => 'Thuis-wifi-SSID';

  @override
  String get homeWifiPasswordLabel => 'Thuis-wifi-wachtwoord';

  @override
  String get manageCachedFirmwareLabel => 'Gecachete firmware beheren';

  @override
  String get downloadOrDeleteOfflineFirmwareLabel =>
      'Offline firmware downloaden of verwijderen';

  @override
  String get maxCachedVersionsLabel => 'Max. gecachete versies';

  @override
  String get clearFirmwareCacheLabel => 'Firmwarecache wissen';

  @override
  String get deleteAllDownloadedFirmwareFilesLabel =>
      'Alle gedownloade firmwarebestanden verwijderen';

  @override
  String get clearLabel => 'WISSEN';

  @override
  String get appVersionLabel => 'Appversie';

  @override
  String get legalLicenseLabel => 'Juridisch en licentie';

  @override
  String get standardDisclaimerAndGplv3Label =>
      'Standaard disclaimer en GPLv3-licentie';

  @override
  String get supportDevelopmentLabel => 'Ondersteun de ontwikkeling';

  @override
  String get supportDevelopmentSubtitle =>
      'Ondersteun de ontwikkelaar via Ko-fi';

  @override
  String get shareAnalyticsLabel => 'Analytics delen';

  @override
  String get shareAnalyticsSubtitle =>
      'Help de app te verbeteren door anonieme gebruiksgegevens te delen';

  @override
  String get expertModeLabel => 'Expertmodus';

  @override
  String get expertModeSubtitle =>
      'Schakel geavanceerde firmwareverwerking en downloads in';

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
  String get submitDebugReportLabel => 'Debugrapport indienen bij Sentry';

  @override
  String get submitDebugReportSubtitle =>
      'Help ons bugs op te lossen door anonieme systeemlogs te delen';

  @override
  String get clearFirmwareCacheTitle => 'Firmwarecache wissen?';

  @override
  String get clearFirmwareCacheMessage =>
      'Hiermee worden alle gedownloade firmware-zipbestanden verwijderd. U moet ze opnieuw downloaden als u offline wilt flashen.';

  @override
  String get clearAllLabel => 'ALLES WISSEN';

  @override
  String get submitDebugReportTitle => 'Debugrapport indienen';

  @override
  String get submitDebugReportMessage =>
      'Hiermee worden uw apparaatinformatie en app-logs naar Sentry verzonden voor debugging. Geen persoonlijke informatie zoals bindingszinnen of wifi-wachtwoorden wordt opgenomen.';

  @override
  String get describeIssueHint =>
      'Beschrijf alstublieft het probleem dat u ervaart...';

  @override
  String get proceedLabel => 'Doorgaan';

  @override
  String get submittingReportProgress => 'Rapport indienen…';

  @override
  String get saveLabel => 'Opslaan';

  @override
  String get notSetLabel => 'Niet ingesteld';

  @override
  String get languageOverrideLabel => 'Taal';

  @override
  String get languageOverrideSystemDefault => 'Systeemstandaard';

  @override
  String get legalNoticeSectionTitle => 'Juridische kennisgeving';

  @override
  String get legalNoticeSectionText =>
      'ELRS Mobile is een gratis en open-source (FOSS) project, onafhankelijk ontwikkeld door Weston Hinton. Dit project is geen officieel product van ExpressLRS LLC en wordt niet officieel ondersteund, goedgekeurd of gecertificeerd door het ExpressLRS ontwikkelteam.';

  @override
  String get trademarkNoticeSectionTitle => 'Handelsmerkverklaring';

  @override
  String get trademarkNoticeSectionText =>
      'ExpressLRS en het ExpressLRS logo zijn handelsmerken van ExpressLRS LLC. Het gebruik van deze merken is uitsluitend voor beschrijvende en compatibiliteitsdoeleinden. Voor de officiële ExpressLRS configurator en documentatie, bezoek expresslrs.org.';

  @override
  String get officialSupportSectionTitle => 'Officiële ondersteuning';

  @override
  String get officialSupportSectionText =>
      'Ondersteun het officiële ExpressLRS project: ';

  @override
  String get donateOpenCollectiveLabel => 'Doneer via Open Collective';

  @override
  String get softwareLicenseSectionTitle => 'Softwarelicentie';

  @override
  String get gplv3NoticeText =>
      'Dit project is gelicentieerd onder de GNU General Public License v3.0.';

  @override
  String get tabFlashingGuide => 'Flashgids';

  @override
  String get tabFaq => 'Veelgestelde vragen';

  @override
  String get tabResources => 'Bronnen';

  @override
  String get resourceCommunitySupport => 'Community & ondersteuning';

  @override
  String get resourceDiscordCommunity => 'Discord community';

  @override
  String get resourceJoinDiscord => 'Word lid van de ELRS Discord';

  @override
  String get resourceGithubRepo => 'GitHub repository';

  @override
  String get resourceFlashRecovery => 'Flashherstel';

  @override
  String get resourceDeviceUnresponsiveInfo =>
      'Als uw apparaat niet reageert na een mislukte flash:';

  @override
  String get resourceRecoveryStep1 =>
      'Houd de BOOT-knop ingedrukt terwijl u het apparaat via USB aansluit om de bootloader-modus te openen.';

  @override
  String get resourceRecoveryStep2 =>
      'Gebruik de ELRS Web Flasher op expresslrs.org/flasher om opnieuw te flashen via USB/UART.';

  @override
  String get resourceRecoveryStep3 =>
      'Voor apparaten met wifi-functionaliteit, houd BOOT 60 seconden ingedrukt om de wifi-hotspot herstelmodus te activeren.';

  @override
  String get resourceRecoveryStep4 =>
      'Word lid van #help op de ELRS Discord — de community kan meestal elk apparaat herstellen.';

  @override
  String get resourceBardwellGuideRecommended =>
      'De \'unbricking\'-handleiding van Joshua Bardwell wordt ten zeerste aanbevolen:';

  @override
  String get resourceWebFlasherButton => 'Web Flasher';

  @override
  String get resourceRecoveryVideoButton => 'Herstelvideo';

  @override
  String get resourceLegalLiability => 'Juridisch & aansprakelijkheid';

  @override
  String get resourceLiabilityDisclaimerText =>
      'ELRS Mobile wordt \'as-is\' geleverd, zonder enige vorm van garantie. De ontwikkelaars zijn niet verantwoordelijk voor enige schade, gegevensverlies of niet-functionerende hardware die voortvloeit uit het gebruik van deze applicatie, inclusief maar niet beperkt tot \'gebrickte\' ontvangers, zenders of vluchtcontrollers.\n\nDoor deze app te gebruiken, aanvaardt u de volledige verantwoordelijkheid voor uw hardware.';

  @override
  String get resourceViewFullDisclaimerButton => 'Bekijk volledige disclaimer';

  @override
  String get disclaimerTitle => 'Gebruik op eigen risico';

  @override
  String get disclaimerHeader =>
      'ELRS Mobile wordt \'as-is\' geleverd, zonder enige vorm van garantie.';

  @override
  String get disclaimerLiability =>
      'De ontwikkelaars zijn niet verantwoordelijk voor enige schade, gegevensverlies of niet-functionerende hardware die voortvloeit uit het gebruik van deze applicatie, inclusief maar niet beperkt tot \'gebrickte\' ontvangers, zenders of vluchtcontrollers.';

  @override
  String get disclaimerAgreement =>
      'Door deze app te gebruiken, bevestigt u dat u de risico\'s van het flashen van aangepaste firmware begrijpt en de volledige verantwoordelijkheid voor uw hardware aanvaardt.';

  @override
  String get disclaimerVerification =>
      'Verifieer altijd het doelapparaat en de firmwareversie voordat u flasht. Bewaar indien mogelijk een kopie van uw originele firmware.';

  @override
  String get disclaimerUnderstand => 'Ik begrijp het';

  @override
  String get optionsTitle => 'Firmware-opties';

  @override
  String get optionsSubtitle => 'Configureer binding en netwerkgegevens.';

  @override
  String get wifiPasswordLabel => 'Wifi-wachtwoord';

  @override
  String get wifiOnIntervalLabel => 'WiFi automatische inschakelinterval';

  @override
  String get regulatoryDomainLabel => 'Regelgevingsdomein';

  @override
  String get regulatoryDomainSubGhzLabel => 'Regelgevend domein (900/433MHz)';

  @override
  String get regulatoryDomain2400Label => 'Regelgevend domein (2,4GHz)';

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
  String get flashingStatusSaved => 'Firmware opgeslagen';

  @override
  String get flashErrorNoTarget => 'Selecteer een doelapparaat.';

  @override
  String get flashErrorNoVersion => 'Selecteer een firmwareversie.';

  @override
  String get flashErrorNoDevice =>
      'Flashen onmogelijk: geen ELRS-apparaat verbonden.';

  @override
  String flashErrorDomainNeedsVersion(String domain, String version) {
    return '$domain needs ExpressLRS $version or newer. Choose a newer firmware version or another regulatory domain.';
  }

  @override
  String flashErrorChipMismatch(String targetChip, String deviceChip) {
    return 'Incompatibele chip: deze firmware is gebouwd voor $targetChip, maar het verbonden apparaat is $deviceChip. Selecteer een doel voor dezelfde chip.';
  }

  @override
  String get flashModeRxTx => 'RX/TX';

  @override
  String get flashModeBackpack => 'Backpack';

  @override
  String get deviceKindRxTx => 'ontvanger of zender';

  @override
  String get deviceKindBackpack => 'Backpack';

  @override
  String get deviceKindTxBackpack => 'TX-backpack';

  @override
  String get deviceKindVrxBackpack => 'VRx-backpack';

  @override
  String get deviceKindTimerBackpack => 'Timer-backpack';

  @override
  String get deviceKindAatBackpack => 'AAT-backpack';

  @override
  String get flashErrorBackpackFirmwareOnRxTx =>
      'Het verbonden apparaat is een ontvanger of zender, geen backpack. Backpack-firmware is alleen voor de aparte backpack-wifi-chip en zou dit apparaat onbruikbaar maken. Maak verbinding met het eigen wifi-punt van de backpack, of schakel over op ontvanger-/zenderfirmware.';

  @override
  String flashErrorRxTxFirmwareOnBackpack(String kind) {
    return 'Het verbonden apparaat is een $kind, geen ontvanger of zender. Een backpack is een aparte wifi-chip met eigen firmware, en ontvanger-/zenderfirmware zou hem onbruikbaar maken. Schakel over op backpack-firmware of maak verbinding met het wifi-punt van je ontvanger of zender.';
  }

  @override
  String flashErrorWrongBackpackType(String found, String expected) {
    return 'Het verbonden apparaat is een $found, maar deze firmware is voor een $expected. Elk type backpack gebruikt uitsluitend zijn eigen firmware. Selecteer de firmware die overeenkomt met het verbonden apparaat.';
  }

  @override
  String get backpackTypeLabel => 'Type backpack';

  @override
  String get backpackConnectHelpLink =>
      'Hoe maak ik verbinding met mijn backpack?';

  @override
  String backpackConnectTitle(String kind) {
    return 'Verbinden met je $kind';
  }

  @override
  String get backpackConnectStepTx1 =>
      'Schakel je zender in met de TX-module geïnstalleerd.';

  @override
  String get backpackConnectStepTx2 =>
      'Open in het ExpressLRS Lua-script op de handzender \'WiFi Connectivity\' en kies vervolgens \'Enable Backpack WiFi\'.';

  @override
  String get backpackConnectStepTx3 =>
      'Verbind op je telefoon met het wifinetwerk \"ExpressLRS TX Backpack\" met het wachtwoord \"expresslrs\". Maak geen verbinding met \"ExpressLRS TX\": hiermee kan de Backpack niet worden geüpdatet.';

  @override
  String get backpackConnectStepTx4 =>
      'Keer terug naar deze app. De Backpack wordt automatisch gedetecteerd.';

  @override
  String get backpackConnectStepVrx1 =>
      'Schakel je FPV-bril of videiontvanger in, evenals je handzender met de TX-module geïnstalleerd. De Backpack moet aan die TX zijn gebonden.';

  @override
  String get backpackConnectStepVrx2 =>
      'Open in het ExpressLRS Lua-script op de handzender \'WiFi Connectivity\' en kies vervolgens \'Enable VRx WiFi\'.';

  @override
  String get backpackConnectStepVrx3 =>
      'Verbind op je telefoon met het wifinetwerk \"ExpressLRS VRx Backpack\" met het wachtwoord \"expresslrs\".';

  @override
  String get backpackConnectStepVrx4 =>
      'Keer terug naar deze app. De Backpack wordt automatisch gedetecteerd.';

  @override
  String get backpackConnectStepTimer1 =>
      'Zorg ervoor dat je racetimer met de Timer Backpack is ingeschakeld.';

  @override
  String get backpackConnectStepTimer2 =>
      'Open in RotorHazard de instellingen van de ExpressLRS Backpack-plugin en kies \'Start Backpack WiFi\'.';

  @override
  String get backpackConnectStepTimer3 =>
      'Verbind op je telefoon met het wifinetwerk \"ExpressLRS Timer Backpack\" met het wachtwoord \"expresslrs\".';

  @override
  String get backpackConnectStepTimer4 =>
      'Keer terug naar deze app. De Backpack wordt automatisch gedetecteerd.';

  @override
  String get backpackConnectStepAat1 => 'Schakel je antennetracker in.';

  @override
  String get backpackConnectStepAat2 =>
      'Druk één keer op de knop op de AAT Backpack. Het scherm toont \"Wifi mode\".';

  @override
  String get backpackConnectStepAat3 =>
      'Verbind je telefoon met het wifi-netwerk \"ExpressLRS AAT Backpack\" met het wachtwoord \"expresslrs\".';

  @override
  String get backpackConnectStepAat4 =>
      'Keer terug naar deze app. De Backpack wordt automatisch gevonden.';

  @override
  String get backpackFlashErrorUnconfirmed =>
      'De Backpack is losgekoppeld voordat de update werd bevestigd, dus deze is mogelijk niet voltooid. Maak opnieuw verbinding met het wifi-hotspot van de Backpack en controleer de firmwareversie op het dashboard. Als deze niet is gewijzigd, flash dan opnieuw.';

  @override
  String get targetUnverifiedTitle => 'Doel niet geverifieerd';

  @override
  String get targetUnverifiedMessage =>
      'De Backpack heeft niet gerapporteerd welke firmware erop draait, dus het geselecteerde doel kan niet worden gecontroleerd. Ga alleen door als je zeker weet dat dit het juiste doel is.';

  @override
  String get flashAnywayLabel => 'Toch flashen';

  @override
  String get flashErrorOfflineFlash =>
      'Geen internettoegang om ontbrekende bestanden op te halen. Koppel los van het ELRS-apparaat, download deze firmware via de Firmwarebeheerder om uw cache te voltooien en probeer het opnieuw.';

  @override
  String get flashErrorOfflineDownload =>
      'Geen internettoegang. U kunt geen firmware downloaden terwijl u verbonden bent met de hotspot van het ELRS-apparaat. Koppel los, download deze versie via de Firmwarebeheerder en probeer het opnieuw.';

  @override
  String get flashErrorFlashFailed => 'Flashen mislukt.';

  @override
  String get flashErrorUnconfirmed =>
      'Het apparaat heeft de verbinding verbroken voordat de flash bevestigd kon worden, dus het is mogelijk niet voltooid. Dit gebeurt als het de stroom verliest of opnieuw opstart tijdens het flashen, en soms bij een zwakke wifi-verbinding na een succesvolle flash. Controleer de firmwareversie in Apparaatconfiguratie en flash opnieuw als deze niet is gewijzigd.';

  @override
  String get flashErrorDownloadFailed => 'Firmware downloaden mislukt.';

  @override
  String get flashErrorDeviceAddressMissing =>
      'De verbinding met het apparaat is verloren, dus de firmware is niet verzonden. Wacht tot het apparaat aangeeft dat het weer is verbonden en probeer het opnieuw. Als het geen verbinding meer maakt, maak dan opnieuw verbinding met het wifi-hotspot van het apparaat of controleer of het zich op je wifi-netwerk bevindt.';

  @override
  String get flashErrorInvalidImage =>
      'Het firmwarebestand is niet door een veiligheidscontrole gekomen en is niet naar het apparaat verzonden. Verwijder deze versie in Beheer firmware, download deze opnieuw en probeer het opnieuw.';

  @override
  String get flashErrorWrongMagicByte =>
      'Het apparaat heeft deze firmware geweigerd omdat deze niet is gebouwd voor de chip van het apparaat. Er is niets geschreven en het apparaat werkt nog steeds. Controleer of het geselecteerde doel exact overeenkomt met je hardware en probeer het dan opnieuw.';

  @override
  String get flashErrorNotEnoughSpace =>
      'De firmware is groter dan de beschikbare ruimte op het apparaat, dus het apparaat heeft deze geweigerd. Er is niets geschreven. Controleer of het geselecteerde doel overeenkomt met uw hardware. Zo ja, flits dit apparaat dan in plaats daarvan met de ExpressLRS Configurator via USB of EdgeTX passthrough.';

  @override
  String get flashErrorUploadInterrupted =>
      'De verbinding werd verbroken tijdens het uploaden, dus er is niets geïnstalleerd en het apparaat heeft nog steeds zijn oude firmware. Het apparaat blijft halverwege de update hangen totdat het opnieuw wordt opgestart: koppel de voeding of de batterij los, sluit deze weer aan, maak opnieuw verbinding en flits dan opnieuw.';

  @override
  String get validationSsidTooLong => 'SSID mag maximaal 32 tekens bevatten.';

  @override
  String get validationPasswordTooShort =>
      'Wachtwoord moet minimaal 8 tekens bevatten.';

  @override
  String get validationPasswordTooLong =>
      'Wachtwoord mag maximaal 63 tekens bevatten.';

  @override
  String get targetMismatchTitle => 'Doel komt niet overeen';

  @override
  String targetMismatchNamedMessage(
    String deviceProduct,
    String selectedProduct,
  ) {
    return 'Het apparaat meldt dat het een $deviceProduct is, maar u heeft $selectedProduct geselecteerd.\n\nDit kan geen kwaad: een apparaat met fabrieksfirmware of oudere firmware meldt soms een eerdere naam voor dezelfde hardware, en sommige producten zijn hernoemd.\n\nAls u zeker weet dat het geselecteerde doel uw hardware is, installeert Force Flash het alsnog. Als het het verkeerde doel is, werkt het apparaat mogelijk niet goed totdat het opnieuw wordt geflits met de juiste, wat mogelijk een USB- of passthrough-verbinding vereist.';
  }

  @override
  String get targetMismatchUnnamedMessage =>
      'Het door u geselecteerde firmwaredoel verschilt van het doel dat het apparaat meldt.\n\nDit kan geen kwaad: een apparaat met fabrieksfirmware of oudere firmware meldt soms een eerdere naam voor dezelfde hardware, en sommige producten zijn hernoemd.\n\nAls u zeker weet dat het geselecteerde doel uw hardware is, installeert Force Flash het alsnog. Als het het verkeerde doel is, werkt het apparaat mogelijk niet goed totdat het opnieuw wordt geflits met de juiste, wat mogelijk een USB- of passthrough-verbinding vereist.';

  @override
  String backpackTargetMismatchMessage(
    String deviceTarget,
    String selectedProduct,
  ) {
    return 'De Backpack draait het firmwaredoel $deviceTarget, maar u heeft $selectedProduct geselecteerd. Het flitsen van het verkeerde doel kan de Backpack onbruikbaar maken. Weet u zeker dat u wilt doorgaan met geforceerd flitsen?';
  }

  @override
  String backpackTargetMismatchUnknownDeviceMessage(String selectedProduct) {
    return 'De Backpack weigert deze firmware omdat deze niet overeenkomt met de hardware waarop deze wordt uitgevoerd. Je hebt $selectedProduct geselecteerd. Het flashen van een verkeerd doel kan de Backpack onbruikbaar maken. Weet je zeker dat je geforceerd wilt flashen?';
  }

  @override
  String backpackTargetUnrecognisedMessage(
    String deviceTarget,
    String selectedProduct,
  ) {
    return 'Deze Backpack rapporteert het firmwaretarget $deviceTarget, dat niet wordt herkend door de app. Backpacks die nog op hun fabrieksfirmware draaien rapporteren vaak een eigen naam, dus dit komt veel voor bij de eerste flash. Zorg ervoor dat $selectedProduct je hardware is voordat je gaat flashen.';
  }

  @override
  String get forceFlashLabel => 'GEFORCEERD FLASHE N';

  @override
  String get useConnectedDeviceLabel => 'Verbonden apparaat gebruiken';

  @override
  String connectedDeviceTargetHint(String targetName) {
    return 'Verbonden apparaat: $targetName';
  }

  @override
  String targetAutoUpdatedSnackbar(String targetName) {
    return 'Target ingesteld op $targetName voor het verbonden apparaat';
  }

  @override
  String get noBindPhraseTitle => 'Geen Bindingsfrase';

  @override
  String get noBindPhraseMessage =>
      'Er is geen bindingsfrase ingesteld. Doorgaan met de standaard (leeg)?';

  @override
  String get flashSuccessSnackbar => 'Flashen succesvol voltooid!';

  @override
  String get firmwareSavedSnackbar => 'Firmware succesvol opgeslagen!';

  @override
  String get flashSuccessMessage =>
      'Flashen succesvol! Apparaat wordt opnieuw opgestart.';

  @override
  String get stm32OtaWarning =>
      'STM32-doel geselecteerd: OTA-flashen wordt niet ondersteund voor deze hardware. U kunt deze firmware lokaal bouwen en opslaan om handmatig te flashen via STLink of Betaflight Passthrough.';

  @override
  String get downloadBinaryLabel => 'BINAIR BESTAND DOWNLOADEN';

  @override
  String get waitingForDeviceLabel => 'WACHTEN OP APPARAAT...';

  @override
  String get otaUnavailableLabel => 'OTA niet beschikbaar';

  @override
  String get doneLabel => 'Klaar';

  @override
  String get targetSelectionTitle => 'Doelselectie';

  @override
  String get deviceTypeLabel => 'Apparaattype';

  @override
  String get deviceVendorLabel => 'Apparaatfabrikant';

  @override
  String get regulatoryFrequencyLabel => 'Regulering & Frequentie';

  @override
  String get deviceTargetLabel => 'Doelapparaat';

  @override
  String get noFirmwareDownloadedButton =>
      'Geen firmware gedownload. Ga naar Firmwarebeheer';

  @override
  String hardwareRequiresVersion(String version) {
    return 'Hardware vereist v$version of nieuwer.';
  }

  @override
  String get downloadCompatibleFirmwareButton =>
      'Compatibele firmware downloaden';

  @override
  String get firmwareVersionLabel => 'Firmwareversie';

  @override
  String get firmwareVersionHelper => 'Selecteer de ELRS-versie om te flashen';

  @override
  String get cachedBadge => '(In cache)';

  @override
  String errorLoadingVersions(String error) {
    return 'Fout bij laden versies: $error';
  }

  @override
  String get flashingProfileLabel => 'Flashprofiel';

  @override
  String get addProfileTooltip => 'Profiel toevoegen';

  @override
  String get deleteProfileTooltip => 'Profiel verwijderen';

  @override
  String get bindingPhraseHelper => 'Je unieke bindingsfrase';

  @override
  String get addProfileTitle => 'Flashprofiel toevoegen';

  @override
  String get profileNameHint => 'Profielnaam (bijv. Mijn Quads)';

  @override
  String get addLabel => 'Toevoegen';

  @override
  String get deleteProfileTitle => 'Profiel verwijderen';

  @override
  String deleteProfileMessage(String name) {
    return 'Weet je zeker dat je profiel \"$name\" wilt verwijderen?';
  }

  @override
  String get deleteLabel => 'Verwijderen';

  @override
  String get settingsCategoryProfilesNetwork => 'Profielen & Netwerk';

  @override
  String get settingsCategoryAppStorage => 'App & Opslag';

  @override
  String get settingsCategoryAdvancedDebug => 'Geavanceerd & Foutopsporing';

  @override
  String get settingsCategoryAboutLegal => 'Over & Juridisch';

  @override
  String get settingsSectionRegulatoryDefaults => 'Standaard Regelgeving';

  @override
  String get settingsSectionPreferences => 'Voorkeuren';

  @override
  String get settingsSectionPowerTools => 'Geavanceerde Hulpmiddelen';

  @override
  String get settingsSectionDiagnostics => 'Diagnostiek';

  @override
  String get regDomainUnknown => 'Onbekend';

  @override
  String maxCachedVersionsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count versies elk voor RX/TX- en Backpack-firmware',
      one: '1 versie elk voor RX/TX- en Backpack-firmware',
    );
    return '$_temp0';
  }

  @override
  String editFieldTitle(String field) {
    return '$field bewerken';
  }

  @override
  String enterFieldHint(String field) {
    return 'Voer $field in';
  }

  @override
  String get luaPackageSavedSnackbar =>
      'Scripts saved. Delete elrs.lua from SCRIPTS/TOOLS on the radio\'s SD card, then extract the zip to the root of the card.';

  @override
  String get luaScriptSavedSnackbar => 'elrs.lua opgeslagen op apparaat!';

  @override
  String luaScriptSaveFailed(String error) {
    return 'Opslaan van script mislukt: $error';
  }

  @override
  String debugReportSubmittedWithId(String eventId) {
    return 'Verzonden! Gebeurtenis-ID: $eventId…';
  }

  @override
  String get debugReportSubmitted => 'Rapport succesvol verzonden!';

  @override
  String debugReportFailed(String error) {
    return 'Verzenden mislukt: $error';
  }

  @override
  String licenseLoadFailed(String error) {
    return 'Fout bij laden licentie: $error';
  }

  @override
  String get firmwareErrorLoadFailed => 'Kon firmwareversies niet laden.';

  @override
  String get firmwareErrorOnHotspot =>
      'Kan firmware niet downloaden terwijl u direct verbonden bent met de wifi-hotspot van de ontvanger. Verbreek de verbinding of gebruik een thuisnetwerk.';

  @override
  String get firmwareErrorCacheFull =>
      'Cachelimiet bereikt. Verwijder een oudere versie.';

  @override
  String get firmwareErrorServerUnreachable =>
      'Kan de firmwareserver niet bereiken. Controleer uw internetverbinding.';

  @override
  String get firmwareErrorDownloadInterrupted =>
      'Download onderbroken: de netwerkverbinding is verloren gegaan. Controleer uw verbinding en probeer het opnieuw.';

  @override
  String get firmwareErrorDownloadFailed => 'Firmware downloaden mislukt.';

  @override
  String get firmwareErrorDeleteFailed =>
      'Kon deze firmwareversie niet verwijderen.';

  @override
  String firmwareVersionTitle(String version) {
    return 'Versie $version';
  }

  @override
  String get readyForOfflineUse => 'Klaar voor offline gebruik';

  @override
  String storageUsedMb(double size) {
    final intl.NumberFormat sizeNumberFormat =
        intl.NumberFormat.decimalPatternDigits(
          locale: localeName,
          decimalDigits: 1,
        );
    final String sizeString = sizeNumberFormat.format(size);

    return 'Gebruikte opslag: $sizeString MB';
  }

  @override
  String cachedVersionsOfLimit(int count, int limit) {
    return '$count / $limit Versies';
  }

  @override
  String get splashTagline => 'Onafhankelijke configuratietool';

  @override
  String get splashDisclaimer =>
      'Geen officieel ExpressLRS-product.\nCompatibel met 3.3.x/4.x firmware.';

  @override
  String get unknownDeviceName => 'ELRS-apparaat';

  @override
  String get unknownIpLabel => 'Onbekend IP-adres';

  @override
  String get firmwareBinariesFileType => 'Firmware binaire bestanden';

  @override
  String helpContentLoadFailed(String error) {
    return 'Fout bij laden van helpinhoud: $error';
  }

  @override
  String get updateAvailableTitle => 'Update beschikbaar';

  @override
  String updateAvailableMessage(String version, String currentVersion) {
    return 'Versie $version is beschikbaar. Je gebruikt momenteel versie $currentVersion.';
  }

  @override
  String get updateInstallHint =>
      'Download het nieuwe APK-bestand en open het om te installeren. Je instellingen en profielen blijven behouden.';

  @override
  String get updateDownloadButton => 'Downloaden';

  @override
  String get updateSkipVersionButton => 'Deze versie overslaan';

  @override
  String get updateLaterButton => 'Later';

  @override
  String get checkForUpdatesLabel => 'Controleren op updates';

  @override
  String get updateUpToDateMessage => 'Je gebruikt de nieuwste versie.';

  @override
  String get updateCheckFailedMessage =>
      'Kon niet controleren op updates. Controleer je internetverbinding en probeer het opnieuw.';

  @override
  String get secureDataLostTitle => 'Opgeslagen instellingen gereset';

  @override
  String get secureDataLostMessage =>
      'Je opgeslagen flashing-profielen, bind-phrase en wifi-instellingen konden niet worden overgezet vanuit de oudere versie van de app waarvan je hebt geüpdatet. Voer ze opnieuw in via Instellingen.';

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
