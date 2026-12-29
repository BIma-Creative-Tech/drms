# Riset: menerbitkan APK DRMS (RR Teams) di Google Play

- **Tanggal:** 2026-12-29 · **Keputusan yang dicari:** lewat jalur dan akun Play mana APK prod diterbitkan, dan apa yang harus diubah di build sebelum upload pertama.
- **Dasar:** kode `main` bea959b0 (APK 0.16.2), APK prod 0.16.2 yang sudah dirilis, dan halaman resmi Google Play/Android yang dibaca 29-12-2026. Halaman Play Help tidak mencantumkan tanggal revisi.

## Keputusan (user, 29-12-2026)

Upload memakai **akun Play Console personal**, bukan akun organisasi. Jalurnya tetap pilihan A (publik + login wall), dengan tambahan:

- **Closed test dulu:** minimal 12 tester yang tetap opt-in selama 14 hari berturut-turut, baru boleh "Apply for production". Tester diambil dari karyawan DRMS (butuh akun Google masing-masing, didaftarkan lewat email atau Google Group).
- **Verifikasi identitas** pemilik akun (KTP) dan verifikasi HP Android di Console sebelum bisa publish.
- **Nama developer di listing** adalah nama pemilik akun personal, bukan PT DRMS. Email kontak developer tampil publik.
- **Bisa dipindah nanti:** app bisa di-transfer ke akun organisasi DRMS kalau D-U-N-S sudah ada. Package name dan signing key ikut pindah, user tidak perlu install ulang. Riwayat track test tidak ikut.
- Pilihan B (Managed Google Play) gugur untuk sekarang.

## Rekomendasi awal (keyakinan: sedang-tinggi)

Terbitkan sebagai **app publik di track production, dengan login wall**, dari **akun Play Console organisasi**. Pakai **kunci prod yang sekarang sebagai app signing key** (upload lewat PEPK) dan buat upload key baru. Sebelum upload pertama, siapkan satu rilis APK (0.17.0) yang berisi:

1. Job CI baru `flutter build appbundle --flavor prod` → AAB, dengan **versionCode ≥ 10000** (misalnya 10000 + run number).
2. Mode build "Play" yang **mematikan link unduh APK** di layar update dan banner, lalu menggantinya dengan Play In-App Updates atau link ke listing Play.
3. Hapus izin hasil merge plugin yang tidak dipakai: `RECORD_AUDIO` dan `READ_EXTERNAL_STORAGE` (tambahkan `maxSdkVersion` atau `tools:node="remove"`).
4. Satu akun uji khusus reviewer di Keycloak, tanpa 2FA dan tanpa password kedaluwarsa, berisi data dummy.

Jalur sideload `/unduh` tetap jalan selama masa transisi. Karena sertifikatnya sama, HP yang sudah terpasang bisa langsung di-update dari Play tanpa uninstall.

## Alasan

