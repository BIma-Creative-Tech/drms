# Isian Play Console — RR Teams

- **Tanggal:** 2026-12-29 · **Untuk:** pemilik akun Play Console (akun personal)
- Langkah dan urutan kerjanya ada di [`../runbooks/rilis-play.md`](../runbooks/rilis-play.md). Dokumen ini berisi
  teks dan jawaban yang tinggal disalin ke Console.
- Isi pertanyaan didasarkan pada pemberitahuan privasi (`docs/proyekkas/legal/pemberitahuan-privasi.md`) dan fitur
  APK 0.17.0. Tanda **[ISI]** berarti datanya harus Anda lengkapi.

## 1. Create app

| Kolom | Isi |
|---|---|
| App name | `RR Teams` |
| Default language | Indonesian – id-ID |
| App or game | App |
| Free or paid | Free |
| Declarations | Centang Developer Program Policies dan US export laws |

## 2. Store listing (Grow users → Store presence → Main store listing)

**App name** (maks. 30): `RR Teams`

**Short description** (maks. 80):

```
Pengajuan biaya, persetujuan, dan absensi untuk karyawan PT DRMS.
```

**Full description** (maks. 4000):

```
RR Teams adalah aplikasi internal karyawan PT Double Rezki Makmur Sejahtera (DRMS) dan PT dalam grupnya. Aplikasi ini hanya bisa dipakai dengan akun yang dibuat oleh Admin perusahaan; tidak ada pendaftaran akun dari aplikasi.

Yang bisa dilakukan:
• Pengajuan biaya proyek dan reimburse, lengkap dengan foto nota dari kamera atau galeri.
• Persetujuan berjenjang untuk PM, Direktur, dan Finance, langsung dari HP.
• Absen masuk dan pulang dengan selfie dan lokasi. Lokasi hanya diambil saat absen, tidak dilacak di luar itu.
• Laporan progress dan laporan service lapangan dengan foto sebelum dan sesudah.
• Antrian transfer, verifikasi nota, dan laporan kas untuk Finance.
• Bekerja saat offline: pengajuan dan laporan disimpan di HP lalu dikirim otomatis saat sinyal kembali.

Keamanan:
• Data dikirim terenkripsi dan data di HP dienkripsi.
• Akses dibatasi per peran dan per PT.
• HP yang hilang bisa dicabut aksesnya oleh Admin.

Butuh akun? Hubungi Admin di PT tempat Anda bekerja.
```

| Kolom | Isi |
|---|---|
| App icon | `play-icon-512.png` (folder ini) |
| Feature graphic | `play-feature-graphic-1024x500.png` (folder ini) |
| Phone screenshots | Minimal 2, maks. 8, rasio 9:16. **[ISI]** ambil dari APK **staging** dengan data contoh, jangan dari prod (nama dan nominal asli). Saran: Beranda, Buat pengajuan + foto nota, Persetujuan, Absen. |
| Category | Business |
| Tags | Business, Productivity (pilih yang tersedia) |
| Email | **[ISI]** email kontak developer, tampil publik |
| Website | `https://drms-kas.bimacreative.tech` |
| Phone | Kosongkan |

## 3. App content (Policy → App content)

### Privacy policy

```
https://drms-kas.bimacreative.tech/privasi
```

### Ads

**No, my app does not contain ads.**

### App access

Pilih **All or some functionality in my app is restricted** → Add instructions:

| Kolom | Isi |
|---|---|
| Name | `Akun reviewer` |
| Username | **[ISI]** akun reviewer, misalnya `playreview@bimacreative.tech` |
| Password | **[ISI]** |
| Any other information | teks di bawah |

```
RR Teams is an internal app for employees of PT DRMS. Accounts are created by the company admin; there is no sign-up.
1. Open the app and tap "Masuk".
2. Enter the username and password above. No OTP is required for this account.
3. The account belongs to a demo company with sample data. You can create an expense request (Pengajuan), attach a receipt photo, and check in on the Absensi screen (camera and location permission are asked only at that moment).
```

Akun reviewer harus dibuat dulu di Keycloak realm `drms`: tanpa 2FA, password tidak kedaluwarsa, hanya terhubung ke
PT dummy berisi data contoh.

### Content rating

Isi email kontak, lalu kategori **All Other App Types** (utilitas/produktivitas). Jawaban:

