# Panduan

## Tahap 1: Menyimpan Cache Firmware
1. **Sambungkan ke Internet:** Pastikan ponsel Anda terhubung ke internet (misalnya, wifi rumah atau jaringan seluler).
2. **Buka Firmware Manager:** Navigasikan ke Firmware Manager di dalam aplikasi.
3. **Unduh Rilis:** Ketuk ikon unduh di sebelah rilis ExpressLRS yang Anda inginkan. Ini akan menyimpan cache target firmware yang diperlukan dan definisi perangkat keras secara aman di ponsel Anda untuk penggunaan 100% offline.
4. **Firmware Backpack:** Untuk mem-flash Backpack, buka tab **Backpack** di Firmware Manager dan unduh rilis Backpack dengan cara yang sama.

## Tahap 2: Menghubungkan ke Perangkat Anda
1. **Nyalakan Perangkat:** Nyalakan ExpressLRS Receiver (RX) atau Transmitter (TX) Anda.
2. **Tunggu Hotspot:** Tunggu perangkat masuk ke Mode Hotspot Wi-Fi (ditunjukkan oleh LED yang berkedip cepat).
3. **Hubungkan ke Hotspot:** Sambungkan Wi-Fi ponsel Anda ke jaringan `ExpressLRS RX` atau `ExpressLRS TX` menggunakan kata sandi `expresslrs`.
* **Catatan:** ELRS Mobile secara native menangani perutean paksa, memastikan ponsel Anda tidak diam-diam beralih kembali ke 5G/LTE.

## Tahap 3: Mem-flash Firmware
1. **Navigasikan ke Flash Device:** Dari Dashboard utama, pilih **Flash Device**.
2. **Pemilihan Target:** Gunakan dropdown bertingkat untuk memilih vendor dan target perangkat keras tertentu.
3. **Pemilihan Versi:** Pilih versi firmware yang tersedia dari repositori offline Anda.
4. **Konfigurasi & Profil:** Pilih atau buat **Flashing Profile** (misalnya, "My Quads", "Race Spec") untuk memuat kredensial kustom Anda. Aplikasi ini mempertahankan Wi-Fi SSID, Wi-Fi Password, Binding Phrase, Regulatory Domain, dan interval Auto-On di dalam profil bernama ini sehingga Anda tidak perlu memasukkannya kembali saat beralih di antara pengaturan yang berbeda.
5. **Build & Flash:** Ketuk **FLASH**. Sistem menambal file biner dengan kredensial lokal Anda dan mengunggahnya.
* **Penting:** Selalu tunggu konfirmasi sukses dan LED perangkat mulai berkedip kembali sebelum mencabut kabel!

## Mem-flash Backpack
1. **Unduh Firmware Backpack:** Saat online, unduh rilis Backpack (1.5.0 atau lebih baru) dari tab **Backpack** di Firmware Manager.
2. **Mulai Wi-Fi Backpack:** Setiap jenis Backpack memulai hotspot-nya secara berbeda. Pada layar Flash, beralihlah ke **Backpack**, pilih **Backpack Type** Anda, dan ketuk **How do I connect to my Backpack?** untuk melihat langkah-langkahnya.
3. **Gabung ke Hotspot Backpack:** Hubungkan ponsel Anda ke jaringan Backpack itu sendiri (misalnya `ExpressLRS TX Backpack`) dengan kata sandi `expresslrs`. Aplikasi akan menemukan Backpack dan mengalihkan layar Flash ke mode Backpack.
4. **Pilih Target dan Versi:** Pilih vendor dan produk dari Backpack Anda, serta versi Backpack yang telah diunduh.
5. **Flash:** Ketuk **FLASH**. Binding phrase, jaringan Wi-Fi dan kata sandi, serta interval auto-on Wi-Fi dari profil aktif akan dimasukkan ke dalam firmware Backpack, seperti yang dilakukan oleh ExpressLRS Web Flasher.

---

# FAQ

## Apakah saya memerlukan koneksi internet atau layanan seluler untuk mem-flash firmware?
Tidak. ELRS Mobile dilengkapi fitur **100% Offline Flashing**. Selama Anda sebelumnya telah mengunduh versi firmware melalui Firmware Manager saat terhubung ke Wi-Fi rumah, aplikasi dapat merakit dan mem-flash firmware secara dinamis sepenuhnya secara offline.

