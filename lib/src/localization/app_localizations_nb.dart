// ignore_for_file: deprecated_member_use

// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Norwegian Bokmål (`nb`).
class AppLocalizationsNb extends AppLocalizations {
  AppLocalizationsNb([String locale = 'nb']) : super(locale);

  @override
  String get bindingPhraseLabel => 'Bindingsfrase';

  @override
  String get networkSsidLabel => 'WiFi SSID';

  @override
  String get flashingButtonLabel => 'Flash';

  @override
  String get flashingStatusLocating => 'Finner fastvare';

  @override
  String get flashingStatusUnpacking => 'Pakker ut fastvare';

  @override
  String get flashingStatusDownloading => 'Laster ned fastvare';

  @override
  String get flashingStatusBuilding => 'Bygger fastvare';

  @override
  String get flashingStatusUploading => 'Laster opp til enhet';

  @override
  String get flashingStatusFinalizing => 'Skriver til enhet – Vennligst vent';

  @override
  String get flashDeviceLabel => 'Flash enhet';

  @override
  String get deviceConfigLabel => 'Enhetskonfigurasjon';

  @override
  String get firmwareManagerLabel => 'Fastvarebehandler';

  @override
  String get settingsLabel => 'Innstillinger';

  @override
  String get helpSupportLabel => 'Hjelp og støtte';

  @override
  String get noDeviceFoundLabel => 'Ingen enhet funnet';

  @override
  String get retryLabel => 'Prøv igjen';

  @override
  String get noDeviceFoundHint =>
      'Join your device\'s WiFi hotspot, or the same WiFi as it.';

  @override
  String get wifiSettingsLabel => 'WiFi Settings';

  @override
  String get enterIpAddressLabel => 'Enter IP Address';

  @override
  String get connectHelpLink => 'How to connect';

  @override
  String get connectHelpTitle => 'Connect to Your Device';

  @override
  String get connectHelpStep1 =>
      'Put the device in WiFi mode. A receiver starts WiFi by itself about 60 seconds after power-up if no transmitter connects to it. For a transmitter, open the ExpressLRS Lua script on the radio, then choose WiFi Connectivity, then Enable WiFi.';

  @override
  String get connectHelpStep2 =>
      'If the device was flashed with your home WiFi details, it joins your home WiFi. Keep your phone on the same network and the app finds the device by itself.';

  @override
  String get connectHelpStep3 =>
      'Otherwise, join the device\'s own WiFi hotspot: \"ExpressLRS RX\" for a receiver or \"ExpressLRS TX\" for a transmitter, with the password \"expresslrs\".';

  @override
  String get connectHelpStep4 =>
      'Still not found? Enter the device\'s IP address. On the device\'s own hotspot it is 10.0.0.1.';

  @override
  String get wifiSettingsUnavailable =>
      'Couldn\'t open WiFi settings. Open them from your phone\'s settings to join the device\'s hotspot.';

  @override
  String get manualConnectionLabel => 'Manuell tilkobling';

  @override
  String get manualIpOverrideLabel => 'Manuell IP-overstyring';

  @override
  String get connectLabel => 'Koble til';

  @override
  String get cancelLabel => 'Avbryt';

  @override
  String get matchedLabel => 'Matchet';

  @override
  String get mismatchLabel => 'Avvik';

  @override
  String connectedLabel(String ip) {
    return 'Tilkoblet: $ip';
  }

  @override
  String get default24GHzDomainLabel => 'Standard 2,4 GHz-domene';

  @override
  String get defaultSubGHzDomainLabel => 'Standard Sub-GHz-domene';

  @override
  String get globalBindingPhraseLabel => 'Global bindingsfrase';

  @override
  String get homeWifiSsidLabel => 'Hjemme-WiFi SSID';

  @override
  String get homeWifiPasswordLabel => 'Hjemme-WiFi passord';

  @override
  String get manageCachedFirmwareLabel => 'Administrer bufret fastvare';

  @override
  String get downloadOrDeleteOfflineFirmwareLabel =>
      'Last ned eller slett frakoblet fastvare';

  @override
  String get maxCachedVersionsLabel => 'Maks antall bufrede versjoner';

  @override
  String get clearFirmwareCacheLabel => 'Tøm fastvarebuffer';

  @override
  String get deleteAllDownloadedFirmwareFilesLabel =>
      'Slett alle nedlastede fastvarefiler';

  @override
  String get clearLabel => 'TØM';

