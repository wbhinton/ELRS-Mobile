// ignore_for_file: deprecated_member_use

// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Russian (`ru`).
class AppLocalizationsRu extends AppLocalizations {
  AppLocalizationsRu([String locale = 'ru']) : super(locale);

  @override
  String get bindingPhraseLabel => 'Фраза привязки';

  @override
  String get networkSsidLabel => 'Имя сети WiFi';

  @override
  String get flashingButtonLabel => 'Прошить';

  @override
  String get flashingStatusLocating => 'Поиск прошивки';

  @override
  String get flashingStatusUnpacking => 'Распаковка прошивки';

  @override
  String get flashingStatusDownloading => 'Загрузка прошивки';

  @override
  String get flashingStatusBuilding => 'Сборка прошивки';

  @override
  String get flashingStatusUploading => 'Загрузка на устройство';

  @override
  String get flashingStatusFinalizing =>
      'Запись на устройство — пожалуйста, подождите';

  @override
  String get flashDeviceLabel => 'Прошить устройство';

  @override
  String get deviceConfigLabel => 'Конфигурация устройства';

  @override
  String get firmwareManagerLabel => 'Менеджер прошивок';

  @override
  String get settingsLabel => 'Настройки';

  @override
  String get helpSupportLabel => 'Помощь и поддержка';

  @override
  String get noDeviceFoundLabel => 'Устройство не найдено';

  @override
  String get retryLabel => 'Повторить';

  @override
  String get noDeviceFoundHint =>
      'Подключитесь к Wi-Fi точке доступа вашего устройства или к той же сети Wi-Fi, что и оно.';

  @override
  String get wifiSettingsLabel => 'Настройки Wi-Fi';

  @override
  String get enterIpAddressLabel => 'Введите IP-адрес';

  @override
  String get connectHelpLink => 'Как подключиться';

  @override
  String get connectHelpTitle => 'Подключение к устройству';

  @override
  String get connectHelpStep1 =>
      'Переведите устройство в режим Wi-Fi. Приемник запускает Wi-Fi самостоятельно примерно через 60 секунд после включения, если к нему не подключен передатчик. Для передатчика откройте Lua-скрипт ExpressLRS на аппаратуре, затем выберите WiFi Connectivity (Подключение по Wi-Fi), а затем Enable WiFi (Включить Wi-Fi).';

  @override
  String get connectHelpStep2 =>
      'Если на устройство были прошиты данные вашей домашней сети Wi-Fi, оно подключится к ней. Оставьте ваш телефон в той же сети, и приложение само найдет устройство.';

  @override
  String get connectHelpStep3 =>
      'В противном случае подключитесь к собственной точке доступа Wi-Fi устройства: «ExpressLRS RX» для приемника или «ExpressLRS TX» для передатчика, с паролем «expresslrs».';

  @override
  String get connectHelpStep4 =>
      'Устройство все еще не найдено? Введите его IP-адрес. В режиме собственной точки доступа устройства это 10.0.0.1.';

  @override
  String get wifiSettingsUnavailable =>
      'Не удалось открыть настройки Wi-Fi. Откройте их в настройках телефона, чтобы подключиться к точке доступа устройства.';

  @override
  String get manualConnectionLabel => 'Ручное подключение';

  @override
  String get manualIpOverrideLabel => 'Ручная настройка IP';

  @override
  String get connectLabel => 'Подключиться';

  @override
  String get cancelLabel => 'Отмена';

  @override
  String get matchedLabel => 'Совпадает';

  @override
  String get mismatchLabel => 'Не совпадает';

  @override
  String connectedLabel(String ip) {
    return 'Подключено: $ip';
  }

  @override
  String get default24GHzDomainLabel => 'Домен по умолчанию 2.4 ГГц';

  @override
  String get defaultSubGHzDomainLabel => 'Домен по умолчанию Sub-ГГц';

  @override
  String get globalBindingPhraseLabel => 'Глобальная фраза привязки';

  @override
  String get homeWifiSsidLabel => 'Имя домашней сети WiFi';

  @override
  String get homeWifiPasswordLabel => 'Пароль домашней сети WiFi';

  @override
  String get manageCachedFirmwareLabel => 'Управление кэшированными прошивками';

  @override
  String get downloadOrDeleteOfflineFirmwareLabel =>
      'Загрузить или удалить офлайн-прошивки';

