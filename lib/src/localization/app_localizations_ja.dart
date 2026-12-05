// ignore_for_file: deprecated_member_use

// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Japanese (`ja`).
class AppLocalizationsJa extends AppLocalizations {
  AppLocalizationsJa([String locale = 'ja']) : super(locale);

  @override
  String get bindingPhraseLabel => 'バインディングフレーズ';

  @override
  String get networkSsidLabel => 'Wi-Fi SSID';

  @override
  String get flashingButtonLabel => 'フラッシュ';

  @override
  String get flashingStatusLocating => 'ファームウェアを検索中';

  @override
  String get flashingStatusUnpacking => 'ファームウェアを展開中';

  @override
  String get flashingStatusDownloading => 'ファームウェアをダウンロード中';

  @override
  String get flashingStatusBuilding => 'ファームウェアをビルド中';

  @override
  String get flashingStatusUploading => 'デバイスにアップロード中';

  @override
  String get flashingStatusFinalizing => 'デバイスに書き込み中 — お待ちください';

  @override
  String get flashDeviceLabel => 'ファームウェア書き込み';

  @override
  String get deviceConfigLabel => 'デバイス設定';

  @override
  String get firmwareManagerLabel => 'ファームウェア管理';

  @override
  String get settingsLabel => '設定';

  @override
  String get helpSupportLabel => 'ヘルプとサポート';

  @override
  String get noDeviceFoundLabel => 'デバイスが見つかりません';

  @override
  String get retryLabel => '再試行';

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
  String get manualConnectionLabel => '手動接続';

  @override
  String get manualIpOverrideLabel => 'IPアドレス手動指定';

  @override
  String get connectLabel => '接続';

  @override
  String get cancelLabel => 'キャンセル';

  @override
  String get matchedLabel => '一致';

  @override
  String get mismatchLabel => '不一致';

  @override
  String connectedLabel(String ip) {
    return '接続済み: $ip';
  }

  @override
  String get default24GHzDomainLabel => 'デフォルトの2.4GHzドメイン';

  @override
  String get defaultSubGHzDomainLabel => 'デフォルトのSub-GHzドメイン';

  @override
  String get globalBindingPhraseLabel => 'グローバルバインドフレーズ';

  @override
  String get homeWifiSsidLabel => 'ホームWi-Fi SSID';

  @override
  String get homeWifiPasswordLabel => 'ホームWi-Fiパスワード';

  @override
  String get manageCachedFirmwareLabel => 'キャッシュされたファームウェアの管理';

  @override
  String get downloadOrDeleteOfflineFirmwareLabel => 'オフラインファームウェアをダウンロードまたは削除';

  @override
  String get maxCachedVersionsLabel => 'キャッシュされる最大バージョン数';

  @override
  String get clearFirmwareCacheLabel => 'ファームウェアキャッシュをクリア';

  @override
  String get deleteAllDownloadedFirmwareFilesLabel =>
      'ダウンロード済みのすべてのファームウェアファイルを削除';

  @override
  String get clearLabel => 'クリア';

  @override
  String get appVersionLabel => 'アプリのバージョン';

  @override
  String get legalLicenseLabel => '法律情報とライセンス';

  @override
  String get standardDisclaimerAndGplv3Label => '標準免責事項とGPLv3ライセンス';

  @override
  String get supportDevelopmentLabel => '開発支援';

  @override
  String get supportDevelopmentSubtitle => 'Ko-fiで開発者を支援';

  @override
  String get shareAnalyticsLabel => '分析データを共有';

  @override
  String get shareAnalyticsSubtitle => '匿名利用データを共有してアプリの改善にご協力ください';

  @override
  String get expertModeLabel => 'エキスパートモード';

  @override
  String get expertModeSubtitle => '高度なファームウェア処理とダウンロードを有効にします';

  @override
  String get exportElrsLuaScriptLabel => 'ELRS Luaスクリプトをエクスポート';

  @override
  String get exportElrsLuaScriptSubtitle => 'EdgeTX/OpenTX無線機用にelrs.luaを保存します';

  @override
  String get submitDebugReportLabel => 'Sentryにデバッグレポートを送信';

