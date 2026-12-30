// ignore_for_file: deprecated_member_use

// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Chinese (`zh`).
class AppLocalizationsZh extends AppLocalizations {
  AppLocalizationsZh([String locale = 'zh']) : super(locale);

  @override
  String get bindingPhraseLabel => '绑定短语';

  @override
  String get networkSsidLabel => 'WiFi SSID';

  @override
  String get flashingButtonLabel => '刷写';

  @override
  String get flashingStatusLocating => '正在查找固件';

  @override
  String get flashingStatusUnpacking => '正在解压固件';

  @override
  String get flashingStatusDownloading => '正在下载固件';

  @override
  String get flashingStatusBuilding => '正在构建固件';

  @override
  String get flashingStatusUploading => '正在上传至设备';

  @override
  String get flashingStatusFinalizing => '正在写入设备 — 请稍候';

  @override
  String get flashDeviceLabel => '刷写设备';

  @override
  String get deviceConfigLabel => '设备配置';

  @override
  String get firmwareManagerLabel => '固件管理器';

  @override
  String get settingsLabel => '设置';

  @override
  String get helpSupportLabel => '帮助与支持';

  @override
  String get noDeviceFoundLabel => '未找到设备';

  @override
  String get retryLabel => '重试';

  @override
  String get noDeviceFoundHint => '加入您的设备 WiFi 热点，或与其相同的 WiFi。';

  @override
  String get wifiSettingsLabel => 'WiFi 设置';

  @override
  String get enterIpAddressLabel => '输入 IP 地址';

  @override
  String get connectHelpLink => '如何连接';

  @override
  String get connectHelpTitle => '连接至您的设备';

  @override
  String get connectHelpStep1 =>
      '将设备置于 WiFi 模式。如果没有发射机连接，接收机在上电约 60 秒后会自动启动 WiFi。对于发射机，请打开遥控器上的 ExpressLRS Lua 脚本，然后选择 WiFi Connectivity（WiFi 连接），再选择 Enable WiFi（启用 WiFi）。';

  @override
  String get connectHelpStep2 =>
      '如果设备已烧录您的家庭 WiFi 信息，它将加入您的家庭 WiFi。保持手机处于同一网络，应用将自动找到设备。';

  @override
  String get connectHelpStep3 =>
      '否则，请加入设备自身的 WiFi 热点：接收机为 \"ExpressLRS RX\"，发射机为 \"ExpressLRS TX\"，密码为 \"expresslrs\"。';

  @override
  String get connectHelpStep4 => '仍然找不到？请输入设备的 IP 地址。在设备自身的的热点下，地址为 10.0.0.1。';

  @override
  String get wifiSettingsUnavailable => '无法打开 WiFi 设置。请从手机系统设置中打开以加入设备热点。';

  @override
  String get manualConnectionLabel => '手动连接';

  @override
  String get manualIpOverrideLabel => '手动 IP 覆盖';

  @override
  String get connectLabel => '连接';

  @override
  String get cancelLabel => '取消';

  @override
  String get matchedLabel => '匹配';

  @override
  String get mismatchLabel => '不匹配';

  @override
  String connectedLabel(String ip) {
    return '已连接: $ip';
  }

  @override
  String get default24GHzDomainLabel => '默认 2.4GHz 域';

  @override
  String get defaultSubGHzDomainLabel => '默认 Sub-GHz 域';

  @override
  String get globalBindingPhraseLabel => '全局绑定短语';

  @override
  String get homeWifiSsidLabel => '家庭 WiFi SSID';

  @override
  String get homeWifiPasswordLabel => '家庭 WiFi 密码';

  @override
  String get manageCachedFirmwareLabel => '管理缓存固件';

  @override
  String get downloadOrDeleteOfflineFirmwareLabel => '下载或删除离线固件';

  @override
  String get maxCachedVersionsLabel => '最大缓存版本数';

  @override
  String get clearFirmwareCacheLabel => '清除固件缓存';

  @override
  String get deleteAllDownloadedFirmwareFilesLabel => '删除所有已下载的固件文件';

  @override
  String get clearLabel => '清除';

  @override
  String get appVersionLabel => '应用版本';