  @override
  String get maxCachedVersionsLabel => 'Макс. кэшированных версий';

  @override
  String get clearFirmwareCacheLabel => 'Очистить кэш прошивок';

  @override
  String get deleteAllDownloadedFirmwareFilesLabel =>
      'Удалить все загруженные файлы прошивок';

  @override
  String get clearLabel => 'ОЧИСТИТЬ';

  @override
  String get appVersionLabel => 'Версия приложения';

  @override
  String get legalLicenseLabel => 'Правовая информация и лицензия';

  @override
  String get standardDisclaimerAndGplv3Label =>
      'Стандартное уведомление об отказе от ответственности и лицензия GPLv3';

  @override
  String get supportDevelopmentLabel => 'Поддержать разработку';

  @override
  String get supportDevelopmentSubtitle =>
      'Поддержите разработчика через Ko-fi';

  @override
  String get shareAnalyticsLabel => 'Делиться аналитикой';

  @override
  String get shareAnalyticsSubtitle =>
      'Помогите улучшить приложение, делясь анонимными данными об использовании';

  @override
  String get expertModeLabel => 'Экспертный режим';

  @override
  String get expertModeSubtitle =>
      'Включить расширенную работу с прошивками и загрузками';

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
  String get submitDebugReportLabel => 'Отправить отчёт об отладке в Sentry';

  @override
  String get submitDebugReportSubtitle =>
      'Помогите нам исправить ошибки, делясь анонимными системными журналами';

  @override
  String get clearFirmwareCacheTitle => 'Очистить кэш прошивок?';

  @override
  String get clearFirmwareCacheMessage =>
      'Это удалит все загруженные ZIP-файлы прошивок. Вам потребуется загрузить их заново, если вы захотите прошивать офлайн.';

  @override
  String get clearAllLabel => 'ОЧИСТИТЬ ВСЁ';

  @override
  String get submitDebugReportTitle => 'Отправить отчёт об отладке';

  @override
  String get submitDebugReportMessage =>
      'Это отправит информацию о вашем устройстве и журналы приложения в Sentry для отладки. Личные данные, такие как фразы привязки или пароли WiFi, не будут включены.';

  @override
  String get describeIssueHint =>
      'Пожалуйста, опишите проблему, с которой вы столкнулись...';

  @override
  String get proceedLabel => 'Продолжить';

  @override
  String get submittingReportProgress => 'Отправка отчёта…';

  @override
  String get saveLabel => 'Сохранить';

  @override
  String get notSetLabel => 'Не установлено';

  @override
  String get languageOverrideLabel => 'Язык';

  @override
  String get languageOverrideSystemDefault => 'Системный по умолчанию';

  @override
  String get legalNoticeSectionTitle => 'Правовая информация';

  @override
  String get legalNoticeSectionText =>
      'ELRS Mobile — это бесплатный проект с открытым исходным кодом (FOSS), разработанный независимо Уэстоном Хинтоном. Этот проект не является официальным продуктом ExpressLRS LLC и не поддерживается, не одобряется и не сертифицируется официально командой разработчиков ExpressLRS.';

  @override
  String get trademarkNoticeSectionTitle => 'Уведомление о товарном знаке';

  @override
  String get trademarkNoticeSectionText =>
      'ExpressLRS и логотип ExpressLRS являются товарными знаками ExpressLRS LLC. Использование этих знаков предназначено исключительно для описательных целей и обеспечения совместимости. Для получения официального конфигуратора и документации ExpressLRS посетите expresslrs.org.';

  @override
  String get officialSupportSectionTitle => 'Официальная поддержка';

  @override
  String get officialSupportSectionText =>
      'Поддержите официальный проект ExpressLRS: ';

  @override
  String get donateOpenCollectiveLabel => 'Пожертвовать через Open Collective';

  @override
  String get softwareLicenseSectionTitle =>
      'Лицензия на программное обеспечение';

  @override
  String get gplv3NoticeText =>
      'Этот проект распространяется по лицензии GNU General Public License v3.0.';

  @override
  String get tabFlashingGuide => 'Руководство по прошивке';

  @override
  String get tabFaq => 'FAQ';

  @override
  String get tabResources => 'Ресурсы';

  @override
  String get resourceCommunitySupport => 'Сообщество и поддержка';