  @override
  String get appVersionLabel => 'Appversjon';

  @override
  String get legalLicenseLabel => 'Juridisk og lisens';

  @override
  String get standardDisclaimerAndGplv3Label =>
      'Standard ansvarsfraskrivelse og GPLv3-lisens';

  @override
  String get supportDevelopmentLabel => 'Støtt utviklingen';

  @override
  String get supportDevelopmentSubtitle => 'Støtt utvikleren via Ko-fi';

  @override
  String get shareAnalyticsLabel => 'Del analysedata';

  @override
  String get shareAnalyticsSubtitle =>
      'Hjelp til med å forbedre appen ved å dele anonyme bruksdata';

  @override
  String get expertModeLabel => 'Ekspertmodus';

  @override
  String get expertModeSubtitle =>
      'Aktiver avansert fastvarehåndtering og nedlastinger';

  @override
  String get exportElrsLuaScriptLabel => 'Eksporter ELRS Lua-skript';

  @override
  String get exportElrsLuaScriptSubtitle =>
      'Lagre elrs.lua for EdgeTX/OpenTX-radioer';

  @override
  String get submitDebugReportLabel => 'Send feilrapport til Sentry';

  @override
  String get submitDebugReportSubtitle =>
      'Hjelp oss å fikse feil ved å dele anonyme systemlogger';

  @override
  String get clearFirmwareCacheTitle => 'Tømme fastvarebuffer?';

  @override
  String get clearFirmwareCacheMessage =>
      'Dette vil slette alle nedlastede zip-filer med fastvare. Du må laste dem ned på nytt hvis du vil flashe frakoblet.';

  @override
  String get clearAllLabel => 'TØM ALT';

  @override
  String get submitDebugReportTitle => 'Send feilrapport';

  @override
  String get submitDebugReportMessage =>
      'Dette vil sende enhetsinformasjon og applogger til Sentry for feilsøking. Ingen personlig informasjon som bindingsfraser eller WiFi-passord vil bli inkludert.';

  @override
  String get describeIssueHint => 'Beskriv problemet du opplever...';

  @override
  String get proceedLabel => 'Fortsett';

  @override
  String get submittingReportProgress => 'Sender rapport…';

  @override
  String get saveLabel => 'Lagre';

  @override
  String get notSetLabel => 'Ikke angitt';

  @override
  String get languageOverrideLabel => 'Språk';

  @override
  String get languageOverrideSystemDefault => 'Systemstandard';

  @override
  String get legalNoticeSectionTitle => 'Juridisk merknad';

  @override
  String get legalNoticeSectionText =>
      'ELRS Mobile er et gratis og åpen kildekode-prosjekt (FOSS) utviklet uavhengig av Weston Hinton. Dette prosjektet er ikke et offisielt produkt fra ExpressLRS LLC og støttes, godkjennes eller sertifiseres ikke offisielt av ExpressLRS-utviklingsteamet.';

  @override
  String get trademarkNoticeSectionTitle => 'Varemerkeerklæring';

  @override
  String get trademarkNoticeSectionText =>
      'ExpressLRS og ExpressLRS-logoen er varemerker for ExpressLRS LLC. Bruk av disse merkene er kun for beskrivende formål og kompatibilitet. For den offisielle ExpressLRS-konfiguratoren og dokumentasjon, vennligst besøk expresslrs.org.';

  @override
  String get officialSupportSectionTitle => 'Offisiell støtte';

  @override
  String get officialSupportSectionText =>
      'Støtt det offisielle ExpressLRS-prosjektet: ';

  @override
  String get donateOpenCollectiveLabel => 'Doner via Open Collective';

  @override
  String get softwareLicenseSectionTitle => 'Programvarelisens';

  @override
  String get gplv3NoticeText =>
      'Dette prosjektet er lisensiert under GNU General Public License v3.0.';

  @override
  String get tabFlashingGuide => 'Veiledning for flashing';

  @override
  String get tabFaq => 'FAQ';

  @override
  String get tabResources => 'Ressurser';

  @override
  String get resourceCommunitySupport => 'Fellesskap og støtte';

  @override
  String get resourceDiscordCommunity => 'Discord-fellesskap';

  @override
  String get resourceJoinDiscord => 'Bli med i ELRS Discord';

  @override
  String get resourceGithubRepo => 'GitHub-depot';

  @override
  String get resourceFlashRecovery => 'Gjenoppretting etter flashing';