  @override
  String get legalLicenseLabel => '法律与许可';

  @override
  String get standardDisclaimerAndGplv3Label => '标准免责声明和 GPLv3 许可证';

  @override
  String get supportDevelopmentLabel => '支持开发';

  @override
  String get supportDevelopmentSubtitle => '通过 Ko-fi 支持开发者';

  @override
  String get shareAnalyticsLabel => '分享分析数据';

  @override
  String get shareAnalyticsSubtitle => '通过分享匿名使用数据来帮助改进应用';

  @override
  String get expertModeLabel => '专家模式';

  @override
  String get expertModeSubtitle => '启用高级固件处理和下载';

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
  String get submitDebugReportLabel => '向 Sentry 提交调试报告';

  @override
  String get submitDebugReportSubtitle => '通过分享匿名系统日志来帮助我们修复错误';

  @override
  String get clearFirmwareCacheTitle => '清除固件缓存？';

  @override
  String get clearFirmwareCacheMessage =>
      '这将删除所有已下载的固件 zip 文件。如果您想离线刷写，将需要重新下载它们。';

  @override
  String get clearAllLabel => '全部清除';

  @override
  String get submitDebugReportTitle => '提交调试报告';

  @override
  String get submitDebugReportMessage =>
      '这将发送您的设备信息和应用日志到 Sentry 以进行调试。不包括绑定短语或 WiFi 密码等个人信息。';

  @override
  String get describeIssueHint => '请描述您遇到的问题...';

  @override
  String get proceedLabel => '继续';

  @override
  String get submittingReportProgress => '正在提交报告…';

  @override
  String get saveLabel => '保存';

  @override
  String get notSetLabel => '未设置';

  @override
  String get languageOverrideLabel => '语言';

  @override
  String get languageOverrideSystemDefault => '系统默认';

  @override
  String get legalNoticeSectionTitle => '法律声明';

  @override
  String get legalNoticeSectionText =>
      'ELRS Mobile 是一个由 Weston Hinton 独立开发的免费开源 (FOSS) 项目。本项目并非 ExpressLRS LLC 的官方产品，也未获得 ExpressLRS 开发团队的官方支持、认可或认证。';

  @override
  String get trademarkNoticeSectionTitle => '商标声明';

  @override
  String get trademarkNoticeSectionText =>
      'ExpressLRS 和 ExpressLRS 标志是 ExpressLRS LLC 的商标。这些标志的使用仅用于描述和兼容性目的。如需官方 ExpressLRS 配置器和文档，请访问 expresslrs.org。';

  @override
  String get officialSupportSectionTitle => '官方支持';

  @override
  String get officialSupportSectionText => '支持官方 ExpressLRS 项目：';

  @override
  String get donateOpenCollectiveLabel => '通过 Open Collective 捐赠';

  @override
  String get softwareLicenseSectionTitle => '软件许可';

  @override
  String get gplv3NoticeText => '本项目采用 GNU 通用公共许可证 v3.0 授权。';

  @override
  String get tabFlashingGuide => '刷写指南';

  @override
  String get tabFaq => '常见问题';

  @override
  String get tabResources => '资源';

  @override
  String get resourceCommunitySupport => '社区与支持';

  @override
  String get resourceDiscordCommunity => 'Discord 社区';

  @override
  String get resourceJoinDiscord => '加入 ELRS Discord';

  @override
  String get resourceGithubRepo => 'GitHub 仓库';

  @override
  String get resourceFlashRecovery => '刷写恢复';

  @override
  String get resourceDeviceUnresponsiveInfo => '如果您的设备在刷写失败后无响应：';

  @override
  String get resourceRecoveryStep1 => '在通过 USB 插入时按住 BOOT 按钮进入引导加载程序模式。';

  @override
  String get resourceRecoveryStep2 =>
      '使用 expresslrs.org/flasher 上的 ELRS Web Flasher 通过 USB/UART 重新刷写。';

  @override
  String get resourceRecoveryStep3 =>
      '对于支持 WiFi 的设备，按住 BOOT 按钮 60 秒以触发 WiFi 热点恢复模式。';