  @override
  String get resourceDiscordCommunity => 'Сообщество в Discord';

  @override
  String get resourceJoinDiscord => 'Присоединиться к Discord ELRS';

  @override
  String get resourceGithubRepo => 'Репозиторий GitHub';

  @override
  String get resourceFlashRecovery => 'Восстановление прошивки';

  @override
  String get resourceDeviceUnresponsiveInfo =>
      'Если ваше устройство не отвечает после неудачной прошивки:';

  @override
  String get resourceRecoveryStep1 =>
      'Удерживайте кнопку BOOT, подключая устройство через USB, чтобы войти в режим загрузчика.';

  @override
  String get resourceRecoveryStep2 =>
      'Используйте ELRS Web Flasher на expresslrs.org/flasher для повторной прошивки через USB/UART.';

  @override
  String get resourceRecoveryStep3 =>
      'Для устройств с поддержкой WiFi удерживайте BOOT в течение 60 секунд, чтобы активировать режим восстановления через точку доступа WiFi.';

  @override
  String get resourceRecoveryStep4 =>
      'Присоединитесь к каналу #help в Discord ELRS — сообщество обычно может восстановить любое устройство.';

  @override
  String get resourceBardwellGuideRecommended =>
      'Настоятельно рекомендуется ознакомиться с руководством по восстановлению от Джошуа Бардвелла:';

  @override
  String get resourceWebFlasherButton => 'Веб-прошивальщик';

  @override
  String get resourceRecoveryVideoButton => 'Видео по восстановлению';

  @override
  String get resourceLegalLiability => 'Правовая информация и ответственность';

  @override
  String get resourceLiabilityDisclaimerText =>
      'ELRS Mobile предоставляется «как есть», без каких-либо гарантий. Разработчики не несут ответственности за любой ущерб, потерю данных или неработоспособность оборудования, возникшие в результате использования этого приложения, включая, помимо прочего, вышедшие из строя приемники, передатчики или полетные контроллеры.\n\nИспользуя это приложение, вы принимаете на себя полную ответственность за ваше оборудование.';

  @override
  String get resourceViewFullDisclaimerButton =>
      'Просмотреть полный отказ от ответственности';

  @override
  String get disclaimerTitle => 'Использование на свой страх и риск';

  @override
  String get disclaimerHeader =>
      'ELRS Mobile предоставляется «как есть», без каких-либо гарантий.';

  @override
  String get disclaimerLiability =>
      'Разработчики не несут ответственности за любой ущерб, потерю данных или неработоспособность оборудования, возникшие в результате использования этого приложения, включая, помимо прочего, вышедшие из строя приемники, передатчики или полетные контроллеры.';

  @override
  String get disclaimerAgreement =>
      'Используя это приложение, вы подтверждаете, что понимаете риски прошивки пользовательского программного обеспечения и принимаете на себя полную ответственность за ваше оборудование.';

  @override
  String get disclaimerVerification =>
      'Всегда проверяйте целевое устройство и версию прошивки перед прошивкой. По возможности сохраните резервную копию вашей оригинальной прошивки.';

  @override
  String get disclaimerUnderstand => 'Я понимаю';

  @override
  String get optionsTitle => 'Параметры прошивки';

  @override
  String get optionsSubtitle => 'Настройте привязку и сетевые учетные данные.';

  @override
  String get wifiPasswordLabel => 'Пароль WiFi';

  @override
  String get wifiOnIntervalLabel => 'Интервал авто-включения Wi-Fi';

  @override
  String get regulatoryDomainLabel => 'Региональные настройки';

  @override
  String get regulatoryDomainSubGhzLabel =>
      'Регулируемый диапазон (900/433 МГц)';

  @override
  String get regulatoryDomain2400Label => 'Регулируемый диапазон (2,4 ГГц)';

  @override
  String get regDomainIsm => 'ISM (2.4ГГц)';

  @override
  String get regDomainEuLbt => 'ЕС CE (2.4ГГц LBT)';

  @override
  String get regDomainAu915 => 'Австралия (915МГц)';

  @override
  String get regDomainFcc915 => 'FCC (915МГц)';

  @override
  String get regDomainEu868 => 'ЕС (868МГц)';

  @override
  String get regDomainIn866 => 'Индия (866МГц)';

