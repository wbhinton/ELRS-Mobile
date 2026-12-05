// ignore_for_file: deprecated_member_use

// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Polish (`pl`).
class AppLocalizationsPl extends AppLocalizations {
  AppLocalizationsPl([String locale = 'pl']) : super(locale);

  @override
  String get bindingPhraseLabel => 'Fraza wiążąca';

  @override
  String get networkSsidLabel => 'SSID sieci WiFi';

  @override
  String get flashingButtonLabel => 'Flashuj';

  @override
  String get flashingStatusLocating =>
      'Lokalizowanie oprogramowania układowego';

  @override
  String get flashingStatusUnpacking =>
      'Rozpakowywanie oprogramowania układowego';

  @override
  String get flashingStatusDownloading =>
      'Pobieranie oprogramowania układowego';

  @override
  String get flashingStatusBuilding => 'Tworzenie oprogramowania układowego';

  @override
  String get flashingStatusUploading => 'Wysyłanie na urządzenie';

  @override
  String get flashingStatusFinalizing =>
      'Zapisywanie na urządzeniu — proszę czekać';

  @override
  String get flashDeviceLabel => 'Flashuj urządzenie';

  @override
  String get deviceConfigLabel => 'Konfiguracja urządzenia';

  @override
  String get firmwareManagerLabel => 'Menedżer oprogramowania';

  @override
  String get settingsLabel => 'Ustawienia';

  @override
  String get helpSupportLabel => 'Pomoc i wsparcie';

  @override
  String get noDeviceFoundLabel => 'Nie znaleziono urządzenia';

  @override
  String get retryLabel => 'Ponów';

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
  String get manualConnectionLabel => 'Połączenie ręczne';

  @override
  String get manualIpOverrideLabel => 'Ręczne nadpisywanie IP';

  @override
  String get connectLabel => 'Połącz';

  @override
  String get cancelLabel => 'Anuluj';

  @override
  String get matchedLabel => 'Dopasowano';

  @override
  String get mismatchLabel => 'Niezgodność';

  @override
  String connectedLabel(String ip) {
    return 'Połączono: $ip';
  }

  @override
  String get default24GHzDomainLabel => 'Domyślna domena 2.4GHz';

  @override
  String get defaultSubGHzDomainLabel => 'Domyślna domena Sub-GHz';

  @override
  String get globalBindingPhraseLabel => 'Globalna fraza wiążąca';

  @override
  String get homeWifiSsidLabel => 'SSID domowej sieci Wi-Fi';

  @override
  String get homeWifiPasswordLabel => 'Hasło domowej sieci Wi-Fi';

  @override
  String get manageCachedFirmwareLabel =>
      'Zarządzaj buforowanym oprogramowaniem';

  @override
  String get downloadOrDeleteOfflineFirmwareLabel =>
      'Pobierz lub usuń oprogramowanie offline';

  @override
  String get maxCachedVersionsLabel => 'Maks. liczba buforowanych wersji';

  @override
  String get clearFirmwareCacheLabel =>
      'Wyczyść pamięć podręczną oprogramowania';

  @override
  String get deleteAllDownloadedFirmwareFilesLabel =>
      'Usuń wszystkie pobrane pliki oprogramowania';

  @override
  String get clearLabel => 'WYCZYŚĆ';

  @override
  String get appVersionLabel => 'Wersja aplikacji';

  @override
  String get legalLicenseLabel => 'Informacje prawne i licencja';

  @override
  String get standardDisclaimerAndGplv3Label =>
      'Standardowe wyłączenie odpowiedzialności i licencja GPLv3';

  @override
  String get supportDevelopmentLabel => 'Wsparcie rozwoju';

  @override
  String get supportDevelopmentSubtitle => 'Wesprzyj dewelopera przez Ko-fi';

  @override
  String get shareAnalyticsLabel => 'Udostępnij dane analityczne';

  @override
  String get shareAnalyticsSubtitle =>
      'Pomóż ulepszyć aplikację, udostępniając anonimowe dane użytkowania';