  @override
  String get submitDebugReportSubtitle => '匿名システムログを共有してバグ修正にご協力ください';

  @override
  String get clearFirmwareCacheTitle => 'ファームウェアキャッシュをクリアしますか？';

  @override
  String get clearFirmwareCacheMessage =>
      'これにより、ダウンロード済みのすべてのファームウェアZIPファイルが削除されます。オフラインで書き込みを行う場合は、再度ダウンロードする必要があります。';

  @override
  String get clearAllLabel => 'すべてクリア';

  @override
  String get submitDebugReportTitle => 'デバッグレポートを送信';

  @override
  String get submitDebugReportMessage =>
      'これにより、デバッグのためにデバイス情報とアプリのログがSentryに送信されます。バインドフレーズやWi-Fiパスワードなどの個人情報は含まれません。';

  @override
  String get describeIssueHint => '発生している問題を説明してください...';

  @override
  String get proceedLabel => '続行';

  @override
  String get submittingReportProgress => 'レポートを送信中…';

  @override
  String get saveLabel => '保存';

  @override
  String get notSetLabel => '未設定';

  @override
  String get languageOverrideLabel => '言語';

  @override
  String get languageOverrideSystemDefault => 'システムデフォルト';

  @override
  String get legalNoticeSectionTitle => '法的通知';

  @override
  String get legalNoticeSectionText =>
      'ELRS Mobileは、Weston Hintonによって独立して開発された自由でオープンソース（FOSS）プロジェクトです。本プロジェクトはExpressLRS LLCの公式製品ではなく、ExpressLRS開発チームによって公式にサポート、承認、または認定されているものではありません。';

  @override
  String get trademarkNoticeSectionTitle => '商標について';

  @override
  String get trademarkNoticeSectionText =>
      'ExpressLRSおよびExpressLRSロゴは、ExpressLRS LLCの商標です。これらの商標の使用は、記述および互換性の目的のみに限定されます。公式のExpressLRSコンフィギュレーターおよびドキュメントについては、expresslrs.orgをご覧ください。';

  @override
  String get officialSupportSectionTitle => '公式サポート';

  @override
  String get officialSupportSectionText => '公式のExpressLRSプロジェクトをサポートする: ';

  @override
  String get donateOpenCollectiveLabel => 'Open Collectiveで寄付する';

  @override
  String get softwareLicenseSectionTitle => 'ソフトウェアライセンス';

  @override
  String get gplv3NoticeText =>
      '本プロジェクトはGNU General Public License v3.0の下でライセンスされています。';

  @override
  String get tabFlashingGuide => 'ファームウェア書き込みガイド';

  @override
  String get tabFaq => 'よくある質問';

  @override
  String get tabResources => 'リソース';

  @override
  String get resourceCommunitySupport => 'コミュニティとサポート';

  @override
  String get resourceDiscordCommunity => 'Discordコミュニティ';

  @override
  String get resourceJoinDiscord => 'ELRS Discordに参加する';

  @override
  String get resourceGithubRepo => 'GitHubリポジトリ';

  @override
  String get resourceFlashRecovery => 'ファームウェア書き込みの復旧';

  @override
  String get resourceDeviceUnresponsiveInfo =>
      'デバイスがファームウェア書き込み失敗後に反応しなくなった場合:';

  @override
  String get resourceRecoveryStep1 =>
      'USBを接続する際にBOOTボタンを押したままにして、ブートローダーモードに入ります。';

  @override
  String get resourceRecoveryStep2 =>
      'expresslrs.org/flasher のELRS Web Flasherを使用して、USB/UART経由でファームウェアを再書き込みします。';

  @override
  String get resourceRecoveryStep3 =>
      'WiFi対応デバイスの場合、BOOTボタンを60秒間押し続けて、WiFiホットスポット復旧モードをトリガーします。';

  @override
  String get resourceRecoveryStep4 =>
      'ELRS Discordの#helpチャンネルに参加してください — コミュニティは通常、どのようなデバイスでも復旧できます。';