  @override
  String get resourceRecoveryStep4 =>
      '加入 ELRS Discord 上的 #help 频道 — 社区通常可以恢复任何设备。';

  @override
  String get resourceBardwellGuideRecommended => '强烈推荐 Joshua Bardwell 的解砖指南：';

  @override
  String get resourceWebFlasherButton => 'Web 刷写工具';

  @override
  String get resourceRecoveryVideoButton => '恢复视频';

  @override
  String get resourceLegalLiability => '法律与责任';

  @override
  String get resourceLiabilityDisclaimerText =>
      'ELRS Mobile 按“原样”提供，不附带任何形式的保证。开发者不对因使用本应用程序而导致的任何损害、数据丢失或硬件功能失常负责，包括但不限于损坏的接收器、发射器或飞控。\n\n使用本应用程序即表示您对您的硬件承担全部责任。';

  @override
  String get resourceViewFullDisclaimerButton => '查看完整免责声明';

  @override
  String get disclaimerTitle => '使用风险自负';

  @override
  String get disclaimerHeader => 'ELRS Mobile 按“原样”提供，不附带任何形式的保证。';

  @override
  String get disclaimerLiability =>
      '开发者不对因使用本应用程序而导致的任何损害、数据丢失或硬件功能失常负责，包括但不限于损坏的接收器、发射器或飞控。';

  @override
  String get disclaimerAgreement => '使用本应用程序即表示您确认理解刷写自定义固件的风险，并对您的硬件承担全部责任。';

  @override
  String get disclaimerVerification => '刷写前务必验证目标设备和固件版本。如果可能，请保留您原始固件的记录。';

  @override
  String get disclaimerUnderstand => '我理解';

  @override
  String get optionsTitle => '固件选项';

  @override
  String get optionsSubtitle => '配置绑定和网络凭据。';

  @override
  String get wifiPasswordLabel => 'WiFi 密码';

  @override
  String get wifiOnIntervalLabel => 'Wi-Fi 自动开启间隔';

  @override
  String get regulatoryDomainLabel => '监管区域';

  @override
  String get regulatoryDomainSubGhzLabel => '管制域 (900/433MHz)';

  @override
  String get regulatoryDomain2400Label => '管制域 (2.4GHz)';

  @override
  String get regDomainIsm => 'ISM (2.4GHz)';

  @override
  String get regDomainEuLbt => '欧盟 CE (2.4GHz LBT)';

  @override
  String get regDomainAu915 => '澳大利亚 (915MHz)';

  @override
  String get regDomainFcc915 => 'FCC (915MHz)';

  @override
  String get regDomainEu868 => '欧盟 (868MHz)';

  @override
  String get regDomainIn866 => '印度 (866MHz)';

  @override
  String get regDomainAu433 => '澳大利亚 (433MHz)';

  @override
  String get regDomainEu433 => '欧盟 (433MHz)';

  @override
  String get regDomainUs433 => '美国 (433MHz)';

  @override
  String get regDomainUs433Wide => 'US Wide (433MHz)';

  @override
  String get regDomainTh920 => 'TH (920MHz)';

  @override
  String get regDomainBr915 => 'BR (915MHz)';

  @override
  String get flashingStatusSaved => '固件已保存';

  @override
  String get flashErrorNoTarget => '请选择目标设备。';

  @override
  String get flashErrorNoVersion => '请选择固件版本。';

  @override
  String get flashErrorNoDevice => '无法刷写：未连接ELRS设备。';

  @override
  String flashErrorDomainNeedsVersion(String domain, String version) {
    return '$domain needs ExpressLRS $version or newer. Choose a newer firmware version or another regulatory domain.';
  }

  @override
  String flashErrorChipMismatch(String targetChip, String deviceChip) {
    return '芯片不兼容：此固件适用于 $targetChip 芯片，但连接的设备是 $deviceChip 芯片。请选择相同芯片的目标。';
  }

  @override
  String get flashModeRxTx => 'RX/TX';

  @override
  String get flashModeBackpack => '背包 (Backpack)';

  @override
  String get deviceKindRxTx => '接收机或发射机';

  @override
  String get deviceKindBackpack => '背包';

  @override
  String get deviceKindTxBackpack => '发射机背包';