  @override
  String get expertModeLabel => 'Tryb eksperta';

  @override
  String get expertModeSubtitle =>
      'Włącz zaawansowaną obsługę oprogramowania i pobierania';

  @override
  String get exportElrsLuaScriptLabel => 'Eksportuj skrypt Lua ELRS';

  @override
  String get exportElrsLuaScriptSubtitle =>
      'Zapisz elrs.lua dla radiotelefonów EdgeTX/OpenTX';

  @override
  String get submitDebugReportLabel => 'Wyślij raport debugowania do Sentry';

  @override
  String get submitDebugReportSubtitle =>
      'Pomóż nam naprawić błędy, udostępniając anonimowe logi systemowe';

  @override
  String get clearFirmwareCacheTitle =>
      'Wyczyścić pamięć podręczną oprogramowania?';

  @override
  String get clearFirmwareCacheMessage =>
      'Spowoduje to usunięcie wszystkich pobranych plików ZIP z oprogramowaniem. Będziesz musiał pobrać je ponownie, jeśli zechcesz flashować offline.';

  @override
  String get clearAllLabel => 'WYCZYŚĆ WSZYSTKO';

  @override
  String get submitDebugReportTitle => 'Wyślij raport debugowania';

  @override
  String get submitDebugReportMessage =>
      'Spowoduje to wysłanie informacji o Twoim urządzeniu i logów aplikacji do Sentry w celu debugowania. Nie zostaną uwzględnione żadne dane osobowe, takie jak frazy wiążące lub hasła Wi-Fi.';

  @override
  String get describeIssueHint =>
      'Proszę opisać problem, którego doświadczasz...';

  @override
  String get proceedLabel => 'Kontynuuj';

  @override
  String get submittingReportProgress => 'Wysyłanie raportu…';

  @override
  String get saveLabel => 'Zapisz';

  @override
  String get notSetLabel => 'Nie ustawiono';

  @override
  String get languageOverrideLabel => 'Język';

  @override
  String get languageOverrideSystemDefault => 'Domyślne systemowe';

  @override
  String get legalNoticeSectionTitle => 'Nota prawna';

  @override
  String get legalNoticeSectionText =>
      'ELRS Mobile to darmowy projekt open-source (FOSS) opracowany niezależnie przez Westona Hintona. Ten projekt nie jest oficjalnym produktem ExpressLRS LLC i nie jest oficjalnie wspierany, promowany ani certyfikowany przez zespół deweloperski ExpressLRS.';

  @override
  String get trademarkNoticeSectionTitle => 'Informacja o znaku towarowym';

  @override
  String get trademarkNoticeSectionText =>
      'ExpressLRS i logo ExpressLRS są znakami towarowymi ExpressLRS LLC. Użycie tych znaków służy wyłącznie celom opisowym i zapewnieniu kompatybilności. Aby uzyskać dostęp do oficjalnego konfiguratora i dokumentacji ExpressLRS, odwiedź stronę expresslrs.org.';

  @override
  String get officialSupportSectionTitle => 'Oficjalne wsparcie';

  @override
  String get officialSupportSectionText =>
      'Wspieraj oficjalny projekt ExpressLRS: ';

  @override
  String get donateOpenCollectiveLabel =>
      'Przekaż darowiznę przez Open Collective';

  @override
  String get softwareLicenseSectionTitle => 'Licencja oprogramowania';

  @override
  String get gplv3NoticeText =>
      'Ten projekt jest licencjonowany na podstawie GNU General Public License v3.0.';

  @override
  String get tabFlashingGuide => 'Instrukcja flashowania';

  @override
  String get tabFaq => 'Często zadawane pytania';

  @override
  String get tabResources => 'Zasoby';

  @override
  String get resourceCommunitySupport => 'Społeczność i wsparcie';

  @override
  String get resourceDiscordCommunity => 'Społeczność Discord';

  @override
  String get resourceJoinDiscord => 'Dołącz do Discorda ELRS';

  @override
  String get resourceGithubRepo => 'Repozytorium GitHub';

