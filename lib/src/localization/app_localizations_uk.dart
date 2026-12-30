// ignore_for_file: deprecated_member_use

// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Ukrainian (`uk`).
class AppLocalizationsUk extends AppLocalizations {
  AppLocalizationsUk([String locale = 'uk']) : super(locale);

  @override
  String get bindingPhraseLabel => 'Фраза прив\'язки';

  @override
  String get networkSsidLabel => 'SSID Wi-Fi';

  @override
  String get flashingButtonLabel => 'Прошити';

  @override
  String get flashingStatusLocating => 'Пошук прошивки';

  @override
  String get flashingStatusUnpacking => 'Розпакування прошивки';

  @override
  String get flashingStatusDownloading => 'Завантаження прошивки';

  @override
  String get flashingStatusBuilding => 'Створення прошивки';

  @override
  String get flashingStatusUploading => 'Завантаження на пристрій';

  @override
  String get flashingStatusFinalizing =>
      'Запис на пристрій — будь ласка, зачекайте';

  @override
  String get flashDeviceLabel => 'Прошити пристрій';

  @override
  String get deviceConfigLabel => 'Конфігурація пристрою';

  @override
  String get firmwareManagerLabel => 'Менеджер прошивок';

  @override
  String get settingsLabel => 'Налаштування';

  @override
  String get helpSupportLabel => 'Допомога та підтримка';

  @override
  String get noDeviceFoundLabel => 'Пристрій не знайдено';

  @override
  String get retryLabel => 'Повторити';

  @override
  String get noDeviceFoundHint =>
      'Підключіться до точки доступу Wi-Fi вашого пристрою або до тієї самої мережі Wi-Fi, що й він.';

  @override
  String get wifiSettingsLabel => 'Налаштування Wi-Fi';

  @override
  String get enterIpAddressLabel => 'Введіть IP-адресу';

  @override
  String get connectHelpLink => 'Як підключитися';

  @override
  String get connectHelpTitle => 'Підключення до пристрою';

  @override
  String get connectHelpStep1 =>
      'Переведіть пристрій у режим Wi-Fi. Приймач автоматично запускає Wi-Fi приблизно через 60 секунд після ввімкнення живлення, якщо до нього не підключено жодного передавача. Для передавача відкрийте Lua-скрипт ExpressLRS на пульті, виберіть «WiFi Connectivity» (Підключення Wi-Fi), а потім «Enable WiFi» (Увімкнути Wi-Fi).';

  @override
  String get connectHelpStep2 =>
      'Якщо на пристрій було прошито дані вашої домашньої мережі Wi-Fi, він підключиться до неї. Залишайте телефон у тій самій мережі, і додаток сам знайде пристрій.';

  @override
  String get connectHelpStep3 =>
      'В іншому разі підключіться до власної точки доступу Wi-Fi пристрою: «ExpressLRS RX» для приймача або «ExpressLRS TX» для передавача з паролем «expresslrs».';

  @override
  String get connectHelpStep4 =>
      'Усе ще не знайдено? Введіть IP-адресу пристрою. У власній точці доступу пристрою це 10.0.0.1.';

  @override
  String get wifiSettingsUnavailable =>
      'Не вдалося відкрити налаштування Wi-Fi. Відкрийте їх у налаштуваннях телефона, щоб приєднатися до точки доступу пристрою.';

  @override
  String get manualConnectionLabel => 'Ручне підключення';

  @override
  String get manualIpOverrideLabel => 'Ручне встановлення IP';

  @override
  String get connectLabel => 'Підключитися';

  @override
  String get cancelLabel => 'Скасувати';

  @override
  String get matchedLabel => 'Збігається';

  @override
  String get mismatchLabel => 'Не збігається';

  @override
  String connectedLabel(String ip) {
    return 'Підключено: $ip';
  }

  @override
  String get default24GHzDomainLabel => 'Домен 2.4ГГц за замовчуванням';

  @override
  String get defaultSubGHzDomainLabel => 'Домен Sub-GHz за замовчуванням';

  @override
  String get globalBindingPhraseLabel => 'Глобальна фраза прив\'язки';

  @override
  String get homeWifiSsidLabel => 'SSID домашнього Wi-Fi';

  @override
  String get homeWifiPasswordLabel => 'Пароль домашнього Wi-Fi';

  @override
  String get manageCachedFirmwareLabel => 'Керувати кешованими прошивками';