  @override
  String get deviceKindVrxBackpack => '图传接收机背包';

  @override
  String get deviceKindTimerBackpack => '计时器背包';

  @override
  String get deviceKindAatBackpack => '天线追踪器背包';

  @override
  String get flashErrorBackpackFirmwareOnRxTx =>
      '所连接的设备是接收机或发射机，而非背包。背包固件仅适用于独立的背包 WiFi 芯片，刷入此设备将导致其无法使用。请连接背包自身的无线热点，或切换为接收机/发射机固件。';

  @override
  String flashErrorRxTxFirmwareOnBackpack(String kind) {
    return '所连接的设备是$kind，而非接收机或发射机。背包是带有独立固件的独立 WiFi 芯片，刷入接收机/发射机固件将导致其无法使用。请切换为背包固件，或连接您的接收机或发射机自身的无线热点。';
  }

  @override
  String flashErrorWrongBackpackType(String found, String expected) {
    return '所连接的设备是$found，但此固件适用于$expected。每种背包类型仅运行与其匹配的固件。请选择与所连接设备相符的固件。';
  }

  @override
  String get backpackTypeLabel => '背包类型';

  @override
  String get backpackConnectHelpLink => '如何连接到我的背包？';

  @override
  String backpackConnectTitle(String kind) {
    return '连接到您的$kind';
  }

  @override
  String get backpackConnectStepTx1 => '开启已安装发射模块的遥控器电源。';

  @override
  String get backpackConnectStepTx2 =>
      '在遥控器的 ExpressLRS Lua 脚本中，打开 WiFi Connectivity（WiFi 连接），然后选择 Enable Backpack WiFi（启用背包 WiFi）。';

  @override
  String get backpackConnectStepTx3 =>
      '在手机上加入名为“ExpressLRS TX Backpack”的 WiFi 网络，密码为“expresslrs”。不要加入“ExpressLRS TX”：它无法更新背包。';

  @override
  String get backpackConnectStepTx4 => '回到此应用。背包将被自动找到。';

  @override
  String get backpackConnectStepVrx1 =>
      '打开你的视频眼镜或图传接收机，以及安装了高频头（TX 模块）的遥控器。背包必须已对频到该高频头。';

  @override
  String get backpackConnectStepVrx2 =>
      '在遥控器的 ExpressLRS Lua 脚本中，打开 WiFi Connectivity（WiFi 连接），然后选择 Enable VRx WiFi（启用 VRx WiFi）。';

  @override
  String get backpackConnectStepVrx3 =>
      '在手机上加入名为“ExpressLRS VRx Backpack”的 WiFi 网络，密码为“expresslrs”。';

  @override
  String get backpackConnectStepVrx4 => '回到此应用。背包将被自动找到。';

  @override
  String get backpackConnectStepTimer1 => '确保装有计时器背包（Timer Backpack）的比赛计时器已通电。';

  @override
  String get backpackConnectStepTimer2 =>
      '在 RotorHazard 中，打开 ExpressLRS Backpack 插件设置并选择 Start Backpack WiFi（启动背包 WiFi）。';

  @override
  String get backpackConnectStepTimer3 =>
      '在手机上加入名为“ExpressLRS Timer Backpack”的 WiFi 网络，密码为“expresslrs”。';

  @override
  String get backpackConnectStepTimer4 => '回到此应用。背包将被自动找到。';

  @override
  String get backpackConnectStepAat1 => '请打开天线追踪器的电源。';

  @override
  String get backpackConnectStepAat2 => '按下 AAT 背包上的按钮一次。其屏幕上将显示“Wifi mode”。';

  @override
  String get backpackConnectStepAat3 =>
      '在手机上连接名为“ExpressLRS AAT Backpack”的 Wi-Fi 网络，密码为“expresslrs”。';

  @override
  String get backpackConnectStepAat4 => '返回此应用。系统将会自动发现背包设备。';

  @override
  String get backpackFlashErrorUnconfirmed =>
      '背包在确认刷写完成之前断开连接，因此可能未成功完成。请重新连接到背包的 Wi-Fi 热点，并在仪表板上检查其固件版本。如果版本未变，请再次刷写。';

