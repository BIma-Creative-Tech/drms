# Runbook — Menerbitkan RR Teams di Google Play

- **Status:** berlaku mulai APK 0.17.0 · **Tanggal:** 2026-12-29
- **Keputusan:** akun Play Console **personal** (user 2026-12-29), app publik dengan login wall. Dasar dan
  perbandingan pilihan: [`../../research/2026-12-29-apk-google-play.md`](../../research/2026-12-29-apk-google-play.md).
- **Pembaca:** pemilik akun Play Console (bagian A, C, D), pemegang kunci prod (bagian B), Admin DRMS (daftar tester
  dan akun reviewer).
- Jalur `/unduh` ([`rilis-apk.md`](rilis-apk.md)) tetap berjalan. Satu tag `mobile-vX.Y.Z` menghasilkan dua-duanya:
  APK untuk `/unduh` dan AAB untuk Play.

## Cara kerja (ringkas)

- Job CI `release-prod` (`.github/workflows/mobile.yml`) membangun AAB flavor prod dengan
  `PK_DISTRIBUTION=play`. Di build ini layar "Perbarui aplikasi" dan lembar "Versi baru tersedia" **tidak** menampilkan
  link APK. Isinya tombol **Buka Google Play**, karena kebijakan Play melarang app memperbarui dirinya di luar Play.
- **versionCode AAB = 10000 + nomor run CI.** APK `/unduh` dari run yang sama bernilai 1000/2000/4000 + nomor run,
  jadi AAB selalu lebih tinggi. Akibatnya:
  - HP yang memasang APK dari `/unduh` bisa pindah ke versi Play tanpa uninstall (sertifikat sama, versionCode lebih
    tinggi), jadi antrian offline tidak hilang.
  - Sebaliknya, HP yang sudah memasang versi Play **tidak bisa** memasang APK dari `/unduh` (dianggap downgrade).
    Pengguna Play memperbarui lewat Play saja.
- AAB ditandatangani **kunci prod yang sama** dengan APK (sertifikat `E3:09:…:02:53`). Kunci ini didaftarkan sekali
  sebagai *app signing key* Play (bagian B). Selama belum ada upload key terpisah, kunci ini juga berfungsi sebagai
  upload key.
- AAB ada di artefak CI `proyekkas-prod-play-aab` (90 hari) dan di GitHub Release tag (`ProyekKas-X.Y.Z-play.aab`).
  Upload ke Play dilakukan **manual** lewat Play Console.

## A. Persiapan akun (sekali)

1. Daftar Play Console dengan akun Google pemilik, jenis **Personal**, bayar US$25.
2. Selesaikan verifikasi identitas (KTP) dan verifikasi HP Android di Console. Tanpa ini app tidak bisa dipublish.
3. **Create app:** nama `RR Teams`, bahasa default Indonesia, jenis App, Gratis. Package name terkunci ke
   `id.co.drms.proyekkas` saat AAB pertama diupload dan tidak bisa diganti.
4. Nama developer yang tampil di listing adalah nama pemilik akun personal, dan email developer tampil publik. Pastikan
   klien sudah setuju.

## B. Daftarkan kunci prod sebagai app signing key (sekali, pemegang kunci)

Lakukan **sebelum** upload AAB pertama. Kalau langkah ini terlewat, Google membuat kunci baru. HP yang sekarang
memakai APK `/unduh` lalu harus uninstall dulu untuk pindah ke Play, dan `assetlinks.json` harus ditambah sertifikat
baru.

1. Play Console → app → **Test and release → Setup → App signing** → pilih kunci sendiri:
   **Export and upload a key from Java keystore**. Unduh `pepk.jar` dan `encryption_public_key.pem`.
2. Di laptop pemegang kunci (keystore tidak pernah diletakkan di VPS atau repo):

   ```bash
   java -jar pepk.jar --keystore=proyekkas-prod.jks --alias=<alias> \
     --output=pepk-output.zip --include-cert --rsa-aes-encryption \
     --encryption-key-path=encryption_public_key.pem
   ```

3. Upload `pepk-output.zip`. Cek bahwa **App signing key certificate SHA-256** di halaman itu sama dengan
   `E3:09:A8:92:AE:7F:EB:C2:62:98:EA:4E:60:3F:6A:38:50:86:E5:AA:FF:47:9B:4F:A9:1D:70:18:01:17:02:53`.
4. Hapus `pepk-output.zip` dan `pepk.jar` dari laptop.
5. Upload key terpisah (opsional, lebih aman): buat keystore baru, daftarkan sertifikatnya di halaman yang sama, lalu
   simpan sebagai secret environment `android-release-prod` dan ubah step AAB agar memakainya. Ini belum dikerjakan.

## C. Isi App content (sekali, sebelum review pertama)