## Bisakah saya mem-flash ExpressLRS Backpack dengan ELRS Mobile?
Ya. ELRS Mobile mem-flash keempat jenis Backpack melalui Wi-Fi: **TX Backpacks** (terintegrasi di banyak radio dan modul TX), **VRx Backpacks** (goggles dan penerima video, seperti HDZero Goggles), **Timer Backpacks** (pengatur waktu balapan RotorHazard) dan **AAT Backpacks** (pelacak antena). Rilis Backpack dari versi 1.5.0 ke atas didukung, dan seperti firmware receiver, mereka dapat diunduh di rumah dan di-flash secara offline di lapangan.

## Bagaimana cara memasukkan Backpack saya ke mode Wi-Fi?
Setiap Backpack terhubung ke hotspot-nya sendiri dengan kata sandi `expresslrs`:
* **TX Backpack:** Di dalam skrip Lua ExpressLRS pada radio Anda, buka **WiFi Connectivity** dan pilih **Enable Backpack WiFi**. Bergabunglah ke `ExpressLRS TX Backpack`.
* **VRx Backpack:** Dengan goggles atau penerima video menyala dan terikat (bound) ke TX Anda, buka **WiFi Connectivity** di skrip Lua dan pilih **Enable VRx WiFi**. Bergabunglah ke `ExpressLRS VRx Backpack`.
* **Timer Backpack:** Di RotorHazard, buka pengaturan plugin ExpressLRS Backpack dan pilih **Start Backpack WiFi**. Bergabunglah ke `ExpressLRS Timer Backpack`.
* **AAT Backpack:** Tekan tombol pada AAT Backpack sekali, hingga layarnya menampilkan "Wifi mode". Bergabunglah ke `ExpressLRS AAT Backpack`.

**Catatan:** Untuk TX Backpack, jangan bergabung ke `ExpressLRS TX`. Jaringan tersebut milik transmitter itu sendiri, dan tidak dapat memperbarui Backpack.

## Aplikasi mengatakan perangkat saya bukan Backpack (atau bukan receiver/transmitter).
Backpack adalah chip Wi-Fi terpisah dengan firmwarenya sendiri. Firmware Backpack akan membuat receiver atau transmitter tidak dapat digunakan, dan firmware receiver/transmitter akan melakukan hal yang sama pada Backpack, sehingga aplikasi menolak mengirimkan keduanya ke perangkat yang salah. Aplikasi ini juga memeriksa apakah firmware tersebut sesuai dengan jenis Backpack yang terhubung. Pastikan ponsel Anda terhubung ke hotspot yang benar, dan tombol **RX/TX | Backpack** serta Backpack Type cocok dengan perangkat yang sedang Anda flash.

## Backpack saya melaporkan nama target yang tidak dikenali oleh aplikasi.
Banyak Backpack yang masih menggunakan firmware pabrik melaporkan nama target mereka sendiri, jadi ini biasa terjadi pada flash pertama. Aplikasi meminta Anda untuk mengonfirmasi alih-alih memblokir proses flash. Periksa apakah vendor dan produk yang Anda pilih adalah perangkat keras yang sebenarnya, lalu lanjutkan.

## Apa itu Flashing Profiles dan bagaimana cara menggunakannya?
Flashing Profiles memungkinkan Anda untuk menyimpan dan beralih di antara beberapa konfigurasi flashing (misalnya, "My Quads", "Stock / Factory Reset", "Race Spec"). Setiap profil menyimpan binding phrase, Wi-Fi SSID, Wi-Fi password, regulatory domains, dan interval auto-on Wi-Fi secara aman.

Cara menggunakannya:
1. Ketuk ikon **+** (Tambah) di sebelah dropdown "Flashing Profile" pada kartu **Configuration Options**.
2. Beri nama profil baru Anda dan sesuaikan pengaturan. Perubahan disimpan secara otomatis dan instan.
3. Pilih profil apa pun dari dropdown untuk secara otomatis menukar semua parameter.
4. Untuk menghapus profil, pilih profil tersebut dan ketuk ikon tempat sampah/hapus (harus memiliki setidaknya dua profil untuk menghapus salah satunya).