  @override
  String get targetUnverifiedTitle => '目标未验证';

  @override
  String get targetUnverifiedMessage =>
      '背包未报告其运行的固件，因此无法检查所选的目标。请仅在确定目标正确的情况下继续。';

  @override
  String get flashAnywayLabel => '仍然刷写';

  @override
  String get flashErrorOfflineFlash =>
      '无法访问互联网以获取缺失文件。请断开与ELRS设备的连接，通过“固件管理器”下载此固件以完成缓存，然后重试。';

  @override
  String get flashErrorOfflineDownload =>
      '无法访问互联网。连接到ELRS设备热点时无法下载固件。请断开连接，通过“固件管理器”下载此版本，然后重试。';

  @override
  String get flashErrorFlashFailed => '刷写失败。';

  @override
  String get flashErrorUnconfirmed =>
      '设备在确认刷写前已断开连接，因此可能未完成刷写。这可能发生在刷写中途设备断电或重启时，偶尔也会在弱WiFi连接下成功刷写后发生。请在“设备配置”中检查固件版本，如果未更改，请再次刷写。';

  @override
  String get flashErrorDownloadFailed => '固件下载失败。';

  @override
  String get flashErrorDeviceAddressMissing =>
      '与设备的连接已丢失，固件未发送。请等待设备重新显示为已连接状态，然后重试。如果仍然无法重新连接，请重新加入设备的 Wi-Fi 热点，或检查它是否在您的 Wi-Fi 网络上。';

  @override
  String get flashErrorInvalidImage =>
      '固件文件未通过安全检查，未发送至设备。请在“固件管理器”中删除此版本，重新下载后再试。';

  @override
  String get flashErrorWrongMagicByte =>
      '设备拒绝此固件，因为它不是为该设备的芯片构建的。未写入任何数据，设备仍可正常工作。请检查所选目标是否与您的硬件完全匹配，然后重试。';

  @override
  String get flashErrorNotEnoughSpace =>
      '固件大小超过了设备上的可用空间，因此设备拒绝接收。未写入任何数据。请检查所选目标硬件是否与您的硬件匹配。如果匹配，请改用 ExpressLRS Configurator 通过 USB 或 EdgeTX 透传为该设备刷写固件。';

  @override
  String get flashErrorUploadInterrupted =>
      '上传过程中连接中断，因此未安装任何内容，设备仍保留旧固件。设备在重启前会停留在更新的某个阶段：请拔掉电源或电池，重新插上，重新连接，然后再次刷写。';

  @override
  String get validationSsidTooLong => 'SSID必须在32个字符以内';

  @override
  String get validationPasswordTooShort => '密码必须至少8个字符';

  @override
  String get validationPasswordTooLong => '密码必须在63个字符以内';

  @override
  String get targetMismatchTitle => '目标不匹配';

  @override
  String targetMismatchNamedMessage(
    String deviceProduct,
    String selectedProduct,
  ) {
    return '设备报告其型号为 $deviceProduct，但您选择了 $selectedProduct。\n\n这可能没有问题：出厂固件或旧版本固件的设备有时会报告相同硬件的早期名称，且某些产品已被重命名。\n\n如果您确定所选目标是您的硬件，点击“强制刷写”仍会进行安装。如果目标错误，设备可能无法正常工作，直到使用正确的固件重新刷写（这可能需要 USB 或透传连接）。';
  }

  @override
  String get targetMismatchUnnamedMessage =>
      '您选择的固件目标与设备报告的目标不同。\n\n这可能没有问题：出厂固件或旧版本固件的设备有时会报告相同硬件的早期名称，且某些产品已被重命名。\n\n如果您确定所选目标是您的硬件，点击“强制刷写”仍会进行安装。如果目标错误，设备可能无法正常工作，直到使用正确的固件重新刷写（这可能需要 USB 或透传连接）。';

  @override
  String backpackTargetMismatchMessage(
    String deviceTarget,
    String selectedProduct,
  ) {
    return '背光（Backpack）正在运行 $deviceTarget 固件目标，但您选择了 $selectedProduct。刷写错误的目标可能会导致背光无法使用。您确定要强制刷写吗？';
  }