  @override
  String get resourceDeviceUnresponsiveInfo =>
      'Hvis enheten virker uresponsiv etter en mislykket flashing:';

  @override
  String get resourceRecoveryStep1 =>
      'Hold inne BOOT-knappen mens du kobler til via USB for å gå inn i bootloader-modus.';

  @override
  String get resourceRecoveryStep2 =>
      'Bruk ELRS Web Flasher på expresslrs.org/flasher for å flashe på nytt over USB/UART.';

  @override
  String get resourceRecoveryStep3 =>
      'For WiFi-kompatible enheter, hold BOOT inne i 60 sekunder for å starte WiFi Hotspot-gjenopprettingsmodus.';

  @override
  String get resourceRecoveryStep4 =>
      'Bli med i #help på ELRS Discord — fellesskapet kan vanligvis gjenopprette enhver enhet.';

  @override
  String get resourceBardwellGuideRecommended =>
      'Joshua Bardwells gjenopprettingsguide anbefales på det sterkeste:';

  @override
  String get resourceWebFlasherButton => 'Web Flasher';

  @override
  String get resourceRecoveryVideoButton => 'Gjenopprettingsvideo';

  @override
  String get resourceLegalLiability => 'Juridisk og ansvar';

  @override
  String get resourceLiabilityDisclaimerText =>
      'ELRS Mobile leveres som den er, uten noen form for garanti. Utviklerne er ikke ansvarlige for eventuelle skader, tap av data eller maskinvarefeil som følge av bruk av denne applikasjonen, inkludert, men ikke begrenset til, ubrukelige («bricked») mottakere, sendere eller flykontrollere.\n\nVed å bruke denne appen påtar du deg fullt ansvar for maskinvaren din.';

  @override
  String get resourceViewFullDisclaimerButton =>
      'Vis fullstendig ansvarsfraskrivelse';

  @override
  String get disclaimerTitle => 'Bruk på eget ansvar';

  @override
  String get disclaimerHeader =>
      'ELRS Mobile leveres som den er, uten noen form for garanti.';

  @override
  String get disclaimerLiability =>
      'Utviklerne er ikke ansvarlige for eventuelle skader, tap av data eller maskinvarefeil som følge av bruk av denne applikasjonen, inkludert, men ikke begrenset til, ubrukelige («bricked») mottakere, sendere eller flykontrollere.';

  @override
  String get disclaimerAgreement =>
      'Ved å bruke denne appen bekrefter du at du forstår risikoen ved å flashe tilpasset fastvare og påtar deg fullt ansvar for maskinvaren din.';

  @override
  String get disclaimerVerification =>
      'Bekreft alltid mål- og fastvareversjon før flashing. Behold en sikkerhetskopi av den opprinnelige fastvaren hvis mulig.';

  @override
  String get disclaimerUnderstand => 'Jeg forstår';

  @override
  String get optionsTitle => 'Fastvarealternativer';

  @override
  String get optionsSubtitle => 'Konfigurer binding og nettverksopplysninger.';

  @override
  String get wifiPasswordLabel => 'WiFi-passord';

  @override
  String get wifiOnIntervalLabel => 'Intervall for automatisk WiFi';

  @override
  String get regulatoryDomainLabel => 'Regulatorisk domene';

  @override
  String get regulatoryDomainSubGhzLabel => 'Regulatory Domain (900/433MHz)';

  @override
  String get regulatoryDomain2400Label => 'Regulatory Domain (2.4GHz)';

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
  String get flashingStatusSaved => 'Fastvare lagret';

  @override
  String get flashErrorNoTarget => 'Vennligst velg en målenhet.';

  @override
  String get flashErrorNoVersion => 'Vennligst velg en fastvareversjon.';

  @override
  String get flashErrorNoDevice =>
      'Kan ikke flashe: ingen ELRS-enhet tilkoblet.';

  @override
  String flashErrorChipMismatch(String targetChip, String deviceChip) {
    return 'Inkompatibel chip: denne fastvaren er bygget for $targetChip, men den tilkoblede enheten er $deviceChip. Velg et mål for samme chip.';
  }

  @override
  String get flashModeRxTx => 'RX/TX';

  @override
  String get flashModeBackpack => 'Backpack';

  @override
  String get deviceKindRxTx => 'receiver or transmitter';

  @override
  String get deviceKindBackpack => 'Backpack';