  @override
  String get downloadOrDeleteOfflineFirmwareLabel =>
      'Завантажити або видалити офлайн-прошивки';

  @override
  String get maxCachedVersionsLabel => 'Макс. кількість кешованих версій';

  @override
  String get clearFirmwareCacheLabel => 'Очистити кеш прошивок';

  @override
  String get deleteAllDownloadedFirmwareFilesLabel =>
      'Видалити всі завантажені файли прошивок';

  @override
  String get clearLabel => 'ОЧИСТИТИ';

  @override
  String get appVersionLabel => 'Версія програми';

  @override
  String get legalLicenseLabel => 'Юридична інформація та ліцензія';

  @override
  String get standardDisclaimerAndGplv3Label =>
      'Стандартна відмова від відповідальності та ліцензія GPLv3';

  @override
  String get supportDevelopmentLabel => 'Підтримати розробку';

  @override
  String get supportDevelopmentSubtitle => 'Підтримати розробника через Ko-fi';

  @override
  String get shareAnalyticsLabel => 'Поділитися аналітикою';

  @override
  String get shareAnalyticsSubtitle =>
      'Допоможіть покращити програму, ділячись анонімними даними про використання';

  @override
  String get expertModeLabel => 'Експертний режим';

  @override
  String get expertModeSubtitle =>
      'Увімкнути розширену обробку та завантаження прошивок';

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
  String get submitDebugReportLabel =>
      'Надіслати звіт про налагодження до Sentry';

  @override
  String get submitDebugReportSubtitle =>
      'Допоможіть нам виправити помилки, поділившись анонімними системними журналами';

  @override
  String get clearFirmwareCacheTitle => 'Очистити кеш прошивок?';

  @override
  String get clearFirmwareCacheMessage =>
      'Це видалить усі завантажені zip-архіви прошивок. Вам доведеться завантажити їх знову, якщо ви захочете прошивати в офлайн-режимі.';

  @override
  String get clearAllLabel => 'ОЧИСТИТИ ВСЕ';

  @override
  String get submitDebugReportTitle => 'Надіслати звіт про налагодження';

  @override
  String get submitDebugReportMessage =>
      'Це надішле інформацію про ваш пристрій та журнали програми до Sentry для налагодження. Жодна особиста інформація, така як фрази прив\'язки або паролі Wi-Fi, не буде включена.';

  @override
  String get describeIssueHint =>
      'Будь ласка, опишіть проблему, з якою ви зіткнулися...';

  @override
  String get proceedLabel => 'Продовжити';

  @override
  String get submittingReportProgress => 'Надсилання звіту…';

  @override
  String get saveLabel => 'Зберегти';

  @override
  String get notSetLabel => 'Не встановлено';

  @override
  String get languageOverrideLabel => 'Мова';

  @override
  String get languageOverrideSystemDefault => 'За замовчуванням системи';

  @override
  String get legalNoticeSectionTitle => 'Правова інформація';

  @override
  String get legalNoticeSectionText =>
      'ELRS Mobile — це безкоштовний проєкт із відкритим вихідним кодом (FOSS), розроблений незалежно Вестоном Гінтоном. Цей проєкт не є офіційним продуктом ExpressLRS LLC і не підтримується, не схвалюється та не сертифікується офіційно командою розробників ExpressLRS.';

  @override
  String get trademarkNoticeSectionTitle =>
      'Повідомлення про торговельну марку';

  @override
  String get trademarkNoticeSectionText =>
      'ExpressLRS та логотип ExpressLRS є торговельними марками ExpressLRS LLC. Використання цих марок призначене лише для описових цілей та цілей сумісності. Щоб отримати офіційний конфігуратор та документацію ExpressLRS, будь ласка, відвідайте expresslrs.org.';

  @override
  String get officialSupportSectionTitle => 'Офіційна підтримка';

  @override
  String get officialSupportSectionText =>
      'Підтримайте офіційний проєкт ExpressLRS: ';

  @override
  String get donateOpenCollectiveLabel => 'Пожертвувати через Open Collective';

  @override
  String get softwareLicenseSectionTitle =>
      'Ліцензія на програмне забезпечення';

  @override
  String get gplv3NoticeText =>
      'Цей проєкт ліцензовано за ліцензією GNU General Public License v3.0.';

  @override
  String get tabFlashingGuide => 'Посібник із прошивки';

  @override
  String get tabFaq => 'ЧаПи';

