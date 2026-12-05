---
title: "Panduan Pengguna"
slug: id/user_guide
sidebar:
  order: 1
---

ELRS Mobile mem-flash dan mengonfigurasi receiver (RX) dan transmitter (TX) ExpressLRS langsung dari ponsel Anda melalui Wi-Fi, tanpa memerlukan laptop maupun koneksi internet saat berada di lapangan. Aplikasi ini kompatibel dengan perangkat berbasis ESP (ESP8285, ESP32, ESP32-C3, ESP32-S3) serta firmware ExpressLRS versi 3.3.x dan 4.x. Aplikasi ini juga dapat mem-flash ExpressLRS Backpack: TX, VRx, Timer, dan AAT. Lihat halaman [Hardware yang Didukung](/supported_hardware) untuk daftar lengkap perangkat yang kompatibel.

Alur kerjanya terbagi menjadi dua tahap: mengunduh firmware saat Anda memiliki akses internet, lalu melakukan flash di mana saja.

---

## Instalasi

| Platform | Tempat Mendapatkan |
| :--- | :--- |
| Android | [Google Play](https://play.google.com/store/apps/details?id=io.datarx.elrsmobile) |
| iPhone dan iPad | [App Store](https://apps.apple.com/us/app/elrs-mobile/id6760490014) |
| Android, tanpa Google Play | [Unduh APK Langsung](https://cdn.elrsmobile.com/ELRS-Mobile-latest.apk), [Rilis GitHub](https://github.com/wbhinton/ELRS-Mobile/releases), atau [GitHub Store](https://github.com/OpenHub-Store/Github-Store) |

Versi dari toko aplikasi akan diperbarui secara otomatis melalui Google Play dan App Store. APK unduhan langsung akan memeriksa rilis baru sekali sehari dan menawarkan untuk mengunduhnya; Anda juga dapat memeriksanya kapan saja melalui **Pengaturan → Tentang & Legal → Periksa Pembaruan**, melewati versi tertentu, atau meminta pengingat nanti. Pengaturan dan profil Anda akan tetap tersimpan saat Anda memasang pembaruan.

Ingin mencoba fitur-fitur baru lebih awal? Bergabunglah dengan [Beta Google Play](https://play.google.com/apps/testing/io.datarx.elrsmobile) atau [Beta TestFlight](https://testflight.apple.com/join/jwU1WrpX).

Saat pertama kali diluncurkan, aplikasi akan menampilkan catatan penolakan tanggung jawab (disclaimer) singkat. Proses flashing firmware selalu memiliki sedikit risiko terhadap perangkat keras Anda; setujui untuk melanjutkan.

---

## Panduan Cepat: Mem-flash Perangkat Pertama Anda

### Langkah 1: Unduh firmware (di rumah)

1. Pada Dashboard, buka **Firmware Manager**.
2. Ketuk ikon unduh di sebelah versi ExpressLRS yang Anda inginkan. Hanya versi 3.3.0 ke atas yang tercantum: versi-versi tersebut adalah yang pertama menggunakan firmware terpadu (unified firmware) yang menjadi fondasi ELRS Mobile.
3. Setelah pengunduhan selesai, versi akan berstatus **Siap untuk penggunaan offline (Ready for offline use)**. Firmware dan definisi hardware yang diperlukan kini telah tersimpan di ponsel Anda.

Unduh firmware menggunakan Wi-Fi rumah atau data seluler. Anda tidak dapat mengunduh saat ponsel Anda terhubung ke hotspot Wi-Fi receiver atau transmitter, karena jaringan tersebut tidak memiliki akses internet.

Firmware Manager memiliki dua tab: **RX/TX** untuk firmware receiver dan transmitter, serta **Backpack** untuk [firmware Backpack](#mem-flash-backpack). Bagian tajuk (header) menampilkan jumlah versi yang telah Anda simpan dibandingkan dengan batas kuota Anda. Batas ini berlaku terpisah untuk masing-masing tab, sehingga mengunduh rilis Backpack tidak akan menghapus firmware receiver. Anda dapat mengubah batas ini di **Pengaturan → Aplikasi & Penyimpanan → Maks Versi Tersimpan**, dan menghapus versi yang tidak lagi Anda perlukan.

### Langkah 2: Sambungkan ke perangkat Anda

1. Nyalakan receiver atau transmitter Anda dan tunggu hingga hotspot Wi-Fi-nya aktif. Secara default, ini terjadi 60 detik setelah perangkat dinyalakan jika belum terhubung ke perangkat pasangannya. Transmitter juga dapat mengaktifkan Wi-Fi melalui skrip Lua ExpressLRS di remote control Anda.
2. Di ponsel Anda, bergabunglah ke jaringan **ExpressLRS RX** atau **ExpressLRS TX**. Kata sandinya adalah `expresslrs`.
3. Buka ELRS Mobile. Dashboard akan menemukan perangkat secara otomatis dan menampilkan nama produk, versi firmware, target, serta domain regulasi.

Jika Dashboard menampilkan **Tidak Ada Perangkat Ditemukan (No Device Found)**, ketuk **Coba Lagi (Retry)**. Jika perangkat Anda berada di jaringan yang berbeda (misalnya, terhubung ke Wi-Fi rumah), ketuk ikon roda gigi pada kartu perangkat dan masukkan alamat IP-nya.

Perangkat yang menjalankan firmware lebih lama dari 3.1 juga dapat dideteksi, sehingga Anda dapat memperbaruinya ke rilis saat ini.

### Langkah 3: Flash

1. Pada Dashboard, ketuk **Flash Perangkat (Flash Device)**.
2. Periksa targetnya. Aplikasi akan secara otomatis memilih target yang cocok dengan perangkat yang terhubung jika memungkinkan; jika tidak, pilih Tipe Perangkat (Device Type), Vendor Perangkat (Device Vendor), Regulasi & Frekuensi (Regulatory & Frequency), dan Target Perangkat (Device Target).
3. Pilih versi firmware. Versi yang sudah Anda unduh ditandai dengan **(Cached)**. Jika perangkat memerlukan versi yang lebih baru daripada yang Anda miliki, aplikasi akan memberi tahu dan menawarkan untuk mengunduh versi yang kompatibel.
4. Periksa opsi firmware: profil flashing, frasa binding (binding phrase), jaringan Wi-Fi beserta kata sandinya, domain regulasi, dan interval auto-on Wi-Fi.
5. Ketuk **Flash**.

Bilah progres akan mengikuti setiap langkah: menemukan dan mengekstrak firmware yang telah diunduh, menyusunnya (building) sesuai pengaturan Anda, mengunggahnya, serta **Menulis ke Perangkat — Mohon Tunggu (Writing to Device — Please Wait)** saat perangkat memasang dan memuat ulang (reboot) dirinya. Ketika perangkat memberikan konfirmasi, Anda akan melihat pesan **Flashing Berhasil! Perangkat sedang memuat ulang (Flashing Successful! Device is rebooting)**, dan Dashboard akan terhubung kembali setelah perangkat siap.

---

## Mem-flash Backpack

ExpressLRS Backpack adalah chip Wi-Fi terpisah yang mendampingi transmitter, kacamata FPV (goggles), race timer, atau antenna tracker, dengan firmware-nya sendiri. ELRS Mobile dapat mem-flash keempat jenis Backpack tersebut melalui hotspot Wi-Fi milik Backpack itu sendiri secara offline, dengan cara yang sama seperti mem-flash receiver:

| Tipe Backpack | Ditemukan pada |
| :--- | :--- |
| TX Backpack | Radio dan modul TX |
| VRx Backpack | Kacamata FPV dan receiver video, seperti HDZero Goggles |
| Timer Backpack | Race timer RotorHazard |
| AAT Backpack | Antenna tracker |

Rilis Backpack mulai dari versi 1.5.0 ke atas didukung penuh.

### Langkah 1: Unduh firmware Backpack (di rumah)

Di **Firmware Manager**, buka tab **Backpack** dan ketuk ikon unduh di sebelah rilis Backpack yang Anda inginkan.

### Langkah 2: Aktifkan Wi-Fi Backpack

Setiap jenis Backpack mengaktifkan hotspot dengan cara yang berbeda. Aplikasi ini juga menampilkan langkah-langkah berikut: pada layar flashing, beralihlah ke **Backpack**, pilih **Tipe Backpack (Backpack Type)** Anda, lalu ketuk **Bagaimana cara menyambungkan ke Backpack saya? (How do I connect to my Backpack?)**

- **TX Backpack:** Nyalakan remote Anda dengan modul TX terpasang. Di dalam skrip Lua ExpressLRS, buka **WiFi Connectivity** dan pilih **Enable Backpack WiFi**. Hubungkan ke jaringan **ExpressLRS TX Backpack**.
- **VRx Backpack:** Nyalakan kacamata FPV atau video receiver, beserta remote yang terhubung dengannya. Di dalam skrip Lua, buka **WiFi Connectivity** dan pilih **Enable VRx WiFi**. Hubungkan ke jaringan **ExpressLRS VRx Backpack**.
- **Timer Backpack:** Saat timer dalam keadaan menyala, buka pengaturan plugin ExpressLRS Backpack di RotorHazard dan pilih **Start Backpack WiFi**. Hubungkan ke jaringan **ExpressLRS Timer Backpack**.
- **AAT Backpack:** Nyalakan antenna tracker dan tekan tombol pada AAT Backpack sekali. Layarnya akan menampilkan tulisan "Wifi mode". Hubungkan ke jaringan **ExpressLRS AAT Backpack**.

Kata sandinya adalah `expresslrs`. Kembali ke ELRS Mobile: aplikasi akan menemukan Backpack secara otomatis, dan Dashboard akan menunjukkan bahwa Backpack telah terhubung.

:::caution[TX Backpack: hubungkan ke jaringan Backpack]
Sebuah transmitter dapat memancarkan dua hotspot. **ExpressLRS TX** adalah milik transmitter itu sendiri dan tidak dapat memperbarui Backpack; pastikan Anda terhubung ke **ExpressLRS TX Backpack**.
:::

### Langkah 3: Flash

1. Pada Dashboard, ketuk **Flash Perangkat (Flash Device)**. Tombol pengalih **RX/TX | Backpack** di bagian atas akan disetel ke **Backpack** saat Backpack terhubung.
2. Pilih jenis Backpack, vendor, dan produknya. Jika aplikasi dapat mendeteksi jenis Backpack yang terhubung, bagian ini akan diisi secara otomatis untuk Anda.
3. Pilih versi Backpack yang telah diunduh.
4. Periksa opsi yang tersedia. Frasa binding, jaringan Wi-Fi dan kata sandinya, serta interval auto-on Wi-Fi dari profil flashing yang aktif akan disematkan ke dalam firmware Backpack, sama seperti cara kerja ExpressLRS Web Flasher.
5. Ketuk **Flash** dan tunggu hingga muncul konfirmasi sebelum mematikan daya perangkat.

---

## Pemeriksaan Keamanan

Aplikasi ini memeriksa pilihan Anda sebelum melakukan flashing dan akan menghentikan proses jika ada konfigurasi yang keliru.

:::danger[Chip tidak kompatibel]
Firmware untuk suatu jenis chip tidak akan pernah bisa berjalan di chip yang lain (misalnya, firmware ESP32 pada receiver ESP8285). Aplikasi akan memblokir proses flash dan memberi tahu chip apa yang terdeteksi pada masing-masing perangkat. Pilih target yang sesuai dengan chip perangkat Anda.
:::

:::caution[Ketidakcocokan target]
Jika target yang dipilih tidak cocok dengan produk yang dilaporkan oleh perangkat, Anda akan melihat peringatan **Target Mismatch**. Periksa kembali pilihan Anda. Jika Anda yakin itu sudah benar (misalnya, memulihkan perangkat dari kegagalan flash atau beralih ke definisi target yang lebih baru), ketuk **Force Flash**.
:::

:::danger[Firmware Backpack atau receiver tertukar pada perangkat yang salah]
Firmware Backpack akan membuat receiver atau transmitter menjadi tidak dapat digunakan, begitu pula sebaliknya jika firmware receiver atau transmitter dipasang ke Backpack. Aplikasi mengenali jenis perangkat yang terhubung beserta tipe Backpack-nya, dan akan memblokir firmware yang diperuntukkan bagi perangkat lain. Hubungkan ke hotspot perangkat yang benar, atau ubah pengaturan **RX/TX | Backpack**.
:::

:::note[Backpack dengan firmware pabrikan]
Banyak Backpack yang masih menggunakan firmware bawaan pabrik melaporkan nama target mereka sendiri (milik RadioMaster Pocket melaporkan `DUPLETX_TX_BACKPACK`). Ketika aplikasi tidak mengenali nama tersebut, aplikasi akan menjelaskannya alih-alih memberikan peringatan ketidakcocokan, serta meminta Anda untuk mengonfirmasi hardware Anda sebelum melakukan flashing.
:::

:::note[Tanpa frasa binding]
Melakukan flashing tanpa frasa binding tetap dapat dilakukan, tetapi perangkat hanya akan melakukan binding menggunakan frasa default (kosong). Aplikasi akan meminta konfirmasi Anda sebelum melanjutkan.
:::

:::caution[Flash tidak dikonfirmasi]
Jika perangkat terputus sebelum mengonfirmasi proses flash (kehilangan daya, memuat ulang sendiri, atau tautan Wi-Fi terputus), aplikasi tidak dapat memastikan apakah pembaruan telah selesai. Aplikasi akan menampilkan peringatan berwarna kuning alih-alih melaporkan keberhasilan. Sambungkan kembali dan periksa versi firmware pada Dashboard; jika belum berubah, lakukan flash ulang.
:::

---

## Profil Flashing

Profil flashing menyimpan frasa binding, jaringan Wi-Fi rumah beserta kata sandinya, domain regulasi default, dan interval auto-on Wi-Fi di bawah satu nama tertentu. Gunakan satu profil untuk setiap armada (fleet) atau setup radio, dan beralihlah di antara profil-profil tersebut dengan sekali ketuk.

Kelola profil di **Pengaturan → Profil & Jaringan**:

- **Tambah:** ketik **+**, ketik nama profil, lalu ketuk **Tambah**.
- **Beralih:** pilih profil dari daftar **Profil Flashing**. Opsi ini juga tersedia langsung pada layar flashing.
- **Edit:** ubah bidang apa pun; profil yang aktif akan tersimpan secara otomatis.
- **Hapus:** pilih profil yang dimaksud lalu ketuk ikon hapus. Anda harus selalu menyisakan setidaknya satu profil.

Frasa binding dan kata sandi Wi-Fi disimpan di dalam penyimpanan aman yang terenkripsi di ponsel Anda.

---

## Konfigurasi Perangkat

Pada Dashboard, ketuk **Konfigurasi Perangkat (Device Config)** untuk membuka halaman pengaturan ExpressLRS milik perangkat yang terhubung langsung di dalam aplikasi. Gunakan halaman ini untuk mengubah pengaturan Wi-Fi dan binding, model match, protokol serial, pemetaan output PWM, dan opsi perangkat lainnya. Aplikasi ini akan menjaga halaman tersebut tetap terikat khusus untuk perangkat Anda.

---

## Pengaturan

| Bagian | Keterangan |
| :--- | :--- |
| Profil & Jaringan | Profil flashing, frasa binding, jaringan Wi-Fi rumah beserta kata sandinya, domain regulasi default 2.4 GHz dan sub-GHz |
| Aplikasi & Penyimpanan | Maks versi tersimpan (dihitung terpisah untuk firmware RX/TX dan Backpack), Firmware Manager, bersihkan cache firmware, bahasa aplikasi, analitik penggunaan anonim (aktif secara default; nonaktifkan melalui **Bagikan Analitik / Share Analytics**) |
| Lanjutan & Debug | Mode Pakar (Expert Mode) dan alat-alat di dalamnya (di bawah) |
| Tentang & Legal | Versi aplikasi, pemberitahuan hukum dan lisensi, mendukung pengembangan, serta **Periksa Pembaruan** pada APK unduhan langsung |

Ubah bahasa aplikasi melalui menu Pengaturan atau tombol bahasa di bilah atas. ELRS Mobile tersedia dalam 18 bahasa.

---

## Mode Pakar (Expert Mode)

Aktifkan **Pengaturan → Lanjutan & Debug → Mode Pakar (Settings → Advanced & Debug → Expert Mode)** untuk membuka fitur-fitur berikut:

- **Target STM32.** Perangkat berbasis STM32 yang lebih lama tidak dapat di-flash melalui Wi-Fi, dan hanya ExpressLRS 3.3.x yang mendukungnya. Aplikasi ini menyusun firmware dengan pengaturan Anda sehingga Anda dapat mem-flash-nya dari PC menggunakan STLink atau passthrough Betaflight.
- **Unduh File Biner (Download Binary).** Simpan file firmware yang telah disusun alih-alih langsung mem-flash-nya, untuk keperluan flashing manual atau audit.
- **Ekspor Skrip ELRS Lua (Export ELRS Lua Script).** Simpan file `elrs.lua` untuk remote EdgeTX dan OpenTX.
- **Kirim Laporan Debug (Submit Debug Report).** Kirim informasi perangkat dan log aplikasi untuk membantu memperbaiki bug. Frasa binding dan kata sandi Wi-Fi tidak akan pernah disertakan.

---

## Pemecahan Masalah (Troubleshooting)

**Dashboard tidak dapat menemukan perangkat saya.** Pastikan ponsel Anda masih terhubung ke jaringan Wi-Fi perangkat; beberapa ponsel secara otomatis memutuskan sambungan dari jaringan yang tidak memiliki internet. Di Android, ELRS Mobile mempertahankan lalu lintas datanya di jaringan Wi-Fi tersebut meskipun tanpa internet. Ketuk **Coba Lagi (Retry)**, atau masukkan alamat IP yang tertera pada ikon roda gigi (`10.0.0.1` di hotspot perangkat itu sendiri).

**Backpack saya tidak ditemukan.** Periksa apakah ponsel Anda telah terhubung ke jaringan Backpack itu sendiri (misalnya **ExpressLRS TX Backpack**, bukan **ExpressLRS TX**), dan pastikan Wi-Fi Backpack masih aktif. Jika waktunya habis (timeout), aktifkan kembali Wi-Fi seperti yang dijelaskan pada bagian [Mem-flash Backpack](#mem-flash-backpack).

**Saya tidak dapat mengunduh firmware.** Putuskan sambungan dari hotspot perangkat dan gunakan jaringan yang memiliki akses internet.

**Perangkat saya tidak merespons setelah gagal melakukan flash.** Tahan tombol **BOOT** saat menyambungkannya via kabel USB untuk masuk ke mode bootloader, lalu lakukan flash ulang menggunakan [ExpressLRS Web Flasher](https://expresslrs.org/flasher). Perangkat yang mendukung Wi-Fi juga dapat dipulihkan dengan menahan tombol BOOT selama 60 detik untuk mengaktifkan hotspot Wi-Fi. Layar **Bantuan & Dukungan (Help & Support)** di dalam aplikasi menyediakan langkah-langkah ini, FAQ, serta tautan ke Discord ExpressLRS.

**Profil saya hilang setelah melakukan pembaruan.** Melakukan pembaruan langsung dari v1.0.43 atau versi yang lebih lama ke v1.0.45 atau yang lebih baru tidak dapat memindahkan profil tersimpan, frasa binding, dan pengaturan Wi-Fi melintasi peningkatan penyimpanan tersebut. Aplikasi akan memberi tahu Anda sekali; silakan masukkan kembali data tersebut di menu Pengaturan.

---

Para pengembang dapat memverifikasi firmware yang dibangun oleh ELRS Mobile menggunakan [Alat Validasi Firmware](/firmware-validation).

<!-- source_hash: 10d9cc3f7808305916c3a6b90e645851 -->