  @override
  String backpackTargetMismatchUnknownDeviceMessage(String selectedProduct) {
    return '背夹拒绝了此固件，因为它与运行它的硬件不匹配。您选择了 $selectedProduct。刷入错误的目标可能会导致背夹无法使用。您确定要强制刷写吗？';
  }

  @override
  String backpackTargetUnrecognisedMessage(
    String deviceTarget,
    String selectedProduct,
  ) {
    return '此背夹报告了固件目标 $deviceTarget，应用无法识别。仍在使用出厂固件的背夹通常会报告其自身的名称，因此这在首次刷写时很常见。刷写前请确保 $selectedProduct 是您的硬件。';
  }

  @override
  String get forceFlashLabel => '强制刷写';

  @override
  String get useConnectedDeviceLabel => '使用已连接的设备';

  @override
  String connectedDeviceTargetHint(String targetName) {
    return '已连接的设备：$targetName';
  }

  @override
  String targetAutoUpdatedSnackbar(String targetName) {
    return '目标已设置为已连接设备的 $targetName';
  }

  @override
  String get noBindPhraseTitle => '无绑定短语';

  @override
  String get noBindPhraseMessage => '未设置绑定短语。是否继续使用默认（空）短语？';

  @override
  String get flashSuccessSnackbar => '刷写成功完成！';

  @override
  String get firmwareSavedSnackbar => '固件已成功保存！';

  @override
  String get flashSuccessMessage => '刷写成功！设备正在重启。';

  @override
  String get stm32OtaWarning =>
      '已选择STM32目标：此硬件不支持OTA刷写。您可以在本地构建并保存此固件，然后通过STLink或Betaflight Passthrough手动刷写。';

  @override
  String get downloadBinaryLabel => '下载二进制文件';

  @override
  String get waitingForDeviceLabel => '等待设备连接...';

  @override
  String get otaUnavailableLabel => 'OTA 不可用';

  @override
  String get doneLabel => '完成';

  @override
  String get targetSelectionTitle => '目标选择';

  @override
  String get deviceTypeLabel => '设备类型';

  @override
  String get deviceVendorLabel => '设备厂商';

  @override
  String get regulatoryFrequencyLabel => '法规与频率';

  @override
  String get deviceTargetLabel => '设备目标';

  @override
  String get noFirmwareDownloadedButton => '未下载固件。前往固件管理器';

  @override
  String hardwareRequiresVersion(String version) {
    return '硬件需要 v$version 或更高版本。';
  }

  @override
  String get downloadCompatibleFirmwareButton => '下载兼容固件';

  @override
  String get firmwareVersionLabel => '固件版本';

  @override
  String get firmwareVersionHelper => '选择要刷写的 ELRS 版本';

  @override
  String get cachedBadge => '(已缓存)';

  @override
  String errorLoadingVersions(String error) {
    return '加载版本出错: $error';
  }

  @override
  String get flashingProfileLabel => '刷写配置方案';

  @override
  String get addProfileTooltip => '添加配置方案';

  @override
  String get deleteProfileTooltip => '删除配置方案';

  @override
  String get bindingPhraseHelper => '您的独特绑定短语';

  @override
  String get addProfileTitle => '添加刷写配置方案';

  @override
  String get profileNameHint => '配置方案名称 (例如，我的四轴飞行器)';

  @override
  String get addLabel => '添加';

  @override
  String get deleteProfileTitle => '删除配置方案';

  @override
  String deleteProfileMessage(String name) {
    return '您确定要删除配置方案“$name”吗？';
  }

  @override
  String get deleteLabel => '删除';

  @override
  String get settingsCategoryProfilesNetwork => '配置文件与网络';

  @override
  String get settingsCategoryAppStorage => '应用与存储';

  @override
  String get settingsCategoryAdvancedDebug => '高级与调试';

  @override
  String get settingsCategoryAboutLegal => '关于与法律';

  @override
  String get settingsSectionRegulatoryDefaults => '法规默认值';

  @override
  String get settingsSectionPreferences => '偏好设置';

  @override
  String get settingsSectionPowerTools => '高级工具';

  @override
  String get settingsSectionDiagnostics => '诊断';