  @override
  String get tabResources => 'Ресурси';

  @override
  String get resourceCommunitySupport => 'Спільнота та підтримка';

  @override
  String get resourceDiscordCommunity => 'Спільнота Discord';

  @override
  String get resourceJoinDiscord => 'Приєднатися до Discord ELRS';

  @override
  String get resourceGithubRepo => 'Репозиторій GitHub';

  @override
  String get resourceFlashRecovery => 'Відновлення прошивки';

  @override
  String get resourceDeviceUnresponsiveInfo =>
      'Якщо ваш пристрій не реагує після невдалої прошивки:';

  @override
  String get resourceRecoveryStep1 =>
      'Утримуйте кнопку BOOT під час підключення через USB, щоб увійти в режим завантажувача.';

  @override
  String get resourceRecoveryStep2 =>
      'Використайте ELRS Web Flasher на expresslrs.org/flasher для повторної прошивки через USB/UART.';

  @override
  String get resourceRecoveryStep3 =>
      'Для пристроїв із підтримкою Wi-Fi утримуйте BOOT протягом 60 секунд, щоб активувати режим відновлення точки доступу Wi-Fi.';

  @override
  String get resourceRecoveryStep4 =>
      'Приєднайтеся до каналу #help у Discord ELRS — спільнота зазвичай може відновити будь-який пристрій.';

  @override
  String get resourceBardwellGuideRecommended =>
      'Настійно рекомендується посібник Джошуа Бардвелла з розблокування пристроїв:';

  @override
  String get resourceWebFlasherButton => 'Веб-прошивальник';

  @override
  String get resourceRecoveryVideoButton => 'Відео з відновлення';

  @override
  String get resourceLegalLiability => 'Правові питання та відповідальність';

  @override
  String get resourceLiabilityDisclaimerText =>
      'ELRS Mobile надається «як є», без будь-яких гарантій. Розробники не несуть відповідальності за будь-які пошкодження, втрату даних або непрацююче обладнання, що виникли внаслідок використання цієї програми, включаючи, але не обмежуючись, непрацюючі приймачі, передавачі або польотні контролери.\n\nВикористовуючи цей додаток, ви берете на себе повну відповідальність за своє обладнання.';

  @override
  String get resourceViewFullDisclaimerButton =>
      'Переглянути повну відмову від відповідальності';

  @override
  String get disclaimerTitle => 'Використання на власний ризик';

  @override
  String get disclaimerHeader =>
      'ELRS Mobile надається «як є», без жодних гарантій.';

  @override
  String get disclaimerLiability =>
      'Розробники не несуть відповідальності за будь-які пошкодження, втрату даних або несправне обладнання, що виникли внаслідок використання цієї програми, включаючи, але не обмежуючись, непрацездатні приймачі, передавачі або польотні контролери.';

  @override
  String get disclaimerAgreement =>
      'Використовуючи цю програму, ви підтверджуєте, що розумієте ризики прошивки стороннього програмного забезпечення та приймаєте повну відповідальність за своє обладнання.';

  @override
  String get disclaimerVerification =>
      'Завжди перевіряйте цільовий пристрій та версію прошивки перед оновленням. Збережіть копію оригінальної прошивки, якщо це можливо.';

  @override
  String get disclaimerUnderstand => 'Я розумію';

  @override
  String get optionsTitle => 'Параметри прошивки';

  @override
  String get optionsSubtitle => 'Налаштуйте біндинг та мережеві облікові дані.';

  @override
  String get wifiPasswordLabel => 'Пароль Wi-Fi';

  @override
  String get wifiOnIntervalLabel => 'Інтервал автоввімкнення Wi-Fi';

  @override
  String get regulatoryDomainLabel => 'Регуляторний домен';

  @override
  String get regulatoryDomainSubGhzLabel => 'Регуляторний домен (900/433 МГц)';

  @override
  String get regulatoryDomain2400Label => 'Регуляторний домен (2,4 ГГц)';

  @override
  String get regDomainIsm => 'ISM (2.4 ГГц)';

  @override
  String get regDomainEuLbt => 'ЄС CE (2.4 ГГц LBT)';

  @override
  String get regDomainAu915 => 'AU (915 МГц)';

  @override
  String get regDomainFcc915 => 'FCC (915 МГц)';

  @override
  String get regDomainEu868 => 'ЄС (868 МГц)';

  @override
  String get regDomainIn866 => 'IN (866 МГц)';