Teks siap salin untuk Store listing, App content, Data safety, dan catatan rilis ada di
[`../play/isian-play-console.md`](../play/isian-play-console.md), beserta ikon 512 px dan feature graphic.

| Bagian | Isi |
|---|---|
| Privacy policy | `https://drms-kas.bimacreative.tech/privasi` |
| App access | "All or some functionality is restricted". Isi username dan password akun reviewer (lihat di bawah) plus instruksi singkat: "Login dengan akun di bawah. Aplikasi internal karyawan PT DRMS; akun dibuat oleh Admin." |
| Ads | Tidak ada iklan |
| Content rating | Kuesioner IARC, kategori utilitas/produktivitas, tanpa konten sensitif |
| Target audience | 18+ |
| Data safety | Draf di bawah. Cek ulang dengan fitur yang ada saat submit |
| Financial features | Tidak menyediakan layanan keuangan untuk publik (pencatatan biaya internal perusahaan) |
| Government / News / Health | Bukan |

**Akun reviewer** (Admin DRMS, di realm Keycloak `drms`): satu user khusus, misalnya `playreview@bimacreative.tech`,
tanpa 2FA, password tidak kedaluwarsa, hanya terhubung ke PT dummy berisi data contoh. Jangan pakai akun karyawan
asli. Kalau password akun ini berubah, perbarui di App access, karena kredensial yang gagal membuat rilis ditolak.

**Draf Data safety** (semua data dikirim lewat HTTPS, tidak dibagikan ke pihak ketiga, tidak untuk iklan):

| Jenis data | Dikumpulkan | Wajib | Tujuan |
|---|---|---|---|
| Lokasi persis | Ya, hanya saat absen masuk/pulang | Wajib untuk absensi | App functionality |
| Foto | Ya (nota, laporan service, absensi) | Wajib untuk fitur terkait | App functionality |
| Nama, email, ID pengguna | Ya | Wajib | Account management |
| Info keuangan lain (nominal pengajuan biaya, rekening tujuan) | Ya | Wajib | App functionality |
| ID perangkat | Ya (registrasi perangkat) | Wajib | Security, fraud prevention |

Penghapusan data: akun dibuat dan dihapus oleh Admin perusahaan, bukan oleh pengguna. Jawab sesuai itu.

## D. Rilis per versi

1. Tag `mobile-vX.Y.Z` hijau (sama dengan [`rilis-apk.md`](rilis-apk.md)). Ringkasan job mencatat versionCode AAB.
2. Ambil AAB:

   ```bash
   gh release download mobile-vX.Y.Z -R BIma-Creative-Tech/drms -p 'ProyekKas-*-play.aab'
   ```

3. Play Console → track yang dituju → **Create new release** → upload AAB. Catatan rilis: salin butir dari
   `docs/release-notes/apk/X.Y.Z.md`. Batas Play 500 karakter per bahasa, jadi ringkas kalau perlu.
4. Review Google bisa sampai 7 hari. Jangan menaikkan **Versi APK minimum** di Pengaturan web sebelum versi itu lolos
   review dan rollout Play sudah 100%. Kalau dinaikkan lebih dulu, pengguna Play terkunci di layar "Perbarui aplikasi"
   sementara Play belum punya versinya.

## E. Closed test wajib (akun personal, sekali)

Akun personal baru wajib menjalankan closed test sebelum boleh ke production:

1. Track **Closed testing** → buat track, tambahkan tester lewat daftar email atau Google Group. Minimal **12 tester**
   dengan akun Google, misalnya karyawan DRMS dari beberapa peran.
2. Bagikan link opt-in. Tester harus menekan "Become a tester" lalu memasang app dari Play.
3. Tester harus tetap opt-in selama **14 hari berturut-turut**. Tester yang keluar di tengah jalan tidak dihitung.
4. Setelah itu muncul **Apply for production** di Dashboard. Jawab kuesioner (siapa tester, apa yang diuji, umpan
   balik), lalu tunggu persetujuan.
5. Selama closed test, cek hal berikut di HP tester:
   - Sertifikat sama: HP yang sudah memasang dari `/unduh` bisa memasang versi Play tanpa uninstall, dan login serta
     draft offline masih ada.
   - Layar update menampilkan tombol **Buka Google Play**, bukan link APK.
   - Login (App Link `https://drms-kas.bimacreative.tech/app/callback`) berjalan pada versi Play.

## Pindah ke akun organisasi nanti

App bisa di-transfer ke akun Play organisasi milik PT DRMS (butuh D-U-N-S) lewat permintaan transfer di Play
Console. Package name, signing key, dan pengguna ikut pindah, jadi tidak perlu install ulang. Riwayat track test
tidak ikut pindah.
