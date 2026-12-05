// ignore_for_file: deprecated_member_use

// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Indonesian (`id`).
class AppLocalizationsId extends AppLocalizations {
  AppLocalizationsId([String locale = 'id']) : super(locale);

  @override
  String get bindingPhraseLabel => 'Frasa Pengikatan';

  @override
  String get networkSsidLabel => 'SSID WiFi';

  @override
  String get flashingButtonLabel => 'Flash';

  @override
  String get flashingStatusLocating => 'Mencari Firmware';

  @override
  String get flashingStatusUnpacking => 'Mengekstrak Firmware';

  @override
  String get flashingStatusDownloading => 'Mengunduh Firmware';

  @override
  String get flashingStatusBuilding => 'Membangun Firmware';

  @override
  String get flashingStatusUploading => 'Mengunggah ke Perangkat';

  @override
  String get flashingStatusFinalizing => 'Menulis ke Perangkat — Harap Tunggu';

  @override
  String get flashDeviceLabel => 'Flash Perangkat';

  @override
  String get deviceConfigLabel => 'Konfigurasi Perangkat';

  @override
  String get firmwareManagerLabel => 'Manajer Firmware';

  @override
  String get settingsLabel => 'Pengaturan';

  @override
  String get helpSupportLabel => 'Bantuan & Dukungan';

  @override
  String get noDeviceFoundLabel => 'Perangkat Tidak Ditemukan';

  @override
  String get retryLabel => 'Coba Lagi';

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
  String get manualConnectionLabel => 'Koneksi Manual';

  @override
  String get manualIpOverrideLabel => 'Timpa IP Manual';

  @override
  String get connectLabel => 'Hubungkan';

  @override
  String get cancelLabel => 'Batal';

  @override
  String get matchedLabel => 'Cocok';

  @override
  String get mismatchLabel => 'Tidak Cocok';

  @override
  String connectedLabel(String ip) {
    return 'Terhubung: $ip';
  }

  @override
  String get default24GHzDomainLabel => 'Domain Default 2.4GHz';

  @override
  String get defaultSubGHzDomainLabel => 'Domain Default Sub-GHz';

  @override
  String get globalBindingPhraseLabel => 'Frasa Pengikatan Global';

  @override
  String get homeWifiSsidLabel => 'SSID WiFi Rumah';

  @override
  String get homeWifiPasswordLabel => 'Kata Sandi WiFi Rumah';

  @override
  String get manageCachedFirmwareLabel => 'Kelola Firmware Tersimpan';

  @override
  String get downloadOrDeleteOfflineFirmwareLabel =>
      'Unduh atau hapus firmware offline';

  @override
  String get maxCachedVersionsLabel => 'Versi Tersimpan Maks';

  @override
  String get clearFirmwareCacheLabel => 'Hapus Cache Firmware';

  @override
  String get deleteAllDownloadedFirmwareFilesLabel =>
      'Hapus semua file firmware yang diunduh';

  @override
  String get clearLabel => 'HAPUS';

  @override
  String get appVersionLabel => 'Versi Aplikasi';

  @override
  String get legalLicenseLabel => 'Hukum & Lisensi';

  @override
  String get standardDisclaimerAndGplv3Label =>
      'Penyangkalan standar dan Lisensi GPLv3';

  @override
  String get supportDevelopmentLabel => 'Dukung Pengembangan';

  @override
  String get supportDevelopmentSubtitle => 'Dukung pengembang melalui Ko-fi';

  @override
  String get shareAnalyticsLabel => 'Bagikan Analitik';

  @override
  String get shareAnalyticsSubtitle =>
      'Bantu tingkatkan aplikasi dengan membagikan data penggunaan anonim';

  @override
  String get expertModeLabel => 'Mode Ahli';

  @override
  String get expertModeSubtitle =>
      'Aktifkan penanganan dan pengunduhan firmware lanjutan';

  @override
  String get exportElrsLuaScriptLabel => 'Ekspor Skrip ELRS Lua';

  @override
  String get exportElrsLuaScriptSubtitle =>
      'Simpan elrs.lua untuk radio EdgeTX/OpenTX';

  @override
  String get submitDebugReportLabel => 'Kirim Laporan Debug ke Sentry';

  @override
  String get submitDebugReportSubtitle =>
      'Bantu kami memperbaiki bug dengan membagikan log sistem anonim';

