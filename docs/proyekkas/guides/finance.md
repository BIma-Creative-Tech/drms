# Panduan Finance

Tugas Anda di ProyekKas: **verifikasi nota Reimburse**, **mencatat
transfer**, **verifikasi LPJ** dan penyelesaian selisih, **kas masuk/keluar manual**, **void**, **tutup buku**, dan
**laporan**, serta Approval pengajuan **alur lama** dan **Addendum RAB**. Sejak 10 Okt 2026 (ADR 0021) pengajuan baru
disetujui **PM project lalu Direktur**; Finance **tidak lagi menyetujui** — Anda menerima pengajuan yang sudah disetujui
Direktur untuk diverifikasi notanya (Reimburse) dan ditransfer. Sebagian besar di **web**; APK untuk persetujuan cepat. Baca juga [Hal umum](README.md#hal-umum-untuk-semua-peran).

Modul web (layar modul `/admin`): **Persetujuan** (Persetujuan · Antrian Transfer · Verifikasi LPJ) · **Keuangan** (Pengajuan · Kas · Transfer & LPJ · Tutup buku) · **Laporan** · **Sistem** (Audit Log) · **Dashboard** · …
Badge merah di menu = jumlah pekerjaan menunggu.
Tombol **+ Buat** di bar atas (pintasan **Alt+N**) langsung membuka: Pengajuan baru, **Pembayaran vendor** (Jenis penerima sudah Vendor), **Kas masuk**, **Kas keluar** dan Vendor baru.

![TODO screenshot: Beranda web Finance](img/finance-beranda.png)

### Bila Anda Finance di lebih dari satu PT

- Pilih PT lewat tombol PT di bar atas (**Semua PT** / **PT: …**, lihat [Hal umum](README.md#hal-umum-untuk-semua-peran)).
  Antrian hanya berisi PT tempat Anda Finance/Direktur.
- Bila lebih dari satu PT tampil: **Persetujuan**, **Antrian Transfer** dan **Verifikasi LPJ** punya kolom/tanda
  **PT** di tiap baris dan tulisan **Menampilkan PT: …** di atas tabel.
- **Dashboard Finance:** angka besar = gabungan PT tempat Anda Finance; di bawahnya rincian per PT (saldo kas,
  antrian transfer jumlah · nominal, menunggu verifikasi LPJ/nota, tutup buku terakhir). Nama akun kas diberi awalan
  `[KODE PT]`.
- Satu transaksi (transfer, kas, tutup buku) selalu milik **satu** PT; pilihan akun kas hanya berisi akun PT itu.

## 1. Approval pengajuan (alur lama) — dan alur baru tanpa Approval Finance

**Alur baru (pengajuan yang diajukan setelah Admin mengubah aturan approval PT):** Staff → **PM project** →
**Direktur** → **Disetujui**. Anda diberi tahu setelah Direktur menyetujui: Pengajuan Baru → "Antri transfer: …" (lihat
§3), Reimburse → "Verifikasi nota: …" (lihat §2, verifikasi nota bukan approval). Tidak ada tombol Setujui untuk
Finance pada pengajuan ini. Bila Anda membuat pengajuan atas nama karyawan, pengajuan tetap melewati PM project dan
Direktur.

**Pengajuan Direktur sendiri (sejak 11 Okt 2026, ADR 0024):** langsung masuk **Antrian Transfer** (Reimburse: verifikasi
nota) **tanpa persetujuan**, ditandai **"Tanpa persetujuan (Direktur)"** di antrian (web + APK) dan "Tanpa persetujuan —
pengajuan Direktur (kebijakan PT)" di detail, PDF dan Rekap Pengajuan (kolom **Persetujuan**). **Anda satu-satunya
pemeriksa sebelum uang keluar**: periksa rekening (terverifikasi?), flag/selisih nota dan saldo seperti biasa.
Kekurangan LPJ pengajuan seperti ini disetujui otomatis saat Anda memintanya (tercatat di Audit Log). Pengajuan
Direktur yang dibuat Admin/Finance atas namanya ditolak saat dikirim — minta Direktur mengajukan sendiri.

**Alur lama (pengajuan yang sudah diajukan sebelum aturan diubah — tetap selesai dengan alur lama):**
**Direktur** menyetujui dulu ("Diketahui"), baru pengajuan masuk ke Anda untuk **Approval**.

- **Web:** **Persetujuan** → periksa Jenis, Grand total, **Dampak anggaran** (merah = anggaran project sesudah
  disetujui > 85%), **Flag** → **Setujui** / **Tolak** langsung di baris, atau klik baris untuk membuka halaman
  detail (tiap baris item dengan foto nota — klik untuk ukuran penuh —, total nota & selisih per baris, flag per
  baris; **Setujui** / **Tolak** di bar aksi atas) — **Tolak**: alasan wajib, minimal 3 huruf (alasan yang terlalu
  pendek langsung ditolak dengan pesan "Alasan wajib diisi, minimal 3 karakter.").
- Angka **Flag** = flag **terbuka** (peringatan + info). Angka inilah yang tersimpan bersama keputusan Anda; flag
  yang sudah "diperiksa" tidak dihitung.
- **APK:** **Menunggu Persetujuan** → buka → **Setujui** → pilih **Pakai tanda tangan profil** atau **Tanda tangan
  di layar** → Konfirmasi.
- Anda tidak bisa memutuskan pengajuan yang Anda buat/ajukan sendiri; bila Anda satu-satunya Finance, posisi
  Approval otomatis dilewati dan tercatat "(tidak berlaku — pemohon)".
- **Sejak 24 Okt 2026:** verifikasi nota, flag, LPJ dan penyelesaian selisih **boleh** Anda lakukan juga pada
  pengajuan yang Anda buat/ajukan sendiri (sebelumnya harus Finance lain). Setiap tindakan itu tercatat di Log
  perubahan / Riwayat sebagai **"diproses oleh pemohon sendiri"**. Persetujuan (PM/Direktur/Owner) tetap tidak boleh
  oleh pemohon/pembuat.
- Beberapa PT: keputusan memakai peran Anda **di PT pengajuan**; warna merah Dampak anggaran memakai ambang PT itu.

## 2. Reimburse: verifikasi nota

**Antrian Transfer** → **Verifikasi nota Reimburse**:
1. Tiap nota: **Valid**, atau **Tolak** + alasan (pengajuan kembali ke pemohon sebagai **Revisi Nota**).
2. Tiap flag **peringatan**: **Tandai flag diperiksa** (catatan opsional). Flag **info** tidak perlu tindakan.
3. **Verifikasi semua nota** → status **Nota Terverifikasi (Antri Transfer)**.

Arti flag: *Selisih nominal nota vs baris* (info bila ≤ toleransi Rp 1.000) · *Nota terlalu lama* (> 30 hari) ·
*Satuan tidak wajar* · *Nota ganda* (nota sama sudah dipakai di pengajuan lain, **atau** — sejak 8 Okt 2026 — foto
yang sama / No. nota + toko yang sama diunggah dua kali **dalam pengajuan yang sama**: "Nota ganda dalam pengajuan
ini…", flag ada di nota yang diunggah belakangan) · *Tanggal nota di luar periode kegiatan*. Flag tidak menghalangi,
tetapi wajib diperiksa. Nota bertanggal setelah hari ini tidak bisa diunggah sama sekali. Nota yang Anda tandai
**Valid** terkunci: pemohon tidak bisa menghapus atau mengubahnya lagi.

![TODO screenshot: Verifikasi nota Reimburse dengan tombol Valid/Tolak dan flag](img/finance-verifikasi-nota.png)

## 3. Mencatat transfer

Angka di menu **Antrian Transfer** = jumlah **Siap ditransfer** (sama dengan judul halaman); Reimburse yang notanya
belum diverifikasi ada di bagian atas halaman tetapi tidak dihitung di angka menu.

**Antrian Transfer** → **Siap ditransfer** (urut tanggal dibutuhkan) → **Catat transfer**:
Akun kas, **Tanggal & jam transfer (sesuai bukti)** — wajib, tidak boleh di masa depan, dibaca dalam zona waktu PT;
tanggalnya menentukan periode (tutup buku) — **No. referensi bank**, **Bukti** (foto/PDF) → simpan.
- **Umur sejak disetujui** (di bawah tanggal dibutuhkan): hijau = masih dalam **SLA transfer** PT (default 24 jam sejak
  persetujuan final; diatur Admin/Direktur di Perusahaan (PT) › Operasional › SLA transfer), **merah** = sudah lewat SLA.
- Nominal otomatis = nominal disetujui; rekening tujuan dari pengajuan.
- Kotak **"Anda juga yang menyetujui"** (hanya pengajuan alur lama): Anda sendiri yang memberi Approval pada
  pengajuan ini. Boleh tetap dicatat (tercatat di audit), tetapi bila ada Finance lain sebaiknya transfer dicatat
  orang lain.
- Kas keluar (KK) tercatat otomatis; status **Ditransfer**.
- Kolom **Rekening tujuan** menandai **Terverifikasi** / **Belum diverifikasi**. Transfer ke rekening yang **belum
  diverifikasi** memunculkan dialog peringatan (bank, nomor, nama pemilik): periksa dulu dengan karyawan, lalu
  **Tetap simpan** — konfirmasi Anda tercatat di Audit Log. Verifikasi rekening di **Rekening karyawan** (status
  verifikasi) supaya peringatan tidak muncul lagi.
- Bila saldo akun kas yang dipilih akan menjadi **minus**, muncul dialog **Saldo akun kas akan minus** dengan saldo
  sekarang dan sesudah transfer. Pilih akun lain / catat dulu kas masuk yang belum tercatat, atau **Tetap simpan**
  bila dana memang ada (tercatat di Audit Log).
- Salah catat? **Void transfer** (di bagian "Transfer tercatat — dapat dibatalkan" atau di detail pengajuan) + alasan:
  KK dibalik, pengajuan kembali ke antrian.
- **Batalkan pengajuan** (alasan wajib) hanya ada pada **tahap Finance** (sejak 24 Okt 2026): Pengajuan Baru /
  pembayaran vendor / antar-PT **Disetujui**; Reimburse **Disetujui**, **Nota Terverifikasi** atau **Revisi Nota** —
  di Antrian Transfer atau di bar aksi detail pengajuan (juga bila Anda sendiri pemohonnya; satu tombol). Sebelum itu
  tidak ada pembatalan oleh siapa pun; pemohon menarik kembali ke Draft.
- Reimburse **Ditransfer**: bila pemohon sudah menerima dana tetapi belum menekan **Konfirmasi selesai**, Anda bisa
  menekannya di detail pengajuan (di bawah "Tahapan saat ini: Pemohon … atau Finance"). Tanpa itu pengajuan ditutup otomatis
  setelah batas hari di Setting perusahaan.

## 3a. Pembayaran vendor (DRMS 13/10, ADR 0027)

Membayar **invoice vendor** langsung ke **rekening vendor** — tanpa nota per baris, tanpa LPJ dan tanpa selisih;
invoice adalah buktinya.

1. **Rekening vendor dulu:** Master Data → **Vendor** → buka vendor (atau **+ Vendor baru**) → tab **Rekening** →
   **+ Tambah rekening** (bank, nomor, atas nama, *Rekening default*) → **Simpan** (vendor, rekening dan kontak PIC
   tersimpan sekaligus, DRMS 16/10). Atau Master Data → **Rekening vendor**. Periksa nomor dan nama pemilik lalu ubah
   **Status verifikasi** menjadi *Terverifikasi* (hanya Finance / Admin). Mengubah nomor / nama / bank wajib dengan
   alasan (tercatat di audit).
2. **Buat pengajuan:** Keuangan → Pengajuan biaya → Buat baru → **Jenis penerima: Vendor**. Pilih project — atau
   biarkan kosong untuk tagihan tanpa project (mis. tagihan kantor) —, **Vendor**,
   **Rekening vendor** (hanya rekening aktif vendor itu), isi **Nomor invoice**, **Tanggal invoice**, *Jatuh tempo*
   (opsional) dan unggah **File invoice** (foto / PDF). Isi baris item seperti biasa (item RAP per baris). Pemohon =
   Anda sendiri; jenis otomatis *Pengajuan Baru*. **Kirim pengajuan**.
3. **Persetujuan:** pembayaran vendor yang Anda ajukan langsung ke **Direktur**, lalu **Owner** (aturan "Pembayaran
   vendor oleh Finance — Direktur lalu Owner"). Yang diajukan PM: langkah PM dilewati (ia PM project-nya) → Direktur → Owner.
   Yang diajukan **Staff** (sejak permintaan owner 16 Okt 2026): alur Staff biasa — PM project → Direktur → Owner.
4. **Transfer:** muncul di **Antrian Transfer** dengan label *Pembayaran vendor: <nama vendor>*; rekening tujuan =
   rekening vendor yang tercatat saat diajukan. Rekening yang belum diverifikasi meminta konfirmasi seperti rekening
   karyawan. Setelah transfer dicatat, pengajuan langsung **Selesai** (tidak ada LPJ). Salah transfer → **Void
   transfer** di detail pengajuan; pengajuan kembali ke antrian.
5. **Invoice ganda ditolak:** nomor invoice yang sama dari vendor yang sama (huruf besar/kecil, spasi, tanda `/ - .`
   diabaikan) pada pengajuan lain yang belum *Dibatalkan* / *Ditolak* → pesan "Invoice … sudah dipakai di pengajuan …".
   Batalkan pengajuan lama bila memang salah input. *Duplikat* menyalin vendor + rekening, tetapi tidak invoice-nya.

## 3b. Pembayaran antar-PT (DRMS 13/10 Phase B, ADR 0028)

Membayar **PT lain di grup** (mis. DRMS membayar jasa LAS). Kas keluar dicatat di PT Anda; **kas masuk di PT
penerima tercatat otomatis** saat Anda mencatat transfer — Finance PT penerima tidak perlu mengetik apa pun.

1. **Rekening penerimaan antar-PT dulu** (sekali per PT, oleh Finance / Admin / Direktur PT penerima): Master Data →
   **Akun kas/bank** → buka rekening **bank** yang aktif (bank, nomor, atas nama terisi) → centang **Rekening penerimaan
   antar-PT** → isi alasan → Simpan. Satu rekening per PT. Tanpa rekening ini PT itu tidak muncul sebagai PT penerima.
2. **Buat pengajuan** (Finance, PM atau Direktur PT pembayar): Pengajuan biaya → Buat baru → **Jenis penerima: PT grup**
   → **PT penerima** (daftar PT lain yang sudah menetapkan rekening; nomor rekening tersamar) → project atau pusat
   biaya → **Nomor**, **Tanggal** dan **File** tagihan / memo dari PT penerima (**wajib**) → baris item → **Kirim
   pengajuan**. Pemohon = Anda sendiri; jenis otomatis *Pengajuan Baru*. Nomor dokumen yang sama dari PT penerima yang
   sama pada pengajuan lain yang belum dibatalkan / ditolak ditolak ("Dokumen … sudah dipakai …").
3. **Persetujuan:** yang Anda ajukan → **Direktur** → **Owner** (aturan "Pembayaran antar-PT oleh Finance — Direktur
   lalu Owner"). Diajukan PM: langkah PM dilewati → Direktur → Owner. Diajukan Direktur: aturan "Pengajuan Direktur" →
   Owner. Hanya pejabat PT pembayar yang memutuskan.
4. **Transfer:** di **Antrian Transfer** dengan label *Antar PT: <kode PT>*; rekening tujuan = rekening penerimaan
   antar-PT yang tercatat saat diajukan (tidak perlu konfirmasi verifikasi). Setelah transfer dicatat: KK di PT Anda,
   **KM "Antar PT"** di PT penerima (nomor KM PT itu tampil di detail pengajuan dan di PDF), pengajuan **Selesai**.
   - *"Periode … PT LAS sudah ditutup"*: tanggal transfer jatuh di bulan yang sudah tutup buku di PT penerima. Pakai
     tanggal di periode terbuka, atau minta Direktur PT itu membuka kembali periodenya.
   - *"Rekening penerimaan PT … berubah sejak pengajuan"*: tarik pengajuan (atau batalkan dan ajukan ulang) agar
     rekening baru tercatat.
5. **Void:** salah transfer → **Void transfer** di detail pengajuan (alasan): KK Anda dan KM di PT penerima dibalik
   (jurnal balik), pengajuan kembali ke Antrian Transfer, Finance PT Anda mendapat notifikasi antrian. KM antar-PT tidak
   bisa di-void dari buku kas PT penerima.
6. **Kas / laporan:** di Kas baris antar-PT menampilkan lawannya ("Ke PT LAS · KM/LAS/…" atau "Dari PT DRMS · PB/… ·
   TRF/… · KK/…"); filter **Sumber: Antar PT**. Rekap Kas memisahkan "Transfer antar PT (keluar)" dan "Antar PT
   (masuk)"; filter **Antar PT: Tanpa antar-PT** untuk laporan gabungan beberapa PT.

## 3c. Pinjaman antar-PT (DRMS 13/10 Phase C, ADR 0029)

Owner, atau **Finance yang memegang peran Finance di PT pemberi dan PT peminjam** (ADR 0034), memerintahkan pinjaman dari
PT yang punya dana ke PT yang kurang (nomor `PJA/<PT pemberi>/…`): Keuangan → Pinjaman antar-PT → **+ Perintahkan
pinjaman**. Anda boleh mencairkan perintah Anda sendiri. Uangnya nyata:
KK di PT pembayar, **KM "Antar PT" otomatis** di rekening penerimaan antar-PT PT penerima — keduanya bukan biaya.

1. **Pencairan (Finance PT pemberi):** **Antrian Transfer** → bagian **"Pencairan pinjaman antar-PT"** (atau Keuangan →
   Pinjaman antar-PT → detail) → pilih akun sumber (rekening kantor pusat, **bukan** akun kas cabang lama yang ditandai site), tanggal & jam sesuai
   bukti, no. referensi, bukti → **Catat pencairan**. Nilai = nilai perintah. Ditolak bila:
   - Anda sendiri yang memerintahkan (G1) — minta Finance lain;
   - dana tersedia PT Anda kini kurang (*"Dana tersedia PT … kurang untuk pencairan"*) — perintah tetap menunggu, Owner
     diberi tahu;
   - periode PT Anda / PT peminjam sudah tutup buku (*"Periode … sudah ditutup"*);
   - PT peminjam belum menetapkan rekening penerimaan antar-PT.
   Owner, Finance dan Direktur PT peminjam diberi tahu; Owner lalu menyetujui ulang pengajuan yang tertahan.
2. **Pengembalian (Finance PT peminjam):** detail pinjaman → **Catat pengembalian** (boleh bertahap, maksimal sisa
   pinjaman, tanpa persetujuan). Tujuan = rekening penerimaan antar-PT PT pemberi. Ditolak bila dana tersedia PT Anda
   tidak cukup (pengembalian tidak boleh membuat pengajuan yang sudah disetujui tidak terbayar). Owner dan Finance /
   Direktur PT pemberi diberi tahu.
3. **Void:** salah catat pencairan → **Void pencairan** (Finance PT pemberi, alasan; hanya selama belum ada
   pengembalian). Bila dana tersedia PT peminjam jadi minus Anda harus mencentang konfirmasi. Salah catat pengembalian
   → **Void** di baris pengembalian (Finance PT peminjam). KK / KM pinjaman tidak bisa di-void dari buku kas.
4. **Laporan:** Laporan **"Pinjaman antar-PT"** (piutang / hutang antar-PT per PT, terlambat); Rekap Kas memisahkan
   "Pinjaman antar-PT diberikan / diterima", "Pengembalian pinjaman antar-PT diterima", "Pembayaran hutang antar-PT";
   baris Kas menampilkan nomor PJA dan PT lawannya.
5. **Cek dana di persetujuan:** bila PT Anda menyalakan "Cek dana saat persetujuan", panel **Ketersediaan dana PT** di
   pengajuan menunjukkan saldo (tanpa akun kas cabang lama bertanda site), komitmen dan dana tersedia; pengajuan disetujui yang lama tidak
   ditransfer tetap menahan dana — transfer atau batalkan. Sejak 0.19.1 panel juga menampilkan **pusat biaya**
   project (dana bebas akun itu). Pengajuan lolos bila pusat biaya **atau** PT cukup. Baris di bawah angka
   menyebut dari akun mana Anda membayar: pusat biaya sendiri, atau akun lain (pinjaman antar project otomatis).

## 4. LPJ Pengajuan Baru

**Verifikasi LPJ** → **LPJ diajukan**:
1. Periksa Ditransfer / Nota / Selisih. Tiap nota **Valid**/**Tolak**. Tiap flag terbuka (mis. *Nota terlalu
   lama*): **Tandai flag diperiksa** (catatan opsional, tercatat di Riwayat/Audit).
   Angka Nota / Selisih dan flag selisih dihitung ulang **setiap kali** nota ditandai Valid, ditolak atau dihapus
   (nota ditolak tidak lagi dihitung) — tidak perlu menunggu pemohon mengirim ulang LPJ.
2. **Verifikasi LPJ**, atau **Minta revisi** dengan catatan untuk pemohon.
3. Bagian **Menunggu penyelesaian selisih**:
   - Sisa dana → **Catat pengembalian & selesaikan** (kas masuk "Pengembalian LPJ").
   - Kekurangan → **Transfer kekurangan & selesaikan** (ref bank + bukti wajib).
   - Selisih 0 → langsung **Selesai**.
4. **Kekurangan melebihi nominal disetujui + toleransi** (Pengaturan PT → *Toleransi kekurangan LPJ*, default
   **10%**): misalnya disetujui Rp 1.350.000, toleransi 10% → total transfer paling banyak Rp 1.485.000 tanpa
   persetujuan. Di atas itu, form transfer kekurangan diganti kotak **Perlu persetujuan kekurangan** → **Ajukan
   persetujuan kekurangan** + alasan (mis. harga material naik). Total baru disetujui ulang dengan alur aturan
   approval yang berlaku saat itu: alur baru **PM project** lalu **Direktur** (alur lama: Direktur lalu Finance) — di
   menu **Persetujuan** (web), bagian **Kekurangan LPJ di atas nominal disetujui**. Setelah disetujui, form **Transfer kekurangan & selesaikan** muncul lagi. Bila
   ditolak, kotak menampilkan alasannya; Anda dapat **Ajukan ulang** dengan penjelasan baru. Persetujuan ini hanya
   di web (belum di APK).

Sebelum bukti diunggah, sistem memeriksa kelengkapan pengaturan (mis. sumber kas masuk **Pengembalian LPJ**, kode
`LPJ`). Bila kurang, pesan muncul **sebelum** file diunggah. Sumber `LPJ` kini dibuat otomatis untuk setiap PT (PT
baru dan PT lama lewat migrasi); bila sengaja dihapus/diganti kodenya, buat lagi di Master → Sumber kas masuk.
Bukti yang terlanjur terunggah tetapi tidak dipakai dokumen apa pun dibersihkan otomatis setelah beberapa hari.

Catatan: kas masuk pengembalian LPJ tidak bisa di-void; bila salah, laporkan ke tim.

## 5. Kas masuk / keluar manual

**Keuangan → Kas → Buku kas** (halaman **Kas**) → **↓ Kas masuk** atau **↑ Kas keluar** → (bila Anda Finance di
beberapa PT: kartu **Pilih PT** → klik PT transaksi ini) → isi Tanggal, Akun kas, Nominal, Sumber (masuk) / Kategori biaya
(keluar), Project atau Pusat biaya (opsional), Kendaraan (opsional), **Keterangan**, Bukti (opsional) → Simpan.
Nomor `KM/…` atau `KK/…` terbit dan saldo langsung berubah.

- **Nominal:** angka Rupiah tanpa desimal; titik boleh sebagai pemisah ribuan (`1.250.000`). Koma (`1.000,50`),
  tanda minus (`-5000`) atau huruf **ditolak** dengan pesan di bawah kolom (tidak lagi diubah diam-diam). Uang
  keluar dicatat dengan jenis **Kas keluar**, bukan dengan tanda minus. Aturan yang sama berlaku untuk nominal nota
  dan nominal tambahan Addendum RAB.
- **Tanggal** tidak boleh sebelum **tanggal saldo awal (go-live)** akun kas yang dipilih — kalender tidak menawarkan
  tanggal itu, dan server menjawab "Tanggal sebelum tanggal saldo awal akun (dd/mm/yyyy)".
- **Kas keluar yang membuat saldo akun minus** memunculkan dialog dengan saldo sekarang dan sesudahnya. **Tetap
  simpan** hanya bila dana memang ada (mis. setoran belum dicatat); konfirmasi tercatat di Audit Log. Void (jurnal
  balik) tidak ditanya.
- **Ubah:** hanya kas manual di periode terbuka; alasan wajib. Halaman ubah = halaman catat kas (form + kartu
  **Aturan**, urutan isian sama): tanggal, akun dan nominal tampil di kotak yang sama tetapi **terkunci** (abu-abu;
  koreksi → void lalu catat ulang); **bukti** bisa ditambah atau diganti (**Lihat bukti saat ini** → pilih file baru);
  **Alasan perubahan** di paling bawah → **Simpan perubahan** atau **Batal** (sejak 17 Okt 2026).
- **Void:** tombol **Void** + alasan → baris asli bertanda *Void* dan muncul *Jurnal balik*. Kas dari transfer
  dibatalkan lewat **Void transfer**.

![TODO screenshot: halaman Kas dengan saldo per akun dan Buku kas](img/finance-kas.png)

## 6. Tutup buku bulanan

**Tutup buku** → bulan lalu → **Tutup buku**. Setelah ditutup, transaksi di bulan itu terkunci. Membuka kembali
hanya **Direktur**. Daftar bulan dimulai dari bulan **saldo awal (go-live)** akun kas paling awal PT — bulan sebelum
PT mulai memakai ProyekKas tidak ditawarkan dan ditolak bila dikirim. Kolom **Masuk/Keluar** = tanpa pasangan void;
pasangan void + jurnal balik ada di kolom **Koreksi (void)** sendiri (bersih buku = Bersih + Koreksi). Langkah lengkap: [runbook tutup buku](../runbooks/tutup-buku.md).

**Tutup buku per PT:** satu layar = satu PT. Bila Anda Finance di beberapa PT, halaman **Tutup buku** menampilkan
kartu **Pilih PT** (dengan "terkunci s/d …" per PT) → klik PT → tutup bulannya. Pindah PT lewat tombol **PT:** di atas
halaman. Menutup buku satu PT **tidak** mengunci PT lain — ulangi untuk setiap PT.

## 7. Laporan

**Rekap Kas:** saldo awal akun dihitung **mulai tanggal saldo awalnya** — bulan sebelum go-live bersaldo 0; di bulan
go-live muncul kolom **Saldo awal akun baru**. Perbandingan "vs akhir <bulan>" di Beranda memakai angka yang sama.

**Laporan**: Rekap Kas · Buku Kas · Pengeluaran per Kategori · Anggaran Project · Rekap Pengajuan · Kelengkapan
Nota/LPJ · **SLA Transfer** (disetujui → ditransfer per PT per bulan: jumlah, rata-rata, P90, % dalam SLA, daftar yang
terlambat) · Biaya per Kendaraan · Laporan Absensi. Atur filter → unduh **CSV**, **Excel (.xlsx)** atau **PDF**
(Excel maks. 10.000 baris, PDF maks. 500 baris). **Audit Log** untuk menelusuri siapa melakukan apa.

**Laporan beberapa PT:** filter **PT** (hanya muncul bila Anda punya akses ke lebih dari satu PT) mempersempit
laporan. Bila lebih dari satu PT masuk laporan: kolom **PT** di setiap baris dan tabel **Subtotal per PT** (+ baris
TOTAL). **Kop** laporan dan file unduhan: satu PT = kop PT itu; beberapa PT = kop grup (diatur Admin grup) + daftar PT.

## 8. Lain-lain

- **Filter daftar (sejak 24 Okt 2026):** tanpa filter semua pilihan tampil **dicentang**; kotak **Semua** di atas daftar
  pilihan mencentang semuanya (atau mengosongkan); semua dicentang = tanpa filter. Status **Menunggu persetujuan Owner**
  tersedia di Keuangan › Pengajuan Biaya dan Laporan › Rekap Pengajuan; **Menunggu persetujuan Direktur** berarti
  pengajuan menunggu langkah lain (Direktur / alur lama). Tautan Beranda "Pengajuan menunggu" mencentang keduanya.

- **Pengajuan atas nama karyawan:** **+ Buat pengajuan** → Diajukan Oleh = karyawan tersebut (Anda tercatat
  sebagai "Dibuat Oleh"). Beri tahu karyawan secara langsung (tidak ada notifikasi otomatis).
- **Addendum RAB:** setelah Direktur setuju, addendum masuk **Persetujuan** Anda → **Setujui (Finance)** / Tolak.
- **Master keuangan:** Akun kas/bank, Sumber kas masuk, Kategori, Satuan, Bank, Rekening karyawan.

## Pusat biaya = akun kas (sejak 21 Okt 2026, ADR 0031)

- **Pusat biaya** setiap project adalah **akun kas/bank PT** yang dipilih di data project (Proyek → Project → *Pusat
  biaya (akun kas)*). Pengaju tidak memilih pusat biaya lagi; di detail pengajuan tertulis *Pusat biaya: <akun>*.
- **Antrian Transfer:** *Dibayar dari akun* otomatis berisi pusat biaya project. Bila Anda memilih akun lain, isi
  **Alasan membayar dari akun lain** (wajib) dan *Jatuh tempo* (kosong = 30 hari). Sistem otomatis mencatat
  **pinjaman antar project** (nomor PJ, langsung disetujui): **kas keluar** dari akun pembayar dan **kas masuk** ke
  pusat biaya project, lalu kas keluar transfer dari pusat biaya. PM project dan Direktur diberi tahu.
- Project yang **belum dipetakan** ke pusat biaya tidak bisa ditransfer (*project belum dipetakan* di antrian) — minta
  Direktur / Admin / PM mengisi pusat biaya di data project.
- **Pinjaman antar project (PJ) dana:** lihat bagian berikut (sejak 24 Okt 2026 lewat Antrian Transfer; tombol
  *Cairkan* di halaman pinjaman diganti tautan ke antrian). Pinjaman barang tetap tanpa transaksi kas.
- **Batalkan transfer** yang dibayar dari akun lain ikut membatalkan pinjaman otomatisnya (kas keluar/masuknya dibalik);
  tidak bisa selama pinjaman itu sudah punya pengembalian (void pengembaliannya dulu) atau pengajuan pengembalian yang
  belum selesai.

## Pinjaman antar project: ajukan, Antrian Transfer, pengembalian (tanpa persetujuan, ADR 0034)

- **Mengajukan:** PM project peminjam, Finance atau Admin: **Keuangan → Pinjaman antar project → + Ajukan pinjaman** (web)
  atau menu Pinjaman di APK. Pilih project peminjam dan project pemberi (Finance / Admin: semua project aktif PT), jenis,
  nilai, jatuh tempo, alasan → **Ajukan pinjaman**. PM kedua project, Direktur dan Owner diberi tahu.
- **Tidak ada persetujuan Direktur / Owner.** Di PT yang cek dananya menyala, pinjaman ditolak bila dana bebas akun
  pemberi kurang; dicek lagi saat transfer.
- **Tugas Anda:** setiap pinjaman dan pengembalian dana masuk Antrian Transfer. **Eksekusi**, atau **Batalkan** dengan alasan
  dari detail pinjaman (pengaju mendapat notifikasi berisi alasannya).
- **Antrian Transfer → "Transfer pinjaman antar project":** begitu diajukan, pinjaman **dana** muncul sebagai
  perintah transfer. Isi **Tanggal transfer** (antara tanggal pinjaman dan hari ini), catatan dan bukti (opsional) →
  **Eksekusi transfer**. Tercatat sekaligus: **kas keluar** di pusat biaya pemberi (ditandai project pemberi) dan **kas
  masuk** di pusat biaya peminjam (ditandai project peminjam). Akun mengikuti pusat biaya saat diajukan. Bila kedua
  project memakai pusat biaya yang sama, keduanya tercatat di akun itu (saldo akun tetap; buku kas tiap project
  menampilkannya). Saldo akun jadi minus → konfirmasi seperti biasa.
- **Pengajuan Anda sendiri boleh Anda eksekusi** (tidak ada larangan Finance yang sama untuk pinjaman; tercatat di
  audit, ada catatan "Anda yang mengajukan").
- **Salah pinjaman yang sudah ditransfer:** Finance dapat **Batalkan** (alasan) selama belum ada pengembalian dan dananya
  masih ada di akun peminjam; kas keluar dan kas masuknya dibalik otomatis. Bila dananya sudah terpakai, selesaikan
  lewat pengembalian.
- **Pengembalian pinjaman dana:** PM project peminjam, Finance atau Admin → detail pinjaman → **Ajukan
  pengembalian** (nominal ≤ sisa yang belum diajukan, rencana tanggal, catatan) → langsung muncul di Antrian
  Transfer → **Eksekusi transfer**: kas keluar di pusat biaya peminjam, kas masuk di pemberi; status pinjaman Sebagian
  kembali / Lunas. Sebelum dieksekusi dapat dibatalkan pengaju, Finance atau Admin (alasan). *Void* pengembalian yang sudah ditransfer membuat jurnal baliknya (Finance).
- **Pinjaman barang/material:** tetap tanpa kas; pengembalian dicatat langsung (PM peminjam, Finance atau Admin).
- **Instruksi pinjam antar proyek:** di pengajuan biaya yang menunggu persetujuan akhir dan akun kas projectnya kurang,
  Finance / Admin dapat menekan tombol ini. Pinjamannya langsung menunggu transfer; **pengajuan biayanya tetap disetujui
  Owner**.
- APK: bagian yang sama di **Antrian Transfer** (eksekusi tanpa unggah bukti — bukti dapat ditambahkan lewat web).