| Pertanyaan | Jawaban |
|---|---|
| Kekerasan, konten seksual, bahasa kasar, narkoba, alkohol, tembakau | No |
| Judi / simulasi judi | No |
| Users can interact or exchange content | **Yes**. Pengguna dalam satu PT melihat pengajuan, foto nota, dan laporan rekan |
| Shares user's current location with other users | **Yes**. PM dan Admin melihat lokasi absen anggota tim |
| Digital purchases | No |
| Unrestricted internet access / browser | No |

Hasil yang diharapkan: rating semua umur atau 3+, dengan keterangan "Users Interact" dan "Shares Location".

### Target audience and content

- Target age: **18 and over** saja.
- App appeals to children: **No**.

### News app

No.

### Data safety

Pertanyaan umum:

| Pertanyaan | Jawaban |
|---|---|
| Does your app collect or share any of the required user data types? | Yes |
| Is all of the user data collected by your app encrypted in transit? | Yes |
| Which of the following methods of account creation does your app support? | Pilih **My app does not allow users to create an account** (akun dibuat Admin; login dengan akun dari perusahaan) |
| Do you provide a way for users to request that their data is deleted? | Yes. Lewat kontak PIC Data Pribadi di `https://drms-kas.bimacreative.tech/privasi` (bagian 7–8) |

Jenis data. Untuk semua baris: **Collected = Yes, Shared = No, Processed ephemerally = No, tidak untuk iklan**.

| Kategori → jenis | Wajib atau opsional | Tujuan (centang) |
|---|---|---|
| Location → **Precise location** | Wajib (absensi) | App functionality, Fraud prevention/security |
| Personal info → **Name** | Wajib | App functionality, Account management |
| Personal info → **Email address** | Wajib | Account management |
| Personal info → **Phone number** | Wajib | Account management |
| Personal info → **User IDs** | Wajib | App functionality, Account management, Fraud prevention/security |
| Personal info → **Other info** (jabatan, tanda tangan) | Wajib | App functionality |
| Financial info → **Other financial info** (rekening bank, nominal pengajuan) | Wajib | App functionality |
| Photos and videos → **Photos** (selfie absen, nota, laporan) | Wajib | App functionality, Fraud prevention/security |
| Files and docs → **Files and docs** (lampiran, impor RAP Excel) | Opsional | App functionality |
| App activity → **Other user-generated content** (pengajuan, laporan) | Wajib | App functionality |
| App activity → **Other actions** (log audit) | Wajib | Fraud prevention/security |
| Device or other IDs → **Device or other IDs** | Wajib | Fraud prevention/security |

Yang **tidak** dicentang: Approximate location, Contacts, Messages, Audio, Health, Web browsing, App info and
performance (APK tidak memakai crash reporting atau analytics), Calendar.

### Government apps

No.

### Financial features

Pilih **My app doesn't provide any financial features**. RR Teams hanya mencatat pengajuan biaya internal
perusahaan. Transfer dilakukan Finance di luar aplikasi, dan aplikasi tidak memindahkan uang.

### Health apps

No.

### Advertising ID

**No**. APK tidak memakai Advertising ID (tidak ada SDK iklan atau analytics).

## 4. Catatan rilis Play (maks. 500 karakter, id-ID)

Untuk rilis pertama 0.17.0 di closed test:

```
<id-ID>
Rilis pertama RR Teams di Google Play.
• Pengajuan biaya, persetujuan, absensi, dan laporan lapangan seperti versi dari halaman unduh.
• Pembaruan berikutnya datang lewat Google Play.
• Daftar izin dirapikan: izin mikrofon dan penyimpanan yang tidak dipakai sudah dihapus.
</id-ID>
```

## 5. Closed test (wajib untuk akun personal)

| Kolom | Isi |
|---|---|
| Track name | `Uji internal DRMS` |
| Countries | Indonesia |
| Testers | **[ISI]** minimal 12 email Google karyawan (atau satu Google Group), tetap ikut selama 14 hari berturut-turut |
| Feedback URL / email | **[ISI]** email PIC |

Setelah 14 hari: Dashboard → **Apply for production**. Isi kuesioner dengan jujur: tester adalah karyawan DRMS dari
beberapa peran (Staff, PM, Finance, Direktur), dan yang diuji adalah pengajuan, persetujuan, absensi, offline sync,
serta update dari versi `/unduh` ke versi Play.