  @override
  String get regDomainUnknown => '未知';

  @override
  String maxCachedVersionsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '收发器 (RX/TX) 和背夹固件各缓存 $count 个版本',
      one: '收发器 (RX/TX) 和背夹固件各缓存 1 个版本',
    );
    return '$_temp0';
  }

  @override
  String editFieldTitle(String field) {
    return '编辑 $field';
  }

  @override
  String enterFieldHint(String field) {
    return '输入 $field';
  }

  @override
  String get luaPackageSavedSnackbar =>
      'Scripts saved. Delete elrs.lua from SCRIPTS/TOOLS on the radio\'s SD card, then extract the zip to the root of the card.';

  @override
  String get luaScriptSavedSnackbar => 'elrs.lua 已保存到设备！';

  @override
  String luaScriptSaveFailed(String error) {
    return '保存脚本失败：$error';
  }

  @override
  String debugReportSubmittedWithId(String eventId) {
    return '已提交！事件ID：$eventId…';
  }

  @override
  String get debugReportSubmitted => '报告提交成功！';

  @override
  String debugReportFailed(String error) {
    return '提交失败：$error';
  }

  @override
  String licenseLoadFailed(String error) {
    return '加载许可证失败：$error';
  }

  @override
  String get firmwareErrorLoadFailed => '无法加载固件版本。';

  @override
  String get firmwareErrorOnHotspot => '无法在连接到接收机WiFi热点时下载固件。请断开连接或使用家庭网络。';

  @override
  String get firmwareErrorCacheFull => '缓存已满。请删除旧版本。';

  @override
  String get firmwareErrorServerUnreachable => '无法连接到固件服务器。请检查您的互联网连接。';

  @override
  String get firmwareErrorDownloadInterrupted => '下载中断：网络连接已丢失。请检查您的连接并重试。';

  @override
  String get firmwareErrorDownloadFailed => '固件下载失败。';

  @override
  String get firmwareErrorDeleteFailed => '无法删除此固件版本。';

  @override
  String firmwareVersionTitle(String version) {
    return '版本 $version';
  }

  @override
  String get readyForOfflineUse => '可离线使用';

  @override
  String storageUsedMb(double size) {
    final intl.NumberFormat sizeNumberFormat =
        intl.NumberFormat.decimalPatternDigits(
          locale: localeName,
          decimalDigits: 1,
        );
    final String sizeString = sizeNumberFormat.format(size);

    return '已用存储空间：$sizeString MB';
  }

  @override
  String cachedVersionsOfLimit(int count, int limit) {
    return '已缓存 $count / $limit 个版本';
  }

  @override
  String get splashTagline => '独立配置工具';

  @override
  String get splashDisclaimer => '非官方ExpressLRS产品。\n兼容3.3.x/4.x固件。';

  @override
  String get unknownDeviceName => 'ELRS 设备';

  @override
  String get unknownIpLabel => '未知 IP';

  @override
  String get firmwareBinariesFileType => '固件二进制文件';

  @override
  String helpContentLoadFailed(String error) {
    return '加载帮助内容失败：$error';
  }

  @override
  String get updateAvailableTitle => '有可用更新';

  @override
  String updateAvailableMessage(String version, String currentVersion) {
    return '版本 $version 可用。您正在使用版本 $currentVersion。';
  }

  @override
  String get updateInstallHint => '下载新的 APK 并打开以安装。您的设置和配置将得到保留。';

  @override
  String get updateDownloadButton => '下载';

  @override
  String get updateSkipVersionButton => '跳过此版本';

  @override
  String get updateLaterButton => '稍后';

  @override
  String get checkForUpdatesLabel => '检查更新';

  @override
  String get updateUpToDateMessage => '您正在使用最新版本。';

  @override
  String get updateCheckFailedMessage => '无法检查更新。请检查您的互联网连接并重试。';

  @override
  String get secureDataLostTitle => '保存的设置已重置';

  @override
  String get secureDataLostMessage =>
      '您保存的刷机配置、绑定短语和 Wi-Fi 设置无法从您更新的旧版本应用程序中迁移。请在“设置”中重新输入它们。';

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