  @override
  String get clearFirmwareCacheTitle => 'Hapus Cache Firmware?';

  @override
  String get clearFirmwareCacheMessage =>
      'Ini akan menghapus semua file zip firmware yang diunduh. Anda perlu mengunduhnya kembali jika ingin melakukan flash secara offline.';

  @override
  String get clearAllLabel => 'HAPUS SEMUA';

  @override
  String get submitDebugReportTitle => 'Kirim Laporan Debug';

  @override
  String get submitDebugReportMessage =>
      'Ini akan mengirim informasi perangkat dan log aplikasi Anda ke Sentry untuk debugging. Tidak ada informasi pribadi seperti Frasa Pengikatan atau kata sandi WiFi yang akan disertakan.';

  @override
  String get describeIssueHint => 'Mohon jelaskan masalah yang Anda alami...';

  @override
  String get proceedLabel => 'Lanjutkan';

  @override
  String get submittingReportProgress => 'Mengirim laporan…';

  @override
  String get saveLabel => 'Simpan';

  @override
  String get notSetLabel => 'Belum disetel';

  @override
  String get languageOverrideLabel => 'Bahasa';

  @override
  String get languageOverrideSystemDefault => 'Default Sistem';

  @override
  String get legalNoticeSectionTitle => 'Pemberitahuan Hukum';

  @override
  String get legalNoticeSectionText =>
      'ELRS Mobile adalah proyek gratis dan sumber terbuka (FOSS) yang dikembangkan secara independen oleh Weston Hinton. Proyek ini bukan produk resmi ExpressLRS LLC dan tidak didukung, diakui, atau disertifikasi secara resmi oleh tim pengembangan ExpressLRS.';

  @override
  String get trademarkNoticeSectionTitle => 'Pemberitahuan Merek Dagang';

  @override
  String get trademarkNoticeSectionText =>
      'ExpressLRS dan logo ExpressLRS adalah merek dagang dari ExpressLRS LLC. Penggunaan merek ini hanya untuk tujuan deskriptif dan kompatibilitas. Untuk konfigurator dan dokumentasi resmi ExpressLRS, silakan kunjungi expresslrs.org.';

  @override
  String get officialSupportSectionTitle => 'Dukungan Resmi';

  @override
  String get officialSupportSectionText => 'Dukung proyek resmi ExpressLRS: ';

  @override
  String get donateOpenCollectiveLabel => 'Donasi melalui Open Collective';

  @override
  String get softwareLicenseSectionTitle => 'Lisensi Perangkat Lunak';

  @override
  String get gplv3NoticeText =>
      'Proyek ini dilisensikan di bawah GNU General Public License v3.0.';

  @override
  String get tabFlashingGuide => 'Panduan Flashing';

  @override
  String get tabFaq => 'FAQ';

  @override
  String get tabResources => 'Sumber Daya';

  @override
  String get resourceCommunitySupport => 'Komunitas & Dukungan';

  @override
  String get resourceDiscordCommunity => 'Komunitas Discord';

  @override
  String get resourceJoinDiscord => 'Gabung Discord ELRS';

  @override
  String get resourceGithubRepo => 'Repositori GitHub';

  @override
  String get resourceFlashRecovery => 'Pemulihan Flash';

  @override
  String get resourceDeviceUnresponsiveInfo =>
      'Jika perangkat Anda tampak tidak responsif setelah gagal flash:';

  @override
  String get resourceRecoveryStep1 =>
      'Tahan tombol BOOT saat menyambungkan via USB untuk masuk mode bootloader.';

  @override
  String get resourceRecoveryStep2 =>
      'Gunakan ELRS Web Flasher di expresslrs.org/flasher untuk flash ulang via USB/UART.';

  @override
  String get resourceRecoveryStep3 =>
      'Untuk perangkat berkemampuan WiFi, tahan BOOT selama 60 detik untuk memicu mode pemulihan Hotspot WiFi.';

  @override
  String get resourceRecoveryStep4 =>
      'Gabung #help di Discord ELRS — komunitas biasanya dapat memulihkan perangkat apa pun.';

  @override
  String get resourceBardwellGuideRecommended =>
      'Panduan unbricking Joshua Bardwell sangat direkomendasikan:';