  @override
  String get deviceKindTxBackpack => 'TX Backpack';

  @override
  String get deviceKindVrxBackpack => 'VRx Backpack';

  @override
  String get deviceKindTimerBackpack => 'Timer Backpack';

  @override
  String get deviceKindAatBackpack => 'AAT Backpack';

  @override
  String get flashErrorBackpackFirmwareOnRxTx =>
      'The connected device is a receiver or transmitter, not a Backpack. Backpack firmware is only for the separate Backpack WiFi chip and would leave this device unusable. Join the Backpack\'s own hotspot, or switch to receiver/transmitter firmware.';

  @override
  String flashErrorRxTxFirmwareOnBackpack(String kind) {
    return 'The connected device is a $kind, not a receiver or transmitter. A Backpack is a separate WiFi chip with its own firmware, and receiver/transmitter firmware would leave it unusable. Switch to Backpack firmware, or join your receiver\'s or transmitter\'s own hotspot.';
  }

  @override
  String flashErrorWrongBackpackType(String found, String expected) {
    return 'The connected device is a $found, but this firmware is for a $expected. Each Backpack type runs only its own firmware. Select the firmware that matches the connected device.';
  }

  @override
  String get backpackTypeLabel => 'Backpack Type';

  @override
  String get backpackConnectHelpLink => 'How do I connect to my Backpack?';

  @override
  String backpackConnectTitle(String kind) {
    return 'Connect to your $kind';
  }

  @override
  String get backpackConnectStepTx1 =>
      'Turn on your radio with the TX module installed.';

  @override
  String get backpackConnectStepTx2 =>
      'In the ExpressLRS Lua script on the radio, open WiFi Connectivity, then choose Enable Backpack WiFi.';

  @override
  String get backpackConnectStepTx3 =>
      'On your phone, join the WiFi network \"ExpressLRS TX Backpack\" with the password \"expresslrs\". Do not join \"ExpressLRS TX\": it cannot update the Backpack.';

  @override
  String get backpackConnectStepTx4 =>
      'Come back to this app. The Backpack is found automatically.';

  @override
  String get backpackConnectStepVrx1 =>
      'Turn on your goggles or video receiver, and your radio with the TX module installed. The Backpack must be bound to that TX.';

  @override
  String get backpackConnectStepVrx2 =>
      'In the ExpressLRS Lua script on the radio, open WiFi Connectivity, then choose Enable VRx WiFi.';

  @override
  String get backpackConnectStepVrx3 =>
      'On your phone, join the WiFi network \"ExpressLRS VRx Backpack\" with the password \"expresslrs\".';

  @override
  String get backpackConnectStepVrx4 =>
      'Come back to this app. The Backpack is found automatically.';

  @override
  String get backpackConnectStepTimer1 =>
      'Make sure your race timer with the Timer Backpack is powered on.';

  @override
  String get backpackConnectStepTimer2 =>
      'In RotorHazard, open the ExpressLRS Backpack plugin settings and choose Start Backpack WiFi.';

  @override
  String get backpackConnectStepTimer3 =>
      'On your phone, join the WiFi network \"ExpressLRS Timer Backpack\" with the password \"expresslrs\".';

  @override
  String get backpackConnectStepTimer4 =>
      'Come back to this app. The Backpack is found automatically.';

  @override
  String get backpackConnectStepAat1 => 'Power on your antenna tracker.';

  @override
  String get backpackConnectStepAat2 =>
      'Press the button on the AAT Backpack once. Its screen shows \"Wifi mode\".';

  @override
  String get backpackConnectStepAat3 =>
      'On your phone, join the WiFi network \"ExpressLRS AAT Backpack\" with the password \"expresslrs\".';

  @override
  String get backpackConnectStepAat4 =>
      'Come back to this app. The Backpack is found automatically.';

  @override
  String get backpackFlashErrorUnconfirmed =>
      'The Backpack disconnected before confirming the flash, so it may not have completed. Reconnect to the Backpack\'s WiFi hotspot and check its firmware version on the dashboard. If it hasn\'t changed, flash again.';

  @override
  String get targetUnverifiedTitle => 'Target Not Verified';

  @override
  String get targetUnverifiedMessage =>
      'The Backpack did not report which firmware it runs, so the selected target cannot be checked. Only continue if you are sure it is the right target.';

  @override
  String get flashAnywayLabel => 'Flash Anyway';

