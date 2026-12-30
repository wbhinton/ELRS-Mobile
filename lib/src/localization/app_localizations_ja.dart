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
  String get noDeviceFoundHint => 'デバイスのWi-Fiホットスポット、または同じWi-Fiに接続してください。';

  @override
  String get wifiSettingsLabel => 'Wi-Fi設定';

  @override
  String get enterIpAddressLabel => 'IPアドレスを入力';

  @override
  String get connectHelpLink => '接続方法';

  @override
  String get connectHelpTitle => 'デバイスへの接続';

  @override
  String get connectHelpStep1 =>
      'デバイスをWi-Fiモードにします。受信機の場合、送信機が接続されていない状態で電源を入れると、約60秒後に自動的にWi-Fiが開始されます。送信機の場合は、プロポのExpressLRS Luaスクリプトを開き、[WiFi Connectivity]、[Enable WiFi]の順に選択します。';

  @override
  String get connectHelpStep2 =>
      'デバイスに自宅のWi-Fi情報が書き込まれている場合、デバイスは自宅のWi-Fiに接続します。スマートフォンを同じネットワークに接続しておくと、アプリが自動的にデバイスを検出します。';

  @override
  String get connectHelpStep3 =>
      'それ以外の場合は、デバイス独自のWi-Fiホットスポット（受信機の場合は「ExpressLRS RX」、送信機の場合は「ExpressLRS TX」）に接続してください。パスワードは「expresslrs」です。';

  @override
  String get connectHelpStep4 =>
      'それでも見つからない場合は、デバイスのIPアドレスを入力してください。デバイス自身のホットスポットの場合は 10.0.0.1 です。';

  @override
  String get wifiSettingsUnavailable =>
      'Wi-Fi設定を開けませんでした。デバイスのホットスポットに接続するには、スマートフォンの設定から開いてください。';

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
  String get regulatoryDomainSubGhzLabel => '規制ドメイン (900/433MHz)';

  @override
  String get regulatoryDomain2400Label => '規制ドメイン (2.4GHz)';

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
  String get regDomainUs433Wide => 'US Wide (433MHz)';

  @override
  String get regDomainTh920 => 'TH (920MHz)';

  @override
  String get regDomainBr915 => 'BR (915MHz)';

  @override
  String get flashingStatusSaved => 'ファームウェアを保存しました';

  @override
  String get flashErrorNoTarget => '対象デバイスを選択してください。';

  @override
  String get flashErrorNoVersion => 'ファームウェアのバージョンを選択してください。';

  @override
  String get flashErrorNoDevice => 'フラッシュできません: ELRSデバイスが接続されていません。';

  @override
  String flashErrorDomainNeedsVersion(String domain, String version) {
    return '$domain needs ExpressLRS $version or newer. Choose a newer firmware version or another regulatory domain.';
  }

  @override
  String flashErrorChipMismatch(String targetChip, String deviceChip) {
    return '互換性のないチップです: このファームウェアは$targetChip用にビルドされていますが、接続されているデバイスは$deviceChipです。同じチップのターゲットを選択してください。';
  }

  @override
  String get flashModeRxTx => 'RX/TX';

  @override
  String get flashModeBackpack => 'バックパック (Backpack)';

  @override
  String get deviceKindRxTx => '受信機または送信機';

  @override
  String get deviceKindBackpack => 'バックパック';

  @override
  String get deviceKindTxBackpack => 'TXバックパック';

  @override
  String get deviceKindVrxBackpack => 'VRxバックパック';

  @override
  String get deviceKindTimerBackpack => 'タイマーバックパック';

  @override
  String get deviceKindAatBackpack => 'AATバックパック';

  @override
  String get flashErrorBackpackFirmwareOnRxTx =>
      '接続されたデバイスは受信機または送信機であり、バックパックではありません。バックパック用ファームウェアは、独立したバックパック用Wi-Fiチップ専用であるため、このデバイスに書き込むと使用できなくなります。バックパック自身のホットスポットに接続するか、受信機/送信機用ファームウェアに切り替えてください。';

  @override
  String flashErrorRxTxFirmwareOnBackpack(String kind) {
    return '接続されたデバイスは受信機や送信機ではなく、$kindです。バックパックは独自のファームウェアを持つ独立したWi-Fiチップであり、受信機/送信機用ファームウェアを書き込むと使用できなくなります。バックパック用ファームウェアに切り替えるか、受信機または送信機のホットスポットに接続してください。';
  }

  @override
  String flashErrorWrongBackpackType(String found, String expected) {
    return '接続されたデバイスは$foundですが、このファームウェアは$expected用です。各バックパックタイプは専用のファームウェアのみを実行します。接続されたデバイスに一致するファームウェアを選択してください。';
  }

  @override
  String get backpackTypeLabel => 'バックパックの種類';

  @override
  String get backpackConnectHelpLink => 'バックパックに接続するにはどうすればよいですか？';

  @override
  String backpackConnectTitle(String kind) {
    return '$kindへの接続';
  }

  @override
  String get backpackConnectStepTx1 => 'TXモジュールを取り付けたプロポ（送信機）の電源を入れます。';

  @override
  String get backpackConnectStepTx2 =>
      'プロポのExpressLRS Luaスクリプトで、[WiFi Connectivity]（WiFi接続）を開き、[Enable Backpack WiFi]（バックパックWiFiを有効化）を選択します。';

  @override
  String get backpackConnectStepTx3 =>
      'スマートフォンで、WiFiネットワーク「ExpressLRS TX Backpack」にパスワード「expresslrs」で接続します。「ExpressLRS TX」には接続しないでください。バックパックをアップデートできません。';

  @override
  String get backpackConnectStepTx4 => 'このアプリに戻ります。バックパックが自動的に検出されます。';

  @override
  String get backpackConnectStepVrx1 =>
      'ゴーグルまたは映像受信機、およびTXモジュールを取り付けたプロポの電源を入れます。バックパックはそのTXにバインドされている必要があります。';

  @override
  String get backpackConnectStepVrx2 =>
      'プロポのExpressLRS Luaスクリプトで、[WiFi Connectivity]（WiFi接続）を開き、[Enable VRx WiFi]（VRx WiFiを有効化）を選択します。';

  @override
  String get backpackConnectStepVrx3 =>
      'スマートフォンで、WiFiネットワーク「ExpressLRS VRx Backpack」にパスワード「expresslrs」で接続します。';

  @override
  String get backpackConnectStepVrx4 => 'このアプリに戻ります。バックパックが自動的に検出されます。';

  @override
  String get backpackConnectStepTimer1 =>
      'タイマーバックパックを搭載したレースタイマーの電源が入っていることを確認します。';

  @override
  String get backpackConnectStepTimer2 =>
      'RotorHazardで、ExpressLRS Backpackのプラグイン設定を開き、[Start Backpack WiFi]（バックパックWiFiを開始）を選択します。';

  @override
  String get backpackConnectStepTimer3 =>
      'スマートフォンで、WiFiネットワーク「ExpressLRS Timer Backpack」にパスワード「expresslrs」で接続します。';

  @override
  String get backpackConnectStepTimer4 => 'このアプリに戻ります。バックパックが自動的に検出されます。';

  @override
  String get backpackConnectStepAat1 => 'アンテナトラッカーの電源を入れます。';

  @override
  String get backpackConnectStepAat2 =>
      'AATバックパックのボタンを1回押します。画面に「Wifi mode」と表示されます。';

  @override
  String get backpackConnectStepAat3 =>
      'スマホでWi-Fiネットワーク「ExpressLRS AAT Backpack」に接続します。パスワードは「expresslrs」です。';

  @override
  String get backpackConnectStepAat4 => 'このアプリに戻ります。バックパックは自動的に検出されます。';

  @override
  String get backpackFlashErrorUnconfirmed =>
      'バックパックが書き込み確認の前に切断されたため、完了していない可能性があります。バックパックのWi-Fiホットスポットに再接続し、ダッシュボードでファームウェアのバージョンを確認してください。変更されていない場合は、もう一度書き込みを行ってください。';

  @override
  String get targetUnverifiedTitle => 'ターゲットが未検証です';

  @override
  String get targetUnverifiedMessage =>
      'バックパックが稼働中のファームウェアを報告しなかったため、選択したターゲットを確認できません。正しいターゲットであることが確実な場合のみ続行してください。';

  @override
  String get flashAnywayLabel => '強制的に書き込む';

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
      'デバイスとの接続が切断されたため、ファームウェアは送信されませんでした。デバイスが接続済みと表示されるまで待ってから、再試行してください。再接続しない場合は、デバイスのWi-Fiホットスポットに再接続するか、Wi-Fiネットワークに接続されていることを確認してください。';

  @override
  String get flashErrorInvalidImage =>
      'ファームウェアファイルの安全性チェックに失敗したため、デバイスに送信されませんでした。ファームウェアマネージャーでこのバージョンを削除し、再ダウンロードしてやり直してください。';

  @override
  String get flashErrorWrongMagicByte =>
      'デバイスのチップ用にビルドされていないため、デバイスはこのファームウェアを拒否しました。何も書き込まれておらず、デバイスは正常に動作し続けます。選択したターゲットがハードウェアと完全に一致していることを確認してから、もう一度やり直してください。';

  @override
  String get flashErrorNotEnoughSpace =>
      'デバイスの空き容量に対してファームウェアのサイズが大きいため、デバイスによって拒否されました。何も書き込まれていません。選択したターゲットがハードウェアと一致しているか確認してください。一致している場合は、USBまたはEdgeTXパススルー経由でExpressLRS Configuratorを使用してこのデバイスにファームウェアを書き込んでください。';

  @override
  String get flashErrorUploadInterrupted =>
      'アップロード中に接続が切断されたため、何もインストールされず、デバイスには古いファームウェアが残っています。デバイスは再起動するまでアップデートの途中で停止した状態になります。電源またはバッテリーを抜いてから再度差し込み、接続し直してからもう一度書き込みを行ってください。';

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
    return 'デバイスは $deviceProduct であると報告していますが、$selectedProduct が選択されています。\n\n問題ない場合もあります。工場出荷時または古いファームウェアを実行しているデバイスでは、同じハードウェアの以前の名前が報告されることがあり、一部の製品は名前が変更されています。\n\n選択したターゲットが使用中のハードウェアであると確信している場合は、「強制的書き込み」でインストールを続行できます。間違ったターゲットの場合、正しいターゲットで再度書き込みを行うまでデバイスが正常に動作しない可能性があり、USBまたはパススルー接続が必要になることがあります。';
  }

  @override
  String get targetMismatchUnnamedMessage =>
      '選択したファームウェアターゲットが、デバイスから報告されたものと異なります。\n\n問題ない場合もあります。工場出荷時または古いファームウェアを実行しているデバイスでは、同じハードウェアの以前の名前が報告されることがあり、一部の製品は名前が変更されています。\n\n選択したターゲットが使用中のハードウェアであると確信している場合は、「強制的書き込み」でインストールを続行できます。間違ったターゲットの場合、正しいターゲットで再度書き込みを行うまでデバイスが正常に動作しない可能性があり、USBまたはパススルー接続が必要になることがあります。';

  @override
  String backpackTargetMismatchMessage(
    String deviceTarget,
    String selectedProduct,
  ) {
    return 'バックパックは $deviceTarget ファームウェアターゲットを実行していますが、$selectedProduct が選択されています。間違ったターゲットを書き込むと、バックパックが使用できなくなる可能性があります。本当に強制的に書き込みますか？';
  }

  @override
  String backpackTargetMismatchUnknownDeviceMessage(String selectedProduct) {
    return 'バックパックが稼働中のハードウェアと一致しないため、このファームウェアを拒否しました。$selectedProduct が選択されています。異なるターゲットに書き込むと、バックパックが使用できなくなる可能性があります。本当に強制的に書き込みますか？';
  }

  @override
  String backpackTargetUnrecognisedMessage(
    String deviceTarget,
    String selectedProduct,
  ) {
    return 'このバックパックは、アプリが認識しないファームウェアターゲット $deviceTarget を報告しています。工場出荷時のファームウェアのままのバックパックは独自の名前を報告することが多いため、これは初回書き込み時によく見られます。書き込みを行う前に、$selectedProduct がお使いのハードウェアであることを確認してください。';
  }

  @override
  String get forceFlashLabel => '強制書き込み';

  @override
  String get useConnectedDeviceLabel => '接続済みデバイスを使用';

  @override
  String connectedDeviceTargetHint(String targetName) {
    return '接続済みデバイス: $targetName';
  }

  @override
  String targetAutoUpdatedSnackbar(String targetName) {
    return 'ターゲットを接続済みデバイス用の $targetName に設定しました';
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
      other: 'RX/TXおよびバックパックのファームウェア 各$countバージョン',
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
  String get luaPackageSavedSnackbar =>
      'Scripts saved. Delete elrs.lua from SCRIPTS/TOOLS on the radio\'s SD card, then extract the zip to the root of the card.';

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