  @override
  String get regDomainAu433 => 'AU (433 МГц)';

  @override
  String get regDomainEu433 => 'ЄС (433 МГц)';

  @override
  String get regDomainUs433 => 'США (433 МГц)';

  @override
  String get regDomainUs433Wide => 'US Wide (433MHz)';

  @override
  String get regDomainTh920 => 'TH (920MHz)';

  @override
  String get regDomainBr915 => 'BR (915MHz)';

  @override
  String get flashingStatusSaved => 'Прошивку збережено';

  @override
  String get flashErrorNoTarget => 'Будь ласка, оберіть цільовий пристрій.';

  @override
  String get flashErrorNoVersion => 'Будь ласка, оберіть версію прошивки.';

  @override
  String get flashErrorNoDevice =>
      'Не вдається прошити: пристрій ELRS не підключено.';

  @override
  String flashErrorDomainNeedsVersion(String domain, String version) {
    return '$domain needs ExpressLRS $version or newer. Choose a newer firmware version or another regulatory domain.';
  }

  @override
  String flashErrorChipMismatch(String targetChip, String deviceChip) {
    return 'Несумісний чип: ця прошивка призначена для $targetChip, але підключений пристрій — $deviceChip. Виберіть цільовий пристрій з таким самим чипом.';
  }

  @override
  String get flashModeRxTx => 'RX/TX';

  @override
  String get flashModeBackpack => 'Backpack';

  @override
  String get deviceKindRxTx => 'приймач або передавач';

  @override
  String get deviceKindBackpack => 'Рюкзак';

  @override
  String get deviceKindTxBackpack => 'Рюкзак передавача (TX)';

  @override
  String get deviceKindVrxBackpack => 'Рюкзак відеоприймача (VRx)';

  @override
  String get deviceKindTimerBackpack => 'Рюкзак таймера';

  @override
  String get deviceKindAatBackpack => 'Рюкзак AAT';

  @override
  String get flashErrorBackpackFirmwareOnRxTx =>
      'Підключений пристрій є приймачем або передавачем, а не рюкзаком. Прошивка рюкзака призначена лише для окремого чіпа WiFi рюкзака і зробить цей пристрій неробочим. Підключіться до власної точки доступу рюкзака або перемкніться на прошивку приймача/передавача.';

  @override
  String flashErrorRxTxFirmwareOnBackpack(String kind) {
    return 'Підключений пристрій є пристроєм $kind, а не приймачем чи передавачем. Рюкзак — це окремий чіп WiFi зі власною прошивкою, і прошивка приймача/передавача зробить його неробочим. Перемкніться на прошивку рюкзака або підключіться до точки доступу вашого приймача чи передавача.';
  }

  @override
  String flashErrorWrongBackpackType(String found, String expected) {
    return 'Підключений пристрій є $found, але ця прошивка призначена для $expected. Кожен тип рюкзака працює лише зі своєю прошивкою. Виберіть прошивку, яка відповідає підключеному пристрою.';
  }

  @override
  String get backpackTypeLabel => 'Тип рюкзака';

  @override
  String get backpackConnectHelpLink => 'Як підключитися до рюкзака?';

  @override
  String backpackConnectTitle(String kind) {
    return 'Підключення до $kind';
  }

  @override
  String get backpackConnectStepTx1 =>
      'Увімкніть пульт із встановленим TX-модулем.';

  @override
  String get backpackConnectStepTx2 =>
      'У Lua-скрипті ExpressLRS на пульті відкрийте меню WiFi Connectivity (Підключення WiFi), а потім виберіть Enable Backpack WiFi (Увімкнути WiFi рюкзака).';

  @override
  String get backpackConnectStepTx3 =>
      'На телефоні підключіться до мережі WiFi «ExpressLRS TX Backpack» із паролем «expresslrs». Не підключайтеся до «ExpressLRS TX»: вона не може оновити рюкзак.';

  @override
  String get backpackConnectStepTx4 =>
      'Поверніться до цього додатку. Рюкзак буде знайдено автоматично.';

  @override
  String get backpackConnectStepVrx1 =>
      'Увімкніть окуляри або відеоприймач, а також пульт із встановленим TX-модулем. Рюкзак має бути прив\'язаний до цього TX.';

  @override
  String get backpackConnectStepVrx2 =>
      'У Lua-скрипті ExpressLRS на пульті відкрийте меню WiFi Connectivity (Підключення WiFi), а потім виберіть Enable VRx WiFi (Увімкнути WiFi VRx).';