  @override
  String get flashErrorOfflineFlash =>
      'Ingen internettilgang for å hente manglende filer. Koble fra ELRS-enheten, last ned denne fastvaren via Fastvarebehandler for å fullføre hurtigbufferminne, og prøv igjen.';

  @override
  String get flashErrorOfflineDownload =>
      'Ingen internettilgang. Du kan ikke laste ned fastvare mens du er koblet til ELRS-enhetens hotspot. Koble fra, last ned denne versjonen via Fastvarebehandler, og prøv igjen.';

  @override
  String get flashErrorFlashFailed => 'Firmvareoppdatering mislyktes.';

  @override
  String get flashErrorUnconfirmed =>
      'Enheten koblet fra før den bekreftet fastvareoppdateringen, så den er muligens ikke fullført. Dette skjer hvis den mister strømmen eller starter på nytt under oppdateringen, og av og til på en svak Wi-Fi-kobling etter en vellykket oppdatering. Sjekk fastvareversjonen i Enhetskonfigurasjon, og oppdater på nytt hvis den ikke har endret seg.';

  @override
  String get flashErrorDownloadFailed => 'Nedlasting av fastvare mislyktes.';

  @override
  String get flashErrorDeviceAddressMissing =>
      'Lost the connection to the device, so the firmware was not sent. Wait until the device shows as connected again, then retry. If it doesn\'t reconnect, rejoin the device\'s WiFi hotspot or check that it is on your WiFi network.';

  @override
  String get flashErrorInvalidImage =>
      'The firmware file failed a safety check and was not sent to the device. Delete this version in the Firmware Manager, download it again, and retry.';

  @override
  String get flashErrorWrongMagicByte =>
      'The device rejected this firmware because it isn\'t built for the device\'s chip. Nothing was written, and the device still works. Check that the selected target matches your hardware exactly, then try again.';

  @override
  String get flashErrorNotEnoughSpace =>
      'The firmware is larger than the space available on the device, so the device refused it. Nothing was written. Check that the selected target matches your hardware. If it does, flash this device with the ExpressLRS Configurator over USB or EdgeTX passthrough instead.';

  @override
  String get flashErrorUploadInterrupted =>
      'The connection dropped during the upload, so nothing was installed and the device still has its old firmware. The device stays stuck partway through the update until it restarts: unplug its power or the battery, plug it back in, reconnect to it, then flash again.';

  @override
  String get validationSsidTooLong => 'SSID må være 32 tegn eller mindre.';

  @override
  String get validationPasswordTooShort => 'Passordet må være minst 8 tegn.';

  @override
  String get validationPasswordTooLong =>
      'Passordet må være 63 tegn eller mindre.';

  @override
  String get targetMismatchTitle => 'Målavvik';

  @override
  String targetMismatchNamedMessage(
    String deviceProduct,
    String selectedProduct,
  ) {
    return 'The device reports that it is a $deviceProduct, but you selected $selectedProduct.\n\nThis can be fine: a device on factory or older firmware sometimes reports an earlier name for the same hardware, and some products have been renamed.\n\nIf you\'re sure the selected target is your hardware, Force Flash installs it anyway. If it\'s the wrong target, the device may not work properly until it is flashed again with the right one, which can need a USB or passthrough connection.';
  }

  @override
  String get targetMismatchUnnamedMessage =>
      'The firmware target you selected is different from the one the device reports.\n\nThis can be fine: a device on factory or older firmware sometimes reports an earlier name for the same hardware, and some products have been renamed.\n\nIf you\'re sure the selected target is your hardware, Force Flash installs it anyway. If it\'s the wrong target, the device may not work properly until it is flashed again with the right one, which can need a USB or passthrough connection.';

  @override
  String backpackTargetMismatchMessage(
    String deviceTarget,
    String selectedProduct,
  ) {
    return 'The Backpack is running the $deviceTarget firmware target, but you selected $selectedProduct. Flashing the wrong target can leave the Backpack unusable. Are you sure you want to force flash?';
  }

  @override
  String backpackTargetMismatchUnknownDeviceMessage(String selectedProduct) {
    return 'The Backpack refused this firmware because it does not match the hardware it is running. You selected $selectedProduct. Flashing the wrong target can leave the Backpack unusable. Are you sure you want to force flash?';
  }

  @override
  String backpackTargetUnrecognisedMessage(
    String deviceTarget,
    String selectedProduct,
  ) {
    return 'This Backpack reports the firmware target $deviceTarget, which the app doesn\'t recognise. Backpacks still on their factory firmware often report a name of their own, so this is common on the first flash. Make sure $selectedProduct is your hardware before flashing.';
  }