  @override
  String get regDomainAu433 => 'Австралия (433МГц)';

  @override
  String get regDomainEu433 => 'ЕС (433МГц)';

  @override
  String get regDomainUs433 => 'США (433МГц)';

  @override
  String get regDomainUs433Wide => 'US Wide (433MHz)';

  @override
  String get regDomainTh920 => 'TH (920MHz)';

  @override
  String get regDomainBr915 => 'BR (915MHz)';

  @override
  String get flashingStatusSaved => 'Прошивка сохранена';

  @override
  String get flashErrorNoTarget => 'Пожалуйста, выберите целевое устройство.';

  @override
  String get flashErrorNoVersion => 'Пожалуйста, выберите версию прошивки.';

  @override
  String get flashErrorNoDevice =>
      'Невозможно прошить: устройство ELRS не подключено.';

  @override
  String flashErrorDomainNeedsVersion(String domain, String version) {
    return '$domain needs ExpressLRS $version or newer. Choose a newer firmware version or another regulatory domain.';
  }

  @override
  String flashErrorChipMismatch(String targetChip, String deviceChip) {
    return 'Несовместимый чип: эта прошивка создана для $targetChip, но подключенное устройство — $deviceChip. Выберите целевое устройство с таким же чипом.';
  }

  @override
  String get flashModeRxTx => 'RX/TX';

  @override
  String get flashModeBackpack => 'Backpack';

  @override
  String get deviceKindRxTx => 'приемник или передатчик';

  @override
  String get deviceKindBackpack => 'Бэкпак';

  @override
  String get deviceKindTxBackpack => 'TX-бэкпак';

  @override
  String get deviceKindVrxBackpack => 'VRx-бэкпак';

  @override
  String get deviceKindTimerBackpack => 'Бэкпак таймера';

  @override
  String get deviceKindAatBackpack => 'AAT-бэкпак';

  @override
  String get flashErrorBackpackFirmwareOnRxTx =>
      'Подключенное устройство является приёмником или передатчиком, а не бэкпаком. Прошивка бэкпака предназначена только для отдельного чипа Wi-Fi бэкпака и сделает это устройство неработоспособным. Подключитесь к собственной точке доступа бэкпака или выберите прошивку приёмника/передатчика.';

  @override
  String flashErrorRxTxFirmwareOnBackpack(String kind) {
    return 'Подключенное устройство — $kind, а не приёмник или передатчик. Бэкпак представляет собой отдельный чип Wi-Fi со своей прошивкой, и прошивка приёмника или передатчика сделает его неработоспособным. Переключитесь на прошивку бэкпака или подключитесь к собственной точке доступа вашего приёмника или передатчика.';
  }

  @override
  String flashErrorWrongBackpackType(String found, String expected) {
    return 'Подключенное устройство определяется как $found, но эта прошивка предназначена для $expected. Каждый тип бэкпака работает только на своей прошивке. Выберите прошивку, соответствующую подключенному устройству.';
  }

  @override
  String get backpackTypeLabel => 'Тип бэкпака';

  @override
  String get backpackConnectHelpLink => 'Как подключиться к бэкпаку?';

  @override
  String backpackConnectTitle(String kind) {
    return 'Подключение к $kind';
  }

  @override
  String get backpackConnectStepTx1 =>
      'Включите пульт с установленным TX-модулем.';

  @override
  String get backpackConnectStepTx2 =>
      'В скрипте ExpressLRS Lua на аппаратуре управления откройте меню WiFi Connectivity (Подключение по Wi-Fi), а затем выберите Enable Backpack WiFi (Включить Wi-Fi бэкпака).';

  @override
  String get backpackConnectStepTx3 =>
      'На телефоне подключитесь к сети Wi-Fi «ExpressLRS TX Backpack» с паролем «expresslrs». Не подключайтесь к сети «ExpressLRS TX»: она не поддерживает обновление бэкпака.';

  @override
  String get backpackConnectStepTx4 =>
      'Вернитесь в это приложение. Бэкпак будет найден автоматически.';

  @override
  String get backpackConnectStepVrx1 =>
      'Включите очки или видеоприемник, а также аппаратуру управления с установленным TX-модулем. Бэкпак должен быть привязан (забинжен) к этому передатчику.';

