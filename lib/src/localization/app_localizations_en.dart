// ignore_for_file: deprecated_member_use

// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get bindingPhraseLabel => 'Binding Phrase';

  @override
  String get networkSsidLabel => 'WiFi SSID';

  @override
  String get flashingButtonLabel => 'Flash';

  @override
  String get flashingStatusLocating => 'Locating Firmware';

  @override
  String get flashingStatusUnpacking => 'Unpacking Firmware';

  @override
  String get flashingStatusDownloading => 'Downloading Firmware';

  @override
  String get flashingStatusBuilding => 'Building Firmware';

  @override
  String get flashingStatusUploading => 'Uploading to Device';

  @override
  String get flashingStatusFinalizing => 'Writing to Device — Please Wait';

  @override
  String get flashDeviceLabel => 'Flash Device';

  @override
  String get deviceConfigLabel => 'Device Config';

  @override
  String get firmwareManagerLabel => 'Firmware Manager';

  @override
  String get settingsLabel => 'Settings';

  @override
  String get helpSupportLabel => 'Help & Support';

  @override
  String get noDeviceFoundLabel => 'No Device Found';

  @override
  String get retryLabel => 'Retry';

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
  String get manualConnectionLabel => 'Manual Connection';

  @override
  String get manualIpOverrideLabel => 'Manual IP Override';

  @override
  String get connectLabel => 'Connect';

  @override
  String get cancelLabel => 'Cancel';

  @override
  String get matchedLabel => 'Matched';

  @override
  String get mismatchLabel => 'Mismatch';

  @override
  String connectedLabel(String ip) {
    return 'Connected: $ip';
  }

  @override
  String get default24GHzDomainLabel => 'Default 2.4GHz Domain';

  @override
  String get defaultSubGHzDomainLabel => 'Default Sub-GHz Domain';

  @override
  String get globalBindingPhraseLabel => 'Global Binding Phrase';

  @override
  String get homeWifiSsidLabel => 'Home WiFi SSID';

  @override
  String get homeWifiPasswordLabel => 'Home WiFi Password';

  @override
  String get manageCachedFirmwareLabel => 'Manage Cached Firmware';

  @override
  String get downloadOrDeleteOfflineFirmwareLabel =>
      'Download or delete offline firmware';

  @override
  String get maxCachedVersionsLabel => 'Max Cached Versions';

  @override
  String get clearFirmwareCacheLabel => 'Clear Firmware Cache';

  @override
  String get deleteAllDownloadedFirmwareFilesLabel =>
      'Delete all downloaded firmware files';

  @override
  String get clearLabel => 'CLEAR';

  @override
  String get appVersionLabel => 'App Version';

  @override
  String get legalLicenseLabel => 'Legal & License';

  @override
  String get standardDisclaimerAndGplv3Label =>
      'Standard disclaimer and GPLv3 License';

  @override
  String get supportDevelopmentLabel => 'Support Development';

  @override
  String get supportDevelopmentSubtitle => 'Support the developer via Ko-fi';

  @override
  String get shareAnalyticsLabel => 'Share Analytics';

  @override
  String get shareAnalyticsSubtitle =>
      'Help improve the app by sharing anonymous usage data';

  @override
  String get expertModeLabel => 'Expert Mode';

  @override
  String get expertModeSubtitle =>
      'Enable advanced firmware handling and downloads';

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
  String get submitDebugReportLabel => 'Submit Debug Report to Sentry';

  @override
  String get submitDebugReportSubtitle =>
      'Help us fix bugs by sharing anonymous system logs';

  @override
  String get clearFirmwareCacheTitle => 'Clear Firmware Cache?';

  @override
  String get clearFirmwareCacheMessage =>
      'This will delete all downloaded firmware zip files. You will need to re-download them if you want to flash offline.';

  @override
  String get clearAllLabel => 'CLEAR ALL';

  @override
  String get submitDebugReportTitle => 'Submit Debug Report';

  @override
  String get submitDebugReportMessage =>
      'This will send your device info and app logs to Sentry for debugging. No personal info like Binding Phrases or WiFi passwords will be included.';

  @override
  String get describeIssueHint =>
      'Please describe the issue you are experiencing...';

  @override
  String get proceedLabel => 'Proceed';

  @override
  String get submittingReportProgress => 'Submitting report…';

  @override
  String get saveLabel => 'Save';

  @override
  String get notSetLabel => 'Not set';

  @override
  String get languageOverrideLabel => 'Language';

  @override
  String get languageOverrideSystemDefault => 'System Default';

  @override
  String get legalNoticeSectionTitle => 'Legal Notice';

  @override
  String get legalNoticeSectionText =>
      'ELRS Mobile is a free and open-source (FOSS) project developed independently by Weston Hinton. This project is not an official product of ExpressLRS LLC and is not officially supported, endorsed, or certified by the ExpressLRS development team.';

  @override
  String get trademarkNoticeSectionTitle => 'Trademark Notice';

  @override
  String get trademarkNoticeSectionText =>
      'ExpressLRS and the ExpressLRS logo are trademarks of ExpressLRS LLC. Use of these marks is for descriptive and compatibility purposes only. For the official ExpressLRS configurator and documentation, please visit expresslrs.org.';

  @override
  String get officialSupportSectionTitle => 'Official Support';

  @override
  String get officialSupportSectionText =>
      'Support the official ExpressLRS project: ';

  @override
  String get donateOpenCollectiveLabel => 'Donate via Open Collective';

  @override
  String get softwareLicenseSectionTitle => 'Software License';

  @override
  String get gplv3NoticeText =>
      'This project is licensed under the GNU General Public License v3.0.';

  @override
  String get tabFlashingGuide => 'Flashing Guide';

  @override
  String get tabFaq => 'FAQ';

  @override
  String get tabResources => 'Resources';

  @override
  String get resourceCommunitySupport => 'Community & Support';

  @override
  String get resourceDiscordCommunity => 'Discord Community';

  @override
  String get resourceJoinDiscord => 'Join the ELRS Discord';

  @override
  String get resourceGithubRepo => 'GitHub Repository';

  @override
  String get resourceFlashRecovery => 'Flash Recovery';

  @override
  String get resourceDeviceUnresponsiveInfo =>
      'If your device appears unresponsive after a failed flash:';

  @override
  String get resourceRecoveryStep1 =>
      'Hold the BOOT button while plugging in via USB to enter bootloader mode.';

  @override
  String get resourceRecoveryStep2 =>
      'Use the ELRS Web Flasher at expresslrs.org/flasher to re-flash over USB/UART.';

  @override
  String get resourceRecoveryStep3 =>
      'For WiFi-capable devices, hold BOOT for 60 seconds to trigger WiFi Hotspot recovery mode.';

  @override
  String get resourceRecoveryStep4 =>
      'Join #help on the ELRS Discord — the community can usually recover any device.';

  @override
  String get resourceBardwellGuideRecommended =>
      'Joshua Bardwell\'s unbricking guide is highly recommended:';

  @override
  String get resourceWebFlasherButton => 'Web Flasher';

  @override
  String get resourceRecoveryVideoButton => 'Recovery Video';

  @override
  String get resourceLegalLiability => 'Legal & Liability';

  @override
  String get resourceLiabilityDisclaimerText =>
      'ELRS Mobile is provided as-is, without warranty of any kind. The developers are not responsible for any damage, data loss, or non-functional hardware resulting from the use of this application, including but not limited to bricked receivers, transmitters, or flight controllers.\n\nBy using this app you accept full responsibility for your hardware.';

  @override
  String get resourceViewFullDisclaimerButton => 'View Full Disclaimer';

  @override
  String get disclaimerTitle => 'Use at Your Own Risk';

  @override
  String get disclaimerHeader =>
      'ELRS Mobile is provided as-is, without warranty of any kind.';

  @override
  String get disclaimerLiability =>
      'The developers are not responsible for any damage, data loss, or non-functional hardware resulting from the use of this application, including but not limited to bricked receivers, transmitters, or flight controllers.';

  @override
  String get disclaimerAgreement =>
      'By using this app you confirm that you understand the risks of flashing custom firmware and accept full responsibility for your hardware.';

  @override
  String get disclaimerVerification =>
      'Always verify the target and firmware version before flashing. Keep a record of your original firmware if possible.';

  @override
  String get disclaimerUnderstand => 'I Understand';

  @override
  String get optionsTitle => 'Firmware Options';

  @override
  String get optionsSubtitle => 'Configure binding and network credentials.';

  @override
  String get wifiPasswordLabel => 'WiFi Password';

  @override
  String get wifiOnIntervalLabel => 'WiFi Auto-On Interval';

  @override
  String get regulatoryDomainLabel => 'Regulatory Domain';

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
  String get regDomainUs433Wide => 'US Wide (433MHz)';

  @override
  String get regDomainTh920 => 'TH (920MHz)';

  @override
  String get regDomainBr915 => 'BR (915MHz)';

  @override
  String get flashingStatusSaved => 'Firmware Saved';

  @override
  String get flashErrorNoTarget => 'Please select a target device.';

  @override
  String get flashErrorNoVersion => 'Please select a firmware version.';

  @override
  String get flashErrorNoDevice => 'Cannot flash: no ELRS device connected.';

  @override
  String flashErrorDomainNeedsVersion(String domain, String version) {
    return '$domain needs ExpressLRS $version or newer. Choose a newer firmware version or another regulatory domain.';
  }

  @override
  String flashErrorChipMismatch(String targetChip, String deviceChip) {
    return 'Incompatible chip: this firmware is built for $targetChip, but the connected device is $deviceChip. Select a target for the same chip.';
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
      'No internet access to fetch missing files. Please disconnect from the ELRS device, download this firmware via the Firmware Manager to complete your cache, and try again.';

  @override
  String get flashErrorOfflineDownload =>
      'No internet access. You cannot download firmware while connected to the ELRS device hotspot. Please disconnect, download this version via the Firmware Manager, and try again.';

  @override
  String get flashErrorFlashFailed => 'Flashing failed.';

  @override
  String get flashErrorUnconfirmed =>
      'The device disconnected before confirming the flash, so it may not have completed. This happens if it loses power or restarts mid-flash, and occasionally on a weak WiFi link after a successful flash. Check the firmware version in Device Config, and flash again if it hasn\'t changed.';

  @override
  String get flashErrorDownloadFailed => 'Failed to download firmware.';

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
  String get validationSsidTooLong => 'SSID must be 32 characters or less';

  @override
  String get validationPasswordTooShort =>
      'Password must be at least 8 characters';

  @override
  String get validationPasswordTooLong =>
      'Password must be 63 characters or less';

  @override
  String get targetMismatchTitle => 'Target Mismatch';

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
  String get forceFlashLabel => 'Force Flash';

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
  String get noBindPhraseTitle => 'No Binding Phrase';

  @override
  String get noBindPhraseMessage =>
      'No binding phrase set. Proceed with the default (empty)?';

  @override
  String get flashSuccessSnackbar => 'Flashing completed successfully!';

  @override
  String get firmwareSavedSnackbar => 'Firmware saved successfully!';

  @override
  String get flashSuccessMessage => 'Flashing Successful! Device is rebooting.';

  @override
  String get stm32OtaWarning =>
      'STM32 Target Selected: OTA flashing is not supported for this hardware. You can build and save this firmware locally to flash manually via STLink or Betaflight Passthrough.';

  @override
  String get downloadBinaryLabel => 'Download Binary';

  @override
  String get waitingForDeviceLabel => 'Waiting for Device...';

  @override
  String get otaUnavailableLabel => 'OTA Unavailable';

  @override
  String get doneLabel => 'Done';

  @override
  String get targetSelectionTitle => 'Target Selection';

  @override
  String get deviceTypeLabel => 'Device Type';

  @override
  String get deviceVendorLabel => 'Device Vendor';

  @override
  String get regulatoryFrequencyLabel => 'Regulatory & Frequency';

  @override
  String get deviceTargetLabel => 'Device Target';

  @override
  String get noFirmwareDownloadedButton =>
      'No firmware downloaded. Go to Firmware Manager';

  @override
  String hardwareRequiresVersion(String version) {
    return 'Hardware requires v$version or newer.';
  }

  @override
  String get downloadCompatibleFirmwareButton => 'Download Compatible Firmware';

  @override
  String get firmwareVersionLabel => 'Firmware Version';

  @override
  String get firmwareVersionHelper => 'Select the ELRS version to flash';

  @override
  String get cachedBadge => '(Cached)';

  @override
  String errorLoadingVersions(String error) {
    return 'Error loading versions: $error';
  }

  @override
  String get flashingProfileLabel => 'Flashing Profile';

  @override
  String get addProfileTooltip => 'Add Profile';

  @override
  String get deleteProfileTooltip => 'Delete Profile';

  @override
  String get bindingPhraseHelper => 'Your unique binding phrase';

  @override
  String get addProfileTitle => 'Add Flashing Profile';

  @override
  String get profileNameHint => 'Profile Name (e.g., My Quads)';

  @override
  String get addLabel => 'Add';

  @override
  String get deleteProfileTitle => 'Delete Profile';

  @override
  String deleteProfileMessage(String name) {
    return 'Are you sure you want to delete the profile \"$name\"?';
  }

  @override
  String get deleteLabel => 'Delete';

  @override
  String get settingsCategoryProfilesNetwork => 'Profiles & Network';

  @override
  String get settingsCategoryAppStorage => 'App & Storage';

  @override
  String get settingsCategoryAdvancedDebug => 'Advanced & Debug';

  @override
  String get settingsCategoryAboutLegal => 'About & Legal';

  @override
  String get settingsSectionRegulatoryDefaults => 'Regulatory Defaults';

  @override
  String get settingsSectionPreferences => 'Preferences';

  @override
  String get settingsSectionPowerTools => 'Power Tools';

  @override
  String get settingsSectionDiagnostics => 'Diagnostics';

  @override
  String get regDomainUnknown => 'Unknown';

  @override
  String maxCachedVersionsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count versions each for RX/TX and Backpack firmware',
      one: '1 version each for RX/TX and Backpack firmware',
    );
    return '$_temp0';
  }

  @override
  String editFieldTitle(String field) {
    return 'Edit $field';
  }

  @override
  String enterFieldHint(String field) {
    return 'Enter $field';
  }

  @override
  String get luaPackageSavedSnackbar =>
      'Scripts saved. Delete elrs.lua from SCRIPTS/TOOLS on the radio\'s SD card, then extract the zip to the root of the card.';

  @override
  String get luaScriptSavedSnackbar => 'elrs.lua saved to device!';

  @override
  String luaScriptSaveFailed(String error) {
    return 'Failed to save script: $error';
  }

  @override
  String debugReportSubmittedWithId(String eventId) {
    return 'Submitted! Event ID: $eventId…';
  }

  @override
  String get debugReportSubmitted => 'Report submitted successfully!';

  @override
  String debugReportFailed(String error) {
    return 'Failed to submit: $error';
  }

  @override
  String licenseLoadFailed(String error) {
    return 'Error loading license: $error';
  }

  @override
  String get firmwareErrorLoadFailed => 'Could not load firmware versions.';

  @override
  String get firmwareErrorOnHotspot =>
      'Cannot download firmware while connected directly to the receiver\'s WiFi hotspot. Please disconnect or use a home network.';

  @override
  String get firmwareErrorCacheFull =>
      'Cache limit reached. Please delete an old version.';

  @override
  String get firmwareErrorServerUnreachable =>
      'Unable to reach the firmware server. Please check your internet connection.';

  @override
  String get firmwareErrorDownloadInterrupted =>
      'Download interrupted: the network connection was lost. Please check your connection and try again.';

  @override
  String get firmwareErrorDownloadFailed => 'Failed to download firmware.';

  @override
  String get firmwareErrorDeleteFailed =>
      'Could not delete this firmware version.';

  @override
  String firmwareVersionTitle(String version) {
    return 'Version $version';
  }

  @override
  String get readyForOfflineUse => 'Ready for offline use';

  @override
  String storageUsedMb(double size) {
    final intl.NumberFormat sizeNumberFormat =
        intl.NumberFormat.decimalPatternDigits(
          locale: localeName,
          decimalDigits: 1,
        );
    final String sizeString = sizeNumberFormat.format(size);

    return 'Storage Used: $sizeString MB';
  }

  @override
  String cachedVersionsOfLimit(int count, int limit) {
    return '$count / $limit Versions';
  }

  @override
  String get splashTagline => 'Independent Configuration Tool';

  @override
  String get splashDisclaimer =>
      'Not an official ExpressLRS product.\nCompatible with 3.3.x/4.x firmware.';

  @override
  String get unknownDeviceName => 'ELRS Device';

  @override
  String get unknownIpLabel => 'Unknown IP';

  @override
  String get firmwareBinariesFileType => 'Firmware Binaries';

  @override
  String helpContentLoadFailed(String error) {
    return 'Error loading help content: $error';
  }

  @override
  String get updateAvailableTitle => 'Update Available';

  @override
  String updateAvailableMessage(String version, String currentVersion) {
    return 'Version $version is available. You are using version $currentVersion.';
  }

  @override
  String get updateInstallHint =>
      'Download the new APK and open it to install. Your settings and profiles will be kept.';

  @override
  String get updateDownloadButton => 'Download';

  @override
  String get updateSkipVersionButton => 'Skip This Version';

  @override
  String get updateLaterButton => 'Later';

  @override
  String get checkForUpdatesLabel => 'Check for Updates';

  @override
  String get updateUpToDateMessage => 'You are using the latest version.';

  @override
  String get updateCheckFailedMessage =>
      'Couldn\'t check for updates. Check your internet connection and try again.';

  @override
  String get secureDataLostTitle => 'Saved Settings Reset';

  @override
  String get secureDataLostMessage =>
      'Your saved flashing profiles, binding phrase and Wi-Fi settings couldn\'t be carried over from the older version of the app you updated from. Please enter them again in Settings.';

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
