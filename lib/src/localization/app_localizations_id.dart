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
      'Bergabunglah dengan hotspot WiFi perangkat Anda, atau WiFi yang sama dengannya.';

  @override
  String get wifiSettingsLabel => 'Pengaturan WiFi';

  @override
  String get enterIpAddressLabel => 'Masukkan Alamat IP';

  @override
  String get connectHelpLink => 'Cara menyambungkan';

  @override
  String get connectHelpTitle => 'Sambungkan ke Perangkat Anda';

  @override
  String get connectHelpStep1 =>
      'Letakkan perangkat dalam mode WiFi. Receiver akan memulai WiFi secara otomatis sekitar 60 detik setelah dinyalakan jika tidak ada transmitter yang terhubung dengannya. Untuk transmitter, buka skrip ExpressLRS Lua di radio, lalu pilih WiFi Connectivity, kemudian Enable WiFi.';

  @override
  String get connectHelpStep2 =>
      'Jika perangkat telah diflash dengan detail WiFi rumah Anda, perangkat akan bergabung dengan WiFi rumah Anda. Jaga agar ponsel Anda tetap berada di jaringan yang sama dan aplikasi akan menemukan perangkat dengan sendirinya.';

  @override
  String get connectHelpStep3 =>
      'Jika tidak, bergabunglah dengan hotspot WiFi perangkat itu sendiri: \"ExpressLRS RX\" untuk receiver atau \"ExpressLRS TX\" untuk transmitter, dengan kata sandi \"expresslrs\".';

  @override
  String get connectHelpStep4 =>
      'Masih tidak ditemukan? Masukkan alamat IP perangkat. Pada hotspot perangkat itu sendiri, alamatnya adalah 10.0.0.1.';

  @override
  String get wifiSettingsUnavailable =>
      'Tidak dapat membuka pengaturan WiFi. Buka pengaturan dari pengaturan ponsel Anda untuk bergabung dengan hotspot perangkat.';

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
  String get regulatoryDomainSubGhzLabel => 'Domain Regulasi (900/433MHz)';

  @override
  String get regulatoryDomain2400Label => 'Domain Regulasi (2.4GHz)';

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
  String get flashingStatusSaved => 'Firmware Tersimpan';

  @override
  String get flashErrorNoTarget => 'Harap pilih perangkat target.';

  @override
  String get flashErrorNoVersion => 'Harap pilih versi firmware.';

  @override
  String get flashErrorNoDevice =>
      'Tidak dapat melakukan flash: tidak ada perangkat ELRS yang terhubung.';

  @override
  String flashErrorDomainNeedsVersion(String domain, String version) {
    return '$domain needs ExpressLRS $version or newer. Choose a newer firmware version or another regulatory domain.';
  }

  @override
  String flashErrorChipMismatch(String targetChip, String deviceChip) {
    return 'Chip tidak kompatibel: firmware ini dibuat untuk $targetChip, tetapi perangkat yang terhubung adalah $deviceChip. Pilih target untuk chip yang sama.';
  }

  @override
  String get flashModeRxTx => 'RX/TX';

  @override
  String get flashModeBackpack => 'Backpack';

  @override
  String get deviceKindRxTx => 'receiver atau transmitter';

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
      'Perangkat yang terhubung adalah penerima (receiver) atau pemancar (transmitter), bukan Backpack. Firmware Backpack hanya untuk chip WiFi Backpack terpisah dan akan membuat perangkat ini tidak dapat digunakan. Bergabunglah dengan hotspot Backpack itu sendiri, atau beralihlah ke firmware penerima/pemancar.';

  @override
  String flashErrorRxTxFirmwareOnBackpack(String kind) {
    return 'Perangkat yang terhubung adalah $kind, bukan penerima atau pemancar. Backpack adalah chip WiFi terpisah dengan firmware-nya sendiri, dan firmware penerima/pemancar akan membuatnya tidak dapat digunakan. Beralihlah ke firmware Backpack, atau bergabunglah dengan hotspot penerima atau pemancar Anda.';
  }

  @override
  String flashErrorWrongBackpackType(String found, String expected) {
    return 'Perangkat yang terhubung adalah $found, tetapi firmware ini untuk $expected. Setiap jenis Backpack hanya menjalankan firmware-nya sendiri. Pilih firmware yang sesuai dengan perangkat yang terhubung.';
  }

  @override
  String get backpackTypeLabel => 'Jenis Backpack';

  @override
  String get backpackConnectHelpLink =>
      'Bagaimana cara menyambungkan ke Backpack saya?';

  @override
  String backpackConnectTitle(String kind) {
    return 'Sambungkan ke $kind Anda';
  }

  @override
  String get backpackConnectStepTx1 =>
      'Nyalakan radio Anda dengan modul TX terpasang.';

  @override
  String get backpackConnectStepTx2 =>
      'Di skrip Lua ExpressLRS pada radio, buka WiFi Connectivity (Konektivitas WiFi), lalu pilih Enable Backpack WiFi (Aktifkan WiFi Backpack).';

  @override
  String get backpackConnectStepTx3 =>
      'Di ponsel Anda, bergabunglah dengan jaringan WiFi \"ExpressLRS TX Backpack\" dengan kata sandi \"expresslrs\". Jangan bergabung dengan \"ExpressLRS TX\": jaringan tersebut tidak dapat memperbarui Backpack.';

  @override
  String get backpackConnectStepTx4 =>
      'Kembali ke aplikasi ini. Backpack akan ditemukan secara otomatis.';

  @override
  String get backpackConnectStepVrx1 =>
      'Nyalakan kacamata FPV (goggles) atau penerima video Anda, serta radio dengan modul TX yang terpasang. Backpack harus terikat (bound) ke TX tersebut.';

  @override
  String get backpackConnectStepVrx2 =>
      'Di skrip Lua ExpressLRS pada radio, buka WiFi Connectivity (Konektivitas WiFi), lalu pilih Enable VRx WiFi (Aktifkan WiFi VRx).';

  @override
  String get backpackConnectStepVrx3 =>
      'Di ponsel Anda, bergabunglah dengan jaringan WiFi \"ExpressLRS VRx Backpack\" dengan kata sandi \"expresslrs\".';

  @override
  String get backpackConnectStepVrx4 =>
      'Kembali ke aplikasi ini. Backpack akan ditemukan secara otomatis.';

  @override
  String get backpackConnectStepTimer1 =>
      'Pastikan pengatur waktu balapan (race timer) Anda yang dilengkapi Timer Backpack sudah menyala.';

  @override
  String get backpackConnectStepTimer2 =>
      'Di RotorHazard, buka pengaturan plugin ExpressLRS Backpack dan pilih Start Backpack WiFi (Mulai WiFi Backpack).';

  @override
  String get backpackConnectStepTimer3 =>
      'Di ponsel Anda, bergabunglah dengan jaringan WiFi \"ExpressLRS Timer Backpack\" dengan kata sandi \"expresslrs\".';

  @override
  String get backpackConnectStepTimer4 =>
      'Kembali ke aplikasi ini. Backpack akan ditemukan secara otomatis.';

  @override
  String get backpackConnectStepAat1 => 'Nyalakan pelacak antena Anda.';

  @override
  String get backpackConnectStepAat2 =>
      'Tekan tombol pada AAT Backpack sekali. Layarnya akan menampilkan \"Wifi mode\".';

  @override
  String get backpackConnectStepAat3 =>
      'Di ponsel Anda, bergabunglah ke jaringan WiFi \"ExpressLRS AAT Backpack\" dengan kata sandi \"expresslrs\".';

  @override
  String get backpackConnectStepAat4 =>
      'Kembali ke aplikasi ini. Backpack akan ditemukan secara otomatis.';

  @override
  String get backpackFlashErrorUnconfirmed =>
      'Backpack terputus sebelum mengonfirmasi pemutakhiran, sehingga proses mungkin belum selesai. Sambungkan kembali ke hotspot WiFi Backpack dan periksa versinya di dasbor. Jika versinya belum berubah, lakukan pemutakhiran lagi.';

  @override
  String get targetUnverifiedTitle => 'Target Belum Terverifikasi';

  @override
  String get targetUnverifiedMessage =>
      'Backpack tidak melaporkan firmware yang dijalankan, sehingga target yang dipilih tidak dapat diperiksa. Lanjutkan hanya jika Anda yakin target tersebut sudah benar.';

  @override
  String get flashAnywayLabel => 'Tetap Flash';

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
      'Koneksi ke perangkat terputus, sehingga firmware tidak dikirim. Tunggu hingga perangkat terhubung kembali, lalu coba lagi. Jika tidak tersambung kembali, bergabunglah ke hotspot WiFi perangkat atau periksa apakah perangkat sudah terhubung ke jaringan WiFi Anda.';

  @override
  String get flashErrorInvalidImage =>
      'File firmware gagal dalam pemeriksaan keamanan dan tidak dikirim ke perangkat. Hapus versi ini di Manajer Firmware, unduh kembali, lalu coba lagi.';

  @override
  String get flashErrorWrongMagicByte =>
      'Perangkat menolak firmware ini karena tidak dibuat untuk cip perangkat tersebut. Tidak ada data yang ditulis, dan perangkat masih berfungsi normal. Periksa apakah target yang dipilih sudah sesuai persis dengan perangkat keras Anda, lalu coba lagi.';

  @override
  String get flashErrorNotEnoughSpace =>
      'Firmware lebih besar daripada ruang yang tersedia di perangkat, sehingga perangkat menolaknya. Tidak ada yang ditulis. Periksa apakah target yang dipilih cocok dengan perangkat keras Anda. Jika ya, flash perangkat ini dengan ExpressLRS Configurator melalui USB atau EdgeTX passthrough.';

  @override
  String get flashErrorUploadInterrupted =>
      'Koneksi terputus selama pengunggahan, sehingga tidak ada yang diinstal dan perangkat masih menggunakan firmware lamanya. Perangkat akan tetap mandek di tengah proses pembaruan hingga dimulai ulang: cabut dayanya atau baterainya, pasang kembali, sambungkan kembali, lalu flash lagi.';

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
    return 'Perangkat melaporkan bahwa perangkat ini adalah $deviceProduct, tetapi Anda memilih $selectedProduct.\n\nIni bisa saja tidak masalah: perangkat dengan firmware pabrik atau versi lama terkadang melaporkan nama sebelumnya untuk perangkat keras yang sama, dan beberapa produk telah berganti nama.\n\nJika Anda yakin target yang dipilih adalah perangkat keras Anda, Paksa Flash akan tetap memasangnya. Jika targetnya salah, perangkat mungkin tidak berfungsi dengan baik sampai diflash ulang dengan target yang benar, yang mungkin memerlukan sambungan USB atau passthrough.';
  }

  @override
  String get targetMismatchUnnamedMessage =>
      'Target firmware yang Anda pilih berbeda dengan yang dilaporkan oleh perangkat.\n\nIni bisa saja tidak masalah: perangkat dengan firmware pabrik atau versi lama terkadang melaporkan nama sebelumnya untuk perangkat keras yang sama, dan beberapa produk telah berganti nama.\n\nJika Anda yakin target yang dipilih adalah perangkat keras Anda, Paksa Flash akan tetap memasangnya. Jika targetnya salah, perangkat mungkin tidak berfungsi dengan baik sampai diflash ulang dengan target yang benar, yang mungkin memerlukan sambungan USB atau passthrough.';

  @override
  String backpackTargetMismatchMessage(
    String deviceTarget,
    String selectedProduct,
  ) {
    return 'Backpack menjalankan target firmware $deviceTarget, tetapi Anda memilih $selectedProduct. Mem-flash target yang salah dapat membuat Backpack tidak dapat digunakan. Apakah Anda yakin ingin mempaksa flash?';
  }

  @override
  String backpackTargetMismatchUnknownDeviceMessage(String selectedProduct) {
    return 'Backpack menolak firmware ini karena tidak sesuai dengan perangkat yang sedang berjalan. Anda memilih $selectedProduct. Melakukan flash pada target yang salah dapat membuat Backpack tidak dapat digunakan. Apakah Anda yakin ingin memaksakan flash?';
  }

  @override
  String backpackTargetUnrecognisedMessage(
    String deviceTarget,
    String selectedProduct,
  ) {
    return 'Backpack ini melaporkan target firmware $deviceTarget, yang tidak dikenali oleh aplikasi. Backpack yang masih menggunakan firmware pabrik sering kali melaporkan namanya sendiri, jadi ini umum terjadi pada flash pertama. Pastikan $selectedProduct adalah perangkat keras Anda sebelum melakukan flash.';
  }

  @override
  String get forceFlashLabel => 'FLASH PAKSA';

  @override
  String get useConnectedDeviceLabel => 'Gunakan Perangkat yang Terhubung';

  @override
  String connectedDeviceTargetHint(String targetName) {
    return 'Perangkat terhubung: $targetName';
  }

  @override
  String targetAutoUpdatedSnackbar(String targetName) {
    return 'Target diatur ke $targetName untuk perangkat yang terhubung';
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
      other: '$count versi masing-masing untuk firmware RX/TX dan Backpack',
      one: '1 versi masing-masing untuk firmware RX/TX dan Backpack',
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
  String get luaPackageSavedSnackbar =>
      'Scripts saved. Delete elrs.lua from SCRIPTS/TOOLS on the radio\'s SD card, then extract the zip to the root of the card.';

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