  @override
  String get resourceBardwellGuideRecommended =>
      'Joshua Bardwell氏のunbrickingガイドを強くお勧めします:';

  @override
  String get resourceWebFlasherButton => 'Web Flasher';

  @override
  String get resourceRecoveryVideoButton => '復旧ビデオ';

  @override
  String get resourceLegalLiability => '法的責任';

  @override
  String get resourceLiabilityDisclaimerText =>
      'ELRS Mobileは、いかなる種類の保証もなく「現状有姿」で提供されます。開発者は、本アプリケーションの使用によって生じた、受信機、送信機、フライトコントローラーの破損、データの損失、または機能不全のハードウェアを含むがこれに限定されない、いかなる損害についても責任を負いません。\n\nこのアプリを使用することにより、お客様はご自身のハードウェアに対する全責任を負うものとします。';

  @override
  String get resourceViewFullDisclaimerButton => '免責事項全文を表示';

  @override
  String get disclaimerTitle => '自己責任でご使用ください';

  @override
  String get disclaimerHeader => 'ELRSモバイルは現状有姿で提供され、いかなる保証もありません。';

  @override
  String get disclaimerLiability =>
      '開発者は、本アプリケーションの使用に起因するいかなる損害、データ損失、またはハードウェアの不具合（例：動作不能になったレシーバー、トランスミッター、フライトコントローラーなど）に対して、一切の責任を負いません。';

  @override
  String get disclaimerAgreement =>
      '本アプリを使用することにより、カスタムファームウェアのフラッシュに伴うリスクを理解し、ご自身のハードウェアに対する全責任を受け入れることに同意したものとします。';

  @override
  String get disclaimerVerification =>
      'フラッシュする前に、必ず対象とファームウェアのバージョンを確認してください。可能な場合は、元のファームウェアの記録を保管してください。';

  @override
  String get disclaimerUnderstand => '承知しました';

  @override
  String get optionsTitle => 'ファームウェア設定';

  @override
  String get optionsSubtitle => 'バインディングとネットワーク認証情報を設定します。';

  @override
  String get wifiPasswordLabel => 'Wi-Fiパスワード';

  @override
  String get wifiOnIntervalLabel => 'Wi-Fi自動オン間隔';

  @override
  String get regulatoryDomainLabel => '規制ドメイン';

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
  String get flashingStatusSaved => 'ファームウェアを保存しました';

  @override
  String get flashErrorNoTarget => '対象デバイスを選択してください。';

  @override
  String get flashErrorNoVersion => 'ファームウェアのバージョンを選択してください。';

  @override
  String get flashErrorNoDevice => 'フラッシュできません: ELRSデバイスが接続されていません。';

