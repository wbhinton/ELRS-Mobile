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
      'Połącz się z hotspotem WiFi urządzenia lub tą samą siecią WiFi co ono.';

  @override
  String get wifiSettingsLabel => 'Ustawienia WiFi';

  @override
  String get enterIpAddressLabel => 'Wprowadź adres IP';

  @override
  String get connectHelpLink => 'Jak się połączyć';

  @override
  String get connectHelpTitle => 'Połącz z urządzeniem';

  @override
  String get connectHelpStep1 =>
      'Przełącz urządzenie w tryb WiFi. Odbiornik uruchamia sieć WiFi automatycznie po około 60 sekundach od włączenia, jeśli żaden nadajnik się z nim nie połączy. W przypadku nadajnika otwórz skrypt Lua ExpressLRS w aparaturze, a następnie wybierz WiFi Connectivity (Łączność WiFi) i Enable WiFi (Włącz WiFi).';

  @override
  String get connectHelpStep2 =>
      'Jeśli urządzenie zostało sflashowane danymi Twojej domowej sieci WiFi, połączy się z nią. Pozostań z telefonem w tej samej sieci, a aplikacja sama znajdzie urządzenie.';

  @override
  String get connectHelpStep3 =>
      'W przeciwnym razie połącz się z własnym hotspotem WiFi urządzenia: \"ExpressLRS RX\" dla odbiornika lub \"ExpressLRS TX\" dla nadajnika, używając hasła \"expresslrs\".';

  @override
  String get connectHelpStep4 =>
      'Nadal nie znaleziono? Wprowadź adres IP urządzenia. W przypadku własnego hotspotu urządzenia jest to 10.0.0.1.';

  @override
  String get wifiSettingsUnavailable =>
      'Nie udało się otworzyć ustawień WiFi. Otwórz je w ustawieniach telefonu, aby połączyć się z hotspotem urządzenia.';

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
  String get regulatoryDomainSubGhzLabel => 'Domena regulacyjna (900/433 MHz)';

  @override
  String get regulatoryDomain2400Label => 'Domena regulacyjna (2,4 GHz)';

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
  String get regDomainUs433Wide => 'US Wide (433MHz)';

  @override
  String get regDomainTh920 => 'TH (920MHz)';

  @override
  String get regDomainBr915 => 'BR (915MHz)';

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
  String flashErrorDomainNeedsVersion(String domain, String version) {
    return '$domain needs ExpressLRS $version or newer. Choose a newer firmware version or another regulatory domain.';
  }

  @override
  String flashErrorChipMismatch(String targetChip, String deviceChip) {
    return 'Niezgodny układ: to oprogramowanie układowe jest zbudowane dla $targetChip, ale podłączone urządzenie to $deviceChip. Wybierz cel dla tego samego układu.';
  }

  @override
  String get flashModeRxTx => 'RX/TX';

  @override
  String get flashModeBackpack => 'Backpack';

  @override
  String get deviceKindRxTx => 'odbiornik lub nadajnik';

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
      'Podłączone urządzenie to odbiornik lub nadajnik, a nie moduł Backpack. Oprogramowanie sprzętowe Backpack jest przeznaczone wyłącznie dla oddzielnego układu WiFi Backpack i unieruchomiałoby to urządzenie. Połącz się z własnym hotspotem modułu Backpack lub przełącz się na oprogramowanie odbiornika/nadajnika.';

  @override
  String flashErrorRxTxFirmwareOnBackpack(String kind) {
    return 'Podłączone urządzenie to $kind, a nie odbiornik lub nadajnik. Backpack to oddzielny układ WiFi z własnym oprogramowaniem, a oprogramowanie odbiornika/nadajnika unieruchomiłoby go. Przełącz się na oprogramowanie sprzętowe Backpack lub połącz się z własnym hotspotem swojego odbiornika albo nadajnika.';
  }

  @override
  String flashErrorWrongBackpackType(String found, String expected) {
    return 'Podłączone urządzenie to $found, ale to oprogramowanie jest przeznaczone dla $expected. Każdy typ Backpack obsługuje wyłącznie własne oprogramowanie. Wybierz oprogramowanie zgodne z podłączonym urządzeniem.';
  }

  @override
  String get backpackTypeLabel => 'Typ Backpack';

  @override
  String get backpackConnectHelpLink => 'Jak połączyć się z modułem Backpack?';

  @override
  String backpackConnectTitle(String kind) {
    return 'Połącz z $kind';
  }

  @override
  String get backpackConnectStepTx1 =>
      'Włącz aparaturę z zainstalowanym modułem TX.';

  @override
  String get backpackConnectStepTx2 =>
      'W skrypcie Lua ExpressLRS w aparaturze RC otwórz „WiFi Connectivity”, a następnie wybierz „Enable Backpack WiFi”.';

  @override
  String get backpackConnectStepTx3 =>
      'W telefonie połącz się z siecią Wi-Fi „ExpressLRS TX Backpack” z hasłem „expresslrs”. Nie łącz się z „ExpressLRS TX” – nie służy ona do aktualizacji plecaka (Backpack).';

  @override
  String get backpackConnectStepTx4 =>
      'Wróć do tej aplikacji. Plecak zostanie wykryty automatycznie.';

  @override
  String get backpackConnectStepVrx1 =>
      'Włącz gogle lub odbiornik wideo oraz aparaturę RC z zainstalowanym modułem TX. Plecak (Backpack) musi być powiązany (zbindowany) z tym modułem TX.';

  @override
  String get backpackConnectStepVrx2 =>
      'W skrypcie Lua ExpressLRS w aparaturze RC otwórz „WiFi Connectivity”, a następnie wybierz „Enable VRx WiFi”.';

  @override
  String get backpackConnectStepVrx3 =>
      'W telefonie połącz się z siecią Wi-Fi „ExpressLRS VRx Backpack” z hasłem „expresslrs”.';

  @override
  String get backpackConnectStepVrx4 =>
      'Wróć do tej aplikacji. Plecak zostanie wykryty automatycznie.';

  @override
  String get backpackConnectStepTimer1 =>
      'Upewnij się, że system pomiaru czasu z plecakiem Timer Backpack jest włączony.';

  @override
  String get backpackConnectStepTimer2 =>
      'W RotorHazard otwórz ustawienia wtyczki ExpressLRS Backpack i wybierz „Start Backpack WiFi”.';

  @override
  String get backpackConnectStepTimer3 =>
      'W telefonie połącz się z siecią Wi-Fi „ExpressLRS Timer Backpack” z hasłem „expresslrs”.';

  @override
  String get backpackConnectStepTimer4 =>
      'Wróć do tej aplikacji. Plecak zostanie wykryty automatycznie.';

  @override
  String get backpackConnectStepAat1 => 'Włącz zasilanie trackera antenowego.';

  @override
  String get backpackConnectStepAat2 =>
      'Naciśnij raz przycisk na module AAT Backpack. Na jego ekranie pojawi się napis „Wifi mode”.';

  @override
  String get backpackConnectStepAat3 =>
      'W telefonie połącz się z siecią Wi-Fi „ExpressLRS AAT Backpack”, używając hasła „expresslrs”.';

  @override
  String get backpackConnectStepAat4 =>
      'Wróć do tej aplikacji. Moduł Backpack zostanie wykryty automatycznie.';

  @override
  String get backpackFlashErrorUnconfirmed =>
      'Moduł Backpack rozłączył się przed potwierdzeniem aktualizacji, więc proces mógł się nie zakończyć. Połącz się ponownie z hotspotem Wi-Fi modułu Backpack i sprawdź wersję oprogramowania układowego na pulpicie. Jeśli się nie zmieniła, wykonaj aktualizację ponownie.';

  @override
  String get targetUnverifiedTitle => 'Niezweryfikowany cel';

  @override
  String get targetUnverifiedMessage =>
      'Moduł Backpack nie zgłosił, jakie oprogramowanie układowe uruchamia, dlatego nie można sprawdzić wybranego celu. Kontynuuj tylko wtedy, gdy masz pewność, że jest to właściwy cel.';

  @override
  String get flashAnywayLabel => 'Mimo wszystko zaktualizuj';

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
      'Utracono połączenie z urządzeniem, więc oprogramowanie układowe nie zostało wysłane. Poczekaj, aż urządzenie znów będzie oznaczone jako połączone, a następnie spróbuj ponownie. Jeśli urządzenie się nie połączy, połącz się ponownie z jego hotspotem Wi-Fi lub sprawdź, czy znajduje się w Twojej sieci Wi-Fi.';

  @override
  String get flashErrorInvalidImage =>
      'Plik oprogramowania układowego nie przeszedł kontroli bezpieczeństwa i nie został wysłany do urządzenia. Usuń tę wersję w Menedżerze oprogramowania układowego, pobierz ją ponownie i spróbuj jeszcze raz.';

  @override
  String get flashErrorWrongMagicByte =>
      'Urządzenie odrzuciło to oprogramowanie układowe, ponieważ nie zostało ono skompilowane dla jego układu. Nic nie zostało zapisane, a urządzenie nadal działa. Sprawdź, czy wybrany cel dokładnie odpowiada posiadanemu sprzętowi, a następnie spróbuj ponownie.';

  @override
  String get flashErrorNotEnoughSpace =>
      'Oprogramowanie jest większe niż ilość miejsca dostępna na urządzeniu, dlatego urządzenie go odrzuciło. Nic nie zostało zapisane. Sprawdź, czy wybrany cel odpowiada Twojemu sprzętowi. Jeśli tak, wgraj oprogramowanie na to urządzenie za pomocą ExpressLRS Configurator przez USB lub tryb przejścia (passthrough) EdgeTX.';

  @override
  String get flashErrorUploadInterrupted =>
      'Połączenie zostało przerwane podczas przesyłania, więc nic nie zostało zainstalowane, a urządzenie nadal ma stare oprogramowanie. Urządzenie pozostaje w stanie zawieszenia w trakcie aktualizacji do momentu ponownego uruchomienia: odłącz zasilanie lub baterię, podłącz ją ponownie, połącz się z urządzeniem, a następnie spróbuj wgrać oprogramowanie jeszcze raz.';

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
    return 'Urządzenie zgłasza, że jest to $deviceProduct, ale wybrano $selectedProduct.\n\nMoże to być w porządku: urządzenie z fabrycznym lub starszym oprogramowaniem czasami zgłasza wcześniejszą nazwę tego samego sprzętu, a niektóre produkty zostały przemianowane.\n\nJeśli masz pewność, że wybrany cel odpowiada Twojemu sprzętowi, funkcja Wymuś aktualizację zainstaluje go mimo wszystko. W przypadku wybrania niewłaściwego celu urządzenie może nie działać poprawnie do momentu ponownego wgrania właściwego oprogramowania, co może wymagać połączenia przez USB lub tryb przejścia (passthrough).';
  }

  @override
  String get targetMismatchUnnamedMessage =>
      'Wybrany cel oprogramowania różni się od celu zgłaszanego przez urządzenie.\n\nMoże to być w porządku: urządzenie z fabrycznym lub starszym oprogramowaniem czasami zgłasza wcześniejszą nazwę tego samego sprzętu, a niektóre produkty zostały przemianowane.\n\nJeśli masz pewność, że wybrany cel odpowiada Twojemu sprzętowi, funkcja Wymuś aktualizację zainstaluje go mimo wszystko. W przypadku wybrania niewłaściwego celu urządzenie może nie działać poprawnie do momentu ponownego wgrania właściwego oprogramowania, co może wymagać połączenia przez USB lub tryb przejścia (passthrough).';

  @override
  String backpackTargetMismatchMessage(
    String deviceTarget,
    String selectedProduct,
  ) {
    return 'Plecak (Backpack) korzysta z celu oprogramowania $deviceTarget, ale wybrano $selectedProduct. Wgranie niewłaściwego celu może sprawić, że plecak przestanie działać. Czy na pewno chcesz wymusić aktualizację?';
  }

  @override
  String backpackTargetMismatchUnknownDeviceMessage(String selectedProduct) {
    return 'Moduł Backpack odrzucił to oprogramowanie układowe, ponieważ nie pasuje ono do posiadanego sprzętu. Wybrano $selectedProduct. Wgranie nieodpowiedniego typu oprogramowania może uszkodzić moduł Backpack i uniemożliwić jego użycie. Czy na pewno chcesz wymusić aktualizację?';
  }

  @override
  String backpackTargetUnrecognisedMessage(
    String deviceTarget,
    String selectedProduct,
  ) {
    return 'Ten moduł Backpack zgłasza cel oprogramowania $deviceTarget, którego aplikacja nie rozpoznaje. Moduły z fabrycznym oprogramowaniem często zgłaszają własne nazwy, więc jest to częste zjawisko przy pierwszym flashowaniu. Upewnij się, że $selectedProduct to Twój sprzęt przed rozpoczęciem aktualizacji.';
  }

  @override
  String get forceFlashLabel => 'WYMUŚ FLASHOWANIE';

  @override
  String get useConnectedDeviceLabel => 'Użyj podłączonego urządzenia';

  @override
  String connectedDeviceTargetHint(String targetName) {
    return 'Podłączone urządzenie: $targetName';
  }

  @override
  String targetAutoUpdatedSnackbar(String targetName) {
    return 'Wybrano cel $targetName dla podłączonego urządzenia';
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
      other: '$count wersji dla oprogramowania RX/TX oraz Backpack',
      many: '$count wersji dla oprogramowania RX/TX oraz Backpack',
      few: '$count wersje dla oprogramowania RX/TX oraz Backpack',
      one: '1 wersja dla oprogramowania RX/TX oraz Backpack',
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
  String get luaPackageSavedSnackbar =>
      'Scripts saved. Delete elrs.lua from SCRIPTS/TOOLS on the radio\'s SD card, then extract the zip to the root of the card.';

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