  @override
  String get forceFlashLabel => 'TVANGSFLASH';

  @override
  String get useConnectedDeviceLabel => 'Use Connected Device';

  @override
  String connectedDeviceTargetHint(String targetName) {
    return 'Connected device: $targetName';
  }

  @override
  String targetAutoUpdatedSnackbar(String targetName) {
    return 'Target set to $targetName for the connected device';
  }

  @override
  String get noBindPhraseTitle => 'Ingen bindingsfrase';

  @override
  String get noBindPhraseMessage =>
      'Ingen bindingsfrase er satt. Fortsette med standard (tom)?';

  @override
  String get flashSuccessSnackbar => 'Fastvareoppdatering fullført!';

  @override
  String get firmwareSavedSnackbar => 'Fastvare lagret!';

  @override
  String get flashSuccessMessage =>
      'Fastvareoppdatering fullført! Enheten starter på nytt.';

  @override
  String get stm32OtaWarning =>
      'STM32-mål valgt: OTA-oppdatering støttes ikke for denne maskinvaren. Du kan bygge og lagre denne fastvaren lokalt for å oppdatere manuelt via STLink eller Betaflight Passthrough.';

  @override
  String get downloadBinaryLabel => 'LAST NED BINÆR';

  @override
  String get waitingForDeviceLabel => 'VENTER PÅ ENHET...';

  @override
  String get otaUnavailableLabel => 'OTA UTILGJENGELIG';

  @override
  String get doneLabel => 'FERDIG';

  @override
  String get targetSelectionTitle => 'Velg maskinvaremål';

  @override
  String get deviceTypeLabel => 'Enhetstype';

  @override
  String get deviceVendorLabel => 'Enhetsprodusent';

  @override
  String get regulatoryFrequencyLabel => 'Regulering og Frekvens';

  @override
  String get deviceTargetLabel => 'Enhetsmål';

  @override
  String get noFirmwareDownloadedButton =>
      'Ingen fastvare lastet ned. Gå til Fastvarebehandler';

  @override
  String hardwareRequiresVersion(String version) {
    return 'Maskinvaren krever v$version eller nyere.';
  }

  @override
  String get downloadCompatibleFirmwareButton => 'Last ned kompatibel fastvare';

  @override
  String get firmwareVersionLabel => 'Fastvareversjon';

  @override
  String get firmwareVersionHelper => 'Velg ELRS-versjon for flashing';

  @override
  String get cachedBadge => '(Bufret)';

  @override
  String errorLoadingVersions(String error) {
    return 'Feil ved lasting av versjoner: $error';
  }

  @override
  String get flashingProfileLabel => 'Flashingprofil';

  @override
  String get addProfileTooltip => 'Legg til profil';

  @override
  String get deleteProfileTooltip => 'Slett profil';

  @override
  String get bindingPhraseHelper => 'Din unike bindingsfrase';

  @override
  String get addProfileTitle => 'Legg til Flashingprofil';

  @override
  String get profileNameHint => 'Profilnavn (f.eks. Mine Quads)';

  @override
  String get addLabel => 'Legg til';

  @override
  String get deleteProfileTitle => 'Slett profil';

  @override
  String deleteProfileMessage(String name) {
    return 'Er du sikker på at du vil slette profilen «$name»?';
  }

  @override
  String get deleteLabel => 'Slett';

  @override
  String get settingsCategoryProfilesNetwork => 'Profiler og nettverk';

  @override
  String get settingsCategoryAppStorage => 'App og lagring';

  @override
  String get settingsCategoryAdvancedDebug => 'Avansert og feilsøking';

  @override
  String get settingsCategoryAboutLegal => 'Om og juridisk';

  @override
  String get settingsSectionRegulatoryDefaults => 'Standard regulering';

  @override
  String get settingsSectionPreferences => 'Innstillinger';

  @override
  String get settingsSectionPowerTools => 'Avanserte verktøy';

  @override
  String get settingsSectionDiagnostics => 'Diagnostikk';

  @override
  String get regDomainUnknown => 'Ukjent';