## Saya mendapatkan error "Not enough space" saat mem-flash ESP8285 receiver saya.
Chip ESP8285 (seperti yang ditemukan pada banyak board AIO) hanya memiliki total penyimpanan fisik 1MB. Melakukan pembaruan langsung ke rilis mayor (seperti dari 3.x ke 4.x) melalui Wi-Fi dapat kehabisan ruang dual-partisi karena file yang masuk terlalu besar untuk diekstrak berdampingan dengan firmware yang sedang berjalan.

**Cara memperbaiki:** Pertama, flash receiver Anda ke versi intermediet (seperti **3.6.3**). Setelah menjalankan firmware 3.6.3 yang lebih ringan, Anda akan memiliki cukup ruang partisi untuk berhasil mem-flash ke target 4.0 yang Anda inginkan. Sebagai alternatif, aktifkan **Expert Mode** di Pengaturan, simpan file biner yang telah di-build secara lokal, dan flash secara manual melalui koneksi kabel Betaflight Passthrough.

## Di mana saya dapat menemukan skrip Lua ExpressLRS untuk radio saya?
ELRS Mobile dilengkapi dengan skrip Lua universal yang tidak bergantung pada versi! Untuk mendapatkannya:
1. Buka **Settings** dan aktifkan **Expert Mode**.
2. Ketuk **Export ELRS Lua Script**.
3. Ini akan menyimpan `elrs.lua` langsung ke penyimpanan lokal ponsel Anda. Nyalakan radio Anda dan colokkan ke ponsel Anda via USB, pastikan untuk memilih mode "USB Storage" pada radio Anda dan transfer file ke folder `SCRIPTS/TOOLS` menggunakan pengelola file ponsel Anda.

**Note:** Anda perlu menghapus versi sebelumnya dari skrip elrs.lua (misalnya elrs_v2.lua, elrs_v3.lua, dll) dari kartu SD radio Anda sebelum menggunakan skrip baru.

## Bagaimana jika proses flash gagal dan perangkat saya tidak merespons?
Jika perangkat Anda tidak merespons setelah proses flash yang gagal, Anda dapat memulihkannya dengan mudah:
1. Tahan tombol BOOT pada perangkat saat mencolokkannya via USB untuk masuk ke mode bootloader.
2. Gunakan komputer dan ELRS Web Flasher untuk mem-flash ulang perangkat melalui koneksi kabel USB/UART.
3. Untuk perangkat yang mendukung Wi-Fi, Anda juga dapat menahan tombol BOOT.

**Catatan:** Terdapat tautan video di Tab Resources yang menunjukkan cara melakukan ini.

## Bisakah saya menyimpan file firmware ke ponsel saya tanpa mem-flash-nya?
Ya. Dengan masuk ke **Settings** dan mengaktifkan **Expert Mode**, Anda membuka kemampuan untuk menyimpan file biner firmware yang telah dirakit langsung ke penyimpanan lokal perangkat seluler Anda alih-alih langsung mem-flash-nya secara Over-The-Air (OTA).

Ini sangat berguna jika Anda ingin mem-flash perangkat secara manual menggunakan programmer perangkat keras khusus (seperti adapter STLink atau FTDI).

## Saya mendapatkan error "Target Mismatch". Apa yang harus saya lakukan?
Error target mismatch terjadi ketika target perangkat keras yang Anda pilih di aplikasi tidak cocok dengan target firmware yang sedang berjalan di perangkat.

Untuk mencegah kerusakan yang tidak disengaja, aplikasi akan memperingatkan Anda jika ketidakcocokan terdeteksi. Namun, jika Anda yakin bahwa target yang dipilih sudah benar (misalnya, jika Anda mengonversi perangkat ke varian firmware yang berbeda atau memperbaiki flash yang salah sebelumnya), Anda dapat mengetuk **FORCE FLASH** pada dialog mismatch untuk mengabaikan pemeriksaan tersebut dan melanjutkan proses flash.

<!-- source_hash: b979e04d58b9307fc2389f7a85824aee -->