  @override
  String get backpackConnectStepVrx2 =>
      'В скрипте ExpressLRS Lua на аппаратуре управления откройте меню WiFi Connectivity (Подключение по Wi-Fi), а затем выберите Enable VRx WiFi (Включить Wi-Fi VRx).';

  @override
  String get backpackConnectStepVrx3 =>
      'На телефоне подключитесь к сети Wi-Fi «ExpressLRS VRx Backpack» с паролем «expresslrs».';

  @override
  String get backpackConnectStepVrx4 =>
      'Вернитесь в это приложение. Бэкпак будет найден автоматически.';

  @override
  String get backpackConnectStepTimer1 =>
      'Убедитесь, что ваш таймер соревнований с модулем Timer Backpack включен.';

  @override
  String get backpackConnectStepTimer2 =>
      'В RotorHazard откройте настройки плагина ExpressLRS Backpack и выберите Start Backpack WiFi (Запустить Wi-Fi бэкпака).';

  @override
  String get backpackConnectStepTimer3 =>
      'На телефоне подключитесь к сети Wi-Fi «ExpressLRS Timer Backpack» с паролем «expresslrs».';

  @override
  String get backpackConnectStepTimer4 =>
      'Вернитесь в это приложение. Бэкпак будет найден автоматически.';

  @override
  String get backpackConnectStepAat1 => 'Включите антенный трекер.';

  @override
  String get backpackConnectStepAat2 =>
      'Нажмите кнопку на AAT Backpack один раз. На его экране появится надпись \"Wifi mode\".';

  @override
  String get backpackConnectStepAat3 =>
      'Подключитесь на телефоне к сети WiFi \"ExpressLRS AAT Backpack\" с паролем \"expresslrs\".';

  @override
  String get backpackConnectStepAat4 =>
      'Вернитесь в это приложение. Backpack обнаружится автоматически.';

  @override
  String get backpackFlashErrorUnconfirmed =>
      'Backpack отключился до подтверждения прошивки, поэтому процесс мог не завершиться. Подключитесь к точке доступа WiFi Backpack и проверьте версию прошивки на панели управления. Если она не изменилась, повторите прошивку.';

  @override
  String get targetUnverifiedTitle => 'Цель не подтверждена';

  @override
  String get targetUnverifiedMessage =>
      'Backpack не передал информацию о текущей прошивке, поэтому выбранную цель нельзя проверить. Продолжайте только в том случае, если вы уверены в правильности цели.';

  @override
  String get flashAnywayLabel => 'Всё равно прошить';

  @override
  String get flashErrorOfflineFlash =>
      'Нет доступа к интернету для загрузки отсутствующих файлов. Пожалуйста, отключитесь от устройства ELRS, загрузите эту прошивку через «Менеджер прошивок», чтобы пополнить кэш, и попробуйте снова.';

  @override
  String get flashErrorOfflineDownload =>
      'Нет доступа к интернету. Вы не можете загружать прошивку, находясь в сети Wi-Fi устройства ELRS. Пожалуйста, отключитесь, загрузите эту версию через «Менеджер прошивок» и попробуйте снова.';

  @override
  String get flashErrorFlashFailed => 'Прошивка не удалась.';

  @override
  String get flashErrorUnconfirmed =>
      'Устройство отключилось до подтверждения прошивки, поэтому она могла не завершиться. Это происходит, если устройство теряет питание или перезагружается во время прошивки, а также иногда при слабом Wi-Fi соединении после успешной прошивки. Проверьте версию прошивки в разделе «Настройки устройства» и повторите прошивку, если она не изменилась.';

  @override
  String get flashErrorDownloadFailed => 'Не удалось загрузить прошивку.';

  @override
  String get flashErrorDeviceAddressMissing =>
      'Потеряно соединение с устройством, поэтому прошивка не была отправлена. Дождитесь восстановления подключения, затем повторите попытку. Если подключение не восстанавливается, переподключитесь к точке доступа WiFi устройства или убедитесь, что оно находится в вашей сети WiFi.';

  @override
  String get flashErrorInvalidImage =>
      'Файл прошивки не прошёл проверку безопасности и не был отправлен на устройство. Удалите эту версию в Менеджере прошивок, скачайте её заново и повторите попытку.';

