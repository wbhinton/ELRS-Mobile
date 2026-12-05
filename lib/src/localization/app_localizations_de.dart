// ignore_for_file: deprecated_member_use

// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class AppLocalizationsDe extends AppLocalizations {
  AppLocalizationsDe([String locale = 'de']) : super(locale);

  @override
  String get bindingPhraseLabel => 'Bindungsphrase';

  @override
  String get networkSsidLabel => 'WLAN-SSID';

  @override
  String get flashingButtonLabel => 'Flashen';

  @override
  String get flashingStatusLocating => 'Firmware lokalisieren';

  @override
  String get flashingStatusUnpacking => 'Firmware entpacken';

  @override
  String get flashingStatusDownloading => 'Firmware herunterladen';

  @override
  String get flashingStatusBuilding => 'Firmware erstellen';

  @override
  String get flashingStatusUploading => 'Auf Gerät hochladen';

  @override
  String get flashingStatusFinalizing => 'Auf Gerät schreiben — Bitte warten';

  @override
  String get flashDeviceLabel => 'Gerät flashen';

  @override
  String get deviceConfigLabel => 'Gerätekonfiguration';

  @override
  String get firmwareManagerLabel => 'Firmware-Verwaltung';

  @override
  String get settingsLabel => 'Einstellungen';

  @override
  String get helpSupportLabel => 'Hilfe & Support';

  @override
  String get noDeviceFoundLabel => 'Kein Gerät gefunden';

  @override
  String get retryLabel => 'Wiederholen';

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
  String get manualConnectionLabel => 'Manuelle Verbindung';

  @override
  String get manualIpOverrideLabel => 'Manuelle IP-Überschreibung';

  @override
  String get connectLabel => 'Verbinden';

  @override
  String get cancelLabel => 'Abbrechen';

  @override
  String get matchedLabel => 'Übereinstimmend';

  @override
  String get mismatchLabel => 'Nicht übereinstimmend';

  @override
  String connectedLabel(String ip) {
    return 'Verbunden: $ip';
  }

  @override
  String get default24GHzDomainLabel => 'Standard 2,4-GHz-Domain';

  @override
  String get defaultSubGHzDomainLabel => 'Standard Sub-GHz-Domain';

  @override
  String get globalBindingPhraseLabel => 'Globale Bindungsphrase';

  @override
  String get homeWifiSsidLabel => 'Heim-WLAN-SSID';

  @override
  String get homeWifiPasswordLabel => 'Heim-WLAN-Passwort';

  @override
  String get manageCachedFirmwareLabel =>
      'Zwischengespeicherte Firmware verwalten';

  @override
  String get downloadOrDeleteOfflineFirmwareLabel =>
      'Offline-Firmware herunterladen oder löschen';

  @override
  String get maxCachedVersionsLabel => 'Max. zwischengespeicherte Versionen';

  @override
  String get clearFirmwareCacheLabel => 'Firmware-Cache leeren';

  @override
  String get deleteAllDownloadedFirmwareFilesLabel =>
      'Alle heruntergeladenen Firmware-Dateien löschen';

  @override
  String get clearLabel => 'LEEREN';

  @override
  String get appVersionLabel => 'App-Version';

  @override
  String get legalLicenseLabel => 'Rechtliches & Lizenz';

  @override
  String get standardDisclaimerAndGplv3Label =>
      'Standard-Haftungsausschluss und GPLv3-Lizenz';

  @override
  String get supportDevelopmentLabel => 'Entwicklung unterstützen';

  @override
  String get supportDevelopmentSubtitle =>
      'Unterstütze den Entwickler über Ko-fi';

  @override
  String get shareAnalyticsLabel => 'Analysedaten teilen';

  @override
  String get shareAnalyticsSubtitle =>
      'Helfen Sie, die App zu verbessern, indem Sie anonyme Nutzungsdaten teilen';

  @override
  String get expertModeLabel => 'Expertenmodus';

  @override
  String get expertModeSubtitle =>
      'Aktiviert erweiterte Firmware-Handhabung und Downloads';

  @override
  String get exportElrsLuaScriptLabel => 'ELRS Lua-Skript exportieren';

  @override
  String get exportElrsLuaScriptSubtitle =>
      'elrs.lua für EdgeTX-/OpenTX-Fernsteuerungen speichern';

  @override
  String get submitDebugReportLabel => 'Debug-Bericht an Sentry senden';

  @override
  String get submitDebugReportSubtitle =>
      'Helfen Sie uns, Fehler zu beheben, indem Sie anonyme Systemprotokolle teilen';

  @override
  String get clearFirmwareCacheTitle => 'Firmware-Cache leeren?';

  @override
  String get clearFirmwareCacheMessage =>
      'Dadurch werden alle heruntergeladenen Firmware-ZIP-Dateien gelöscht. Sie müssen diese erneut herunterladen, wenn Sie offline flashen möchten.';

  @override
  String get clearAllLabel => 'ALLE LÖSCHEN';

  @override
  String get submitDebugReportTitle => 'Debug-Bericht senden';

  @override
  String get submitDebugReportMessage =>
      'Dies sendet Ihre Geräteinformationen und App-Protokolle zur Fehlerbehebung an Sentry. Keine persönlichen Daten wie Bindungsphrasen oder WLAN-Passwörter werden enthalten sein.';

  @override
  String get describeIssueHint =>
      'Bitte beschreiben Sie das aufgetretene Problem...';

  @override
  String get proceedLabel => 'Fortfahren';

  @override
  String get submittingReportProgress => 'Bericht wird gesendet…';

  @override
  String get saveLabel => 'Speichern';

  @override
  String get notSetLabel => 'Nicht festgelegt';

  @override
  String get languageOverrideLabel => 'Sprache';

  @override
  String get languageOverrideSystemDefault => 'Systemstandard';

  @override
  String get legalNoticeSectionTitle => 'Rechtliche Hinweise';

  @override
  String get legalNoticeSectionText =>
      'ELRS Mobile ist ein kostenloses und quelloffenes (FOSS) Projekt, das unabhängig von Weston Hinton entwickelt wurde. Dieses Projekt ist kein offizielles Produkt von ExpressLRS LLC und wird nicht offiziell vom ExpressLRS-Entwicklungsteam unterstützt, befürwortet oder zertifiziert.';

  @override
  String get trademarkNoticeSectionTitle => 'Markenhinweis';

  @override
  String get trademarkNoticeSectionText =>
      'ExpressLRS und das ExpressLRS-Logo sind Marken von ExpressLRS LLC. Die Verwendung dieser Marken dient ausschließlich beschreibenden und Kompatibilitätszwecken. Für den offiziellen ExpressLRS Konfigurator und die Dokumentation besuchen Sie bitte expresslrs.org.';

  @override
  String get officialSupportSectionTitle => 'Offizieller Support';

  @override
  String get officialSupportSectionText =>
      'Unterstützen Sie das offizielle ExpressLRS-Projekt: ';

  @override
  String get donateOpenCollectiveLabel => 'Über Open Collective spenden';

  @override
  String get softwareLicenseSectionTitle => 'Softwarelizenz';

  @override
  String get gplv3NoticeText =>
      'Dieses Projekt ist unter der GNU General Public License v3.0 lizenziert.';

  @override
  String get tabFlashingGuide => 'Flash-Anleitung';

  @override
  String get tabFaq => 'FAQ';

  @override
  String get tabResources => 'Ressourcen';

  @override
  String get resourceCommunitySupport => 'Community & Support';

  @override
  String get resourceDiscordCommunity => 'Discord-Community';

  @override
  String get resourceJoinDiscord => 'Dem ELRS Discord beitreten';

  @override
  String get resourceGithubRepo => 'GitHub-Repository';

  @override
  String get resourceFlashRecovery => 'Flash-Wiederherstellung';

  @override
  String get resourceDeviceUnresponsiveInfo =>
      'Wenn Ihr Gerät nach einem fehlgeschlagenen Flash-Vorgang nicht mehr reagiert:';

  @override
  String get resourceRecoveryStep1 =>
      'Halten Sie die BOOT-Taste gedrückt, während Sie das Gerät über USB anschließen, um in den Bootloader-Modus zu gelangen.';

  @override
  String get resourceRecoveryStep2 =>
      'Verwenden Sie den ELRS Web Flasher unter expresslrs.org/flasher, um über USB/UART neu zu flashen.';

  @override
  String get resourceRecoveryStep3 =>
      'Halten Sie bei WLAN-fähigen Geräten die BOOT-Taste 60 Sekunden lang gedrückt, um den WLAN-Hotspot-Wiederherstellungsmodus auszulösen.';

  @override
  String get resourceRecoveryStep4 =>
      'Treten Sie #help im ELRS Discord bei — die Community kann in der Regel jedes Gerät wiederherstellen.';

  @override
  String get resourceBardwellGuideRecommended =>
      'Joshua Bardwells \'Unbricking\'-Anleitung ist sehr empfehlenswert:';

  @override
  String get resourceWebFlasherButton => 'Web Flasher';

  @override
  String get resourceRecoveryVideoButton => 'Wiederherstellungsvideo';

  @override
  String get resourceLegalLiability => 'Recht & Haftung';

  @override
  String get resourceLiabilityDisclaimerText =>
      'ELRS Mobile wird \'wie besehen\' und ohne jegliche Gewährleistung bereitgestellt. Die Entwickler sind nicht verantwortlich für Schäden, Datenverlust oder nicht funktionierende Hardware, die aus der Nutzung dieser Anwendung resultieren, einschließlich, aber nicht beschränkt auf \'gebrickte\' Empfänger, Sender oder Flugsteuerungen.\n\nDurch die Nutzung dieser App übernehmen Sie die volle Verantwortung für Ihre Hardware.';

  @override
  String get resourceViewFullDisclaimerButton =>
      'Vollständigen Haftungsausschluss anzeigen';

  @override
  String get disclaimerTitle => 'Nutzung auf eigene Gefahr';

  @override
  String get disclaimerHeader =>
      'ELRS Mobile wird wie besehen und ohne jegliche Gewährleistung zur Verfügung gestellt.';

  @override
  String get disclaimerLiability =>
      'Die Entwickler sind nicht verantwortlich für Schäden, Datenverlust oder nicht funktionsfähige Hardware, die aus der Nutzung dieser Anwendung resultieren, einschließlich, aber nicht beschränkt auf „gebrickte“ Empfänger, Sender oder Flugsteuerungen.';

  @override
  String get disclaimerAgreement =>
      'Durch die Nutzung dieser App bestätigen Sie, dass Sie die Risiken des Flashens von benutzerdefinierter Firmware verstehen und die volle Verantwortung für Ihre Hardware übernehmen.';

  @override
  String get disclaimerVerification =>
      'Verifizieren Sie immer das Ziel und die Firmware-Version vor dem Flashen. Bewahren Sie, wenn möglich, eine Kopie Ihrer Original-Firmware auf.';

  @override
  String get disclaimerUnderstand => 'Ich verstehe';

  @override
  String get optionsTitle => 'Firmware-Optionen';

  @override
  String get optionsSubtitle =>
      'Bindung und Netzwerkanmeldeinformationen konfigurieren.';

  @override
  String get wifiPasswordLabel => 'WLAN-Passwort';

  @override
  String get wifiOnIntervalLabel => 'WLAN Auto-Ein-Intervall';

  @override
  String get regulatoryDomainLabel => 'Regulierungsbereich';

  @override
  String get regulatoryDomainSubGhzLabel => 'Regulatory Domain (900/433MHz)';

  @override
  String get regulatoryDomain2400Label => 'Regulatory Domain (2.4GHz)';

  @override
  String get regDomainIsm => 'ISM (2,4 GHz)';

  @override
  String get regDomainEuLbt => 'EU CE (2,4 GHz LBT)';

  @override
  String get regDomainAu915 => 'AU (915 MHz)';

  @override
  String get regDomainFcc915 => 'FCC (915 MHz)';

  @override
  String get regDomainEu868 => 'EU (868 MHz)';

  @override
  String get regDomainIn866 => 'IN (866 MHz)';

  @override
  String get regDomainAu433 => 'AU (433 MHz)';

  @override
  String get regDomainEu433 => 'EU (433 MHz)';

  @override
  String get regDomainUs433 => 'US (433 MHz)';

  @override
  String get flashingStatusSaved => 'Firmware gespeichert';

  @override
  String get flashErrorNoTarget => 'Bitte wählen Sie ein Zielgerät aus.';

  @override
  String get flashErrorNoVersion =>
      'Bitte wählen Sie eine Firmware-Version aus.';

  @override
  String get flashErrorNoDevice =>
      'Flashvorgang nicht möglich: Es ist kein ELRS-Gerät verbunden.';

  @override
  String flashErrorChipMismatch(String targetChip, String deviceChip) {
    return 'Inkompatibler Chip: Diese Firmware wurde für $targetChip erstellt, das verbundene Gerät ist jedoch $deviceChip. Wählen Sie ein Ziel für denselben Chip aus.';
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
      'Kein Internetzugang zum Abrufen fehlender Dateien. Bitte trennen Sie die Verbindung zum ELRS-Gerät, laden Sie diese Firmware über die Firmware-Verwaltung herunter, um Ihren Cache zu vervollständigen, und versuchen Sie es erneut.';

  @override
  String get flashErrorOfflineDownload =>
      'Kein Internetzugang. Sie können keine Firmware herunterladen, während Sie mit dem ELRS-Geräte-Hotspot verbunden sind. Bitte trennen Sie die Verbindung, laden Sie diese Version über die Firmware-Verwaltung herunter und versuchen Sie es erneut.';

  @override
  String get flashErrorFlashFailed => 'Flashen fehlgeschlagen.';

  @override
  String get flashErrorUnconfirmed =>
      'Das Gerät hat die Verbindung getrennt, bevor der Flashvorgang bestätigt wurde, daher ist er möglicherweise nicht abgeschlossen. Dies geschieht, wenn das Gerät während des Flashvorgangs die Stromversorgung verliert oder neu startet, und gelegentlich bei einer schwachen WLAN-Verbindung nach einem erfolgreichen Flashvorgang. Überprüfen Sie die Firmware-Version in \'Gerätekonfiguration\' und flashen Sie erneut, falls sie sich nicht geändert hat.';

  @override
  String get flashErrorDownloadFailed =>
      'Herunterladen der Firmware fehlgeschlagen.';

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
  String get validationSsidTooLong =>
      'SSID muss 32 Zeichen oder weniger lang sein';

  @override
  String get validationPasswordTooShort =>
      'Passwort muss mindestens 8 Zeichen lang sein';

  @override
  String get validationPasswordTooLong =>
      'Passwort muss 63 Zeichen oder weniger lang sein';

  @override
  String get targetMismatchTitle => 'Zielhardware-Konflikt';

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
  String get forceFlashLabel => 'FLASH ERZWINGEN';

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
  String get noBindPhraseTitle => 'Keine Bindungsphrase';

  @override
  String get noBindPhraseMessage =>
      'Keine Bindungsphrase festgelegt. Mit der Standardeinstellung (leer) fortfahren?';

  @override
  String get flashSuccessSnackbar => 'Flashvorgang erfolgreich abgeschlossen!';

  @override
  String get firmwareSavedSnackbar => 'Firmware erfolgreich gespeichert!';

  @override
  String get flashSuccessMessage =>
      'Flashen erfolgreich! Gerät wird neu gestartet.';

  @override
  String get stm32OtaWarning =>
      'STM32-Ziel ausgewählt: OTA-Flashen wird für diese Hardware nicht unterstützt. Sie können diese Firmware lokal erstellen und speichern, um sie manuell über STLink oder Betaflight Passthrough zu flashen.';

  @override
  String get downloadBinaryLabel => 'BINÄRDATEI HERUNTERLADEN';

  @override
  String get waitingForDeviceLabel => 'WARTE AUF GERÄT...';

  @override
  String get otaUnavailableLabel => 'OTA NICHT VERFÜGBAR';

  @override
  String get doneLabel => 'FERTIG';

  @override
  String get targetSelectionTitle => 'Zielauswahl';

  @override
  String get deviceTypeLabel => 'Gerätetyp';

  @override
  String get deviceVendorLabel => 'Gerätehersteller';

  @override
  String get regulatoryFrequencyLabel => 'Regulierung & Frequenz';

  @override
  String get deviceTargetLabel => 'Geräte-Ziel';

  @override
  String get noFirmwareDownloadedButton =>
      'Keine Firmware heruntergeladen. Zum Firmware-Manager gehen';

  @override
  String hardwareRequiresVersion(String version) {
    return 'Hardware benötigt v$version oder neuer.';
  }

  @override
  String get downloadCompatibleFirmwareButton =>
      'Kompatible Firmware herunterladen';

  @override
  String get firmwareVersionLabel => 'Firmware-Version';

  @override
  String get firmwareVersionHelper =>
      'Wählen Sie die zu flashende ELRS-Version aus';

  @override
  String get cachedBadge => '(Im Cache)';

  @override
  String errorLoadingVersions(String error) {
    return 'Fehler beim Laden der Versionen: $error';
  }

  @override
  String get flashingProfileLabel => 'Flash-Profil';

  @override
  String get addProfileTooltip => 'Profil hinzufügen';

  @override
  String get deleteProfileTooltip => 'Profil löschen';

  @override
  String get bindingPhraseHelper => 'Ihre einzigartige Bindungsphrase';

  @override
  String get addProfileTitle => 'Flash-Profil hinzufügen';

  @override
  String get profileNameHint => 'Profilname (z.B. Meine Quads)';

  @override
  String get addLabel => 'Hinzufügen';

  @override
  String get deleteProfileTitle => 'Profil löschen';

  @override
  String deleteProfileMessage(String name) {
    return 'Möchten Sie das Profil „$name“ wirklich löschen?';
  }

  @override
  String get deleteLabel => 'Löschen';

  @override
  String get settingsCategoryProfilesNetwork => 'Profile & Netzwerk';

  @override
  String get settingsCategoryAppStorage => 'App & Speicher';

  @override
  String get settingsCategoryAdvancedDebug => 'Erweitert & Debug';

  @override
  String get settingsCategoryAboutLegal => 'Über & Rechtliches';

  @override
  String get settingsSectionRegulatoryDefaults =>
      'Regulatorische Standardeinstellungen';

  @override
  String get settingsSectionPreferences => 'Einstellungen';

  @override
  String get settingsSectionPowerTools => 'Experten-Tools';

  @override
  String get settingsSectionDiagnostics => 'Diagnose';

  @override
  String get regDomainUnknown => 'Unbekannt';

  @override
  String maxCachedVersionsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Versionen',
      one: '1 Version',
    );
    return '$_temp0';
  }

  @override
  String editFieldTitle(String field) {
    return '$field bearbeiten';
  }

  @override
  String enterFieldHint(String field) {
    return '$field eingeben';
  }

  @override
  String get luaScriptSavedSnackbar =>
      'elrs.lua wurde auf dem Gerät gespeichert!';

  @override
  String luaScriptSaveFailed(String error) {
    return 'Speichern des Skripts fehlgeschlagen: $error';
  }

  @override
  String debugReportSubmittedWithId(String eventId) {
    return 'Gesendet! Ereignis-ID: $eventId…';
  }

  @override
  String get debugReportSubmitted => 'Bericht erfolgreich gesendet!';

  @override
  String debugReportFailed(String error) {
    return 'Senden fehlgeschlagen: $error';
  }

  @override
  String licenseLoadFailed(String error) {
    return 'Fehler beim Laden der Lizenz: $error';
  }

  @override
  String get firmwareErrorLoadFailed =>
      'Firmware-Versionen konnten nicht geladen werden.';

  @override
  String get firmwareErrorOnHotspot =>
      'Firmware kann nicht heruntergeladen werden, während Sie direkt mit dem WLAN-Hotspot des Empfängers verbunden sind. Bitte trennen Sie die Verbindung oder verwenden Sie ein Heimnetzwerk.';

  @override
  String get firmwareErrorCacheFull =>
      'Cache-Limit erreicht. Bitte löschen Sie eine alte Version.';

  @override
  String get firmwareErrorServerUnreachable =>
      'Firmware-Server nicht erreichbar. Bitte überprüfen Sie Ihre Internetverbindung.';

  @override
  String get firmwareErrorDownloadInterrupted =>
      'Download unterbrochen: Die Netzwerkverbindung wurde getrennt. Bitte überprüfen Sie Ihre Verbindung und versuchen Sie es erneut.';

  @override
  String get firmwareErrorDownloadFailed =>
      'Fehler beim Herunterladen der Firmware.';

  @override
  String get firmwareErrorDeleteFailed =>
      'Diese Firmware-Version konnte nicht gelöscht werden.';

  @override
  String firmwareVersionTitle(String version) {
    return 'Version $version';
  }

  @override
  String get readyForOfflineUse => 'Bereit für die Offline-Nutzung';

  @override
  String storageUsedMb(double size) {
    final intl.NumberFormat sizeNumberFormat =
        intl.NumberFormat.decimalPatternDigits(
          locale: localeName,
          decimalDigits: 1,
        );
    final String sizeString = sizeNumberFormat.format(size);

    return 'Speicherbelegung: $sizeString MB';
  }

  @override
  String cachedVersionsOfLimit(int count, int limit) {
    return '$count / $limit Versionen';
  }

  @override
  String get splashTagline => 'Unabhängiges Konfigurationstool';

  @override
  String get splashDisclaimer =>
      'Kein offizielles ExpressLRS-Produkt.\nKompatibel mit 3.3.x/4.x Firmware.';

  @override
  String get unknownDeviceName => 'ELRS-Gerät';

  @override
  String get unknownIpLabel => 'Unbekannte IP';

  @override
  String get firmwareBinariesFileType => 'Firmware-Binärdateien';

  @override
  String helpContentLoadFailed(String error) {
    return 'Fehler beim Laden der Hilfeinhalte: $error';
  }

  @override
  String get updateAvailableTitle => 'Update verfügbar';

  @override
  String updateAvailableMessage(String version, String currentVersion) {
    return 'Version $version ist verfügbar. Sie verwenden Version $currentVersion.';
  }

  @override
  String get updateInstallHint =>
      'Laden Sie die neue APK herunter und öffnen Sie sie zur Installation. Ihre Einstellungen und Profile bleiben erhalten.';

  @override
  String get updateDownloadButton => 'Herunterladen';

  @override
  String get updateSkipVersionButton => 'Diese Version überspringen';

  @override
  String get updateLaterButton => 'Später';

  @override
  String get checkForUpdatesLabel => 'Nach Updates suchen';

  @override
  String get updateUpToDateMessage => 'Sie verwenden die neueste Version.';

  @override
  String get updateCheckFailedMessage =>
      'Es konnte nicht nach Updates gesucht werden. Überprüfen Sie Ihre Internetverbindung und versuchen Sie es erneut.';

  @override
  String get secureDataLostTitle => 'Gespeicherte Einstellungen zurückgesetzt';

  @override
  String get secureDataLostMessage =>
      'Ihre gespeicherten Flash-Profile, die Bindungsphrase und die WLAN-Einstellungen konnten nicht von der älteren Version der App, von der Sie aktualisiert haben, übernommen werden. Bitte geben Sie diese erneut in den Einstellungen ein.';
}