  @override
  String get resourceFlashRecovery => 'Odzyskiwanie po flashowaniu';

  @override
  String get resourceDeviceUnresponsiveInfo =>
      'Jeśli Twoje urządzenie nie reaguje po nieudanym flashowaniu:';

  @override
  String get resourceRecoveryStep1 =>
      'Przytrzymaj przycisk BOOT podczas podłączania przez USB, aby wejść w tryb bootloadera.';

  @override
  String get resourceRecoveryStep2 =>
      'Użyj ELRS Web Flasher na expresslrs.org/flasher, aby ponownie wgrać oprogramowanie przez USB/UART.';

  @override
  String get resourceRecoveryStep3 =>
      'W przypadku urządzeń z obsługą WiFi, przytrzymaj BOOT przez 60 sekund, aby uruchomić tryb odzyskiwania Hotspotu WiFi.';

  @override
  String get resourceRecoveryStep4 =>
      'Dołącz do kanału #help na Discordzie ELRS — społeczność zazwyczaj jest w stanie odzyskać każde urządzenie.';

  @override
  String get resourceBardwellGuideRecommended =>
      'Przewodnik odceglania autorstwa Joshuy Bardwella jest wysoce zalecany:';

  @override
  String get resourceWebFlasherButton => 'Flasher internetowy';

  @override
  String get resourceRecoveryVideoButton => 'Film o odzyskiwaniu';

  @override
  String get resourceLegalLiability => 'Aspekty prawne i odpowiedzialność';

  @override
  String get resourceLiabilityDisclaimerText =>
      'ELRS Mobile jest dostarczane w stanie, w jakim się znajduje, bez jakiejkolwiek gwarancji. Twórcy nie ponoszą odpowiedzialności za jakiekolwiek szkody, utratę danych ani nieprawidłowo działający sprzęt wynikające z użycia tej aplikacji, w tym między innymi za „uceglone” odbiorniki, nadajniki lub kontrolery lotu.\n\nKorzystając z tej aplikacji, akceptujesz pełną odpowiedzialność za swój sprzęt.';

  @override
  String get resourceViewFullDisclaimerButton =>
      'Zobacz pełne wyłączenie odpowiedzialności';

  @override
  String get disclaimerTitle => 'Używasz na własne ryzyko';

  @override
  String get disclaimerHeader =>
      'Aplikacja ELRS Mobile jest dostarczana w stanie, w jakim jest, bez jakiejkolwiek gwarancji.';

  @override
  String get disclaimerLiability =>
      'Deweloperzy nie ponoszą odpowiedzialności za żadne uszkodzenia, utratę danych ani niesprawne działanie sprzętu wynikające z użycia tej aplikacji, w tym między innymi za uszkodzone (zbrickowane) odbiorniki, nadajniki lub kontrolery lotu.';

  @override
  String get disclaimerAgreement =>
      'Korzystając z tej aplikacji, potwierdzasz, że rozumiesz ryzyko flashowania niestandardowego oprogramowania układowego i akceptujesz pełną odpowiedzialność za swój sprzęt.';

  @override
  String get disclaimerVerification =>
      'Zawsze weryfikuj cel i wersję oprogramowania układowego przed flashowaniem. Jeśli to możliwe, zachowaj kopię oryginalnego oprogramowania.';

  @override
  String get disclaimerUnderstand => 'Rozumiem';

  @override
  String get optionsTitle => 'Opcje oprogramowania układowego';

  @override
  String get optionsSubtitle =>
      'Skonfiguruj parowanie i dane uwierzytelniające sieci.';

  @override
  String get wifiPasswordLabel => 'Hasło WiFi';

  @override
  String get wifiOnIntervalLabel => 'Interwał automatycznego włączania Wi-Fi';

  @override
  String get regulatoryDomainLabel => 'Domena regulacyjna';

  @override
  String get regulatoryDomainSubGhzLabel => 'Regulatory Domain (900/433MHz)';

  @override
  String get regulatoryDomain2400Label => 'Regulatory Domain (2.4GHz)';