  @override
  String maxCachedVersionsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count versjoner',
      one: '1 versjon',
    );
    return '$_temp0';
  }

  @override
  String editFieldTitle(String field) {
    return 'Rediger $field';
  }

  @override
  String enterFieldHint(String field) {
    return 'Skriv inn $field';
  }

  @override
  String get luaScriptSavedSnackbar => 'elrs.lua lagret på enheten!';

  @override
  String luaScriptSaveFailed(String error) {
    return 'Kunne ikke lagre skript: $error';
  }

  @override
  String debugReportSubmittedWithId(String eventId) {
    return 'Sendt! Hendelses-ID: $eventId…';
  }

  @override
  String get debugReportSubmitted => 'Rapport sendt inn!';

  @override
  String debugReportFailed(String error) {
    return 'Kunne ikke sende inn: $error';
  }

  @override
  String licenseLoadFailed(String error) {
    return 'Feil ved lasting av lisens: $error';
  }

  @override
  String get firmwareErrorLoadFailed =>
      'Kunne ikke laste inn fastvareversjoner.';

  @override
  String get firmwareErrorOnHotspot =>
      'Kan ikke laste ned fastvare mens du er koblet direkte til mottakerens WiFi-hotspot. Koble fra eller bruk et hjemmenettverk.';

  @override
  String get firmwareErrorCacheFull =>
      'Bufringsgrensen er nådd. Vennligst slett en gammel versjon.';

  @override
  String get firmwareErrorServerUnreachable =>
      'Kan ikke nå fastvareserveren. Vennligst sjekk internettilkoblingen din.';

  @override
  String get firmwareErrorDownloadInterrupted =>
      'Nedlasting avbrutt: nettverksforbindelsen ble tapt. Vennligst sjekk tilkoblingen din og prøv igjen.';

  @override
  String get firmwareErrorDownloadFailed => 'Klarte ikke å laste ned fastvare.';

  @override
  String get firmwareErrorDeleteFailed =>
      'Klarte ikke å slette denne fastvareversjonen.';

  @override
  String firmwareVersionTitle(String version) {
    return 'Versjon $version';
  }

  @override
  String get readyForOfflineUse => 'Klar for bruk uten nett';

  @override
  String storageUsedMb(double size) {
    final intl.NumberFormat sizeNumberFormat =
        intl.NumberFormat.decimalPatternDigits(
          locale: localeName,
          decimalDigits: 1,
        );
    final String sizeString = sizeNumberFormat.format(size);

    return 'Lagring brukt: $sizeString MB';
  }

  @override
  String cachedVersionsOfLimit(int count, int limit) {
    return '$count / $limit versjoner';
  }

  @override
  String get splashTagline => 'UAVHENGIG KONFIGURASJONSVERKTØY';

  @override
  String get splashDisclaimer =>
      'Ikke et offisielt ExpressLRS-produkt.\nKompatibel med 3.3.x/4.x fastvare.';

  @override
  String get unknownDeviceName => 'ELRS-enhet';

  @override
  String get unknownIpLabel => 'Ukjent IP';

  @override
  String get firmwareBinariesFileType => 'Fastvarebinærfiler';

  @override
  String helpContentLoadFailed(String error) {
    return 'Feil ved lasting av hjelpeinnhold: $error';
  }

  @override
  String get updateAvailableTitle => 'Oppdatering tilgjengelig';

  @override
  String updateAvailableMessage(String version, String currentVersion) {
    return 'Versjon $version er tilgjengelig. Du bruker versjon $currentVersion.';
  }

  @override
  String get updateInstallHint =>
      'Last ned den nye APK-en og åpne den for å installere. Innstillingene og profilene dine blir beholdt.';

  @override
  String get updateDownloadButton => 'Last ned';

  @override
  String get updateSkipVersionButton => 'Hopp over denne versjonen';

  @override
  String get updateLaterButton => 'Senere';

  @override
  String get checkForUpdatesLabel => 'Sjekk etter oppdateringer';

  @override
  String get updateUpToDateMessage => 'Du bruker den nyeste versjonen.';

  @override
  String get updateCheckFailedMessage =>
      'Kunne ikke sjekke etter oppdateringer. Sjekk internettforbindelsen din og prøv igjen.';

  @override
  String get secureDataLostTitle => 'Lagrede innstillinger tilbakestilt';

  @override
  String get secureDataLostMessage =>
      'Dine lagrede flash-profiler, binding phrase og Wi-Fi-innstillinger kunne ikke overføres fra den eldre versjonen av appen du oppdaterte fra. Vennligst skriv dem inn på nytt under Innstillinger.';
}