  @override
  String get resourceWebFlasherButton => 'Web Flasher';

  @override
  String get resourceRecoveryVideoButton => 'Video Pemulihan';

  @override
  String get resourceLegalLiability => 'Hukum & Tanggung Jawab';

  @override
  String get resourceLiabilityDisclaimerText =>
      'ELRS Mobile disediakan apa adanya, tanpa jaminan apa pun. Pengembang tidak bertanggung jawab atas kerusakan, kehilangan data, atau perangkat keras yang tidak berfungsi akibat penggunaan aplikasi ini, termasuk namun tidak terbatas pada receiver, transmitter, atau flight controller yang \'bricked\'.\n\nDengan menggunakan aplikasi ini Anda menerima tanggung jawab penuh atas perangkat keras Anda.';

  @override
  String get resourceViewFullDisclaimerButton => 'Lihat Penafian Lengkap';

  @override
  String get disclaimerTitle => 'Gunakan dengan Risiko Anda Sendiri';

  @override
  String get disclaimerHeader =>
      'ELRS Mobile disediakan apa adanya, tanpa jaminan apa pun.';

  @override
  String get disclaimerLiability =>
      'Pengembang tidak bertanggung jawab atas kerusakan, kehilangan data, atau perangkat keras yang tidak berfungsi akibat penggunaan aplikasi ini, termasuk namun tidak terbatas pada receiver, transmitter, atau flight controller yang \'bricked\'.';

  @override
  String get disclaimerAgreement =>
      'Dengan menggunakan aplikasi ini, Anda mengonfirmasi bahwa Anda memahami risiko flashing firmware kustom dan menerima tanggung jawab penuh atas perangkat keras Anda.';

  @override
  String get disclaimerVerification =>
      'Selalu verifikasi target dan versi firmware sebelum flashing. Simpan catatan firmware asli Anda jika memungkinkan.';

  @override
  String get disclaimerUnderstand => 'Saya Mengerti';

  @override
  String get optionsTitle => 'Opsi Firmware';

  @override
  String get optionsSubtitle =>
      'Konfigurasi pengikatan dan kredensial jaringan.';

  @override
  String get wifiPasswordLabel => 'Kata Sandi WiFi';

  @override
  String get wifiOnIntervalLabel => 'Interval Nyala Otomatis WiFi';

  @override
  String get regulatoryDomainLabel => 'Domain Regulasi';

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
  String get flashingStatusSaved => 'Firmware Tersimpan';

  @override
  String get flashErrorNoTarget => 'Harap pilih perangkat target.';

  @override
  String get flashErrorNoVersion => 'Harap pilih versi firmware.';

  @override
  String get flashErrorNoDevice =>
      'Tidak dapat melakukan flash: tidak ada perangkat ELRS yang terhubung.';