  @override
  String get flashErrorWrongMagicByte =>
      'Устройство отклонило эту прошивку, так как она не предназначена для его чипа. Ничего не было записано, устройство по-прежнему работает. Убедитесь, что выбранная цель точно соответствует вашему оборудованию, и попробуйте снова.';

  @override
  String get flashErrorNotEnoughSpace =>
      'Прошивка превышает объем памяти на устройстве, поэтому устройство отклонило ее. Ничего не было записано. Убедитесь, что выбранный целевой объект соответствует вашему оборудованию. Если это так, прошейте устройство через ExpressLRS Configurator по USB или с помощью сквозной передачи (passthrough) EdgeTX.';

  @override
  String get flashErrorUploadInterrupted =>
      'Соединение во время загрузки прервалось, поэтому ничего не было установлено, и на устройстве осталась старая прошивка. Устройство зависло на этапе обновления до перезагрузки: отключите питание или аккумулятор, подключите его снова, переподключитесь и повторите прошивку.';

  @override
  String get validationSsidTooLong =>
      'SSID должен содержать не более 32 символов.';

  @override
  String get validationPasswordTooShort =>
      'Пароль должен содержать не менее 8 символов.';

  @override
  String get validationPasswordTooLong =>
      'Пароль должен содержать не более 63 символов.';

  @override
  String get targetMismatchTitle => 'Несоответствие цели';

  @override
  String targetMismatchNamedMessage(
    String deviceProduct,
    String selectedProduct,
  ) {
    return 'Устройство сообщает, что это $deviceProduct, но вы выбрали $selectedProduct.\n\nЭто нормально: устройство с заводской или старой прошивкой иногда сообщает прежнее название того же оборудования, а некоторые продукты были переименованы.\n\nЕсли вы уверены, что выбранный целевой объект соответствует вашему оборудованию, «Принудительная прошивка» установит ее в любом случае. Если целевой объект выбран неверно, устройство может работать некорректно до тех пор, пока его не прошьют заново правильной прошивкой, для чего может потребоваться USB или сквозное подключение (passthrough).';
  }

  @override
  String get targetMismatchUnnamedMessage =>
      'Выбранный целевой объект прошивки отличается от того, о котором сообщает устройство.\n\nЭто нормально: устройство с заводской или старой прошивкой иногда сообщает прежнее название того же оборудования, а некоторые продукты были переименованы.\n\nЕсли вы уверены, что выбранный целевой объект соответствует вашему оборудованию, «Принудительная прошивка» установит ее в любом случае. Если целевой объект выбран неверно, устройство может работать некорректно до тех пор, пока его не прошьют заново правильной прошивкой, для чего может потребоваться USB или сквозное подключение (passthrough).';

  @override
  String backpackTargetMismatchMessage(
    String deviceTarget,
    String selectedProduct,
  ) {
    return 'На рюкзаке (Backpack) запущен целевой объект прошивки $deviceTarget, но вы выбрали $selectedProduct. Прошивка неверного целевого объекта может сделать рюкзак неработоспособным. Вы действительно хотите выполнить принудительную прошивку?';
  }

  @override
  String backpackTargetMismatchUnknownDeviceMessage(String selectedProduct) {
    return 'Рюкзак отклонил эту прошивку, так как она не соответствует его аппаратному обеспечению. Вы выбрали $selectedProduct. Прошивка неверной целевой платформы может сделать Рюкзак неработоспособным. Вы уверены, что хотите принудительно прошить устройство?';
  }

  @override
  String backpackTargetUnrecognisedMessage(
    String deviceTarget,
    String selectedProduct,
  ) {
    return 'Этот Рюкзак сообщает о целевой платформе прошивки $deviceTarget, которая не распознается приложением. Рюкзаки со стандартной заводской прошивкой часто сообщают собственное имя, поэтому это обычное дело при первой прошивке. Перед прошивкой убедитесь, что вашим оборудованием является $selectedProduct.';
  }

  @override
  String get forceFlashLabel => 'ПРИНУДИТЕЛЬНАЯ ПРОШИВКА';

  @override
  String get useConnectedDeviceLabel => 'Использовать подключенное устройство';

  @override
  String connectedDeviceTargetHint(String targetName) {
    return 'Подключенное устройство: $targetName';
  }

  @override
  String targetAutoUpdatedSnackbar(String targetName) {
    return 'Целевая платформа для подключенного устройства установлена на $targetName';
  }