  @override
  String get backpackConnectStepVrx3 =>
      'На телефоні підключіться до мережі WiFi «ExpressLRS VRx Backpack» із паролем «expresslrs».';

  @override
  String get backpackConnectStepVrx4 =>
      'Поверніться до цього додатку. Рюкзак буде знайдено автоматично.';

  @override
  String get backpackConnectStepTimer1 =>
      'Переконайтеся, що таймер гонки з таймерним рюкзаком увімкнено.';

  @override
  String get backpackConnectStepTimer2 =>
      'У RotorHazard відкрийте налаштування плагіна ExpressLRS Backpack і виберіть Start Backpack WiFi (Запустити WiFi рюкзака).';

  @override
  String get backpackConnectStepTimer3 =>
      'На телефоні підключіться до мережі WiFi «ExpressLRS Timer Backpack» із паролем «expresslrs».';

  @override
  String get backpackConnectStepTimer4 =>
      'Поверніться до цього додатку. Рюкзак буде знайдено автоматично.';

  @override
  String get backpackConnectStepAat1 => 'Увімкніть трекер антен.';

  @override
  String get backpackConnectStepAat2 =>
      'Натисніть кнопку на AAT Backpack один раз. На його екрані з\'явиться напис \"Wifi mode\".';

  @override
  String get backpackConnectStepAat3 =>
      'На телефоні підключіться до мережі Wi-Fi \"ExpressLRS AAT Backpack\" з паролем \"expresslrs\".';

  @override
  String get backpackConnectStepAat4 =>
      'Поверніться до цього додатку. Backpack знайдено автоматично.';

  @override
  String get backpackFlashErrorUnconfirmed =>
      'Backpack відключився до підтвердження оновлення, тому воно могло не завершитися. Підключіться знову до точки доступу Wi-Fi Backpack та перевірте версію його прошивки на панелі приладів. Якщо вона не змінилася, оновіть знову.';

  @override
  String get targetUnverifiedTitle => 'Ціль не перевірено';

  @override
  String get targetUnverifiedMessage =>
      'Backpack не повідомив, яка прошивка на ньому запущена, тому вибрану ціль неможливо перевірити. Продовжуйте лише в тому разі, якщо ви впевнені, що це правильна ціль.';

  @override
  String get flashAnywayLabel => 'Оновити попри це';

  @override
  String get flashErrorOfflineFlash =>
      'Немає доступу до Інтернету для завантаження відсутніх файлів. Будь ласка, від\'єднайтеся від пристрою ELRS, завантажте цю прошивку через Менеджер прошивок, щоб поповнити кеш, і спробуйте ще раз.';

  @override
  String get flashErrorOfflineDownload =>
      'Немає доступу до Інтернету. Ви не можете завантажувати прошивку, коли підключені до точки доступу пристрою ELRS. Будь ласка, від\'єднайтеся, завантажте цю версію через Менеджер прошивок і спробуйте ще раз.';

  @override
  String get flashErrorFlashFailed => 'Прошивка не вдалася.';

  @override
  String get flashErrorUnconfirmed =>
      'Пристрій відключився до підтвердження прошивки, тому вона могла не завершитися. Це відбувається, якщо пристрій втрачає живлення або перезавантажується під час прошивки, а також іноді при слабкому Wi-Fi з\'єднанні після успішної прошивки. Перевірте версію прошивки в розділі «Конфігурація пристрою» і прошийте ще раз, якщо вона не змінилася.';

  @override
  String get flashErrorDownloadFailed => 'Не вдалося завантажити прошивку.';

  @override
  String get flashErrorDeviceAddressMissing =>
      'Втрачено з\'єднання з пристроєм, тому прошивку не було надіслано. Зачекайте, поки пристрій знову з\'явиться в списку підключених, а потім повторіть спробу. Якщо підключення не відновлюється, підключіться до точки доступу Wi-Fi пристрою знову або перевірте, чи він у вашій мережі Wi-Fi.';

  @override
  String get flashErrorInvalidImage =>
      'Файл прошивки не пройшов перевірку безпеки та не був надісланий на пристрій. Видаліть цю версію в Менеджері прошивок, завантажте її знову та повторіть спробу.';