  @override
  String flashErrorChipMismatch(String targetChip, String deviceChip) {
    return 'Chip tidak kompatibel: firmware ini dibuat untuk $targetChip, tetapi perangkat yang terhubung adalah $deviceChip. Pilih target untuk chip yang sama.';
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
      'Tidak ada akses internet untuk mengambil berkas yang hilang. Harap putuskan sambungan dari perangkat ELRS, unduh firmware ini melalui Manajer Firmware untuk melengkapi cache Anda, lalu coba lagi.';

  @override
  String get flashErrorOfflineDownload =>
      'Tidak ada akses internet. Anda tidak dapat mengunduh firmware saat terhubung ke hotspot perangkat ELRS. Harap putuskan sambungan, unduh versi ini melalui Manajer Firmware, lalu coba lagi.';

  @override
  String get flashErrorFlashFailed => 'Penge-flash-an gagal.';

  @override
  String get flashErrorUnconfirmed =>
      'Perangkat terputus sebelum mengonfirmasi flash, sehingga mungkin belum selesai. Ini terjadi jika perangkat kehilangan daya atau memulai ulang di tengah proses flash, dan terkadang pada tautan WiFi yang lemah setelah flash berhasil. Periksa versi firmware di Konfigurasi Perangkat, dan flash lagi jika belum berubah.';

  @override
  String get flashErrorDownloadFailed => 'Gagal mengunduh firmware.';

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
  String get validationSsidTooLong => 'SSID harus 32 karakter atau kurang';

  @override
  String get validationPasswordTooShort => 'Kata sandi minimal 8 karakter';

  @override
  String get validationPasswordTooLong =>
      'Kata sandi harus 63 karakter atau kurang';

  @override
  String get targetMismatchTitle => 'Target Tidak Cocok';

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
  String get forceFlashLabel => 'FLASH PAKSA';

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
  String get noBindPhraseTitle => 'Tidak Ada Frasa Pengikat';

  @override
  String get noBindPhraseMessage =>
      'Tidak ada frasa pengikat yang diatur. Lanjutkan dengan nilai bawaan (kosong)?';

  @override
  String get flashSuccessSnackbar => 'Flash berhasil!';

  @override
  String get firmwareSavedSnackbar => 'Firmware berhasil disimpan!';

  @override
  String get flashSuccessMessage =>
      'Penge-flash-an Berhasil! Perangkat sedang memulai ulang.';

  @override
  String get stm32OtaWarning =>
      'Target STM32 Terpilih: Flashing OTA tidak didukung untuk perangkat keras ini. Anda dapat membuat dan menyimpan firmware ini secara lokal untuk mem-flash secara manual melalui STLink atau Betaflight Passthrough.';

  @override
  String get downloadBinaryLabel => 'UNDUH BINER';

  @override
  String get waitingForDeviceLabel => 'MENUNGGU PERANGKAT...';

  @override
  String get otaUnavailableLabel => 'OTA Tidak Tersedia';

  @override
  String get doneLabel => 'SELESAI';

  @override
  String get targetSelectionTitle => 'Pilihan Target';

  @override
  String get deviceTypeLabel => 'Jenis Perangkat';

  @override
  String get deviceVendorLabel => 'Vendor Perangkat';

  @override
  String get regulatoryFrequencyLabel => 'Regulasi & Frekuensi';

  @override
  String get deviceTargetLabel => 'Target Perangkat';

  @override
  String get noFirmwareDownloadedButton =>
      'Tidak ada firmware diunduh. Buka Pengelola Firmware';

  @override
  String hardwareRequiresVersion(String version) {
    return 'Hardware membutuhkan v$version atau yang lebih baru.';
  }

  @override
  String get downloadCompatibleFirmwareButton =>
      'Unduh Firmware yang Kompatibel';

  @override
  String get firmwareVersionLabel => 'Versi Firmware';

  @override
  String get firmwareVersionHelper => 'Pilih versi ELRS untuk di-flash';

  @override
  String get cachedBadge => '(Tersimpan)';

  @override
  String errorLoadingVersions(String error) {
    return 'Gagal memuat versi: $error';
  }

  @override
  String get flashingProfileLabel => 'Profil Flashing';

  @override
  String get addProfileTooltip => 'Tambah Profil';

  @override
  String get deleteProfileTooltip => 'Hapus Profil';

  @override
  String get bindingPhraseHelper => 'Frasa ikatan unik Anda';

  @override
  String get addProfileTitle => 'Tambah Profil Flashing';

  @override
  String get profileNameHint => 'Nama Profil (misalnya, Quad Saya)';

  @override
  String get addLabel => 'Tambah';

  @override
  String get deleteProfileTitle => 'Hapus Profil';

  @override
  String deleteProfileMessage(String name) {
    return 'Anda yakin ingin menghapus profil \"$name\"?';
  }

  @override
  String get deleteLabel => 'Hapus';

  @override
  String get settingsCategoryProfilesNetwork => 'Profil & Jaringan';

  @override
  String get settingsCategoryAppStorage => 'Aplikasi & Penyimpanan';

  @override
  String get settingsCategoryAdvancedDebug => 'Lanjutan & Debug';

  @override
  String get settingsCategoryAboutLegal => 'Tentang & Hukum';

  @override
  String get settingsSectionRegulatoryDefaults => 'Default Regulasi';

  @override
  String get settingsSectionPreferences => 'Preferensi';

  @override
  String get settingsSectionPowerTools => 'Alat Canggih';

  @override
  String get settingsSectionDiagnostics => 'Diagnostik';

  @override
  String get regDomainUnknown => 'Tidak Diketahui';

  @override
  String maxCachedVersionsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count versi',
    );
    return '$_temp0';
  }

  @override
  String editFieldTitle(String field) {
    return 'Edit $field';
  }

  @override
  String enterFieldHint(String field) {
    return 'Masukkan $field';
  }

  @override
  String get luaScriptSavedSnackbar =>
      'elrs.lua berhasil disimpan ke perangkat!';

  @override
  String luaScriptSaveFailed(String error) {
    return 'Gagal menyimpan skrip: $error';
  }

  @override
  String debugReportSubmittedWithId(String eventId) {
    return 'Terkirim! ID Acara: $eventId…';
  }

  @override
  String get debugReportSubmitted => 'Laporan berhasil dikirim!';

  @override
  String debugReportFailed(String error) {
    return 'Gagal mengirim: $error';
  }

  @override
  String licenseLoadFailed(String error) {
    return 'Kesalahan memuat lisensi: $error';
  }

  @override
  String get firmwareErrorLoadFailed => 'Tidak dapat memuat versi firmware.';

  @override
  String get firmwareErrorOnHotspot =>
      'Tidak dapat mengunduh firmware saat terhubung langsung ke hotspot WiFi penerima. Harap putuskan sambungan atau gunakan jaringan rumah.';

  @override
  String get firmwareErrorCacheFull =>
      'Batas cache tercapai. Harap hapus versi lama.';

  @override
  String get firmwareErrorServerUnreachable =>
      'Tidak dapat menjangkau server firmware. Harap periksa koneksi internet Anda.';

  @override
  String get firmwareErrorDownloadInterrupted =>
      'Unduhan terputus: koneksi jaringan terputus. Harap periksa koneksi Anda dan coba lagi.';

  @override
  String get firmwareErrorDownloadFailed => 'Gagal mengunduh firmware.';

  @override
  String get firmwareErrorDeleteFailed =>
      'Tidak dapat menghapus versi firmware ini.';

  @override
  String firmwareVersionTitle(String version) {
    return 'Versi $version';
  }

  @override
  String get readyForOfflineUse => 'Siap untuk penggunaan offline';

  @override
  String storageUsedMb(double size) {
    final intl.NumberFormat sizeNumberFormat =
        intl.NumberFormat.decimalPatternDigits(
          locale: localeName,
          decimalDigits: 1,
        );
    final String sizeString = sizeNumberFormat.format(size);

    return 'Penyimpanan Digunakan: $sizeString MB';
  }

  @override
  String cachedVersionsOfLimit(int count, int limit) {
    return '$count / $limit Versi';
  }

  @override
  String get splashTagline => 'Alat Konfigurasi Independen';

  @override
  String get splashDisclaimer =>
      'Bukan produk resmi ExpressLRS.\nKompatibel dengan firmware 3.3.x/4.x.';

  @override
  String get unknownDeviceName => 'Perangkat ELRS';

  @override
  String get unknownIpLabel => 'IP Tidak Dikenal';

  @override
  String get firmwareBinariesFileType => 'Biner Firmware';

  @override
  String helpContentLoadFailed(String error) {
    return 'Gagal memuat konten bantuan: $error';
  }

  @override
  String get updateAvailableTitle => 'Pembaruan Tersedia';

  @override
  String updateAvailableMessage(String version, String currentVersion) {
    return 'Versi $version tersedia. Anda menggunakan versi $currentVersion.';
  }

  @override
  String get updateInstallHint =>
      'Unduh APK baru dan buka untuk menginstal. Pengaturan dan profil Anda akan tetap tersimpan.';

  @override
  String get updateDownloadButton => 'Unduh';

  @override
  String get updateSkipVersionButton => 'Lewati Versi Ini';

  @override
  String get updateLaterButton => 'Nanti';

  @override
  String get checkForUpdatesLabel => 'Periksa Pembaruan';

  @override
  String get updateUpToDateMessage => 'Anda menggunakan versi terbaru.';

  @override
  String get updateCheckFailedMessage =>
      'Tidak dapat memeriksa pembaruan. Periksa koneksi internet Anda dan coba lagi.';

  @override
  String get secureDataLostTitle => 'Pengaturan Tersimpan Direset';

  @override
  String get secureDataLostMessage =>
      'Profil flashing, frasa pengikat (binding phrase), dan pengaturan Wi-Fi Anda yang tersimpan tidak dapat dipindahkan dari versi aplikasi lama yang Anda perbarui. Mohon masukkan kembali di Pengaturan.';
}