**Fakta**
- Rilis baru di Play wajib berupa AAB, dan AAB wajib memakai Play App Signing. Kunci sendiri boleh diupload lewat "Export and upload" (PEPK). [app-bundle FAQ](https://developer.android.com/guide/app-bundle/faq), [app-signing](https://developer.android.com/studio/publish/app-signing)
- Android hanya meng-update app bila sertifikatnya sama. Sertifikat prod kita (`E3:09:…:02:53`, CN=ProyekKas, berlaku sampai 2051) sudah tercantum di `assetlinks.json`. Kalau Google membuat kunci baru, HP sideload harus uninstall (antrian offline hilang) dan `assetlinks.json` harus ditambah sertifikat baru. Syarat Play "berlaku sampai setelah 2033-10-22" terpenuhi. [app-signing](https://developer.android.com/studio/publish/app-signing)
- **versionCode** APK prod 0.16.2: arm64 = 2305, armeabi-v7a = 1305, x86_64 = 4305. Flutter menambahkan 1000×ABI saat `--split-per-abi`, dan run number-nya 305. AAB dengan `--build-number` = run number akan bernilai ±306, lebih kecil dari versi yang sudah terpasang, sehingga Play tidak bisa meng-update HP tersebut. Batas atasnya 2.100.000.000. [versioning](https://developer.android.com/studio/publish/versioning), [Flutter Android](https://docs.flutter.dev/deployment/android)
- Kutipan kebijakan: *"An app distributed via Google Play may not modify, replace, or update itself using any method other than Google Play's update mechanism."* Layar update kita saat ini menautkan ke `/unduh/proyekkas.apk` (`update_required_screen.dart`). [Device and Network Abuse](https://support.google.com/googleplay/android-developer/answer/9888379)
- Akun **personal** yang dibuat setelah 13-11-2023 wajib closed test dengan minimal 12 tester selama 14 hari sebelum boleh ke production. Halaman itu sama sekali tidak menyebut akun organisasi. Akun organisasi wajib punya D-U-N-S, yang prosesnya bisa sampai 28 hari. Biaya registrasi US$25, sekali bayar. [14151465](https://support.google.com/googleplay/android-developer/answer/14151465), [13634885](https://support.google.com/googleplay/android-developer/answer/13634885)
- App yang login-nya dibatasi wajib menyertakan kredensial uji di App content → App access. Kredensial harus selalu berfungsi, dan OTP yang tidak bisa dilewati bisa membuat app ditolak. [15748846](https://support.google.com/googleplay/android-developer/answer/15748846)
- App publik wajib mengisi Data safety (lokasi presisi, foto, nama/email, ID perangkat, nominal biaya), Financial features declaration (kemungkinan "tidak ada fitur keuangan"), dan link privacy policy di Console maupun di dalam app. Halaman `/privasi` dan layar pemberitahuan privasi di APK sudah ada. Kewajiban fitur hapus akun hanya berlaku bila app *"enables account creation"*. Akun DRMS dibuat Admin, tapi pertanyaan Data deletion di Data safety tetap harus dijawab. [10787469](https://support.google.com/googleplay/android-developer/answer/10787469), [13327111](https://support.google.com/googleplay/android-developer/answer/13327111), [10144311](https://support.google.com/googleplay/android-developer/answer/10144311)
- Target API 36 wajib sejak 31-08-2026 dan APK kita sudah `targetSdk=36`. Dukungan 16 KB wajib untuk update mulai 01-02-2027, dan semua `.so` arm64 kita sudah align 16 KB/64 KB. [11926878](https://support.google.com/googleplay/android-developer/answer/11926878), [page-sizes](https://developer.android.com/guide/practices/page-sizes)
- Verifikasi developer Android berlaku di Indonesia sejak 30-09-2026 untuk instalasi dari toko resmi. Sideload belum terkena, tetapi akan diperluas secara global pada 2027. App yang dibuat di Play Console otomatis terdaftar package name-nya, jadi Play juga mengamankan jalur `/unduh` untuk 2027. [developer-verification FAQ](https://developer.android.com/developer-verification/guides/faq.md.txt)

**Pendapat**
- Private app (Managed Google Play) adalah jalur yang paling "benar" untuk app karyawan. Tapi jalur ini butuh klien punya Organization ID (Workspace atau EMM), dan app-nya tidak bisa dipindah ke akun lain. Ini terlalu banyak syarat dari sisi klien untuk kebutuhan sekarang.

## Pilihan yang dibandingkan

| Kriteria | A. Publik + login wall (rekomendasi) | B. Private app (Managed Google Play) | C. Track internal testing permanen | D. Tetap sideload saja |
|---|---|---|---|---|
| Syarat di sisi klien | Tidak ada | Workspace/EMM + Organization ID | Daftar email Google tiap karyawan | Tidak ada |
| Review kebijakan | Penuh, bisa sampai 7 hari | Tidak dijelaskan Google | Mungkin tanpa review | Tidak ada |
| Data safety / Financial | Wajib | Dikecualikan | Dikecualikan | – |
| Batas user | Tidak ada | Tidak ada | 100 tester | Tidak ada |
| Pindah akun nanti | Bisa (transfer) | Tidak bisa | Track test tidak ikut pindah | – |
| Update otomatis, aman untuk verifikasi 2027 | Ya | Ya | Ya | Tidak; perlu registrasi package |
| Karyawan bisa menemukan sendiri di Play | Ya, lewat pencarian | Hanya di HP terkelola | Hanya lewat link | Lewat `/unduh` |

## Yang bisa mengubah rekomendasi ini

- Klien ternyata sudah memakai Google Workspace atau MDM → pilihan B jadi lebih murah dan lebih tertutup.
- Klien tidak mau nama app dan PT terlihat publik di Play → pilih B atau C.
- Akun yang tersedia hanya akun personal → harus closed test 12 tester × 14 hari dulu. Karyawan DRMS bisa dipakai sebagai tester.
- Reviewer menolak karena fungsi app tidak bisa dicoba tanpa data → siapkan PT dummy di production, atau sertakan video demo di instruksi App access.

## Belum diketahui

| Pertanyaan | Cara mencari tahu |
|---|---|
| Akun personal milik siapa, dan apakah klien setuju nama itu tampil sebagai developer? | Tanya user |
| Siapa 12+ tester closed test, dan apakah semuanya punya akun Google | Daftar dari Admin DRMS |
| Domain `drms.co.id` milik klien? (ADR 0010: package masih usulan) | Tanya klien. Package name tidak bisa diganti setelah upload pertama |
| Apakah app internal karyawan wajib daftar PSE Lingkup Privat? Permenkominfo 5/2020 tidak menyebut pengecualian | Helpdesk Komdigi atau konsultan hukum klien. Google Play terbukti tidak meminta nomor PSE |
| Apakah nama "RR Teams" bentrok dengan merek atau app lain di Play | Cari di Play Store dan PDKI sebelum membuat listing |
| Aset listing: ikon 512 px, feature graphic 1024×500, minimal 2 screenshot, deskripsi | Disiapkan bersama tim; screenshot dari staging |

Langkah berikutnya: rancang rilis 0.17.0 (job AAB, versionCode ≥ 10000, mode build Play, pembersihan izin, akun reviewer), upload ke closed test, lalu 14 hari uji dengan 12+ tester sebelum production.