  @override
  String get noBindPhraseTitle => 'Отсутствует фраза привязки';

  @override
  String get noBindPhraseMessage =>
      'Фраза привязки не установлена. Продолжить с фразой по умолчанию (пустой)?';

  @override
  String get flashSuccessSnackbar => 'Прошивка успешно завершена!';

  @override
  String get firmwareSavedSnackbar => 'Прошивка успешно сохранена!';

  @override
  String get flashSuccessMessage =>
      'Прошивка успешно выполнена! Устройство перезагружается.';

  @override
  String get stm32OtaWarning =>
      'Выбрана цель STM32: OTA-прошивка не поддерживается для этого оборудования. Вы можете собрать и сохранить эту прошивку локально для ручной прошивки через STLink или Betaflight Passthrough.';

  @override
  String get downloadBinaryLabel => 'СКАЧАТЬ БИНАРНЫЙ ФАЙЛ';

  @override
  String get waitingForDeviceLabel => 'ОЖИДАНИЕ УСТРОЙСТВА...';

  @override
  String get otaUnavailableLabel => 'ОТА НЕДОСТУПНО';

  @override
  String get doneLabel => 'ГОТОВО';

  @override
  String get targetSelectionTitle => 'Выбор цели';

  @override
  String get deviceTypeLabel => 'Тип устройства';

  @override
  String get deviceVendorLabel => 'Производитель устройства';

  @override
  String get regulatoryFrequencyLabel => 'Регион и частота';

  @override
  String get deviceTargetLabel => 'Целевое устройство';

  @override
  String get noFirmwareDownloadedButton =>
      'Прошивка не загружена. Перейти к менеджеру прошивок';

  @override
  String hardwareRequiresVersion(String version) {
    return 'Оборудование требует версию v$version или новее.';
  }

  @override
  String get downloadCompatibleFirmwareButton =>
      'Загрузить совместимую прошивку';

  @override
  String get firmwareVersionLabel => 'Версия прошивки';

  @override
  String get firmwareVersionHelper => 'Выберите версию ELRS для прошивки';

  @override
  String get cachedBadge => '(Кэшировано)';

  @override
  String errorLoadingVersions(String error) {
    return 'Ошибка загрузки версий: $error';
  }

  @override
  String get flashingProfileLabel => 'Профиль прошивки';

  @override
  String get addProfileTooltip => 'Добавить профиль';

  @override
  String get deleteProfileTooltip => 'Удалить профиль';

  @override
  String get bindingPhraseHelper => 'Ваша уникальная фраза привязки';

  @override
  String get addProfileTitle => 'Добавить профиль прошивки';

  @override
  String get profileNameHint => 'Имя профиля (например, Мои квадрокоптеры)';

  @override
  String get addLabel => 'Добавить';

  @override
  String get deleteProfileTitle => 'Удалить профиль';

  @override
  String deleteProfileMessage(String name) {
    return 'Вы уверены, что хотите удалить профиль «$name»?';
  }

  @override
  String get deleteLabel => 'Удалить';

  @override
  String get settingsCategoryProfilesNetwork => 'Профили и сеть';

  @override
  String get settingsCategoryAppStorage => 'Приложение и хранилище';

  @override
  String get settingsCategoryAdvancedDebug => 'Дополнительно и отладка';

  @override
  String get settingsCategoryAboutLegal => 'О приложении и правовая информация';

  @override
  String get settingsSectionRegulatoryDefaults =>
      'Нормативные настройки по умолчанию';

  @override
  String get settingsSectionPreferences => 'Настройки';

  @override
  String get settingsSectionPowerTools => 'Расширенные инструменты';

  @override
  String get settingsSectionDiagnostics => 'Диагностика';

  @override
  String get regDomainUnknown => 'Неизвестно';