  @override
  String get flashErrorWrongMagicByte =>
      'Пристрій відхилив цю прошивку, оскільки вона не призначена для його чипа. Нічого не було записано, і пристрій продовжує працювати. Перевірте, чи вибрана ціль точно відповідає вашому апаратному забезпеченню, а потім спробуйте знову.';

  @override
  String get flashErrorNotEnoughSpace =>
      'Прошивка більша за доступний на пристрої об\'єм пам\'яті, тому пристрій відхилив її. Нічого не було записано. Перевірте, чи відповідає вибрана ціль вашому апаратному забезпеченню. Якщо так, прошийте цей пристрій за допомогою ExpressLRS Configurator через USB або прохідне з\'єднання EdgeTX.';

  @override
  String get flashErrorUploadInterrupted =>
      'З\'єднання перервалося під час завантаження, тому нічого не було встановлено, і пристрій досі має стару прошивку. Пристрій залишається в завислому стані після оновлення, доки не перезапуститься: від\'єднайте живлення або акумулятор, під\'єднайте знову, підключіться й спробуйте прошити ще раз.';

  @override
  String get validationSsidTooLong => 'SSID має містити 32 символи або менше.';

  @override
  String get validationPasswordTooShort =>
      'Пароль має містити щонайменше 8 символів.';

  @override
  String get validationPasswordTooLong =>
      'Пароль має містити 63 символи або менше.';

  @override
  String get targetMismatchTitle => 'Невідповідність цілі';

  @override
  String targetMismatchNamedMessage(
    String deviceProduct,
    String selectedProduct,
  ) {
    return 'Пристрій повідомляє, що це $deviceProduct, але ви вибрали $selectedProduct.\n\nЦе може бути нормально: пристрій із заводською чи старішою прошивкою іноді повідомляє попередню назву для того самого апаратного забезпечення, а деякі продукти були перейменовані.\n\nЯкщо ви впевнені, що вибрана ціль є вашим обладнанням, функція «Примусово прошити» все одно встановить її. Якщо це хибна ціль, пристрій може працювати неналежним чином, доки його не прошиють знову правильною ціллю, що може потребувати USB або прохідного з\'єднання.';
  }

  @override
  String get targetMismatchUnnamedMessage =>
      'Вибрана вами ціль прошивки відрізняється від тієї, про яку повідомляє пристрій.\n\nЦе може бути нормально: пристрій із заводською чи старішою прошивкою іноді повідомляє попередню назву для того самого апаратного забезпечення, а деякі продукти були перейменовані.\n\nЯкщо ви впевнені, що вибрана ціль є вашим обладнанням, функція «Примусово прошити» все одно встановить її. Якщо це хибна ціль, пристрій може працювати неналежним чином, доки його не прошиють знову правильною ціллю, що може потребувати USB або прохідного з\'єднання.';

  @override
  String backpackTargetMismatchMessage(
    String deviceTarget,
    String selectedProduct,
  ) {
    return 'На бекпаку запущено ціль прошивки $deviceTarget, але ви вибрали $selectedProduct. Прошивання невірної цілі може зробити бекпак непридатним до використання. Ви дійсно хочете виконати примусове прошивання?';
  }

  @override
  String backpackTargetMismatchUnknownDeviceMessage(String selectedProduct) {
    return 'Рюкзак відхилив цю прошивку, оскільки вона не відповідає апаратному забезпеченню, на якому він працює. Ви вибрали $selectedProduct. Прошивання невідповідного цільового пристрою може зробити Рюкзак непрацездатним. Ви впевнені, що хочете виконати примусове прошивання?';
  }

  @override
  String backpackTargetUnrecognisedMessage(
    String deviceTarget,
    String selectedProduct,
  ) {
    return 'Цей Рюкзак повідомляє про ціль прошивки $deviceTarget, яку додаток не розпізнає. Рюкзаки із заводською прошивкою часто повідомляють власну назву, тому це є поширеним явищем під час першого прошивання. Переконайтеся, що $selectedProduct — це ваше апаратне забезпечення, перш ніж починати прошивання.';
  }

  @override
  String get forceFlashLabel => 'ПРИМУСОВА ПРОШИВКА';

  @override
  String get useConnectedDeviceLabel => 'Використати підключений пристрій';

  @override
  String connectedDeviceTargetHint(String targetName) {
    return 'Підключений пристрій: $targetName';
  }

  @override
  String targetAutoUpdatedSnackbar(String targetName) {
    return 'Для підключеного пристрою встановлено ціль $targetName';
  }

