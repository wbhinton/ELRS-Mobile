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
      'Verbinde dich mit dem WLAN-Hotspot deines Geräts oder demselben WLAN.';

  @override
  String get wifiSettingsLabel => 'WLAN-Einstellungen';

  @override
  String get enterIpAddressLabel => 'IP-Adresse eingeben';

  @override
  String get connectHelpLink => 'Verbindungshinweise';

  @override
  String get connectHelpTitle => 'Mit Gerät verbinden';

  @override
  String get connectHelpStep1 =>
      'Versetze das Gerät in den WLAN-Modus. Ein Empfänger startet das WLAN automatisch ca. 60 Sekunden nach dem Einschalten, wenn sich kein Sender verbindet. Öffne bei einem Sender das ExpressLRS-Lua-Skript auf der Fernsteuerung, wähle dann WiFi Connectivity und anschließend Enable WiFi.';

  @override
  String get connectHelpStep2 =>
      'Wenn das Gerät mit deinen Heim-WLAN-Daten geflasht wurde, verbindet es sich mit deinem Heim-WLAN. Lass dein Smartphone im selben Netzwerk, und die App findet das Gerät von selbst.';

  @override
  String get connectHelpStep3 =>
      'Verbinde dich ansonsten mit dem eigenen WLAN-Hotspot des Geräts: „ExpressLRS RX“ für einen Empfänger oder „ExpressLRS TX“ für einen Sender, mit dem Passwort „expresslrs“.';

  @override
  String get connectHelpStep4 =>
      'Immer noch nicht gefunden? Gib die IP-Adresse des Geräts ein. Im eigenen Hotspot des Geräts lautet sie 10.0.0.1.';

  @override
  String get wifiSettingsUnavailable =>
      'WLAN-Einstellungen konnten nicht geöffnet werden. Öffne sie über die Einstellungen deines Smartphones, um dem Hotspot des Geräts beizutreten.';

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
  String get regulatoryDomainSubGhzLabel => 'Regulierungsbereich (900/433 MHz)';

  @override
  String get regulatoryDomain2400Label => 'Regulierungsbereich (2,4 GHz)';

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
  String get regDomainUs433Wide => 'US Wide (433MHz)';

  @override
  String get regDomainTh920 => 'TH (920MHz)';

  @override
  String get regDomainBr915 => 'BR (915MHz)';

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
  String flashErrorDomainNeedsVersion(String domain, String version) {
    return '$domain needs ExpressLRS $version or newer. Choose a newer firmware version or another regulatory domain.';
  }

  @override
  String flashErrorChipMismatch(String targetChip, String deviceChip) {
    return 'Inkompatibler Chip: Diese Firmware wurde für $targetChip erstellt, das verbundene Gerät ist jedoch $deviceChip. Wählen Sie ein Ziel für denselben Chip aus.';
  }

  @override
  String get flashModeRxTx => 'RX/TX';

  @override
  String get flashModeBackpack => 'Backpack';

  @override
  String get deviceKindRxTx => 'Empfänger oder Sender';

  @override
  String get deviceKindBackpack => 'Backpack';

  @override
  String get deviceKindTxBackpack => 'TX-Backpack';

  @override
  String get deviceKindVrxBackpack => 'VRx-Backpack';

  @override
  String get deviceKindTimerBackpack => 'Timer-Backpack';

  @override
  String get deviceKindAatBackpack => 'AAT-Backpack';

  @override
  String get flashErrorBackpackFirmwareOnRxTx =>
      'Das verbundenen Gerät ist ein Empfänger oder Sender, kein Backpack. Backpack-Firmware ist nur für den separaten Backpack-WLAN-Chip gedacht und würde dieses Gerät unbrauchbar machen. Verbinde dich mit dem eigenen Hotspot des Backpacks oder wechsel zur Empfänger-/Sender-Firmware.';

  @override
  String flashErrorRxTxFirmwareOnBackpack(String kind) {
    return 'Das verbundene Gerät ist ein(e) $kind, kein Empfänger oder Sender. Ein Backpack ist ein separater WLAN-Chip mit eigener Firmware, und Empfänger-/Sender-Firmware würde ihn unbrauchbar machen. Wechsel zur Backpack-Firmware oder verbinde dich mit dem Hotspot deines Empfängers bzw. Senders.';
  }

  @override
  String flashErrorWrongBackpackType(String found, String expected) {
    return 'Das verbundene Gerät ist ein(e) $found, aber diese Firmware ist für ein(e) $expected bestimmt. Jeder Backpack-Typ verwendet ausschließlich seine eigene Firmware. Wähle die Firmware aus, die zum verbundenen Gerät passt.';
  }

  @override
  String get backpackTypeLabel => 'Backpack-Typ';

  @override
  String get backpackConnectHelpLink =>
      'Wie verbinde ich mich mit meinem Backpack?';

  @override
  String backpackConnectTitle(String kind) {
    return 'Mit folgendem Gerät verbinden: $kind';
  }

  @override
  String get backpackConnectStepTx1 =>
      'Schalte deine Fernsteuerung mit installiertem TX-Modul ein.';

  @override
  String get backpackConnectStepTx2 =>
      'Öffne im ExpressLRS-Lua-Skript auf dem Sender den Punkt WiFi Connectivity (WLAN-Verbindung) und wähle dann Enable Backpack WiFi (Backpack-WLAN aktivieren).';

  @override
  String get backpackConnectStepTx3 =>
      'Verbinde dich auf deinem Smartphone mit dem WLAN-Netzwerk „ExpressLRS TX Backpack“ (Passwort: „expresslrs“). Verbinde dich nicht mit „ExpressLRS TX“: Damit kann das Backpack nicht aktualisiert werden.';

  @override
  String get backpackConnectStepTx4 =>
      'Kehre zu dieser App zurück. Das Backpack wird automatisch gefunden.';

  @override
  String get backpackConnectStepVrx1 =>
      'Schalte deine Videobrille oder deinen Videoempfänger sowie deinen Sender mit installiertem TX-Modul ein. Das Backpack muss mit diesem Sender gebunden sein.';

  @override
  String get backpackConnectStepVrx2 =>
      'Öffne im ExpressLRS-Lua-Skript auf dem Sender den Punkt WiFi Connectivity (WLAN-Verbindung) und wähle dann Enable VRx WiFi (VRx-WLAN aktivieren).';

  @override
  String get backpackConnectStepVrx3 =>
      'Verbinde dich auf deinem Smartphone mit dem WLAN-Netzwerk „ExpressLRS VRx Backpack“ (Passwort: „expresslrs“).';

  @override
  String get backpackConnectStepVrx4 =>
      'Kehre zu dieser App zurück. Das Backpack wird automatisch gefunden.';

  @override
  String get backpackConnectStepTimer1 =>
      'Stelle sicher, dass dein Zeitmesser mit dem Timer-Backpack eingeschaltet ist.';

  @override
  String get backpackConnectStepTimer2 =>
      'Öffne in RotorHazard die Einstellungen des ExpressLRS-Backpack-Plugins und wähle Start Backpack WiFi (Backpack-WLAN starten).';

  @override
  String get backpackConnectStepTimer3 =>
      'Verbinde dich auf deinem Smartphone mit dem WLAN-Netzwerk „ExpressLRS Timer Backpack“ (Passwort: „expresslrs“).';

  @override
  String get backpackConnectStepTimer4 =>
      'Kehre zu dieser App zurück. Das Backpack wird automatisch gefunden.';

  @override
  String get backpackConnectStepAat1 => 'Schalte deinen Antennentracker ein.';

  @override
  String get backpackConnectStepAat2 =>
      'Drücke die Taste am AAT Backpack einmal. Auf dem Bildschirm wird „Wifi mode“ angezeigt.';

  @override
  String get backpackConnectStepAat3 =>
      'Verbinde dein Telefon mit dem WLAN-Netzwerk „ExpressLRS AAT Backpack“ mit dem Passwort „expresslrs“.';

  @override
  String get backpackConnectStepAat4 =>
      'Kehre zu dieser App zurück. Das Backpack wird automatisch gefunden.';

  @override
  String get backpackFlashErrorUnconfirmed =>
      'Das Backpack hat vor der Bestätigung des Flashens die Verbindung getrennt, sodass der Vorgang möglicherweise nicht abgeschlossen wurde. Verbinde dich erneut mit dem WLAN-Hotspot des Backpacks und überprüfe dessen Firmware-Version im Dashboard. Wenn sie sich nicht geändert hat, flashe erneut.';

  @override
  String get targetUnverifiedTitle => 'Ziel nicht verifiziert';

  @override
  String get targetUnverifiedMessage =>
      'Das Backpack hat nicht gemeldet, welche Firmware es ausführt, daher kann das ausgewählte Ziel nicht überprüft werden. Fahre nur fort, wenn du sicher bist, dass es das richtige Ziel ist.';

  @override
  String get flashAnywayLabel => 'Trotzdem flashen';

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
      'Die Verbindung zum Gerät wurde verloren, daher wurde die Firmware nicht gesendet. Warte, bis das Gerät wieder als verbunden angezeigt wird, und versuche es erneut. Wenn es sich nicht wieder verbindet, trete dem WLAN-Hotspot des Geräts erneut bei oder überprüfe, ob es sich in deinem WLAN-Netzwerk befindet.';

  @override
  String get flashErrorInvalidImage =>
      'Die Firmware-Datei hat eine Sicherheitsprüfung nicht bestanden und wurde nicht an das Gerät gesendet. Lösche diese Version im Firmware-Manager, lade sie erneut herunter und versuche es noch einmal.';

  @override
  String get flashErrorWrongMagicByte =>
      'Das Gerät hat diese Firmware abgelehnt, da sie nicht für den Chip des Geräts erstellt wurde. Es wurde nichts geschrieben und das Gerät funktioniert weiterhin. Überprüfe, ob das ausgewählte Ziel genau zu deiner Hardware passt, und versuche es dann erneut.';

  @override
  String get flashErrorNotEnoughSpace =>
      'Die Firmware ist größer als der auf dem Gerät verfügbare Speicher, weshalb das Gerät sie abgelehnt hat. Es wurde nichts geschrieben. Überprüfen Sie, ob das ausgewählte Ziel zu Ihrer Hardware passt. Falls ja, flashen Sie dieses Gerät stattdessen mit dem ExpressLRS Configurator über USB oder EdgeTX-Passthrough.';

  @override
  String get flashErrorUploadInterrupted =>
      'Die Verbindung wurde während des Hochladens unterbrochen, daher wurde nichts installiert und das Gerät verwendet weiterhin seine alte Firmware. Das Gerät bleibt mitten im Update hängen, bis es neu gestartet wird: Trennen Sie die Stromversorgung oder den Akku, schließen Sie ihn wieder an, stellen Sie die Verbindung wieder her und flashen Sie erneut.';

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
    return 'Das Gerät meldet, dass es ein $deviceProduct ist, aber Sie haben $selectedProduct ausgewählt.\n\nDas ist möglicherweise in Ordnung: Ein Gerät mit Werkssuwende- oder älterer Firmware meldet manchmal einen früheren Namen für dieselbe Hardware, und einige Produkte wurden umbenannt.\n\nWenn Sie sicher sind, dass das ausgewählte Ziel Ihre Hardware ist, erzwingt „Erzwungenes Flashen“ die Installation dennoch. Wenn es sich um das falsche Ziel handelt, funktioniert das Gerät möglicherweise erst dann wieder richtig, wenn es erneut mit dem richtigen Ziel gefasst wird, wofür möglicherweise eine USB- oder Passthrough-Verbindung erforderlich ist.';
  }

  @override
  String get targetMismatchUnnamedMessage =>
      'Das von Ihnen ausgewählte Firmware-Ziel unterscheidet sich von dem, das das Gerät meldet.\n\nDas ist möglicherweise in Ordnung: Ein Gerät mit Werks- oder älterer Firmware meldet manchmal einen früheren Namen für dieselbe Hardware, und einige Produkte wurden umbenannt.\n\nWenn Sie sicher sind, dass das ausgewählte Ziel Ihre Hardware ist, erzwingt „Erzwungenes Flashen“ die Installation dennoch. Wenn es sich um das falsche Ziel handelt, funktioniert das Gerät möglicherweise erst dann wieder richtig, wenn es erneut mit dem richtigen geflasht wird, wofür möglicherweise eine USB- oder Passthrough-Verbindung erforderlich ist.';

  @override
  String backpackTargetMismatchMessage(
    String deviceTarget,
    String selectedProduct,
  ) {
    return 'Das Backpack verwendet das Firmware-Ziel $deviceTarget, Sie haben jedoch $selectedProduct ausgewählt. Das Flashen des falschen Ziels kann das Backpack unbrauchbar machen. Möchten Sie das Flashen wirklich erzwingen?';
  }

  @override
  String backpackTargetMismatchUnknownDeviceMessage(String selectedProduct) {
    return 'Das Backpack hat diese Firmware abgelehnt, da sie nicht zur ausgeführten Hardware passt. Sie haben $selectedProduct ausgewählt. Das Flashen des falschen Ziels kann das Backpack unbrauchbar machen. Möchten Sie das erzwungene Flashen wirklich durchführen?';
  }

  @override
  String backpackTargetUnrecognisedMessage(
    String deviceTarget,
    String selectedProduct,
  ) {
    return 'Dieses Backpack meldet das Firmware-Ziel $deviceTarget, das von der App nicht erkannt wird. Backpacks mit Werksfirmware melden oft einen eigenen Namen, daher ist dies beim ersten Flashen üblich. Stellen Sie sicher, dass es sich bei $selectedProduct um Ihre Hardware handelt, bevor Sie flashen.';
  }

  @override
  String get forceFlashLabel => 'FLASH ERZWINGEN';

  @override
  String get useConnectedDeviceLabel => 'Verbundenes Gerät verwenden';

  @override
  String connectedDeviceTargetHint(String targetName) {
    return 'Verbundenes Gerät: $targetName';
  }

  @override
  String targetAutoUpdatedSnackbar(String targetName) {
    return 'Ziel für das verbundene Gerät auf $targetName gesetzt';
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
      other: '$count Versionen jeweils für RX/TX- und Backpack-Firmware',
      one: '1 Version jeweils für RX/TX- und Backpack-Firmware',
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
  String get luaPackageSavedSnackbar =>
      'Scripts saved. Delete elrs.lua from SCRIPTS/TOOLS on the radio\'s SD card, then extract the zip to the root of the card.';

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