  @override
  String flashErrorChipMismatch(String targetChip, String deviceChip) {
    return '互換性のないチップです: このファームウェアは$targetChip用にビルドされていますが、接続されているデバイスは$deviceChipです。同じチップのターゲットを選択してください。';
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
      '不足しているファイルを取得するためのインターネットアクセスがありません。ELRSデバイスから切断し、「ファームウェア管理」でこのファームウェアをダウンロードしてキャッシュを完了してから、もう一度お試しください。';

  @override
  String get flashErrorOfflineDownload =>
      'インターネットアクセスがありません。ELRSデバイスのホットスポットに接続中はファームウェアをダウンロードできません。切断し、「ファームウェア管理」でこのバージョンをダウンロードしてから、もう一度お試しください。';

  @override
  String get flashErrorFlashFailed => '書き込みに失敗しました。';

  @override
  String get flashErrorUnconfirmed =>
      'デバイスが書き込みの確認前に切断されたため、完了していない可能性があります。これは、書き込み中に電源が失われたり再起動したりした場合、または書き込み成功後にWi-Fi接続が不安定になった場合に発生します。「デバイス設定」でファームウェアのバージョンを確認し、変更されていない場合は再度書き込みを行ってください。';

  @override
  String get flashErrorDownloadFailed => 'ファームウェアのダウンロードに失敗しました。';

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
  String get validationSsidTooLong => 'SSIDは32文字以下である必要があります';

  @override
  String get validationPasswordTooShort => 'パスワードは8文字以上である必要があります';

  @override
  String get validationPasswordTooLong => 'パスワードは63文字以下である必要があります';

  @override
  String get targetMismatchTitle => 'ターゲット不一致';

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
  String get forceFlashLabel => '強制書き込み';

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
  String get noBindPhraseTitle => 'バインドフレーズがありません';

  @override
  String get noBindPhraseMessage => 'バインドフレーズが設定されていません。デフォルト（空）で続行しますか？';

  @override
  String get flashSuccessSnackbar => '書き込みが正常に完了しました！';

  @override
  String get firmwareSavedSnackbar => 'ファームウェアが正常に保存されました！';

  @override
  String get flashSuccessMessage => '書き込みが成功しました！デバイスを再起動しています。';

  @override
  String get stm32OtaWarning =>
      'STM32ターゲットが選択されました: このハードウェアではOTA書き込みはサポートされていません。このファームウェアをローカルでビルドして保存し、STLinkまたはBetaflight Passthrough経由で手動で書き込むことができます。';

  @override
  String get downloadBinaryLabel => 'バイナリをダウンロード';

  @override
  String get waitingForDeviceLabel => 'デバイスを待機中...';

  @override
  String get otaUnavailableLabel => 'OTA利用不可';

  @override
  String get doneLabel => '完了';

  @override
  String get targetSelectionTitle => 'ターゲット選択';

  @override
  String get deviceTypeLabel => 'デバイスタイプ';

  @override
  String get deviceVendorLabel => 'デバイスベンダー';

  @override
  String get regulatoryFrequencyLabel => '規制と周波数';

  @override
  String get deviceTargetLabel => 'デバイスターゲット';

  @override
  String get noFirmwareDownloadedButton =>
      'ファームウェアがダウンロードされていません。ファームウェアマネージャーへ';

  @override
  String hardwareRequiresVersion(String version) {
    return 'ハードウェアにはv$version以降が必要です。';
  }

  @override
  String get downloadCompatibleFirmwareButton => '互換性のあるファームウェアをダウンロード';

  @override
  String get firmwareVersionLabel => 'ファームウェアバージョン';

  @override
  String get firmwareVersionHelper => 'フラッシュするELRSバージョンを選択';

  @override
  String get cachedBadge => '(キャッシュ済み)';

  @override
  String errorLoadingVersions(String error) {
    return 'バージョンの読み込みエラー: $error';
  }

  @override
  String get flashingProfileLabel => 'フラッシュプロファイル';

  @override
  String get addProfileTooltip => 'プロファイルを追加';

  @override
  String get deleteProfileTooltip => 'プロファイルを削除';

  @override
  String get bindingPhraseHelper => 'あなたのユニークなバインディングフレーズ';

  @override
  String get addProfileTitle => 'フラッシュプロファイルの追加';

  @override
  String get profileNameHint => 'プロファイル名（例：My Quads）';

  @override
  String get addLabel => '追加';

  @override
  String get deleteProfileTitle => 'プロファイルの削除';

  @override
  String deleteProfileMessage(String name) {
    return 'プロファイル「$name」を本当に削除しますか？';
  }

  @override
  String get deleteLabel => '削除';

  @override
  String get settingsCategoryProfilesNetwork => 'プロファイルとネットワーク';

  @override
  String get settingsCategoryAppStorage => 'アプリとストレージ';

  @override
  String get settingsCategoryAdvancedDebug => '詳細設定とデバッグ';

  @override
  String get settingsCategoryAboutLegal => 'このアプリについて・法的情報';

  @override
  String get settingsSectionRegulatoryDefaults => '規制の既定値';

  @override
  String get settingsSectionPreferences => '環境設定';

  @override
  String get settingsSectionPowerTools => 'パワーツール';

  @override
  String get settingsSectionDiagnostics => '診断';

  @override
  String get regDomainUnknown => '不明';

  @override
  String maxCachedVersionsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countバージョン',
      one: '1バージョン',
    );
    return '$_temp0';
  }

  @override
  String editFieldTitle(String field) {
    return '$fieldを編集';
  }

  @override
  String enterFieldHint(String field) {
    return '$fieldを入力';
  }

  @override
  String get luaScriptSavedSnackbar => 'elrs.luaをデバイスに保存しました！';

  @override
  String luaScriptSaveFailed(String error) {
    return 'スクリプトの保存に失敗しました: $error';
  }

  @override
  String debugReportSubmittedWithId(String eventId) {
    return '送信しました！イベントID: $eventId…';
  }

  @override
  String get debugReportSubmitted => 'レポートを正常に送信しました！';

  @override
  String debugReportFailed(String error) {
    return '送信に失敗しました: $error';
  }

  @override
  String licenseLoadFailed(String error) {
    return 'ライセンスの読み込みエラー: $error';
  }

  @override
  String get firmwareErrorLoadFailed => 'ファームウェアバージョンを読み込めませんでした。';

  @override
  String get firmwareErrorOnHotspot =>
      'レシーバーのWi-Fiホットスポットに直接接続している間はファームウェアをダウンロードできません。接続を切断するか、ホームネットワークを使用してください。';

  @override
  String get firmwareErrorCacheFull => 'キャッシュの上限に達しました。古いバージョンを削除してください。';

  @override
  String get firmwareErrorServerUnreachable =>
      'ファームウェアサーバーに接続できません。インターネット接続を確認してください。';

  @override
  String get firmwareErrorDownloadInterrupted =>
      'ダウンロードが中断されました: ネットワーク接続が失われました。接続を確認してもう一度お試しください。';

  @override
  String get firmwareErrorDownloadFailed => 'ファームウェアのダウンロードに失敗しました。';

  @override
  String get firmwareErrorDeleteFailed => 'このファームウェアバージョンを削除できませんでした。';

  @override
  String firmwareVersionTitle(String version) {
    return 'バージョン $version';
  }

  @override
  String get readyForOfflineUse => 'オフラインでの使用準備ができました';

  @override
  String storageUsedMb(double size) {
    final intl.NumberFormat sizeNumberFormat =
        intl.NumberFormat.decimalPatternDigits(
          locale: localeName,
          decimalDigits: 1,
        );
    final String sizeString = sizeNumberFormat.format(size);

    return '使用済みストレージ: $sizeString MB';
  }

  @override
  String cachedVersionsOfLimit(int count, int limit) {
    return '$count / $limit バージョン';
  }

  @override
  String get splashTagline => '独立した設定ツール';

  @override
  String get splashDisclaimer =>
      '公式のExpressLRS製品ではありません。\n3.3.x/4.xファームウェアに対応しています。';

  @override
  String get unknownDeviceName => 'ELRSデバイス';

  @override
  String get unknownIpLabel => '不明なIP';

  @override
  String get firmwareBinariesFileType => 'ファームウェアバイナリ';

  @override
  String helpContentLoadFailed(String error) {
    return 'ヘルプコンテンツの読み込みエラー: $error';
  }

  @override
  String get updateAvailableTitle => 'アップデートが利用可能です';

  @override
  String updateAvailableMessage(String version, String currentVersion) {
    return 'バージョン$versionが利用可能です。現在、バージョン$currentVersionを使用しています。';
  }

  @override
  String get updateInstallHint =>
      '新しいAPKをダウンロードして開き、インストールしてください。設定とプロファイルは保持されます。';

  @override
  String get updateDownloadButton => 'ダウンロード';

  @override
  String get updateSkipVersionButton => 'このバージョンをスキップ';

  @override
  String get updateLaterButton => '後で';

  @override
  String get checkForUpdatesLabel => 'アップデートを確認';

  @override
  String get updateUpToDateMessage => '最新バージョンを使用しています。';

  @override
  String get updateCheckFailedMessage =>
      'アップデートを確認できませんでした。インターネット接続を確認し、もう一度お試しください。';

  @override
  String get secureDataLostTitle => '保存された設定がリセットされました';

  @override
  String get secureDataLostMessage =>
      '以前のバージョンからアップデートしたため、保存されていたフラッシングプロファイル、バインディングフレーズ、Wi-Fi設定が引き継がれませんでした。「設定」で再度入力してください。';
}
