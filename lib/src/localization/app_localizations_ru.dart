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
  String get exportElrsLuaScriptLabel => 'Экспорт скрипта ELRS Lua';

  @override
  String get exportElrsLuaScriptSubtitle =>
      'Сохранить elrs.lua для радиопередатчиков EdgeTX/OpenTX';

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
  String get regulatoryDomainSubGhzLabel => 'Regulatory Domain (900/433MHz)';

  @override
  String get regulatoryDomain2400Label => 'Regulatory Domain (2.4GHz)';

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
  String get flashingStatusSaved => 'Прошивка сохранена';

  @override
  String get flashErrorNoTarget => 'Пожалуйста, выберите целевое устройство.';

  @override
  String get flashErrorNoVersion => 'Пожалуйста, выберите версию прошивки.';

  @override
  String get flashErrorNoDevice =>
      'Невозможно прошить: устройство ELRS не подключено.';

  @override
  String flashErrorChipMismatch(String targetChip, String deviceChip) {
    return 'Несовместимый чип: эта прошивка создана для $targetChip, но подключенное устройство — $deviceChip. Выберите целевое устройство с таким же чипом.';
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
  String get forceFlashLabel => 'ПРИНУДИТЕЛЬНАЯ ПРОШИВКА';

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
      other: '$count версий',
      many: '$count версий',
      few: '$count версии',
      one: '$count версия',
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
}