  @override
  String get noBindPhraseTitle => 'Фраза прив\'язки відсутня';

  @override
  String get noBindPhraseMessage =>
      'Фраза прив\'язки не встановлена. Продовжити зі стандартною (порожньою)?';

  @override
  String get flashSuccessSnackbar => 'Прошивка успішно завершена!';

  @override
  String get firmwareSavedSnackbar => 'Прошивка успішно збережена!';

  @override
  String get flashSuccessMessage =>
      'Прошивка успішна! Пристрій перезавантажується.';

  @override
  String get stm32OtaWarning =>
      'Вибрана ціль STM32: OTA прошивка не підтримується для цього обладнання. Ви можете зібрати та зберегти цю прошивку локально, щоб прошити вручну через STLink або Betaflight Passthrough.';

  @override
  String get downloadBinaryLabel => 'ЗАВАНТАЖИТИ БІНАРНИЙ ФАЙЛ';

  @override
  String get waitingForDeviceLabel => 'ОЧІКУВАННЯ ПРИСТРОЮ...';

  @override
  String get otaUnavailableLabel => 'OTA недоступно';

  @override
  String get doneLabel => 'ГОТОВО';

  @override
  String get targetSelectionTitle => 'Вибір цілі';

  @override
  String get deviceTypeLabel => 'Тип пристрою';

  @override
  String get deviceVendorLabel => 'Виробник пристрою';

  @override
  String get regulatoryFrequencyLabel => 'Регулювання та частота';

  @override
  String get deviceTargetLabel => 'Цільовий пристрій';

  @override
  String get noFirmwareDownloadedButton =>
      'Прошивка не завантажена. Перейти до Менеджера прошивок';

  @override
  String hardwareRequiresVersion(String version) {
    return 'Обладнання вимагає версії v$version або новішої.';
  }

  @override
  String get downloadCompatibleFirmwareButton => 'Завантажити сумісну прошивку';

  @override
  String get firmwareVersionLabel => 'Версія прошивки';

  @override
  String get firmwareVersionHelper => 'Оберіть версію ELRS для прошивки';

  @override
  String get cachedBadge => '(Кешовано)';

  @override
  String errorLoadingVersions(String error) {
    return 'Помилка завантаження версій: $error';
  }

  @override
  String get flashingProfileLabel => 'Профіль прошивки';

  @override
  String get addProfileTooltip => 'Додати профіль';

  @override
  String get deleteProfileTooltip => 'Видалити профіль';

  @override
  String get bindingPhraseHelper => 'Ваша унікальна фраза прив\'язки';

  @override
  String get addProfileTitle => 'Додати профіль прошивки';

  @override
  String get profileNameHint => 'Назва профілю (напр., Мої квадрокоптери)';

  @override
  String get addLabel => 'Додати';

  @override
  String get deleteProfileTitle => 'Видалити профіль';

  @override
  String deleteProfileMessage(String name) {
    return 'Ви впевнені, що хочете видалити профіль \"$name\"?';
  }

  @override
  String get deleteLabel => 'Видалити';

  @override
  String get settingsCategoryProfilesNetwork => 'Профілі та мережа';

  @override
  String get settingsCategoryAppStorage => 'Застосунок та сховище';

  @override
  String get settingsCategoryAdvancedDebug => 'Розширені та налагодження';

  @override
  String get settingsCategoryAboutLegal =>
      'Про застосунок та правова інформація';

  @override
  String get settingsSectionRegulatoryDefaults =>
      'Типові регуляторні параметри';

  @override
  String get settingsSectionPreferences => 'Налаштування';

  @override
  String get settingsSectionPowerTools => 'Експертні інструменти';

  @override
  String get settingsSectionDiagnostics => 'Діагностика';

  @override
  String get regDomainUnknown => 'Невідомо';