  @override
  String maxCachedVersionsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '# версии для каждой прошивки RX/TX и Рюкзака',
      many: '# версий для каждой прошивки RX/TX и Рюкзака',
      few: '# версии для каждой прошивки RX/TX и Рюкзака',
      one: '1 версия для каждой прошивки RX/TX и Рюкзака',
    );
    return '$_temp0';
  }

  @override
  String editFieldTitle(String field) {
    return 'Редактировать $field';
  }

  @override
  String enterFieldHint(String field) {
    return 'Введите $field';
  }

  @override
  String get luaPackageSavedSnackbar =>
      'Scripts saved. Delete elrs.lua from SCRIPTS/TOOLS on the radio\'s SD card, then extract the zip to the root of the card.';

  @override
  String get luaScriptSavedSnackbar => 'elrs.lua сохранен на устройство!';

  @override
  String luaScriptSaveFailed(String error) {
    return 'Не удалось сохранить скрипт: $error';
  }

  @override
  String debugReportSubmittedWithId(String eventId) {
    return 'Отправлено! Идентификатор события: $eventId…';
  }

  @override
  String get debugReportSubmitted => 'Отчет успешно отправлен!';

  @override
  String debugReportFailed(String error) {
    return 'Не удалось отправить: $error';
  }

  @override
  String licenseLoadFailed(String error) {
    return 'Ошибка загрузки лицензии: $error';
  }

  @override
  String get firmwareErrorLoadFailed => 'Не удалось загрузить версии прошивок.';

  @override
  String get firmwareErrorOnHotspot =>
      'Невозможно загрузить прошивку при прямом подключении к точке доступа Wi-Fi приёмника. Отключитесь или используйте домашнюю сеть.';

  @override
  String get firmwareErrorCacheFull =>
      'Достигнут лимит кэша. Удалите старую версию.';

  @override
  String get firmwareErrorServerUnreachable =>
      'Не удалось связаться с сервером прошивок. Проверьте подключение к интернету.';

  @override
  String get firmwareErrorDownloadInterrupted =>
      'Загрузка прервана: потеряно сетевое соединение. Проверьте подключение и повторите попытку.';

  @override
  String get firmwareErrorDownloadFailed => 'Не удалось загрузить прошивку.';

  @override
  String get firmwareErrorDeleteFailed =>
      'Не удалось удалить эту версию прошивки.';

  @override
  String firmwareVersionTitle(String version) {
    return 'Версия $version';
  }

  @override
  String get readyForOfflineUse => 'Готово для использования офлайн';

  @override
  String storageUsedMb(double size) {
    final intl.NumberFormat sizeNumberFormat =
        intl.NumberFormat.decimalPatternDigits(
          locale: localeName,
          decimalDigits: 1,
        );
    final String sizeString = sizeNumberFormat.format(size);

    return 'Использовано памяти: $sizeString МБ';
  }

  @override
  String cachedVersionsOfLimit(int count, int limit) {
    return '$count / $limit Версий';
  }

  @override
  String get splashTagline => 'Независимый инструмент настройки';

  @override
  String get splashDisclaimer =>
      'Не является официальным продуктом ExpressLRS.\nСовместимо с прошивками версий 3.3.x/4.x.';

  @override
  String get unknownDeviceName => 'Устройство ELRS';

  @override
  String get unknownIpLabel => 'Неизвестный IP';

  @override
  String get firmwareBinariesFileType => 'Бинарные файлы прошивки';

  @override
  String helpContentLoadFailed(String error) {
    return 'Ошибка загрузки содержимого справки: $error';
  }

  @override
  String get updateAvailableTitle => 'Доступно обновление';

  @override
  String updateAvailableMessage(String version, String currentVersion) {
    return 'Доступна версия $version. У вас установлена версия $currentVersion.';
  }

  @override
  String get updateInstallHint =>
      'Загрузите новый APK-файл и откройте его для установки. Ваши настройки и профили будут сохранены.';

  @override
  String get updateDownloadButton => 'Загрузить';

  @override
  String get updateSkipVersionButton => 'Пропустить эту версию';

  @override
  String get updateLaterButton => 'Позже';

  @override
  String get checkForUpdatesLabel => 'Проверить наличие обновлений';

  @override
  String get updateUpToDateMessage => 'У вас установлена последняя версия.';

  @override
  String get updateCheckFailedMessage =>
      'Не удалось проверить наличие обновлений. Проверьте подключение к интернету и повторите попытку.';

  @override
  String get secureDataLostTitle => 'Сохраненные настройки сброшены';

  @override
  String get secureDataLostMessage =>
      'Ваши сохраненные профили прошивки, привязочная фраза и настройки Wi-Fi не удалось перенести из предыдущей версии приложения. Пожалуйста, введите их снова в Настройках.';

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
