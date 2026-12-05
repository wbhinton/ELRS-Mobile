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
  String get exportElrsLuaScriptLabel => 'Exportera ELRS Lua-skript';

  @override
  String get exportElrsLuaScriptSubtitle =>
      'Spara elrs.lua för EdgeTX/OpenTX-radioenheter';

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
  String get flashingStatusSaved => 'Firmware sparad';

  @override
  String get flashErrorNoTarget => 'Vänligen välj en målenhet.';

  @override
  String get flashErrorNoVersion => 'Vänligen välj en firmwareversion.';

  @override
  String get flashErrorNoDevice =>
      'Kan inte flasha: ingen ELRS-enhet ansluten.';

  @override
  String flashErrorChipMismatch(String targetChip, String deviceChip) {
    return 'Inkompatibelt chip: denna firmware är byggd för $targetChip, men den anslutna enheten är $deviceChip. Välj ett mål för samma chip.';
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
  String get forceFlashLabel => 'Tvinga flashning';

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
      other: '$count versioner',
      one: '1 version',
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
}