  @override
  String maxCachedVersionsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count версії для кожної прошивки RX/TX та Рюкзака',
      many: '$count версій для кожної прошивки RX/TX та Рюкзака',
      few: '$count версії для кожної прошивки RX/TX та Рюкзака',
      one: '1 версія для кожної прошивки RX/TX та Рюкзака',
    );
    return '$_temp0';
  }

  @override
  String editFieldTitle(String field) {
    return 'Редагувати $field';
  }

  @override
  String enterFieldHint(String field) {
    return 'Введіть $field';
  }

  @override
  String get luaPackageSavedSnackbar =>
      'Scripts saved. Delete elrs.lua from SCRIPTS/TOOLS on the radio\'s SD card, then extract the zip to the root of the card.';

  @override
  String get luaScriptSavedSnackbar => 'elrs.lua збережено на пристрій!';

  @override
  String luaScriptSaveFailed(String error) {
    return 'Не вдалося зберегти скрипт: $error';
  }

  @override
  String debugReportSubmittedWithId(String eventId) {
    return 'Надіслано! Ідентифікатор події: $eventId…';
  }

  @override
  String get debugReportSubmitted => 'Звіт успішно надіслано!';

  @override
  String debugReportFailed(String error) {
    return 'Не вдалося надіслати: $error';
  }

  @override
  String licenseLoadFailed(String error) {
    return 'Помилка завантаження ліцензії: $error';
  }

  @override
  String get firmwareErrorLoadFailed =>
      'Не вдалося завантажити версії прошивки.';

  @override
  String get firmwareErrorOnHotspot =>
      'Неможливо завантажити прошивку, якщо ви підключені безпосередньо до точки доступу Wi-Fi приймача. Будь ласка, відключіться або скористайтеся домашньою мережею.';

  @override
  String get firmwareErrorCacheFull =>
      'Досягнуто ліміту кешу. Будь ласка, видаліть стару версію.';

  @override
  String get firmwareErrorServerUnreachable =>
      'Не вдається дістатися до сервера прошивок. Будь ласка, перевірте ваше інтернет-з\'єднання.';

  @override
  String get firmwareErrorDownloadInterrupted =>
      'Завантаження перервано: з\'єднання з мережею втрачено. Будь ласка, перевірте з\'єднання та спробуйте ще раз.';

  @override
  String get firmwareErrorDownloadFailed => 'Не вдалося завантажити прошивку.';

  @override
  String get firmwareErrorDeleteFailed =>
      'Не вдалося видалити цю версію прошивки.';

  @override
  String firmwareVersionTitle(String version) {
    return 'Версія $version';
  }

  @override
  String get readyForOfflineUse =>
      'Готово для використання в автономному режимі';

  @override
  String storageUsedMb(double size) {
    final intl.NumberFormat sizeNumberFormat =
        intl.NumberFormat.decimalPatternDigits(
          locale: localeName,
          decimalDigits: 1,
        );
    final String sizeString = sizeNumberFormat.format(size);

    return 'Використано пам\'яті: $sizeString МБ';
  }

  @override
  String cachedVersionsOfLimit(int count, int limit) {
    return '$count / $limit Версій';
  }

  @override
  String get splashTagline => 'Незалежний інструмент конфігурації';

  @override
  String get splashDisclaimer =>
      'Не є офіційним продуктом ExpressLRS.\nСумісний з прошивками 3.3.x/4.x.';

  @override
  String get unknownDeviceName => 'Пристрій ELRS';

  @override
  String get unknownIpLabel => 'Невідомий IP';

  @override
  String get firmwareBinariesFileType => 'Двійкові файли прошивки';

  @override
  String helpContentLoadFailed(String error) {
    return 'Помилка завантаження довідкового вмісту: $error';
  }

  @override
  String get updateAvailableTitle => 'Доступне оновлення';

  @override
  String updateAvailableMessage(String version, String currentVersion) {
    return 'Доступна версія $version. Ви використовуєте версію $currentVersion.';
  }

  @override
  String get updateInstallHint =>
      'Завантажте новий APK та відкрийте його для встановлення. Ваші налаштування та профілі буде збережено.';

  @override
  String get updateDownloadButton => 'Завантажити';

  @override
  String get updateSkipVersionButton => 'Пропустити цю версію';

  @override
  String get updateLaterButton => 'Пізніше';

  @override
  String get checkForUpdatesLabel => 'Перевірити наявність оновлень';

  @override
  String get updateUpToDateMessage => 'Ви використовуєте останню версію.';

  @override
  String get updateCheckFailedMessage =>
      'Не вдалося перевірити наявність оновлень. Перевірте підключення до Інтернету та повторіть спробу.';

  @override
  String get secureDataLostTitle => 'Збережені налаштування скинуто';

  @override
  String get secureDataLostMessage =>
      'Ваші збережені профілі прошивки, фраза прив\'язки та налаштування Wi-Fi не вдалося перенести з попередньої версії програми, яку ви оновили. Будь ласка, введіть їх знову в Налаштуваннях.';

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