  @override
  String get regDomainIsm => 'ISM (2.4GHz)';

  @override
  String get regDomainEuLbt => 'UE CE (2.4GHz LBT)';

  @override
  String get regDomainAu915 => 'AU (915MHz)';

  @override
  String get regDomainFcc915 => 'FCC (915MHz)';

  @override
  String get regDomainEu868 => 'UE (868MHz)';

  @override
  String get regDomainIn866 => 'IN (866MHz)';

  @override
  String get regDomainAu433 => 'AU (433MHz)';

  @override
  String get regDomainEu433 => 'UE (433MHz)';

  @override
  String get regDomainUs433 => 'US (433MHz)';

  @override
  String get flashingStatusSaved => 'Oprogramowanie układowe zapisane';

  @override
  String get flashErrorNoTarget => 'Proszę wybrać urządzenie docelowe.';

  @override
  String get flashErrorNoVersion =>
      'Proszę wybrać wersję oprogramowania układowego.';

  @override
  String get flashErrorNoDevice =>
      'Nie można wgrać: brak podłączonego urządzenia ELRS.';

  @override
  String flashErrorChipMismatch(String targetChip, String deviceChip) {
    return 'Niezgodny układ: to oprogramowanie układowe jest zbudowane dla $targetChip, ale podłączone urządzenie to $deviceChip. Wybierz cel dla tego samego układu.';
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
      'Brak dostępu do internetu, aby pobrać brakujące pliki. Odłącz się od urządzenia ELRS, pobierz to oprogramowanie układowe za pomocą Menedżera oprogramowania, aby uzupełnić pamięć podręczną, i spróbuj ponownie.';

  @override
  String get flashErrorOfflineDownload =>
      'Brak dostępu do internetu. Nie możesz pobierać oprogramowania układowego, gdy jesteś połączony z hotspotem urządzenia ELRS. Odłącz się, pobierz tę wersję za pomocą Menedżera oprogramowania i spróbuj ponownie.';

  @override
  String get flashErrorFlashFailed => 'Flashowanie nie powiodło się.';

  @override
  String get flashErrorUnconfirmed =>
      'Urządzenie rozłączyło się przed potwierdzeniem flashowania, więc mogło się ono nie zakończyć. Dzieje się tak, gdy urządzenie traci zasilanie lub restartuje się w trakcie flashowania, a sporadycznie także przy słabym połączeniu Wi-Fi po udanym flashowaniu. Sprawdź wersję oprogramowania w \'Konfiguracji urządzenia\' i ponownie flashuj, jeśli nie uległa zmianie.';

  @override
  String get flashErrorDownloadFailed =>
      'Nie udało się pobrać oprogramowania układowego.';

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
  String get validationSsidTooLong => 'SSID musi mieć 32 znaki lub mniej.';

  @override
  String get validationPasswordTooShort =>
      'Hasło musi mieć co najmniej 8 znaków.';

  @override
  String get validationPasswordTooLong => 'Hasło musi mieć 63 znaki lub mniej.';

  @override
  String get targetMismatchTitle => 'Niezgodność celu';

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
  String get forceFlashLabel => 'WYMUŚ FLASHOWANIE';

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
  String get noBindPhraseTitle => 'Brak frazy wiążącej';

  @override
  String get noBindPhraseMessage =>
      'Brak ustawionej frazy wiążącej. Kontynuować z domyślną (pustą)?';

  @override
  String get flashSuccessSnackbar => 'Flashowanie zakończono pomyślnie!';

  @override
  String get firmwareSavedSnackbar =>
      'Oprogramowanie układowe zapisano pomyślnie!';

  @override
  String get flashSuccessMessage =>
      'Flashowanie zakończone sukcesem! Urządzenie uruchamia się ponownie.';

  @override
  String get stm32OtaWarning =>
      'Wybrano cel STM32: Flashowanie OTA nie jest obsługiwane dla tego sprzętu. Możesz zbudować i zapisać to oprogramowanie układowe lokalnie, aby flashować ręcznie za pomocą STLink lub Betaflight Passthrough.';

  @override
  String get downloadBinaryLabel => 'POBIERZ PLIK BINARNY';

  @override
  String get waitingForDeviceLabel => 'OCZEKIWANIE NA URZĄDZENIE...';

  @override
  String get otaUnavailableLabel => 'OTA niedostępne';

  @override
  String get doneLabel => 'Gotowe';

  @override
  String get targetSelectionTitle => 'Wybór urządzenia docelowego';

  @override
  String get deviceTypeLabel => 'Typ urządzenia';

  @override
  String get deviceVendorLabel => 'Producent urządzenia';

  @override
  String get regulatoryFrequencyLabel => 'Regulacje i częstotliwość';

  @override
  String get deviceTargetLabel => 'Urządzenie docelowe';

  @override
  String get noFirmwareDownloadedButton =>
      'Brak pobranego oprogramowania układowego. Przejdź do Menedżera oprogramowania układowego';

  @override
  String hardwareRequiresVersion(String version) {
    return 'Sprzęt wymaga wersji v$version lub nowszej.';
  }

  @override
  String get downloadCompatibleFirmwareButton =>
      'Pobierz kompatybilne oprogramowanie układowe';

  @override
  String get firmwareVersionLabel => 'Wersja oprogramowania układowego';

  @override
  String get firmwareVersionHelper => 'Wybierz wersję ELRS do wgrania';

  @override
  String get cachedBadge => '(Zapisane w pamięci podręcznej)';

  @override
  String errorLoadingVersions(String error) {
    return 'Błąd ładowania wersji: $error';
  }

  @override
  String get flashingProfileLabel => 'Profil flashowania';

  @override
  String get addProfileTooltip => 'Dodaj profil';

  @override
  String get deleteProfileTooltip => 'Usuń profil';

  @override
  String get bindingPhraseHelper => 'Twoja unikalna fraza wiążąca';

  @override
  String get addProfileTitle => 'Dodaj profil flashowania';

  @override
  String get profileNameHint => 'Nazwa profilu (np. Moje Drony)';

  @override
  String get addLabel => 'Dodaj';

  @override
  String get deleteProfileTitle => 'Usuń profil';

  @override
  String deleteProfileMessage(String name) {
    return 'Czy na pewno chcesz usunąć profil „$name”?';
  }

  @override
  String get deleteLabel => 'Usuń';

  @override
  String get settingsCategoryProfilesNetwork => 'Profile i sieć';

  @override
  String get settingsCategoryAppStorage => 'Aplikacja i pamięć';

  @override
  String get settingsCategoryAdvancedDebug => 'Zaawansowane i debugowanie';

  @override
  String get settingsCategoryAboutLegal => 'Informacje i prawne';

  @override
  String get settingsSectionRegulatoryDefaults =>
      'Domyślne ustawienia regulacyjne';

  @override
  String get settingsSectionPreferences => 'Preferencje';

  @override
  String get settingsSectionPowerTools => 'Narzędzia zaawansowane';

  @override
  String get settingsSectionDiagnostics => 'Diagnostyka';

  @override
  String get regDomainUnknown => 'Nieznany';

  @override
  String maxCachedVersionsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count wersji',
      many: '$count wersji',
      few: '$count wersje',
      one: '1 wersja',
    );
    return '$_temp0';
  }

  @override
  String editFieldTitle(String field) {
    return 'Edytuj $field';
  }

  @override
  String enterFieldHint(String field) {
    return 'Wprowadź $field';
  }

  @override
  String get luaScriptSavedSnackbar => 'elrs.lua zapisano na urządzeniu!';

  @override
  String luaScriptSaveFailed(String error) {
    return 'Nie udało się zapisać skryptu: $error';
  }

  @override
  String debugReportSubmittedWithId(String eventId) {
    return 'Wysłano! ID zdarzenia: $eventId…';
  }

  @override
  String get debugReportSubmitted => 'Raport wysłano pomyślnie!';

  @override
  String debugReportFailed(String error) {
    return 'Nie udało się wysłać: $error';
  }

  @override
  String licenseLoadFailed(String error) {
    return 'Błąd ładowania licencji: $error';
  }

  @override
  String get firmwareErrorLoadFailed =>
      'Nie można załadować wersji oprogramowania układowego.';

  @override
  String get firmwareErrorOnHotspot =>
      'Nie można pobrać oprogramowania układowego, gdy jest się bezpośrednio połączonym z hotspotem Wi-Fi odbiornika. Proszę się rozłączyć lub użyć sieci domowej.';

  @override
  String get firmwareErrorCacheFull =>
      'Osiągnięto limit pamięci podręcznej. Proszę usunąć starszą wersję.';

  @override
  String get firmwareErrorServerUnreachable =>
      'Nie można połączyć się z serwerem oprogramowania układowego. Proszę sprawdzić połączenie internetowe.';

  @override
  String get firmwareErrorDownloadInterrupted =>
      'Pobieranie przerwane: utracono połączenie sieciowe. Proszę sprawdzić połączenie i spróbować ponownie.';

  @override
  String get firmwareErrorDownloadFailed =>
      'Nie udało się pobrać oprogramowania układowego.';

  @override
  String get firmwareErrorDeleteFailed =>
      'Nie można usunąć tej wersji oprogramowania układowego.';

  @override
  String firmwareVersionTitle(String version) {
    return 'Wersja $version';
  }

  @override
  String get readyForOfflineUse => 'Gotowe do użytku offline';

  @override
  String storageUsedMb(double size) {
    final intl.NumberFormat sizeNumberFormat =
        intl.NumberFormat.decimalPatternDigits(
          locale: localeName,
          decimalDigits: 1,
        );
    final String sizeString = sizeNumberFormat.format(size);

    return 'Użyte miejsce: $sizeString MB';
  }

  @override
  String cachedVersionsOfLimit(int count, int limit) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count / $limit Wersji',
      many: '$count / $limit Wersji',
      few: '$count / $limit Wersje',
      one: '$count / $limit Wersja',
    );
    return '$_temp0';
  }

  @override
  String get splashTagline => 'Niezależne Narzędzie Konfiguracyjne';

  @override
  String get splashDisclaimer =>
      'Nie jest to oficjalny produkt ExpressLRS.\nKompatybilne z oprogramowaniem układowym 3.3.x/4.x.';

  @override
  String get unknownDeviceName => 'Urządzenie ELRS';

  @override
  String get unknownIpLabel => 'Nieznany adres IP';

  @override
  String get firmwareBinariesFileType =>
      'Pliki binarne oprogramowania układowego';

  @override
  String helpContentLoadFailed(String error) {
    return 'Błąd ładowania treści pomocy: $error';
  }

  @override
  String get updateAvailableTitle => 'Dostępna aktualizacja';

  @override
  String updateAvailableMessage(String version, String currentVersion) {
    return 'Dostępna jest wersja $version. Używasz wersji $currentVersion.';
  }

  @override
  String get updateInstallHint =>
      'Pobierz nowy plik APK i otwórz go, aby zainstalować. Twoje ustawienia i profile zostaną zachowane.';

  @override
  String get updateDownloadButton => 'Pobierz';

  @override
  String get updateSkipVersionButton => 'Pomiń tę wersję';

  @override
  String get updateLaterButton => 'Później';

  @override
  String get checkForUpdatesLabel => 'Sprawdź aktualizacje';

  @override
  String get updateUpToDateMessage => 'Używasz najnowszej wersji.';

  @override
  String get updateCheckFailedMessage =>
      'Nie można sprawdzić aktualizacji. Sprawdź połączenie internetowe i spróbuj ponownie.';

  @override
  String get secureDataLostTitle => 'Ustawienia zapisane zresetowane';

  @override
  String get secureDataLostMessage =>
      'Twoje zapisane profile flashowania, fraza wiążąca i ustawienia Wi-Fi nie mogły zostać przeniesione ze starszej wersji aplikacji, z której aktualizowałeś. Wprowadź je ponownie w Ustawieniach.';
}
