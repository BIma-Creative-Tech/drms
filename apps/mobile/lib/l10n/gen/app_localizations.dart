import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_id.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'gen/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale) : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate = _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates = <LocalizationsDelegate<dynamic>>[
    delegate,
    GlobalMaterialLocalizations.delegate,
    GlobalCupertinoLocalizations.delegate,
    GlobalWidgetsLocalizations.delegate,
  ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[Locale('id')];

  /// No description provided for @appTitle.
  ///
  /// In id, this message translates to:
  /// **'RR Teams'**
  String get appTitle;

  /// No description provided for @loading.
  ///
  /// In id, this message translates to:
  /// **'Memuat…'**
  String get loading;

  /// No description provided for @retry.
  ///
  /// In id, this message translates to:
  /// **'Coba lagi'**
  String get retry;

  /// No description provided for @cancel.
  ///
  /// In id, this message translates to:
  /// **'Batal'**
  String get cancel;

  /// No description provided for @save.
  ///
  /// In id, this message translates to:
  /// **'Simpan'**
  String get save;

  /// No description provided for @close.
  ///
  /// In id, this message translates to:
  /// **'Tutup'**
  String get close;

  /// No description provided for @delete.
  ///
  /// In id, this message translates to:
  /// **'Hapus'**
  String get delete;

  /// No description provided for @yes.
  ///
  /// In id, this message translates to:
  /// **'Ya'**
  String get yes;

  /// No description provided for @no.
  ///
  /// In id, this message translates to:
  /// **'Tidak'**
  String get no;

  /// No description provided for @next.
  ///
  /// In id, this message translates to:
  /// **'Lanjut'**
  String get next;

  /// No description provided for @needsInternet.
  ///
  /// In id, this message translates to:
  /// **'Butuh koneksi internet'**
  String get needsInternet;

  /// No description provided for @offlineBanner.
  ///
  /// In id, this message translates to:
  /// **'Offline — data disimpan di HP dan dikirim otomatis saat online.'**
  String get offlineBanner;

  /// No description provided for @pendingQueue.
  ///
  /// In id, this message translates to:
  /// **'{count} data menunggu dikirim'**
  String pendingQueue(int count);

  /// No description provided for @failedQueue.
  ///
  /// In id, this message translates to:
  /// **'{count} data gagal dikirim — buka Antrean'**
  String failedQueue(int count);

  /// No description provided for @loginTitle.
  ///
  /// In id, this message translates to:
  /// **'Masuk ke RR Teams'**
  String get loginTitle;

  /// No description provided for @loginSubtitle.
  ///
  /// In id, this message translates to:
  /// **'Gunakan akun DRMS Anda. Halaman masuk dibuka di browser HP.'**
  String get loginSubtitle;

  /// No description provided for @loginButton.
  ///
  /// In id, this message translates to:
  /// **'Masuk'**
  String get loginButton;

  /// No description provided for @loginCancelled.
  ///
  /// In id, this message translates to:
  /// **'Login dibatalkan. Jika halaman login tidak kembali ke aplikasi, tutup browser lalu tekan Masuk lagi.'**
  String get loginCancelled;

  /// No description provided for @loginFailed.
  ///
  /// In id, this message translates to:
  /// **'Login gagal. Coba lagi.'**
  String get loginFailed;

  /// No description provided for @loginNeedsInternet.
  ///
  /// In id, this message translates to:
  /// **'Login pertama kali butuh koneksi internet.'**
  String get loginNeedsInternet;

  /// No description provided for @sessionEnded.
  ///
  /// In id, this message translates to:
  /// **'Sesi berakhir atau perangkat dicabut. Silakan masuk kembali.'**
  String get sessionEnded;

  /// No description provided for @deviceRevoked.
  ///
  /// In id, this message translates to:
  /// **'Perangkat ini sudah dicabut dari akun Anda oleh Admin/Direktur. Silakan masuk kembali atau hubungi Admin.'**
  String get deviceRevoked;

  /// No description provided for @stagingBadge.
  ///
  /// In id, this message translates to:
  /// **'STAGING'**
  String get stagingBadge;

  /// No description provided for @loginSubtitlePassword.
  ///
  /// In id, this message translates to:
  /// **'Gunakan akun DRMS Anda.'**
  String get loginSubtitlePassword;

  /// No description provided for @loginUsernameLabel.
  ///
  /// In id, this message translates to:
  /// **'Email atau username'**
  String get loginUsernameLabel;

  /// No description provided for @loginUsernameRequired.
  ///
  /// In id, this message translates to:
  /// **'Isi email atau username.'**
  String get loginUsernameRequired;

  /// No description provided for @loginPasswordLabel.
  ///
  /// In id, this message translates to:
  /// **'Kata sandi'**
  String get loginPasswordLabel;

  /// No description provided for @loginPasswordRequired.
  ///
  /// In id, this message translates to:
  /// **'Isi kata sandi.'**
  String get loginPasswordRequired;

  /// No description provided for @loginShowPassword.
  ///
  /// In id, this message translates to:
  /// **'Tampilkan kata sandi'**
  String get loginShowPassword;

  /// No description provided for @loginHidePassword.
  ///
  /// In id, this message translates to:
  /// **'Sembunyikan kata sandi'**
  String get loginHidePassword;

  /// No description provided for @loginForgotPassword.
  ///
  /// In id, this message translates to:
  /// **'Lupa kata sandi? Hubungi Admin.'**
  String get loginForgotPassword;

  /// No description provided for @loginTotpLabel.
  ///
  /// In id, this message translates to:
  /// **'Kode autentikator (bila 2FA aktif)'**
  String get loginTotpLabel;

  /// No description provided for @loginTotpHelper.
  ///
  /// In id, this message translates to:
  /// **'Isi 6 digit dari aplikasi autentikator hanya bila Anda mengaktifkan 2FA untuk akun ini. Tanpa 2FA, biarkan kosong.'**
  String get loginTotpHelper;

  /// No description provided for @loginTotpInvalidLength.
  ///
  /// In id, this message translates to:
  /// **'Kode autentikator terdiri dari 6 digit.'**
  String get loginTotpInvalidLength;

  /// No description provided for @loginInvalidWithTotp.
  ///
  /// In id, this message translates to:
  /// **'Email/username, kata sandi, atau kode autentikator salah. Gagal berulang kali dapat mengunci akun sementara; tunggu sebentar sebelum mencoba lagi.'**
  String get loginInvalidWithTotp;

  /// No description provided for @updateRequiredTitle.
  ///
  /// In id, this message translates to:
  /// **'Perbarui aplikasi'**
  String get updateRequiredTitle;

  /// No description provided for @updateRequiredBody.
  ///
  /// In id, this message translates to:
  /// **'Versi aplikasi ini ({current}) sudah tidak didukung. Versi minimal: {minimum}.'**
  String updateRequiredBody(String current, String minimum);

  /// No description provided for @updateDownloadHint.
  ///
  /// In id, this message translates to:
  /// **'Unduh versi terbaru dari:'**
  String get updateDownloadHint;

  /// No description provided for @copyLink.
  ///
  /// In id, this message translates to:
  /// **'Salin tautan'**
  String get copyLink;

  /// No description provided for @updateContactAdmin.
  ///
  /// In id, this message translates to:
  /// **'Hubungi admin untuk mendapatkan APK terbaru.'**
  String get updateContactAdmin;

  /// No description provided for @updateAvailable.
  ///
  /// In id, this message translates to:
  /// **'Versi baru tersedia ({version}).'**
  String updateAvailable(String version);

  /// No description provided for @updateAvailableTap.
  ///
  /// In id, this message translates to:
  /// **'Ketuk untuk melihat yang baru dan cara memperbarui.'**
  String get updateAvailableTap;

  /// No description provided for @updateHowTo.
  ///
  /// In id, this message translates to:
  /// **'Pasang APK versi baru di atas aplikasi ini, tanpa menghapusnya. Data dan login tetap tersimpan.'**
  String get updateHowTo;

  /// No description provided for @updatePlayHint.
  ///
  /// In id, this message translates to:
  /// **'Perbarui RR Teams lewat Google Play Store.'**
  String get updatePlayHint;

  /// No description provided for @updatePlayOpen.
  ///
  /// In id, this message translates to:
  /// **'Buka Google Play'**
  String get updatePlayOpen;

  /// No description provided for @updatePlayOpenFailed.
  ///
  /// In id, this message translates to:
  /// **'Google Play tidak bisa dibuka. Buka aplikasi Play Store, lalu cari \"RR Teams\".'**
  String get updatePlayOpenFailed;

  /// No description provided for @updatePlayHowTo.
  ///
  /// In id, this message translates to:
  /// **'Pembaruan dipasang dari Google Play. Data dan login tetap tersimpan.'**
  String get updatePlayHowTo;

  /// No description provided for @releaseNotesTitle.
  ///
  /// In id, this message translates to:
  /// **'Yang baru di versi {version}'**
  String releaseNotesTitle(String version);

  /// No description provided for @navHome.
  ///
  /// In id, this message translates to:
  /// **'Beranda'**
  String get navHome;

  /// No description provided for @navRequests.
  ///
  /// In id, this message translates to:
  /// **'Pengajuan'**
  String get navRequests;

  /// No description provided for @navInbox.
  ///
  /// In id, this message translates to:
  /// **'Persetujuan'**
  String get navInbox;

  /// No description provided for @navQueue.
  ///
  /// In id, this message translates to:
  /// **'Antrean sinkron'**
  String get navQueue;

  /// No description provided for @navProfile.
  ///
  /// In id, this message translates to:
  /// **'Profil'**
  String get navProfile;

  /// No description provided for @navDashboard.
  ///
  /// In id, this message translates to:
  /// **'Dashboard'**
  String get navDashboard;

  /// No description provided for @navTransfer.
  ///
  /// In id, this message translates to:
  /// **'Antrian Transfer'**
  String get navTransfer;

  /// No description provided for @navAttendance.
  ///
  /// In id, this message translates to:
  /// **'Absensi'**
  String get navAttendance;

  /// No description provided for @navProjects.
  ///
  /// In id, this message translates to:
  /// **'Proyek'**
  String get navProjects;

  /// No description provided for @greeting.
  ///
  /// In id, this message translates to:
  /// **'Halo, {name}'**
  String greeting(String name);

  /// No description provided for @actionNewAdvance.
  ///
  /// In id, this message translates to:
  /// **'Pengajuan Baru'**
  String get actionNewAdvance;

  /// No description provided for @actionNewReimburse.
  ///
  /// In id, this message translates to:
  /// **'Ajukan Reimburse'**
  String get actionNewReimburse;

  /// No description provided for @actionMyRequests.
  ///
  /// In id, this message translates to:
  /// **'Pengajuan Saya'**
  String get actionMyRequests;

  /// No description provided for @actionInbox.
  ///
  /// In id, this message translates to:
  /// **'Menunggu Persetujuan'**
  String get actionInbox;

  /// No description provided for @actionAttendance.
  ///
  /// In id, this message translates to:
  /// **'Absensi'**
  String get actionAttendance;

  /// No description provided for @actionAttendanceOff.
  ///
  /// In id, this message translates to:
  /// **'Absensi (belum diaktifkan Admin)'**
  String get actionAttendanceOff;

  /// No description provided for @actionAllRequests.
  ///
  /// In id, this message translates to:
  /// **'Semua Pengajuan'**
  String get actionAllRequests;

  /// No description provided for @financeHint.
  ///
  /// In id, this message translates to:
  /// **'Transfer, verifikasi nota/LPJ, dan buku kas dikerjakan di web admin.'**
  String get financeHint;

  /// No description provided for @inboxCount.
  ///
  /// In id, this message translates to:
  /// **'{count} menunggu'**
  String inboxCount(int count);

  /// No description provided for @requestsTitle.
  ///
  /// In id, this message translates to:
  /// **'Pengajuan'**
  String get requestsTitle;

  /// No description provided for @tabDrafts.
  ///
  /// In id, this message translates to:
  /// **'Draft di HP'**
  String get tabDrafts;

  /// No description provided for @tabSent.
  ///
  /// In id, this message translates to:
  /// **'Terkirim'**
  String get tabSent;

  /// No description provided for @noDrafts.
  ///
  /// In id, this message translates to:
  /// **'Belum ada draft.'**
  String get noDrafts;

  /// No description provided for @noRequests.
  ///
  /// In id, this message translates to:
  /// **'Belum ada pengajuan.'**
  String get noRequests;

  /// No description provided for @loadMore.
  ///
  /// In id, this message translates to:
  /// **'Muat lagi'**
  String get loadMore;

  /// No description provided for @draftUntitled.
  ///
  /// In id, this message translates to:
  /// **'(tanpa judul)'**
  String get draftUntitled;

  /// No description provided for @syncStateLocal.
  ///
  /// In id, this message translates to:
  /// **'Belum dikirim'**
  String get syncStateLocal;

  /// No description provided for @syncStateQueued.
  ///
  /// In id, this message translates to:
  /// **'Menunggu sinkron'**
  String get syncStateQueued;

  /// No description provided for @syncStateSynced.
  ///
  /// In id, this message translates to:
  /// **'Tersimpan di server'**
  String get syncStateSynced;

  /// No description provided for @syncStateConflict.
  ///
  /// In id, this message translates to:
  /// **'Konflik — diubah di web'**
  String get syncStateConflict;

  /// No description provided for @syncStateRejected.
  ///
  /// In id, this message translates to:
  /// **'Ditolak server'**
  String get syncStateRejected;

  /// No description provided for @syncStateSubmitted.
  ///
  /// In id, this message translates to:
  /// **'Sudah diajukan'**
  String get syncStateSubmitted;

  /// No description provided for @detailTitle.
  ///
  /// In id, this message translates to:
  /// **'Detail Pengajuan'**
  String get detailTitle;

  /// No description provided for @turnLabel.
  ///
  /// In id, this message translates to:
  /// **'Tahapan saat ini'**
  String get turnLabel;

  /// No description provided for @turnYours.
  ///
  /// In id, this message translates to:
  /// **'Menunggu keputusan Anda'**
  String get turnYours;

  /// No description provided for @timelineTitle.
  ///
  /// In id, this message translates to:
  /// **'Alur pengajuan'**
  String get timelineTitle;

  /// No description provided for @linesTitle.
  ///
  /// In id, this message translates to:
  /// **'Rincian item'**
  String get linesTitle;

  /// No description provided for @receiptsTitle.
  ///
  /// In id, this message translates to:
  /// **'Nota'**
  String get receiptsTitle;

  /// No description provided for @flagsTitle.
  ///
  /// In id, this message translates to:
  /// **'Flag validasi'**
  String get flagsTitle;

  /// No description provided for @grandTotal.
  ///
  /// In id, this message translates to:
  /// **'Grand total'**
  String get grandTotal;

  /// No description provided for @approvedAmount.
  ///
  /// In id, this message translates to:
  /// **'Disetujui'**
  String get approvedAmount;

  /// No description provided for @neededDate.
  ///
  /// In id, this message translates to:
  /// **'Tanggal dibutuhkan'**
  String get neededDate;

  /// No description provided for @requestDate.
  ///
  /// In id, this message translates to:
  /// **'Tanggal pengajuan'**
  String get requestDate;

  /// No description provided for @requesters.
  ///
  /// In id, this message translates to:
  /// **'Diajukan oleh'**
  String get requesters;

  /// No description provided for @createdBy.
  ///
  /// In id, this message translates to:
  /// **'Dibuat oleh'**
  String get createdBy;

  /// No description provided for @bankAccount.
  ///
  /// In id, this message translates to:
  /// **'Rekening tujuan'**
  String get bankAccount;

  /// No description provided for @scopeLabel.
  ///
  /// In id, this message translates to:
  /// **'Project / pusat biaya'**
  String get scopeLabel;

  /// No description provided for @rejectReasonLabel.
  ///
  /// In id, this message translates to:
  /// **'Alasan ditolak'**
  String get rejectReasonLabel;

  /// No description provided for @budgetImpact.
  ///
  /// In id, this message translates to:
  /// **'Dampak anggaran'**
  String get budgetImpact;

  /// No description provided for @budgetNone.
  ///
  /// In id, this message translates to:
  /// **'Tanpa anggaran'**
  String get budgetNone;

  /// No description provided for @budgetChange.
  ///
  /// In id, this message translates to:
  /// **'{before} → {after}'**
  String budgetChange(String before, String after);

  /// No description provided for @receiptThumbFailed.
  ///
  /// In id, this message translates to:
  /// **'Gambar tidak dapat dimuat'**
  String get receiptThumbFailed;

  /// No description provided for @totalPreview.
  ///
  /// In id, this message translates to:
  /// **'Total (pratinjau)'**
  String get totalPreview;

  /// No description provided for @previewNote.
  ///
  /// In id, this message translates to:
  /// **'Nilai final dihitung server.'**
  String get previewNote;

  /// No description provided for @editorNewTitle.
  ///
  /// In id, this message translates to:
  /// **'Pengajuan baru'**
  String get editorNewTitle;

  /// No description provided for @editorEditTitle.
  ///
  /// In id, this message translates to:
  /// **'Ubah draft'**
  String get editorEditTitle;

  /// No description provided for @fieldType.
  ///
  /// In id, this message translates to:
  /// **'Jenis'**
  String get fieldType;

  /// No description provided for @fieldTitle.
  ///
  /// In id, this message translates to:
  /// **'Judul'**
  String get fieldTitle;

  /// No description provided for @fieldProject.
  ///
  /// In id, this message translates to:
  /// **'Project'**
  String get fieldProject;

  /// No description provided for @fieldCostCenter.
  ///
  /// In id, this message translates to:
  /// **'Pusat biaya'**
  String get fieldCostCenter;

  /// No description provided for @fieldNeededDate.
  ///
  /// In id, this message translates to:
  /// **'Tanggal dibutuhkan'**
  String get fieldNeededDate;

  /// No description provided for @fieldUrgency.
  ///
  /// In id, this message translates to:
  /// **'Tingkat urgensi'**
  String get fieldUrgency;

  /// No description provided for @fieldNotes.
  ///
  /// In id, this message translates to:
  /// **'Keterangan'**
  String get fieldNotes;

  /// No description provided for @fieldRequesters.
  ///
  /// In id, this message translates to:
  /// **'Diajukan oleh (pemohon)'**
  String get fieldRequesters;

  /// No description provided for @fieldBankAccount.
  ///
  /// In id, this message translates to:
  /// **'Rekening tujuan'**
  String get fieldBankAccount;

  /// No description provided for @scopeProject.
  ///
  /// In id, this message translates to:
  /// **'Project'**
  String get scopeProject;

  /// No description provided for @scopeCostCenter.
  ///
  /// In id, this message translates to:
  /// **'Pusat biaya'**
  String get scopeCostCenter;

  /// No description provided for @none.
  ///
  /// In id, this message translates to:
  /// **'— Tidak ada —'**
  String get none;

  /// No description provided for @choose.
  ///
  /// In id, this message translates to:
  /// **'Pilih…'**
  String get choose;

  /// No description provided for @addLine.
  ///
  /// In id, this message translates to:
  /// **'Tambah baris'**
  String get addLine;

  /// No description provided for @saveDraft.
  ///
  /// In id, this message translates to:
  /// **'Simpan draft'**
  String get saveDraft;

  /// No description provided for @submit.
  ///
  /// In id, this message translates to:
  /// **'Ajukan'**
  String get submit;

  /// No description provided for @submitConfirm.
  ///
  /// In id, this message translates to:
  /// **'Ajukan pengajuan ini? Setelah diajukan, nomor dokumen dibuat server dan draft tidak bisa diubah bebas.'**
  String get submitConfirm;

  /// No description provided for @submitted.
  ///
  /// In id, this message translates to:
  /// **'Pengajuan berhasil diajukan.'**
  String get submitted;

  /// No description provided for @draftSaved.
  ///
  /// In id, this message translates to:
  /// **'Draft disimpan di HP.'**
  String get draftSaved;

  /// No description provided for @draftSavedQueued.
  ///
  /// In id, this message translates to:
  /// **'Draft disimpan dan akan dikirim saat online.'**
  String get draftSavedQueued;

  /// No description provided for @deleteDraftConfirm.
  ///
  /// In id, this message translates to:
  /// **'Hapus draft ini dari HP?'**
  String get deleteDraftConfirm;

  /// No description provided for @mastersMissing.
  ///
  /// In id, this message translates to:
  /// **'Data master belum tersedia. Buka aplikasi saat online sekali untuk mengunduhnya.'**
  String get mastersMissing;

  /// No description provided for @lineTitle.
  ///
  /// In id, this message translates to:
  /// **'Baris {no}'**
  String lineTitle(int no);

  /// No description provided for @fieldDescription.
  ///
  /// In id, this message translates to:
  /// **'Uraian'**
  String get fieldDescription;

  /// No description provided for @fieldQty.
  ///
  /// In id, this message translates to:
  /// **'Qty'**
  String get fieldQty;

  /// No description provided for @fieldUom.
  ///
  /// In id, this message translates to:
  /// **'Satuan'**
  String get fieldUom;

  /// No description provided for @fieldUnitPrice.
  ///
  /// In id, this message translates to:
  /// **'Harga satuan'**
  String get fieldUnitPrice;

  /// No description provided for @fieldTotal.
  ///
  /// In id, this message translates to:
  /// **'Total'**
  String get fieldTotal;

  /// No description provided for @fieldCategory.
  ///
  /// In id, this message translates to:
  /// **'Kategori'**
  String get fieldCategory;

  /// No description provided for @fieldVehicle.
  ///
  /// In id, this message translates to:
  /// **'Kendaraan'**
  String get fieldVehicle;

  /// No description provided for @fieldLineNotes.
  ///
  /// In id, this message translates to:
  /// **'Keterangan baris'**
  String get fieldLineNotes;

  /// No description provided for @lineTotalHelper.
  ///
  /// In id, this message translates to:
  /// **'Qty × Harga satuan — dihitung otomatis, tidak bisa diubah.'**
  String get lineTotalHelper;

  /// No description provided for @fieldReceiptAmount.
  ///
  /// In id, this message translates to:
  /// **'Nominal sesuai nota'**
  String get fieldReceiptAmount;

  /// No description provided for @receiptAmountHelper.
  ///
  /// In id, this message translates to:
  /// **'Opsional. Persetujuan dan transfer tetap memakai Total (Qty × Harga satuan).'**
  String get receiptAmountHelper;

  /// No description provided for @receiptMismatchChip.
  ///
  /// In id, this message translates to:
  /// **'Selisih nota'**
  String get receiptMismatchChip;

  /// No description provided for @receiptMismatchDetail.
  ///
  /// In id, this message translates to:
  /// **'Nominal sesuai nota {receipt} ≠ Total {total}'**
  String receiptMismatchDetail(String receipt, String total);

  /// No description provided for @lineNeedsUnitPrice.
  ///
  /// In id, this message translates to:
  /// **'Baris ini dibuat sebelum Total dihitung otomatis. Isi Qty, Satuan dan Harga satuan (total lama: {amount}).'**
  String lineNeedsUnitPrice(String amount);

  /// No description provided for @lineNeedsUnitPriceShort.
  ///
  /// In id, this message translates to:
  /// **'Lengkapi Qty & Harga satuan'**
  String get lineNeedsUnitPriceShort;

  /// No description provided for @linesIncompleteResubmit.
  ///
  /// In id, this message translates to:
  /// **'Lengkapi Qty & Harga satuan pada baris {lines} (Ubah di web) sebelum mengirim ulang nota.'**
  String linesIncompleteResubmit(String lines);

  /// No description provided for @receiptMismatchCount.
  ///
  /// In id, this message translates to:
  /// **'Selisih nota ({count})'**
  String receiptMismatchCount(int count);

  /// No description provided for @fieldLineNo.
  ///
  /// In id, this message translates to:
  /// **'No'**
  String get fieldLineNo;

  /// No description provided for @receiptDiff.
  ///
  /// In id, this message translates to:
  /// **'Selisih total baris vs nota: {amount}'**
  String receiptDiff(String amount);

  /// No description provided for @addReceiptCamera.
  ///
  /// In id, this message translates to:
  /// **'Foto nota (kamera)'**
  String get addReceiptCamera;

  /// No description provided for @addReceiptGallery.
  ///
  /// In id, this message translates to:
  /// **'Dari galeri'**
  String get addReceiptGallery;

  /// No description provided for @receiptNo.
  ///
  /// In id, this message translates to:
  /// **'Nomor nota'**
  String get receiptNo;

  /// No description provided for @receiptVendor.
  ///
  /// In id, this message translates to:
  /// **'Toko / vendor'**
  String get receiptVendor;

  /// No description provided for @receiptDate.
  ///
  /// In id, this message translates to:
  /// **'Tanggal nota'**
  String get receiptDate;

  /// No description provided for @receiptTime.
  ///
  /// In id, this message translates to:
  /// **'Jam nota'**
  String get receiptTime;

  /// No description provided for @receiptAmount.
  ///
  /// In id, this message translates to:
  /// **'Nominal di nota'**
  String get receiptAmount;

  /// No description provided for @receiptDetailsTitle.
  ///
  /// In id, this message translates to:
  /// **'Data nota'**
  String get receiptDetailsTitle;

  /// No description provided for @photoCompressing.
  ///
  /// In id, this message translates to:
  /// **'Mengompres foto…'**
  String get photoCompressing;

  /// No description provided for @searchHint.
  ///
  /// In id, this message translates to:
  /// **'Cari…'**
  String get searchHint;

  /// No description provided for @draftNotFound.
  ///
  /// In id, this message translates to:
  /// **'Draft tidak ditemukan.'**
  String get draftNotFound;

  /// No description provided for @cameraUnavailable.
  ///
  /// In id, this message translates to:
  /// **'Kamera belakang tidak tersedia.'**
  String get cameraUnavailable;

  /// No description provided for @cameraPermission.
  ///
  /// In id, this message translates to:
  /// **'Izin kamera ditolak. Aktifkan di Pengaturan HP.'**
  String get cameraPermission;

  /// No description provided for @takePhoto.
  ///
  /// In id, this message translates to:
  /// **'Ambil foto'**
  String get takePhoto;

  /// No description provided for @invalidAmount.
  ///
  /// In id, this message translates to:
  /// **'Nominal tidak valid'**
  String get invalidAmount;

  /// No description provided for @required.
  ///
  /// In id, this message translates to:
  /// **'Wajib diisi'**
  String get required;

  /// No description provided for @inboxTitle.
  ///
  /// In id, this message translates to:
  /// **'Menunggu Persetujuan'**
  String get inboxTitle;

  /// No description provided for @inboxEmpty.
  ///
  /// In id, this message translates to:
  /// **'Tidak ada pengajuan yang menunggu Anda.'**
  String get inboxEmpty;

  /// No description provided for @stepAcknowledge.
  ///
  /// In id, this message translates to:
  /// **'Diketahui'**
  String get stepAcknowledge;

  /// No description provided for @stepApprove.
  ///
  /// In id, this message translates to:
  /// **'Approval level {level}'**
  String stepApprove(int level);

  /// No description provided for @flagsCount.
  ///
  /// In id, this message translates to:
  /// **'{warning} peringatan · {info} info'**
  String flagsCount(int warning, int info);

  /// No description provided for @actionAcknowledge.
  ///
  /// In id, this message translates to:
  /// **'Diketahui'**
  String get actionAcknowledge;

  /// No description provided for @actionApprove.
  ///
  /// In id, this message translates to:
  /// **'Setujui'**
  String get actionApprove;

  /// No description provided for @actionReject.
  ///
  /// In id, this message translates to:
  /// **'Tolak'**
  String get actionReject;

  /// No description provided for @decisionTitleAcknowledge.
  ///
  /// In id, this message translates to:
  /// **'Tandai diketahui'**
  String get decisionTitleAcknowledge;

  /// No description provided for @decisionTitleApprove.
  ///
  /// In id, this message translates to:
  /// **'Setujui pengajuan'**
  String get decisionTitleApprove;

  /// No description provided for @decisionTitleReject.
  ///
  /// In id, this message translates to:
  /// **'Tolak pengajuan'**
  String get decisionTitleReject;

  /// No description provided for @rejectReason.
  ///
  /// In id, this message translates to:
  /// **'Alasan penolakan'**
  String get rejectReason;

  /// No description provided for @rejectReasonTooShort.
  ///
  /// In id, this message translates to:
  /// **'Alasan wajib diisi (minimal 3 karakter).'**
  String get rejectReasonTooShort;

  /// No description provided for @signatureMode.
  ///
  /// In id, this message translates to:
  /// **'Tanda tangan'**
  String get signatureMode;

  /// No description provided for @signatureProfile.
  ///
  /// In id, this message translates to:
  /// **'Pakai tanda tangan profil'**
  String get signatureProfile;

  /// No description provided for @signatureDraw.
  ///
  /// In id, this message translates to:
  /// **'Tanda tangan di layar'**
  String get signatureDraw;

  /// No description provided for @signatureClear.
  ///
  /// In id, this message translates to:
  /// **'Ulangi'**
  String get signatureClear;

  /// No description provided for @signatureEmpty.
  ///
  /// In id, this message translates to:
  /// **'Tanda tangan belum dibuat.'**
  String get signatureEmpty;

  /// No description provided for @signatureTooLarge.
  ///
  /// In id, this message translates to:
  /// **'Tanda tangan terlalu besar. Ulangi dengan goresan lebih sederhana.'**
  String get signatureTooLarge;

  /// No description provided for @direkturSignatureTitle.
  ///
  /// In id, this message translates to:
  /// **'Tanda tangan Direktur PT'**
  String get direkturSignatureTitle;

  /// No description provided for @direkturSignatureHint.
  ///
  /// In id, this message translates to:
  /// **'Ditandatangani dengan tanda tangan dan nama Direktur definitif PT.'**
  String get direkturSignatureHint;

  /// No description provided for @confirm.
  ///
  /// In id, this message translates to:
  /// **'Konfirmasi'**
  String get confirm;

  /// No description provided for @decisionDone.
  ///
  /// In id, this message translates to:
  /// **'Keputusan tersimpan.'**
  String get decisionDone;

  /// No description provided for @transferTitle.
  ///
  /// In id, this message translates to:
  /// **'Transfer dari Finance'**
  String get transferTitle;

  /// No description provided for @transferNone.
  ///
  /// In id, this message translates to:
  /// **'Belum ada transfer.'**
  String get transferNone;

  /// No description provided for @transferTotal.
  ///
  /// In id, this message translates to:
  /// **'Total ditransfer'**
  String get transferTotal;

  /// No description provided for @transferRef.
  ///
  /// In id, this message translates to:
  /// **'Ref. bank'**
  String get transferRef;

  /// No description provided for @transferPosted.
  ///
  /// In id, this message translates to:
  /// **'Tercatat'**
  String get transferPosted;

  /// No description provided for @transferVoid.
  ///
  /// In id, this message translates to:
  /// **'Dibatalkan'**
  String get transferVoid;

  /// No description provided for @transferVoidReason.
  ///
  /// In id, this message translates to:
  /// **'Alasan batal: {reason}'**
  String transferVoidReason(String reason);

  /// No description provided for @lpjTitle.
  ///
  /// In id, this message translates to:
  /// **'LPJ (Laporan Pertanggungjawaban)'**
  String get lpjTitle;

  /// No description provided for @lpjStatus.
  ///
  /// In id, this message translates to:
  /// **'Status LPJ'**
  String get lpjStatus;

  /// No description provided for @lpjReceiptsTotal.
  ///
  /// In id, this message translates to:
  /// **'Total nota'**
  String get lpjReceiptsTotal;

  /// No description provided for @lpjVerifiedTotal.
  ///
  /// In id, this message translates to:
  /// **'Nota terverifikasi'**
  String get lpjVerifiedTotal;

  /// No description provided for @lpjDifference.
  ///
  /// In id, this message translates to:
  /// **'Selisih'**
  String get lpjDifference;

  /// No description provided for @lpjSettlement.
  ///
  /// In id, this message translates to:
  /// **'Penyelesaian'**
  String get lpjSettlement;

  /// No description provided for @lpjUsageNotes.
  ///
  /// In id, this message translates to:
  /// **'Keterangan penggunaan dana'**
  String get lpjUsageNotes;

  /// No description provided for @lpjFinanceNotes.
  ///
  /// In id, this message translates to:
  /// **'Catatan Finance'**
  String get lpjFinanceNotes;

  /// No description provided for @lpjPhotos.
  ///
  /// In id, this message translates to:
  /// **'Foto LPJ'**
  String get lpjPhotos;

  /// No description provided for @lpjPhotosCount.
  ///
  /// In id, this message translates to:
  /// **'{count} / {max} foto'**
  String lpjPhotosCount(int count, int max);

  /// No description provided for @lpjPhotosHint.
  ///
  /// In id, this message translates to:
  /// **'Opsional, maks. {max} foto (kamera atau galeri). Tidak bisa diubah setelah LPJ dikirim.'**
  String lpjPhotosHint(int max);

  /// No description provided for @lpjPhotosFull.
  ///
  /// In id, this message translates to:
  /// **'Maksimal {max} foto LPJ.'**
  String lpjPhotosFull(int max);

  /// No description provided for @lpjPhotoCaption.
  ///
  /// In id, this message translates to:
  /// **'Foto LPJ {no}'**
  String lpjPhotoCaption(int no);

  /// No description provided for @lpjPhotoRemove.
  ///
  /// In id, this message translates to:
  /// **'Hapus foto'**
  String get lpjPhotoRemove;

  /// No description provided for @lpjPhotoCamera.
  ///
  /// In id, this message translates to:
  /// **'Kamera'**
  String get lpjPhotoCamera;

  /// No description provided for @lpjUploadingPhotos.
  ///
  /// In id, this message translates to:
  /// **'Mengunggah foto LPJ…'**
  String get lpjUploadingPhotos;

  /// No description provided for @requesterActionsTitle.
  ///
  /// In id, this message translates to:
  /// **'Nota & LPJ'**
  String get requesterActionsTitle;

  /// No description provided for @addReceiptOnlineCamera.
  ///
  /// In id, this message translates to:
  /// **'Tambah nota (kamera)'**
  String get addReceiptOnlineCamera;

  /// No description provided for @addReceiptOnlineGallery.
  ///
  /// In id, this message translates to:
  /// **'Tambah nota dari galeri'**
  String get addReceiptOnlineGallery;

  /// No description provided for @chooseLine.
  ///
  /// In id, this message translates to:
  /// **'Nota ini untuk baris mana?'**
  String get chooseLine;

  /// No description provided for @uploadingReceipt.
  ///
  /// In id, this message translates to:
  /// **'Mengunggah nota…'**
  String get uploadingReceipt;

  /// No description provided for @receiptSaved.
  ///
  /// In id, this message translates to:
  /// **'Nota tersimpan.'**
  String get receiptSaved;

  /// No description provided for @receiptRemove.
  ///
  /// In id, this message translates to:
  /// **'Hapus nota'**
  String get receiptRemove;

  /// No description provided for @receiptRemoveReason.
  ///
  /// In id, this message translates to:
  /// **'Alasan menghapus nota'**
  String get receiptRemoveReason;

  /// No description provided for @receiptRemoved.
  ///
  /// In id, this message translates to:
  /// **'Nota dihapus.'**
  String get receiptRemoved;

  /// No description provided for @reasonTooShort.
  ///
  /// In id, this message translates to:
  /// **'Wajib diisi (minimal 3 karakter).'**
  String get reasonTooShort;

  /// No description provided for @actionReceiptsComplete.
  ///
  /// In id, this message translates to:
  /// **'Nota sudah lengkap'**
  String get actionReceiptsComplete;

  /// No description provided for @actionReceiptsCompleteConfirm.
  ///
  /// In id, this message translates to:
  /// **'Tandai semua nota sudah lengkap? Setelah itu Anda bisa mengirim LPJ.'**
  String get actionReceiptsCompleteConfirm;

  /// No description provided for @actionLpjSubmit.
  ///
  /// In id, this message translates to:
  /// **'Kirim LPJ'**
  String get actionLpjSubmit;

  /// No description provided for @actionLpjResubmit.
  ///
  /// In id, this message translates to:
  /// **'Kirim ulang LPJ'**
  String get actionLpjResubmit;

  /// No description provided for @lpjUsageNotesHint.
  ///
  /// In id, this message translates to:
  /// **'Jelaskan penggunaan dana (wajib pada pengiriman pertama).'**
  String get lpjUsageNotesHint;

  /// No description provided for @actionReceiptsResubmit.
  ///
  /// In id, this message translates to:
  /// **'Kirim ulang nota'**
  String get actionReceiptsResubmit;

  /// No description provided for @actionReceiptsResubmitConfirm.
  ///
  /// In id, this message translates to:
  /// **'Kirim ulang nota yang sudah diperbaiki ke Finance?'**
  String get actionReceiptsResubmitConfirm;

  /// No description provided for @actionComplete.
  ///
  /// In id, this message translates to:
  /// **'Tandai selesai'**
  String get actionComplete;

  /// No description provided for @actionCompleteConfirm.
  ///
  /// In id, this message translates to:
  /// **'Dana sudah diterima dan pengajuan ini selesai?'**
  String get actionCompleteConfirm;

  /// No description provided for @actionSaved.
  ///
  /// In id, this message translates to:
  /// **'Tersimpan.'**
  String get actionSaved;

  /// No description provided for @integrityWarning.
  ///
  /// In id, this message translates to:
  /// **'HP ini terdeteksi di-root atau berupa emulator. Aktivitas dari HP ini ditandai untuk ditinjau Admin.'**
  String get integrityWarning;

  /// No description provided for @attendanceTitle.
  ///
  /// In id, this message translates to:
  /// **'Absensi'**
  String get attendanceTitle;

  /// No description provided for @attendanceDisabled.
  ///
  /// In id, this message translates to:
  /// **'Absensi dari aplikasi belum diaktifkan Admin (Setting perusahaan).'**
  String get attendanceDisabled;

  /// No description provided for @attendanceNoProjects.
  ///
  /// In id, this message translates to:
  /// **'Belum ada lokasi absen untuk Anda (lokasi terdaftar dengan titik sesuai tipe absensi, atau penugasan). Hubungi PM/Admin.'**
  String get attendanceNoProjects;

  /// No description provided for @attendanceProject.
  ///
  /// In id, this message translates to:
  /// **'Project'**
  String get attendanceProject;

  /// No description provided for @attendanceCheckIn.
  ///
  /// In id, this message translates to:
  /// **'Absen masuk'**
  String get attendanceCheckIn;

  /// No description provided for @attendanceCheckOut.
  ///
  /// In id, this message translates to:
  /// **'Absen pulang'**
  String get attendanceCheckOut;

  /// No description provided for @attendanceLocating.
  ///
  /// In id, this message translates to:
  /// **'Membaca lokasi GPS…'**
  String get attendanceLocating;

  /// No description provided for @attendanceOutside.
  ///
  /// In id, this message translates to:
  /// **'Anda di luar radius lokasi ({distance} m dari titik, radius {radius} m). Absen hanya bisa di lokasi.'**
  String attendanceOutside(int distance, int radius);

  /// No description provided for @attendanceInside.
  ///
  /// In id, this message translates to:
  /// **'Di dalam radius lokasi ({distance} m dari titik, radius {radius} m).'**
  String attendanceInside(int distance, int radius);

  /// No description provided for @attendanceNoGeofence.
  ///
  /// In id, this message translates to:
  /// **'Titik lokasi/radius belum diatur Admin. Absen belum bisa dilakukan di lokasi ini.'**
  String get attendanceNoGeofence;

  /// No description provided for @attendanceMocked.
  ///
  /// In id, this message translates to:
  /// **'Lokasi palsu (mock location) terdeteksi. Matikan aplikasi lokasi palsu. Absen ditolak.'**
  String get attendanceMocked;

  /// No description provided for @attendanceSelfieTitle.
  ///
  /// In id, this message translates to:
  /// **'Selfie absensi'**
  String get attendanceSelfieTitle;

  /// No description provided for @attendanceSavedOnline.
  ///
  /// In id, this message translates to:
  /// **'Absen tersimpan dan sedang dikirim.'**
  String get attendanceSavedOnline;

  /// No description provided for @attendanceSavedOffline.
  ///
  /// In id, this message translates to:
  /// **'Absen tersimpan di HP (offline). Dikirim otomatis saat ada sinyal; jam absen dihitung server.'**
  String get attendanceSavedOffline;

  /// No description provided for @attendanceHistory.
  ///
  /// In id, this message translates to:
  /// **'Riwayat absen di HP ini'**
  String get attendanceHistory;

  /// No description provided for @attendanceHistoryEmpty.
  ///
  /// In id, this message translates to:
  /// **'Belum ada absen dari HP ini.'**
  String get attendanceHistoryEmpty;

  /// No description provided for @attendanceOfflineTag.
  ///
  /// In id, this message translates to:
  /// **'offline'**
  String get attendanceOfflineTag;

  /// No description provided for @frontCameraUnavailable.
  ///
  /// In id, this message translates to:
  /// **'Kamera depan tidak tersedia. Absen butuh selfie dengan kamera depan.'**
  String get frontCameraUnavailable;

  /// No description provided for @notificationsTitle.
  ///
  /// In id, this message translates to:
  /// **'Notifikasi'**
  String get notificationsTitle;

  /// No description provided for @notificationsEmpty.
  ///
  /// In id, this message translates to:
  /// **'Belum ada notifikasi.'**
  String get notificationsEmpty;

  /// No description provided for @notificationsReadAll.
  ///
  /// In id, this message translates to:
  /// **'Tandai semua dibaca'**
  String get notificationsReadAll;

  /// No description provided for @queueTitle.
  ///
  /// In id, this message translates to:
  /// **'Antrean kirim'**
  String get queueTitle;

  /// No description provided for @queueEmpty.
  ///
  /// In id, this message translates to:
  /// **'Tidak ada data yang menunggu dikirim.'**
  String get queueEmpty;

  /// No description provided for @syncNow.
  ///
  /// In id, this message translates to:
  /// **'Kirim sekarang'**
  String get syncNow;

  /// No description provided for @retryFailed.
  ///
  /// In id, this message translates to:
  /// **'Coba lagi yang gagal'**
  String get retryFailed;

  /// No description provided for @syncServerUnsupported.
  ///
  /// In id, this message translates to:
  /// **'Server belum mendukung sinkron offline. Data tetap aman di HP.'**
  String get syncServerUnsupported;

  /// No description provided for @syncDone.
  ///
  /// In id, this message translates to:
  /// **'Sinkron selesai.'**
  String get syncDone;

  /// No description provided for @queueStatusPending.
  ///
  /// In id, this message translates to:
  /// **'Menunggu'**
  String get queueStatusPending;

  /// No description provided for @queueStatusApplied.
  ///
  /// In id, this message translates to:
  /// **'Terkirim'**
  String get queueStatusApplied;

  /// No description provided for @queueStatusRejected.
  ///
  /// In id, this message translates to:
  /// **'Ditolak'**
  String get queueStatusRejected;

  /// No description provided for @queueStatusConflict.
  ///
  /// In id, this message translates to:
  /// **'Konflik'**
  String get queueStatusConflict;

  /// No description provided for @queueStatusFailed.
  ///
  /// In id, this message translates to:
  /// **'Gagal dikirim'**
  String get queueStatusFailed;

  /// No description provided for @queueStatusSuperseded.
  ///
  /// In id, this message translates to:
  /// **'Diganti'**
  String get queueStatusSuperseded;

  /// No description provided for @queueUsage.
  ///
  /// In id, this message translates to:
  /// **'Penyimpanan offline: {used} dari 100 MB'**
  String queueUsage(String used);

  /// No description provided for @profileTitle.
  ///
  /// In id, this message translates to:
  /// **'Profil'**
  String get profileTitle;

  /// No description provided for @profileRoles.
  ///
  /// In id, this message translates to:
  /// **'Peran'**
  String get profileRoles;

  /// No description provided for @profileEmployee.
  ///
  /// In id, this message translates to:
  /// **'Karyawan'**
  String get profileEmployee;

  /// No description provided for @profileVersion.
  ///
  /// In id, this message translates to:
  /// **'Versi aplikasi'**
  String get profileVersion;

  /// No description provided for @profileDevice.
  ///
  /// In id, this message translates to:
  /// **'ID perangkat'**
  String get profileDevice;

  /// No description provided for @profileAppearance.
  ///
  /// In id, this message translates to:
  /// **'Tampilan'**
  String get profileAppearance;

  /// No description provided for @profileAppearanceHint.
  ///
  /// In id, this message translates to:
  /// **'Sistem = ikuti pengaturan terang/gelap HP.'**
  String get profileAppearanceHint;

  /// No description provided for @themeSystem.
  ///
  /// In id, this message translates to:
  /// **'Sistem'**
  String get themeSystem;

  /// No description provided for @themeLight.
  ///
  /// In id, this message translates to:
  /// **'Terang'**
  String get themeLight;

  /// No description provided for @themeDark.
  ///
  /// In id, this message translates to:
  /// **'Gelap'**
  String get themeDark;

  /// No description provided for @pushDisabled.
  ///
  /// In id, this message translates to:
  /// **'Notifikasi push belum aktif.'**
  String get pushDisabled;

  /// No description provided for @logout.
  ///
  /// In id, this message translates to:
  /// **'Keluar'**
  String get logout;

  /// No description provided for @logoutConfirm.
  ///
  /// In id, this message translates to:
  /// **'Keluar dari aplikasi?'**
  String get logoutConfirm;

  /// No description provided for @logoutPendingWarning.
  ///
  /// In id, this message translates to:
  /// **'Masih ada {count} data belum terkirim ke server. Data ini TIDAK dihapus: tetap tersimpan terenkripsi di HP dan baru dikirim setelah Anda masuk lagi dengan akun yang sama. Jika ada sinyal, kirim dulu lewat menu Antrean.'**
  String logoutPendingWarning(int count);

  /// No description provided for @logoutAnyway.
  ///
  /// In id, this message translates to:
  /// **'Tetap keluar'**
  String get logoutAnyway;

  /// No description provided for @logoutInProgress.
  ///
  /// In id, this message translates to:
  /// **'Sedang keluar…'**
  String get logoutInProgress;

  /// No description provided for @offlineRecheck.
  ///
  /// In id, this message translates to:
  /// **'Ketuk untuk cek koneksi.'**
  String get offlineRecheck;

  /// No description provided for @stepAcknowledgeDirektur.
  ///
  /// In id, this message translates to:
  /// **'Persetujuan Direktur (Diketahui)'**
  String get stepAcknowledgeDirektur;

  /// No description provided for @budgetOverWarn.
  ///
  /// In id, this message translates to:
  /// **'Melewati batas peringatan anggaran'**
  String get budgetOverWarn;

  /// No description provided for @decisionForbidden.
  ///
  /// In id, this message translates to:
  /// **'Anda tidak dapat memutuskan pengajuan ini. Hanya PM project pengajuan ini, Direktur dan Finance yang memutuskan, masing-masing hanya pada tahapannya. Data dimuat ulang.'**
  String get decisionForbidden;

  /// No description provided for @decisionTitleAcknowledgeDirektur.
  ///
  /// In id, this message translates to:
  /// **'Setujui sebagai Direktur (Diketahui)'**
  String get decisionTitleAcknowledgeDirektur;

  /// No description provided for @decisionHintDirektur.
  ///
  /// In id, this message translates to:
  /// **'Persetujuan Direktur tercatat sebagai \"Diketahui\". Setelah itu pengajuan diteruskan ke Finance untuk Approval.'**
  String get decisionHintDirektur;

  /// No description provided for @actionAcknowledgeDirektur.
  ///
  /// In id, this message translates to:
  /// **'Setujui (Diketahui)'**
  String get actionAcknowledgeDirektur;

  /// No description provided for @decisionTitleAcknowledgePm.
  ///
  /// In id, this message translates to:
  /// **'Setujui sebagai PM project'**
  String get decisionTitleAcknowledgePm;

  /// No description provided for @decisionHintPm.
  ///
  /// In id, this message translates to:
  /// **'Pengajuan diteruskan ke Direktur.'**
  String get decisionHintPm;

  /// No description provided for @decisionTitleApproveDirektur.
  ///
  /// In id, this message translates to:
  /// **'Setujui sebagai Direktur'**
  String get decisionTitleApproveDirektur;

  /// No description provided for @decisionHintDirekturFinal.
  ///
  /// In id, this message translates to:
  /// **'Pengajuan diteruskan ke Finance untuk transfer.'**
  String get decisionHintDirekturFinal;

  /// No description provided for @actionAcknowledgePm.
  ///
  /// In id, this message translates to:
  /// **'Setujui'**
  String get actionAcknowledgePm;

  /// No description provided for @direkturViaPmNote.
  ///
  /// In id, this message translates to:
  /// **'Pengajuan Direktur — diajukan oleh PM (kebijakan owner 2026-10-10)'**
  String get direkturViaPmNote;

  /// No description provided for @noApprovalNote.
  ///
  /// In id, this message translates to:
  /// **'Tanpa persetujuan — pengajuan Direktur (kebijakan PT)'**
  String get noApprovalNote;

  /// No description provided for @noApprovalBadge.
  ///
  /// In id, this message translates to:
  /// **'Tanpa persetujuan (Direktur)'**
  String get noApprovalBadge;

  /// No description provided for @draftDirekturNoApprovalInfo.
  ///
  /// In id, this message translates to:
  /// **'Pengajuan Anda langsung ke antrian transfer Finance'**
  String get draftDirekturNoApprovalInfo;

  /// No description provided for @draftDirekturNoApprovalHint.
  ///
  /// In id, this message translates to:
  /// **'Tanpa persetujuan — kebijakan PT; Finance tetap memeriksa sebelum transfer.'**
  String get draftDirekturNoApprovalHint;

  /// No description provided for @direkturViaPmSelfNote.
  ///
  /// In id, this message translates to:
  /// **'Pengajuan Direktur — diajukan oleh PM; disetujui Direktur pemohon karena satu-satunya Direktur PT (kebijakan owner 2026-10-10)'**
  String get direkturViaPmSelfNote;

  /// No description provided for @historyTitle.
  ///
  /// In id, this message translates to:
  /// **'Riwayat'**
  String get historyTitle;

  /// No description provided for @historyEmpty.
  ///
  /// In id, this message translates to:
  /// **'Belum ada riwayat.'**
  String get historyEmpty;

  /// No description provided for @historyField.
  ///
  /// In id, this message translates to:
  /// **'Field'**
  String get historyField;

  /// No description provided for @historyChange.
  ///
  /// In id, this message translates to:
  /// **'Lama → Baru'**
  String get historyChange;

  /// No description provided for @historyReason.
  ///
  /// In id, this message translates to:
  /// **'Alasan'**
  String get historyReason;

  /// No description provided for @historySource.
  ///
  /// In id, this message translates to:
  /// **'Sumber'**
  String get historySource;

  /// No description provided for @serverReceiptLocked.
  ///
  /// In id, this message translates to:
  /// **'Nota sudah di server — tidak dapat diubah dari HP.'**
  String get serverReceiptLocked;

  /// No description provided for @lifecycleActionsTitle.
  ///
  /// In id, this message translates to:
  /// **'Aksi pengajuan'**
  String get lifecycleActionsTitle;

  /// No description provided for @actionEditOnPhone.
  ///
  /// In id, this message translates to:
  /// **'Ubah & ajukan di HP'**
  String get actionEditOnPhone;

  /// No description provided for @actionResubmit.
  ///
  /// In id, this message translates to:
  /// **'Ajukan ulang (buat draft baru)'**
  String get actionResubmit;

  /// No description provided for @actionWithdraw.
  ///
  /// In id, this message translates to:
  /// **'Tarik kembali ke Draft'**
  String get actionWithdraw;

  /// No description provided for @actionCancelRequest.
  ///
  /// In id, this message translates to:
  /// **'Batalkan pengajuan'**
  String get actionCancelRequest;

  /// No description provided for @editOnWebHint.
  ///
  /// In id, this message translates to:
  /// **'Draft ini diubah lewat web (peran Anda tidak membuat pengajuan di HP).'**
  String get editOnWebHint;

  /// No description provided for @withdrawReason.
  ///
  /// In id, this message translates to:
  /// **'Alasan tarik kembali'**
  String get withdrawReason;

  /// No description provided for @withdrawHint.
  ///
  /// In id, this message translates to:
  /// **'Pengajuan kembali ke Draft; ubah lalu ajukan lagi.'**
  String get withdrawHint;

  /// No description provided for @cancelReason.
  ///
  /// In id, this message translates to:
  /// **'Alasan pembatalan'**
  String get cancelReason;

  /// No description provided for @cancelHint.
  ///
  /// In id, this message translates to:
  /// **'Pengajuan dibatalkan dan tidak diproses lagi.'**
  String get cancelHint;

  /// No description provided for @withdrawDone.
  ///
  /// In id, this message translates to:
  /// **'Pengajuan ditarik kembali ke Draft; silakan ubah lalu kirim lagi.'**
  String get withdrawDone;

  /// No description provided for @cancelDone.
  ///
  /// In id, this message translates to:
  /// **'Pengajuan dibatalkan.'**
  String get cancelDone;

  /// No description provided for @resubmitConfirm.
  ///
  /// In id, this message translates to:
  /// **'Buat draft baru dari pengajuan yang ditolak ini?'**
  String get resubmitConfirm;

  /// No description provided for @resubmitDone.
  ///
  /// In id, this message translates to:
  /// **'Draft baru dibuat dari pengajuan yang ditolak. Periksa, ubah bila perlu, lalu ajukan.'**
  String get resubmitDone;

  /// No description provided for @tabTeam.
  ///
  /// In id, this message translates to:
  /// **'Tim'**
  String get tabTeam;

  /// No description provided for @teamReadOnlyHint.
  ///
  /// In id, this message translates to:
  /// **'Pantauan tim — hanya lihat. Pengajuan yang menunggu persetujuan Anda sebagai PM project ada di menu Persetujuan.'**
  String get teamReadOnlyHint;

  /// No description provided for @teamNoScope.
  ///
  /// In id, this message translates to:
  /// **'Anda belum menjadi PM project atau penanggung jawab pusat biaya.'**
  String get teamNoScope;

  /// No description provided for @kpiSummaryTitle.
  ///
  /// In id, this message translates to:
  /// **'Ringkasan'**
  String get kpiSummaryTitle;

  /// No description provided for @kpiTeamTitle.
  ///
  /// In id, this message translates to:
  /// **'Pantauan tim'**
  String get kpiTeamTitle;

  /// No description provided for @homeActionsTitle.
  ///
  /// In id, this message translates to:
  /// **'Aksi'**
  String get homeActionsTitle;

  /// No description provided for @kpiUnavailable.
  ///
  /// In id, this message translates to:
  /// **'Ringkasan belum bisa dimuat'**
  String get kpiUnavailable;

  /// No description provided for @kpiCashTotal.
  ///
  /// In id, this message translates to:
  /// **'Saldo kas total'**
  String get kpiCashTotal;

  /// No description provided for @kpiMonthInOut.
  ///
  /// In id, this message translates to:
  /// **'Bulan ini +{cashIn} / −{cashOut}'**
  String kpiMonthInOut(String cashIn, String cashOut);

  /// No description provided for @kpiBalanceTrend.
  ///
  /// In id, this message translates to:
  /// **'Tren saldo akhir bulan'**
  String get kpiBalanceTrend;

  /// No description provided for @kpiWaiting.
  ///
  /// In id, this message translates to:
  /// **'Pengajuan menunggu'**
  String get kpiWaiting;

  /// No description provided for @kpiWaitingSplit.
  ///
  /// In id, this message translates to:
  /// **'Diketahui {ack} · Approval {approval}'**
  String kpiWaitingSplit(int ack, int approval);

  /// No description provided for @kpiWaitingForMe.
  ///
  /// In id, this message translates to:
  /// **'{count} menunggu saya'**
  String kpiWaitingForMe(int count);

  /// No description provided for @kpiOldest.
  ///
  /// In id, this message translates to:
  /// **'tertua {days} hari'**
  String kpiOldest(int days);

  /// No description provided for @kpiDisbursedMonth.
  ///
  /// In id, this message translates to:
  /// **'Pencairan bulan ini'**
  String get kpiDisbursedMonth;

  /// No description provided for @kpiDisbursedNet.
  ///
  /// In id, this message translates to:
  /// **'{amount} dicairkan bersih'**
  String kpiDisbursedNet(String amount);

  /// No description provided for @kpiDisbursedTrend.
  ///
  /// In id, this message translates to:
  /// **'Tren pencairan bersih per bulan'**
  String get kpiDisbursedTrend;

  /// No description provided for @kpiBudgetRealized.
  ///
  /// In id, this message translates to:
  /// **'Realisasi vs anggaran'**
  String get kpiBudgetRealized;

  /// No description provided for @kpiOfBudget.
  ///
  /// In id, this message translates to:
  /// **'{realized} dari RAB {budget}'**
  String kpiOfBudget(String realized, String budget);

  /// No description provided for @kpiBudgetAlerts.
  ///
  /// In id, this message translates to:
  /// **'{over} lewat RAB · {warn} waspada'**
  String kpiBudgetAlerts(int over, int warn);

  /// No description provided for @kpiCashFlowTitle.
  ///
  /// In id, this message translates to:
  /// **'Arus kas bulanan'**
  String get kpiCashFlowTitle;

  /// No description provided for @kpiCashFlowSubtitle.
  ///
  /// In id, this message translates to:
  /// **'Masuk vs keluar, tanpa transaksi yang di-void. Ketuk bulan untuk melihat angkanya.'**
  String get kpiCashFlowSubtitle;

  /// No description provided for @kpiCashFlowSubtitleFinance.
  ///
  /// In id, this message translates to:
  /// **'Buku kas, termasuk koreksi void. Ketuk bulan untuk melihat angkanya.'**
  String get kpiCashFlowSubtitleFinance;

  /// No description provided for @kpiIn.
  ///
  /// In id, this message translates to:
  /// **'Masuk'**
  String get kpiIn;

  /// No description provided for @kpiOut.
  ///
  /// In id, this message translates to:
  /// **'Keluar'**
  String get kpiOut;

  /// No description provided for @kpiTransferQueue.
  ///
  /// In id, this message translates to:
  /// **'Antrian transfer'**
  String get kpiTransferQueue;

  /// No description provided for @kpiOverdue.
  ///
  /// In id, this message translates to:
  /// **'{count} lewat tanggal dibutuhkan'**
  String kpiOverdue(int count);

  /// No description provided for @kpiOnTime.
  ///
  /// In id, this message translates to:
  /// **'Tepat waktu'**
  String get kpiOnTime;

  /// No description provided for @kpiToVerify.
  ///
  /// In id, this message translates to:
  /// **'Menunggu verifikasi'**
  String get kpiToVerify;

  /// No description provided for @kpiToVerifySplit.
  ///
  /// In id, this message translates to:
  /// **'{lpj} LPJ · {reimburse} nota reimburse'**
  String kpiToVerifySplit(int lpj, int reimburse);

  /// No description provided for @kpiLpjToSettle.
  ///
  /// In id, this message translates to:
  /// **'Selisih LPJ'**
  String get kpiLpjToSettle;

  /// No description provided for @kpiAdvancesOverdue.
  ///
  /// In id, this message translates to:
  /// **'{count} pengajuan baru terlambat LPJ'**
  String kpiAdvancesOverdue(int count);

  /// No description provided for @kpiTeamMonth.
  ///
  /// In id, this message translates to:
  /// **'Pengajuan tim bulan ini'**
  String get kpiTeamMonth;

  /// No description provided for @kpiTeamWaiting.
  ///
  /// In id, this message translates to:
  /// **'{count} menunggu persetujuan'**
  String kpiTeamWaiting(int count);

  /// No description provided for @kpiTeamTrend.
  ///
  /// In id, this message translates to:
  /// **'Tren jumlah pengajuan tim'**
  String get kpiTeamTrend;

  /// No description provided for @kpiPerCompanyTitle.
  ///
  /// In id, this message translates to:
  /// **'Per PT'**
  String get kpiPerCompanyTitle;

  /// No description provided for @kpiSplitCash.
  ///
  /// In id, this message translates to:
  /// **'Kas {amount}'**
  String kpiSplitCash(String amount);

  /// No description provided for @kpiSplitWaiting.
  ///
  /// In id, this message translates to:
  /// **'{count} menunggu · {amount}'**
  String kpiSplitWaiting(int count, String amount);

  /// No description provided for @kpiSplitTransfer.
  ///
  /// In id, this message translates to:
  /// **'{count} antri transfer · {amount}'**
  String kpiSplitTransfer(int count, String amount);

  /// No description provided for @kpiSplitTeam.
  ///
  /// In id, this message translates to:
  /// **'{count} pengajuan · {amount}'**
  String kpiSplitTeam(int count, String amount);

  /// No description provided for @kpiTeamLpj.
  ///
  /// In id, this message translates to:
  /// **'Pengajuan Baru tim belum LPJ'**
  String get kpiTeamLpj;

  /// No description provided for @kpiLpjOverdue.
  ///
  /// In id, this message translates to:
  /// **'{count} terlambat'**
  String kpiLpjOverdue(int count);

  /// No description provided for @kpiLpjNoneOverdue.
  ///
  /// In id, this message translates to:
  /// **'Tidak ada yang terlambat'**
  String get kpiLpjNoneOverdue;

  /// No description provided for @kpiTeamBudget.
  ///
  /// In id, this message translates to:
  /// **'Realisasi anggaran project saya'**
  String get kpiTeamBudget;

  /// No description provided for @kpiMineTitle.
  ///
  /// In id, this message translates to:
  /// **'Pengajuan saya'**
  String get kpiMineTitle;

  /// No description provided for @kpiCountSum.
  ///
  /// In id, this message translates to:
  /// **'{count} · {amount}'**
  String kpiCountSum(int count, String amount);

  /// No description provided for @kpiPipelineTitle.
  ///
  /// In id, this message translates to:
  /// **'Status pengajuan'**
  String get kpiPipelineTitle;

  /// No description provided for @kpiPipelineSubtitle.
  ///
  /// In id, this message translates to:
  /// **'Posisi semua pengajuan saat ini'**
  String get kpiPipelineSubtitle;

  /// No description provided for @kpiPipelineTeamTitle.
  ///
  /// In id, this message translates to:
  /// **'Status pengajuan tim'**
  String get kpiPipelineTeamTitle;

  /// No description provided for @kpiPipelineTeamSubtitle.
  ///
  /// In id, this message translates to:
  /// **'Posisi pengajuan tim saat ini'**
  String get kpiPipelineTeamSubtitle;

  /// No description provided for @kpiPipelineMineTitle.
  ///
  /// In id, this message translates to:
  /// **'Status pengajuan saya'**
  String get kpiPipelineMineTitle;

  /// No description provided for @kpiPipelineMineSubtitle.
  ///
  /// In id, this message translates to:
  /// **'Semua pengajuan yang pernah diajukan'**
  String get kpiPipelineMineSubtitle;

  /// No description provided for @kpiPipelineEmpty.
  ///
  /// In id, this message translates to:
  /// **'Belum ada pengajuan yang diajukan.'**
  String get kpiPipelineEmpty;

  /// No description provided for @kpiCategoriesTitle.
  ///
  /// In id, this message translates to:
  /// **'Komposisi biaya per kategori'**
  String get kpiCategoriesTitle;

  /// No description provided for @kpiCategoriesSubtitle.
  ///
  /// In id, this message translates to:
  /// **'Dicairkan {from} – sekarang'**
  String kpiCategoriesSubtitle(String from);

  /// No description provided for @kpiCategoriesSubtitleTeam.
  ///
  /// In id, this message translates to:
  /// **'Dicairkan 6 bulan terakhir, tim Anda'**
  String get kpiCategoriesSubtitleTeam;

  /// No description provided for @kpiCategoriesSubtitleFinance.
  ///
  /// In id, this message translates to:
  /// **'Dicairkan 6 bulan terakhir'**
  String get kpiCategoriesSubtitleFinance;

  /// No description provided for @kpiCategoriesEmpty.
  ///
  /// In id, this message translates to:
  /// **'Belum ada biaya yang dicairkan di rentang ini.'**
  String get kpiCategoriesEmpty;

  /// No description provided for @kpiSlaTitle.
  ///
  /// In id, this message translates to:
  /// **'SLA transfer'**
  String get kpiSlaTitle;

  /// No description provided for @kpiSlaSubtitle.
  ///
  /// In id, this message translates to:
  /// **'Disetujui → ditransfer, bulan ini'**
  String get kpiSlaSubtitle;

  /// No description provided for @kpiSlaSubtitleTarget.
  ///
  /// In id, this message translates to:
  /// **'Disetujui → ditransfer, bulan ini · target {hours} jam'**
  String kpiSlaSubtitleTarget(int hours);

  /// No description provided for @kpiSlaOf.
  ///
  /// In id, this message translates to:
  /// **'dari {count} transfer dalam SLA'**
  String kpiSlaOf(int count);

  /// No description provided for @kpiSlaNone.
  ///
  /// In id, this message translates to:
  /// **'Belum ada transfer bulan ini.'**
  String get kpiSlaNone;

  /// No description provided for @kpiSlaAvgLate.
  ///
  /// In id, this message translates to:
  /// **'Rata-rata {avg} · terlambat {late}'**
  String kpiSlaAvgLate(String avg, int late);

  /// No description provided for @kpiRapMonitorTitle.
  ///
  /// In id, this message translates to:
  /// **'Monitoring RAP'**
  String get kpiRapMonitorTitle;

  /// No description provided for @kpiRapMonitorSubtitle.
  ///
  /// In id, this message translates to:
  /// **'{projects} project ber-RAP · {over} dengan item melebihi RAP'**
  String kpiRapMonitorSubtitle(int projects, int over);

  /// No description provided for @kpiRapMonitorSubtitleEmpty.
  ///
  /// In id, this message translates to:
  /// **'Realisasi pengajuan per item RAP'**
  String get kpiRapMonitorSubtitleEmpty;

  /// No description provided for @kpiRapMonitorEmpty.
  ///
  /// In id, this message translates to:
  /// **'Belum ada project dengan RAP.'**
  String get kpiRapMonitorEmpty;

  /// No description provided for @kpiRapRealised.
  ///
  /// In id, this message translates to:
  /// **'Realisasi {realised} dari rencana {planned}'**
  String kpiRapRealised(String realised, String planned);

  /// No description provided for @kpiRapOverItems.
  ///
  /// In id, this message translates to:
  /// **'{count} item melebihi RAP'**
  String kpiRapOverItems(int count);

  /// No description provided for @kpiRapSafe.
  ///
  /// In id, this message translates to:
  /// **'Aman'**
  String get kpiRapSafe;

  /// No description provided for @kpiLoansTitle.
  ///
  /// In id, this message translates to:
  /// **'Pinjaman antar project'**
  String get kpiLoansTitle;

  /// No description provided for @kpiLoansSubtitle.
  ///
  /// In id, this message translates to:
  /// **'Sisa {outstanding} · {overdue} terlambat · {pending} menunggu persetujuan'**
  String kpiLoansSubtitle(String outstanding, int overdue, int pending);

  /// No description provided for @kpiLoansOverdueSum.
  ///
  /// In id, this message translates to:
  /// **'Terlambat {amount}'**
  String kpiLoansOverdueSum(String amount);

  /// No description provided for @kpiLoansWaiting.
  ///
  /// In id, this message translates to:
  /// **'{count} pinjaman menunggu keputusan Anda'**
  String kpiLoansWaiting(int count);

  /// No description provided for @kpiLoansEmpty.
  ///
  /// In id, this message translates to:
  /// **'Belum ada pinjaman antar project yang disetujui.'**
  String get kpiLoansEmpty;

  /// No description provided for @kpiLoanRow.
  ///
  /// In id, this message translates to:
  /// **'Diterima (sisa) {borrowed} · Diberikan (sisa) {lent}'**
  String kpiLoanRow(String borrowed, String lent);

  /// No description provided for @kpiLoanOverdue.
  ///
  /// In id, this message translates to:
  /// **'{count} terlambat · {amount}'**
  String kpiLoanOverdue(int count, String amount);

  /// No description provided for @kpiLoanOnTime.
  ///
  /// In id, this message translates to:
  /// **'Tepat waktu'**
  String get kpiLoanOnTime;

  /// No description provided for @kpiRapMissingTitle.
  ///
  /// In id, this message translates to:
  /// **'Project ber-RAB belum punya RAP'**
  String get kpiRapMissingTitle;

  /// No description provided for @kpiRapMissingTeamTitle.
  ///
  /// In id, this message translates to:
  /// **'Project Anda belum punya RAP'**
  String get kpiRapMissingTeamTitle;

  /// No description provided for @kpiRapMissingSubtitle.
  ///
  /// In id, this message translates to:
  /// **'{count} project · pengajuan project ini belum bisa dikirim sampai RAP diisi (minta PM mengisi)'**
  String kpiRapMissingSubtitle(int count);

  /// No description provided for @kpiRapMissingTeamSubtitle.
  ///
  /// In id, this message translates to:
  /// **'{count} project · pengajuan project ini belum bisa dikirim sampai RAP diisi'**
  String kpiRapMissingTeamSubtitle(int count);

  /// No description provided for @kpiRapMissingBudget.
  ///
  /// In id, this message translates to:
  /// **'{kind} · RAB {budget}'**
  String kpiRapMissingBudget(String kind, String budget);

  /// No description provided for @kpiRapFill.
  ///
  /// In id, this message translates to:
  /// **'Isi RAP'**
  String get kpiRapFill;

  /// No description provided for @kpiTrendTitle.
  ///
  /// In id, this message translates to:
  /// **'Tren pengajuan'**
  String get kpiTrendTitle;

  /// No description provided for @kpiTrendSubtitle.
  ///
  /// In id, this message translates to:
  /// **'Jumlah pengajuan per bulan (tanggal pengajuan). Ketuk bulan untuk melihat angkanya.'**
  String get kpiTrendSubtitle;

  /// No description provided for @kpiTrendTeamTitle.
  ///
  /// In id, this message translates to:
  /// **'Tren pengajuan tim'**
  String get kpiTrendTeamTitle;

  /// No description provided for @kpiTrendTeamSubtitle.
  ///
  /// In id, this message translates to:
  /// **'Jumlah pengajuan per bulan, 6 bulan. Ketuk bulan untuk melihat angkanya.'**
  String get kpiTrendTeamSubtitle;

  /// No description provided for @kpiTrendMineTitle.
  ///
  /// In id, this message translates to:
  /// **'Pengajuan saya per bulan'**
  String get kpiTrendMineTitle;

  /// No description provided for @kpiTrendMineSubtitle.
  ///
  /// In id, this message translates to:
  /// **'Jumlah dan nilai pengajuan saya, 6 bulan, tanpa draft. Ketuk bulan untuk melihat angkanya.'**
  String get kpiTrendMineSubtitle;

  /// No description provided for @kpiTrendEmpty.
  ///
  /// In id, this message translates to:
  /// **'Belum ada pengajuan di rentang ini.'**
  String get kpiTrendEmpty;

  /// No description provided for @kpiTrendReadout.
  ///
  /// In id, this message translates to:
  /// **'{period}: {count} pengajuan'**
  String kpiTrendReadout(String period, int count);

  /// No description provided for @kpiTrendReadoutSum.
  ///
  /// In id, this message translates to:
  /// **'{period}: {count} pengajuan · {amount}'**
  String kpiTrendReadoutSum(String period, int count, String amount);

  /// No description provided for @kpiAccountsTitle.
  ///
  /// In id, this message translates to:
  /// **'Saldo per akun'**
  String get kpiAccountsTitle;

  /// No description provided for @kpiAccountsSubtitle.
  ///
  /// In id, this message translates to:
  /// **'Akun nonaktif bersaldo 0 disembunyikan'**
  String get kpiAccountsSubtitle;

  /// No description provided for @kpiAccountsEmpty.
  ///
  /// In id, this message translates to:
  /// **'Belum ada akun kas.'**
  String get kpiAccountsEmpty;

  /// No description provided for @kpiAccountInactive.
  ///
  /// In id, this message translates to:
  /// **'{name} (nonaktif)'**
  String kpiAccountInactive(String name);

  /// No description provided for @kpiAccountMonth.
  ///
  /// In id, this message translates to:
  /// **'Bulan ini masuk {cashIn} · keluar {cashOut}'**
  String kpiAccountMonth(String cashIn, String cashOut);

  /// No description provided for @kpiCompletenessTitle.
  ///
  /// In id, this message translates to:
  /// **'Kelengkapan nota/LPJ'**
  String get kpiCompletenessTitle;

  /// No description provided for @kpiCompletenessRatio.
  ///
  /// In id, this message translates to:
  /// **'pengajuan baru bulan ini sudah LPJ'**
  String get kpiCompletenessRatio;

  /// No description provided for @kpiCompletenessOverdue.
  ///
  /// In id, this message translates to:
  /// **'{count} LPJ terlambat'**
  String kpiCompletenessOverdue(int count);

  /// No description provided for @kpiCompletenessNoneOverdue.
  ///
  /// In id, this message translates to:
  /// **'Tidak ada LPJ terlambat'**
  String get kpiCompletenessNoneOverdue;

  /// No description provided for @kpiCompletenessWithoutLpj.
  ///
  /// In id, this message translates to:
  /// **'{count} pengajuan baru belum LPJ'**
  String kpiCompletenessWithoutLpj(int count);

  /// No description provided for @kpiCompletenessReimburse.
  ///
  /// In id, this message translates to:
  /// **'{count} nota reimburse menunggu verifikasi'**
  String kpiCompletenessReimburse(int count);

  /// No description provided for @kpiCompletenessWarnings.
  ///
  /// In id, this message translates to:
  /// **'{count} flag peringatan terbuka'**
  String kpiCompletenessWarnings(int count);

  /// No description provided for @kpiRecentCashTitle.
  ///
  /// In id, this message translates to:
  /// **'Transaksi kas terbaru'**
  String get kpiRecentCashTitle;

  /// No description provided for @kpiRecentCashSubtitle.
  ///
  /// In id, this message translates to:
  /// **'Buku kas, termasuk void & jurnal balik'**
  String get kpiRecentCashSubtitle;

  /// No description provided for @kpiRecentCashEmpty.
  ///
  /// In id, this message translates to:
  /// **'Belum ada transaksi kas.'**
  String get kpiRecentCashEmpty;

  /// No description provided for @kpiVoid.
  ///
  /// In id, this message translates to:
  /// **'Void'**
  String get kpiVoid;

  /// No description provided for @kpiCostCentersTitle.
  ///
  /// In id, this message translates to:
  /// **'Pusat biaya bulan ini'**
  String get kpiCostCentersTitle;

  /// No description provided for @kpiCostCentersTeamTitle.
  ///
  /// In id, this message translates to:
  /// **'Pusat biaya project saya bulan ini'**
  String get kpiCostCentersTeamTitle;

  /// No description provided for @kpiCostCentersEmpty.
  ///
  /// In id, this message translates to:
  /// **'Belum ada biaya pusat biaya bulan ini.'**
  String get kpiCostCentersEmpty;

  /// No description provided for @kpiAdvancesTitle.
  ///
  /// In id, this message translates to:
  /// **'Pengajuan baru belum LPJ'**
  String get kpiAdvancesTitle;

  /// No description provided for @kpiAdvancesSubtitle.
  ///
  /// In id, this message translates to:
  /// **'Terlambat bila lebih dari {days} hari sejak transfer pertama'**
  String kpiAdvancesSubtitle(int days);

  /// No description provided for @kpiAdvancesEmpty.
  ///
  /// In id, this message translates to:
  /// **'Semua pengajuan baru sudah ber-LPJ.'**
  String get kpiAdvancesEmpty;

  /// No description provided for @kpiAdvanceAge.
  ///
  /// In id, this message translates to:
  /// **'{days} hr'**
  String kpiAdvanceAge(int days);

  /// No description provided for @kpiAdvanceLate.
  ///
  /// In id, this message translates to:
  /// **'{days} hr terlambat'**
  String kpiAdvanceLate(int days);

  /// No description provided for @kpiPeriodCloseTitle.
  ///
  /// In id, this message translates to:
  /// **'Tutup buku'**
  String get kpiPeriodCloseTitle;

  /// No description provided for @kpiPeriodClosed.
  ///
  /// In id, this message translates to:
  /// **'Bulan terakhir ditutup: {period}'**
  String kpiPeriodClosed(String period);

  /// No description provided for @kpiPeriodNever.
  ///
  /// In id, this message translates to:
  /// **'Belum pernah tutup buku.'**
  String get kpiPeriodNever;

  /// No description provided for @kpiPeriodNext.
  ///
  /// In id, this message translates to:
  /// **'Bulan yang bisa ditutup: {period} (bulan lampau saja).'**
  String kpiPeriodNext(String period);

  /// No description provided for @kpiMyActions.
  ///
  /// In id, this message translates to:
  /// **'Perlu tindakan saya'**
  String get kpiMyActions;

  /// No description provided for @kpiMyActionsNone.
  ///
  /// In id, this message translates to:
  /// **'Tidak ada yang perlu Anda kerjakan'**
  String get kpiMyActionsNone;

  /// No description provided for @kpiMyActionsHint.
  ///
  /// In id, this message translates to:
  /// **'draft, revisi, nota atau LPJ'**
  String get kpiMyActionsHint;

  /// No description provided for @kpiMyProcess.
  ///
  /// In id, this message translates to:
  /// **'Sedang diproses'**
  String get kpiMyProcess;

  /// No description provided for @kpiMyProcessWaiting.
  ///
  /// In id, this message translates to:
  /// **'menunggu persetujuan {count}'**
  String kpiMyProcessWaiting(int count);

  /// No description provided for @kpiMyMonth.
  ///
  /// In id, this message translates to:
  /// **'Pengajuan {month}'**
  String kpiMyMonth(String month);

  /// No description provided for @kpiMyLatestTitle.
  ///
  /// In id, this message translates to:
  /// **'Pengajuan terbaru saya'**
  String get kpiMyLatestTitle;

  /// No description provided for @kpiMyLatestSubtitle.
  ///
  /// In id, this message translates to:
  /// **'10 terbaru · nominal = grand total'**
  String get kpiMyLatestSubtitle;

  /// No description provided for @kpiMyLatestEmpty.
  ///
  /// In id, this message translates to:
  /// **'Anda belum punya pengajuan.'**
  String get kpiMyLatestEmpty;

  /// No description provided for @kpiMyDraftTitle.
  ///
  /// In id, this message translates to:
  /// **'Draft \"{title}\"'**
  String kpiMyDraftTitle(String title);

  /// No description provided for @kpiMyDone.
  ///
  /// In id, this message translates to:
  /// **'Selesai'**
  String get kpiMyDone;

  /// No description provided for @kpiMyExit.
  ///
  /// In id, this message translates to:
  /// **'{count} ditolak/dibatalkan'**
  String kpiMyExit(int count);

  /// No description provided for @kpiAdminUsers.
  ///
  /// In id, this message translates to:
  /// **'User tanpa karyawan/peran'**
  String get kpiAdminUsers;

  /// No description provided for @kpiAdminProjects.
  ///
  /// In id, this message translates to:
  /// **'Project tanpa PM'**
  String get kpiAdminProjects;

  /// No description provided for @kpiAdminComplete.
  ///
  /// In id, this message translates to:
  /// **'Lengkap'**
  String get kpiAdminComplete;

  /// No description provided for @kpiAdminIncomplete.
  ///
  /// In id, this message translates to:
  /// **'Perlu dilengkapi'**
  String get kpiAdminIncomplete;

  /// No description provided for @kpiAdminWebHint.
  ///
  /// In id, this message translates to:
  /// **'Lengkapi data master dan lihat audit log di web admin.'**
  String get kpiAdminWebHint;

  /// No description provided for @routeErrorTitle.
  ///
  /// In id, this message translates to:
  /// **'Halaman tidak bisa dibuka'**
  String get routeErrorTitle;

  /// No description provided for @routeErrorBody.
  ///
  /// In id, this message translates to:
  /// **'Terjadi kesalahan saat membuka halaman ini. Kembali ke beranda lalu coba lagi.'**
  String get routeErrorBody;

  /// No description provided for @routeErrorHome.
  ///
  /// In id, this message translates to:
  /// **'Ke beranda'**
  String get routeErrorHome;

  /// No description provided for @actionProgress.
  ///
  /// In id, this message translates to:
  /// **'Laporan progress'**
  String get actionProgress;

  /// No description provided for @actionProgressRead.
  ///
  /// In id, this message translates to:
  /// **'Progress project'**
  String get actionProgressRead;

  /// No description provided for @progressPendingCount.
  ///
  /// In id, this message translates to:
  /// **'{count} laporan belum terkirim'**
  String progressPendingCount(int count);

  /// No description provided for @actionAttendanceSub.
  ///
  /// In id, this message translates to:
  /// **'Absen masuk/pulang, rekap bulanan'**
  String get actionAttendanceSub;

  /// No description provided for @actionAttendanceOffSub.
  ///
  /// In id, this message translates to:
  /// **'Rekap bulanan (absen dari aplikasi belum diaktifkan Admin)'**
  String get actionAttendanceOffSub;

  /// No description provided for @actionAttendanceTeamSub.
  ///
  /// In id, this message translates to:
  /// **'Kehadiran tim hari ini'**
  String get actionAttendanceTeamSub;

  /// No description provided for @seeAll.
  ///
  /// In id, this message translates to:
  /// **'Lihat semua'**
  String get seeAll;

  /// No description provided for @attendanceTabCheck.
  ///
  /// In id, this message translates to:
  /// **'Absen'**
  String get attendanceTabCheck;

  /// No description provided for @attendanceTabRecap.
  ///
  /// In id, this message translates to:
  /// **'Rekap'**
  String get attendanceTabRecap;

  /// No description provided for @attendanceTabTeam.
  ///
  /// In id, this message translates to:
  /// **'Tim'**
  String get attendanceTabTeam;

  /// No description provided for @attendanceLocation.
  ///
  /// In id, this message translates to:
  /// **'Lokasi (site / project / pusat biaya)'**
  String get attendanceLocation;

  /// No description provided for @attendanceRadius.
  ///
  /// In id, this message translates to:
  /// **'radius {meters} m'**
  String attendanceRadius(int meters);

  /// No description provided for @attendanceCheckDistance.
  ///
  /// In id, this message translates to:
  /// **'Cek jarak ke lokasi'**
  String get attendanceCheckDistance;

  /// No description provided for @siteProject.
  ///
  /// In id, this message translates to:
  /// **'Project'**
  String get siteProject;

  /// No description provided for @siteCostCenter.
  ///
  /// In id, this message translates to:
  /// **'Pusat biaya'**
  String get siteCostCenter;

  /// No description provided for @siteSite.
  ///
  /// In id, this message translates to:
  /// **'Site'**
  String get siteSite;

  /// No description provided for @siteHome.
  ///
  /// In id, this message translates to:
  /// **'Site penempatan'**
  String get siteHome;

  /// No description provided for @siteHomeBadge.
  ///
  /// In id, this message translates to:
  /// **'Penempatan'**
  String get siteHomeBadge;

  /// No description provided for @siteHeadOffice.
  ///
  /// In id, this message translates to:
  /// **'Kantor pusat'**
  String get siteHeadOffice;

  /// No description provided for @siteHeadOfficeBadge.
  ///
  /// In id, this message translates to:
  /// **'Pusat'**
  String get siteHeadOfficeBadge;

  /// No description provided for @attendanceDetect.
  ///
  /// In id, this message translates to:
  /// **'Deteksi lokasi otomatis'**
  String get attendanceDetect;

  /// No description provided for @attendanceDetected.
  ///
  /// In id, this message translates to:
  /// **'Lokasi terdeteksi otomatis: {name} ({distance} m dari titik).'**
  String attendanceDetected(String name, int distance);

  /// No description provided for @attendanceDetectedOverlap.
  ///
  /// In id, this message translates to:
  /// **'Anda berada di {count} area absen yang bertumpuk. Dipilih yang terdekat; pilih lokasi lain di bawah bila perlu.'**
  String attendanceDetectedOverlap(int count);

  /// No description provided for @attendanceDetectNone.
  ///
  /// In id, this message translates to:
  /// **'Posisi Anda di luar semua area absen terdaftar. Terdekat: {name} ({distance} m). Mendekatlah ke lokasi atau pilih lokasi secara manual.'**
  String attendanceDetectNone(String name, int distance);

  /// No description provided for @attendanceDetectNoPoint.
  ///
  /// In id, this message translates to:
  /// **'Belum ada lokasi absen dengan titik koordinat. Hubungi Admin.'**
  String get attendanceDetectNoPoint;

  /// No description provided for @attendanceAreaChoice.
  ///
  /// In id, this message translates to:
  /// **'Area absen di posisi Anda'**
  String get attendanceAreaChoice;

  /// No description provided for @attendanceTypeOnsite.
  ///
  /// In id, this message translates to:
  /// **'Karyawan OnSite: absen di dalam radius lokasi yang dipilih (project / pusat biaya terdaftar PT).'**
  String get attendanceTypeOnsite;

  /// No description provided for @attendanceTypeNonOnsite.
  ///
  /// In id, this message translates to:
  /// **'Karyawan Non-OnSite: absen masuk / pulang di mana saja — di dalam radius lokasi terdaftar PT tercatat di lokasi itu (dipilih otomatis), di luar semua lokasi dicatat \"Di luar area\".'**
  String get attendanceTypeNonOnsite;

  /// No description provided for @attendanceOutsideArea.
  ///
  /// In id, this message translates to:
  /// **'Di luar area'**
  String get attendanceOutsideArea;

  /// No description provided for @attendanceOutsideAreaHint.
  ///
  /// In id, this message translates to:
  /// **'Karyawan Non-OnSite: di luar lokasi terdaftar, absen tetap bisa dan dicatat \"Di luar area\".'**
  String get attendanceOutsideAreaHint;

  /// No description provided for @attendanceDetectOutsideArea.
  ///
  /// In id, this message translates to:
  /// **'Di luar lokasi terdaftar — absen dicatat \"Di luar area\" (ref. {name}).'**
  String attendanceDetectOutsideArea(String name);

  /// No description provided for @attendanceNoReference.
  ///
  /// In id, this message translates to:
  /// **'Absen \"Di luar area\" belum bisa: site penempatan / kantor pusat PT belum ditetapkan Admin.'**
  String get attendanceNoReference;

  /// No description provided for @attendanceNonOnsiteOutside.
  ///
  /// In id, this message translates to:
  /// **'Di luar lokasi terdaftar — absen dicatat \"Di luar area\"'**
  String get attendanceNonOnsiteOutside;

  /// No description provided for @distanceInside.
  ///
  /// In id, this message translates to:
  /// **'Di dalam area absen'**
  String get distanceInside;

  /// No description provided for @distanceOutside.
  ///
  /// In id, this message translates to:
  /// **'Di luar area absen'**
  String get distanceOutside;

  /// No description provided for @distanceDetail.
  ///
  /// In id, this message translates to:
  /// **'Radius {radius} m + toleransi GPS {allowance} m (akurasi GPS ±{accuracy} m, maks. 50 m dihitung).'**
  String distanceDetail(int radius, int allowance, int accuracy);

  /// No description provided for @dowMon.
  ///
  /// In id, this message translates to:
  /// **'Sen'**
  String get dowMon;

  /// No description provided for @dowTue.
  ///
  /// In id, this message translates to:
  /// **'Sel'**
  String get dowTue;

  /// No description provided for @dowWed.
  ///
  /// In id, this message translates to:
  /// **'Rab'**
  String get dowWed;

  /// No description provided for @dowThu.
  ///
  /// In id, this message translates to:
  /// **'Kam'**
  String get dowThu;

  /// No description provided for @dowFri.
  ///
  /// In id, this message translates to:
  /// **'Jum'**
  String get dowFri;

  /// No description provided for @dowSat.
  ///
  /// In id, this message translates to:
  /// **'Sab'**
  String get dowSat;

  /// No description provided for @dowSun.
  ///
  /// In id, this message translates to:
  /// **'Min'**
  String get dowSun;

  /// No description provided for @recapPrevMonth.
  ///
  /// In id, this message translates to:
  /// **'Bulan sebelumnya'**
  String get recapPrevMonth;

  /// No description provided for @recapNextMonth.
  ///
  /// In id, this message translates to:
  /// **'Bulan berikutnya'**
  String get recapNextMonth;

  /// No description provided for @recapSchedule.
  ///
  /// In id, this message translates to:
  /// **'Jadwal {name}: {start}–{end}, toleransi {tolerance} menit'**
  String recapSchedule(String name, String start, String end, int tolerance);

  /// No description provided for @recapPresent.
  ///
  /// In id, this message translates to:
  /// **'Hadir'**
  String get recapPresent;

  /// No description provided for @recapWorkingDays.
  ///
  /// In id, this message translates to:
  /// **'dari hari kerja s.d. hari ini'**
  String get recapWorkingDays;

  /// No description provided for @recapWorkHours.
  ///
  /// In id, this message translates to:
  /// **'Total jam kerja'**
  String get recapWorkHours;

  /// No description provided for @recapLate.
  ///
  /// In id, this message translates to:
  /// **'Terlambat'**
  String get recapLate;

  /// No description provided for @recapEarlyLeave.
  ///
  /// In id, this message translates to:
  /// **'Pulang cepat'**
  String get recapEarlyLeave;

  /// No description provided for @recapAbsent.
  ///
  /// In id, this message translates to:
  /// **'Tidak hadir'**
  String get recapAbsent;

  /// No description provided for @recapIncomplete.
  ///
  /// In id, this message translates to:
  /// **'Belum absen pulang'**
  String get recapIncomplete;

  /// No description provided for @recapDays.
  ///
  /// In id, this message translates to:
  /// **'{count} hari'**
  String recapDays(int count);

  /// No description provided for @recapMinutes.
  ///
  /// In id, this message translates to:
  /// **'{count} menit'**
  String recapMinutes(int count);

  /// No description provided for @recapStatusDone.
  ///
  /// In id, this message translates to:
  /// **'Selesai'**
  String get recapStatusDone;

  /// No description provided for @recapStatusPresent.
  ///
  /// In id, this message translates to:
  /// **'Hadir'**
  String get recapStatusPresent;

  /// No description provided for @recapStatusNotYet.
  ///
  /// In id, this message translates to:
  /// **'Belum absen'**
  String get recapStatusNotYet;

  /// No description provided for @recapStatusAbsent.
  ///
  /// In id, this message translates to:
  /// **'Tidak hadir'**
  String get recapStatusAbsent;

  /// No description provided for @recapStatusHoliday.
  ///
  /// In id, this message translates to:
  /// **'Libur'**
  String get recapStatusHoliday;

  /// No description provided for @recapStatusNoSchedule.
  ///
  /// In id, this message translates to:
  /// **'Tanpa jadwal'**
  String get recapStatusNoSchedule;

  /// No description provided for @recapLegendMark.
  ///
  /// In id, this message translates to:
  /// **'terlambat / oleh PM / dikoreksi'**
  String get recapLegendMark;

  /// No description provided for @recapInOut.
  ///
  /// In id, this message translates to:
  /// **'Masuk {checkIn} · Pulang {checkOut}'**
  String recapInOut(String checkIn, String checkOut);

  /// No description provided for @recapWorked.
  ///
  /// In id, this message translates to:
  /// **'Jam kerja: {duration}'**
  String recapWorked(String duration);

  /// No description provided for @recapLateBy.
  ///
  /// In id, this message translates to:
  /// **'Terlambat {minutes} menit'**
  String recapLateBy(int minutes);

  /// No description provided for @recapEarlyBy.
  ///
  /// In id, this message translates to:
  /// **'Pulang cepat {minutes} menit'**
  String recapEarlyBy(int minutes);

  /// No description provided for @recapOnBehalf.
  ///
  /// In id, this message translates to:
  /// **'Diabsenkan oleh PM: {names}'**
  String recapOnBehalf(String names);

  /// No description provided for @recapCorrected.
  ///
  /// In id, this message translates to:
  /// **'Jam absen dikoreksi (T10).'**
  String get recapCorrected;

  /// No description provided for @recapFlags.
  ///
  /// In id, this message translates to:
  /// **'Penanda: {flags}'**
  String recapFlags(String flags);

  /// No description provided for @recapMemberTitle.
  ///
  /// In id, this message translates to:
  /// **'Rekap absensi karyawan'**
  String get recapMemberTitle;

  /// No description provided for @recapViewOwn.
  ///
  /// In id, this message translates to:
  /// **'Saya'**
  String get recapViewOwn;

  /// No description provided for @recapViewTeam.
  ///
  /// In id, this message translates to:
  /// **'Tim'**
  String get recapViewTeam;

  /// No description provided for @recapNoEmployee.
  ///
  /// In id, this message translates to:
  /// **'Akun Anda belum terhubung ke data karyawan. Hubungi Admin.'**
  String get recapNoEmployee;

  /// No description provided for @teamRecapEmpty.
  ///
  /// In id, this message translates to:
  /// **'Belum ada karyawan dalam rekap bulan ini.'**
  String get teamRecapEmpty;

  /// No description provided for @teamRecapCount.
  ///
  /// In id, this message translates to:
  /// **'{count} karyawan'**
  String teamRecapCount(int count);

  /// No description provided for @teamStatusNotYet.
  ///
  /// In id, this message translates to:
  /// **'Belum absen'**
  String get teamStatusNotYet;

  /// No description provided for @teamStatusPresent.
  ///
  /// In id, this message translates to:
  /// **'Hadir'**
  String get teamStatusPresent;

  /// No description provided for @teamStatusDone.
  ///
  /// In id, this message translates to:
  /// **'Selesai'**
  String get teamStatusDone;

  /// No description provided for @teamAll.
  ///
  /// In id, this message translates to:
  /// **'Semua {count}'**
  String teamAll(int count);

  /// No description provided for @teamEmpty.
  ///
  /// In id, this message translates to:
  /// **'Tidak ada anggota tim dengan status ini.'**
  String get teamEmpty;

  /// No description provided for @teamIn.
  ///
  /// In id, this message translates to:
  /// **'Masuk'**
  String get teamIn;

  /// No description provided for @teamOut.
  ///
  /// In id, this message translates to:
  /// **'Pulang'**
  String get teamOut;

  /// No description provided for @teamOnBehalfTag.
  ///
  /// In id, this message translates to:
  /// **'Oleh PM'**
  String get teamOnBehalfTag;

  /// No description provided for @teamCorrectedTag.
  ///
  /// In id, this message translates to:
  /// **'Dikoreksi'**
  String get teamCorrectedTag;

  /// No description provided for @onBehalfAction.
  ///
  /// In id, this message translates to:
  /// **'Absenkan anggota tim'**
  String get onBehalfAction;

  /// No description provided for @onBehalfDisabled.
  ///
  /// In id, this message translates to:
  /// **'Absen atas nama belum bisa: absensi dari aplikasi belum diaktifkan Admin (Setting perusahaan).'**
  String get onBehalfDisabled;

  /// No description provided for @onBehalfTitle.
  ///
  /// In id, this message translates to:
  /// **'Absenkan karyawan'**
  String get onBehalfTitle;

  /// No description provided for @onBehalfIntro.
  ///
  /// In id, this message translates to:
  /// **'Untuk karyawan yang tidak bisa absen sendiri (PM: anggota tim; Admin Staff: semua karyawan PT, juga tanpa akun). Lokasi diambil dari HP Anda, foto karyawan diambil dengan kamera HP Anda. Nama Anda dan alasannya tercatat.'**
  String get onBehalfIntro;

  /// No description provided for @onBehalfNoTeam.
  ///
  /// In id, this message translates to:
  /// **'Belum ada anggota tim yang ditugaskan hari ini (data tim dari server; tarik ulang di Beranda saat online).'**
  String get onBehalfNoTeam;

  /// No description provided for @onBehalfEmployee.
  ///
  /// In id, this message translates to:
  /// **'Karyawan'**
  String get onBehalfEmployee;

  /// No description provided for @onBehalfNoAccount.
  ///
  /// In id, this message translates to:
  /// **'tanpa akun'**
  String get onBehalfNoAccount;

  /// No description provided for @onBehalfReason.
  ///
  /// In id, this message translates to:
  /// **'Alasan (wajib)'**
  String get onBehalfReason;

  /// No description provided for @onBehalfReasonHint.
  ///
  /// In id, this message translates to:
  /// **'Contoh: tidak punya HP / HP rusak'**
  String get onBehalfReasonHint;

  /// No description provided for @onBehalfCamera.
  ///
  /// In id, this message translates to:
  /// **'Kamera untuk foto karyawan'**
  String get onBehalfCamera;

  /// No description provided for @lensBack.
  ///
  /// In id, this message translates to:
  /// **'Belakang'**
  String get lensBack;

  /// No description provided for @lensFront.
  ///
  /// In id, this message translates to:
  /// **'Depan'**
  String get lensFront;

  /// No description provided for @onBehalfCheckIn.
  ///
  /// In id, this message translates to:
  /// **'Absenkan masuk'**
  String get onBehalfCheckIn;

  /// No description provided for @onBehalfCheckOut.
  ///
  /// In id, this message translates to:
  /// **'Absenkan pulang'**
  String get onBehalfCheckOut;

  /// No description provided for @onBehalfPhotoTitle.
  ///
  /// In id, this message translates to:
  /// **'Foto {name}'**
  String onBehalfPhotoTitle(String name);

  /// No description provided for @onBehalfSavedOnline.
  ///
  /// In id, this message translates to:
  /// **'Absen {name} tersimpan dan sedang dikirim.'**
  String onBehalfSavedOnline(String name);

  /// No description provided for @onBehalfSavedOffline.
  ///
  /// In id, this message translates to:
  /// **'Absen {name} tersimpan di HP (offline). Dikirim otomatis saat ada sinyal.'**
  String onBehalfSavedOffline(String name);

  /// No description provided for @correctionTitleIn.
  ///
  /// In id, this message translates to:
  /// **'Koreksi jam masuk'**
  String get correctionTitleIn;

  /// No description provided for @correctionTitleOut.
  ///
  /// In id, this message translates to:
  /// **'Koreksi jam pulang'**
  String get correctionTitleOut;

  /// No description provided for @correctionOld.
  ///
  /// In id, this message translates to:
  /// **'Tercatat: {date} {time}'**
  String correctionOld(String date, String time);

  /// No description provided for @correctionNew.
  ///
  /// In id, this message translates to:
  /// **'Jam baru: {time}'**
  String correctionNew(String time);

  /// No description provided for @correctionReason.
  ///
  /// In id, this message translates to:
  /// **'Alasan koreksi (wajib)'**
  String get correctionReason;

  /// No description provided for @correctionReasonHelp.
  ///
  /// In id, this message translates to:
  /// **'Tanggal tetap sama; jam lama dan baru tercatat di audit.'**
  String get correctionReasonHelp;

  /// No description provided for @correctionSaved.
  ///
  /// In id, this message translates to:
  /// **'Koreksi absensi tersimpan.'**
  String get correctionSaved;

  /// No description provided for @progressTitle.
  ///
  /// In id, this message translates to:
  /// **'Progress project'**
  String get progressTitle;

  /// No description provided for @progressTabReports.
  ///
  /// In id, this message translates to:
  /// **'Laporan'**
  String get progressTabReports;

  /// No description provided for @progressTabProjects.
  ///
  /// In id, this message translates to:
  /// **'Project'**
  String get progressTabProjects;

  /// No description provided for @progressNew.
  ///
  /// In id, this message translates to:
  /// **'Laporan baru'**
  String get progressNew;

  /// No description provided for @progressHomeTitle.
  ///
  /// In id, this message translates to:
  /// **'Progress fisik vs anggaran'**
  String get progressHomeTitle;

  /// No description provided for @progressLocalTitle.
  ///
  /// In id, this message translates to:
  /// **'Di HP ini (belum diterima server)'**
  String get progressLocalTitle;

  /// No description provided for @progressServerTitle.
  ///
  /// In id, this message translates to:
  /// **'Laporan terbaru'**
  String get progressServerTitle;

  /// No description provided for @progressFilterProject.
  ///
  /// In id, this message translates to:
  /// **'Filter project'**
  String get progressFilterProject;

  /// No description provided for @progressFilterAll.
  ///
  /// In id, this message translates to:
  /// **'Semua project'**
  String get progressFilterAll;

  /// No description provided for @progressListOffline.
  ///
  /// In id, this message translates to:
  /// **'Daftar laporan butuh koneksi internet. Laporan baru tetap bisa dibuat offline.'**
  String get progressListOffline;

  /// No description provided for @progressListEmpty.
  ///
  /// In id, this message translates to:
  /// **'Belum ada laporan progress.'**
  String get progressListEmpty;

  /// No description provided for @progressProjectsIntro.
  ///
  /// In id, this message translates to:
  /// **'Selisih = % anggaran terpakai − % progress fisik. Hijau aman, kuning perlu dicek, merah anggaran jauh mendahului pekerjaan.'**
  String get progressProjectsIntro;

  /// No description provided for @progressProjectsEmpty.
  ///
  /// In id, this message translates to:
  /// **'Belum ada project.'**
  String get progressProjectsEmpty;

  /// No description provided for @progressPhysical.
  ///
  /// In id, this message translates to:
  /// **'Progress fisik'**
  String get progressPhysical;

  /// No description provided for @progressBudgetUsed.
  ///
  /// In id, this message translates to:
  /// **'Anggaran terpakai'**
  String get progressBudgetUsed;

  /// No description provided for @progressGap.
  ///
  /// In id, this message translates to:
  /// **'Selisih {value}'**
  String progressGap(String value);

  /// No description provided for @progressStagesIncomplete.
  ///
  /// In id, this message translates to:
  /// **'Bobot tahapan baru {value} (harus 100%).'**
  String progressStagesIncomplete(String value);

  /// No description provided for @progressNoReportYet.
  ///
  /// In id, this message translates to:
  /// **'Belum ada laporan progress.'**
  String get progressNoReportYet;

  /// No description provided for @progressLastReport.
  ///
  /// In id, this message translates to:
  /// **'Laporan terakhir {date} · {count} laporan'**
  String progressLastReport(String date, int count);

  /// No description provided for @progressToneOk.
  ///
  /// In id, this message translates to:
  /// **'Sesuai'**
  String get progressToneOk;

  /// No description provided for @progressToneWarn.
  ///
  /// In id, this message translates to:
  /// **'Perlu dicek'**
  String get progressToneWarn;

  /// No description provided for @progressToneBad.
  ///
  /// In id, this message translates to:
  /// **'Anggaran mendahului'**
  String get progressToneBad;

  /// No description provided for @progressToneNone.
  ///
  /// In id, this message translates to:
  /// **'Belum bisa dihitung'**
  String get progressToneNone;

  /// No description provided for @progressRemovePhoto.
  ///
  /// In id, this message translates to:
  /// **'Hapus foto'**
  String get progressRemovePhoto;

  /// No description provided for @progressStateQueued.
  ///
  /// In id, this message translates to:
  /// **'Menunggu kirim'**
  String get progressStateQueued;

  /// No description provided for @progressStateLocal.
  ///
  /// In id, this message translates to:
  /// **'Belum terkirim'**
  String get progressStateLocal;

  /// No description provided for @progressStateConflict.
  ///
  /// In id, this message translates to:
  /// **'Konflik'**
  String get progressStateConflict;

  /// No description provided for @progressStateRejected.
  ///
  /// In id, this message translates to:
  /// **'Ditolak'**
  String get progressStateRejected;

  /// No description provided for @progressStateSynced.
  ///
  /// In id, this message translates to:
  /// **'Terkirim'**
  String get progressStateSynced;

  /// No description provided for @progressEditTag.
  ///
  /// In id, this message translates to:
  /// **'edit'**
  String get progressEditTag;

  /// No description provided for @progressPhotoCount.
  ///
  /// In id, this message translates to:
  /// **'{count} foto'**
  String progressPhotoCount(int count);

  /// No description provided for @progressConflictHint.
  ///
  /// In id, this message translates to:
  /// **'Ketuk untuk memilih versi yang dipakai.'**
  String get progressConflictHint;

  /// No description provided for @progressOfflineTag.
  ///
  /// In id, this message translates to:
  /// **'offline'**
  String get progressOfflineTag;

  /// No description provided for @progressEditableTag.
  ///
  /// In id, this message translates to:
  /// **'bisa diedit'**
  String get progressEditableTag;

  /// No description provided for @progressPhotoTitle.
  ///
  /// In id, this message translates to:
  /// **'Foto progress'**
  String get progressPhotoTitle;

  /// No description provided for @progressEditTitle.
  ///
  /// In id, this message translates to:
  /// **'Edit laporan progress'**
  String get progressEditTitle;

  /// No description provided for @progressNewTitle.
  ///
  /// In id, this message translates to:
  /// **'Laporan progress harian'**
  String get progressNewTitle;

  /// No description provided for @progressNotFound.
  ///
  /// In id, this message translates to:
  /// **'Laporan tidak ditemukan di HP ini.'**
  String get progressNotFound;

  /// No description provided for @progressPickProject.
  ///
  /// In id, this message translates to:
  /// **'Pilih project.'**
  String get progressPickProject;

  /// No description provided for @progressPickStage.
  ///
  /// In id, this message translates to:
  /// **'Pilih tahapan.'**
  String get progressPickStage;

  /// No description provided for @progressPhotoFailed.
  ///
  /// In id, this message translates to:
  /// **'Foto gagal diproses. Ambil ulang foto.'**
  String get progressPhotoFailed;

  /// No description provided for @progressSent.
  ///
  /// In id, this message translates to:
  /// **'Laporan terkirim.'**
  String get progressSent;

  /// No description provided for @progressQueuedOnline.
  ///
  /// In id, this message translates to:
  /// **'Laporan tersimpan dan sedang dikirim.'**
  String get progressQueuedOnline;

  /// No description provided for @progressQueuedOffline.
  ///
  /// In id, this message translates to:
  /// **'Laporan tersimpan di HP (offline). Dikirim otomatis saat ada sinyal.'**
  String get progressQueuedOffline;

  /// No description provided for @progressKeptLocal.
  ///
  /// In id, this message translates to:
  /// **'Tidak ada koneksi. Laporan disimpan di HP; kirim dari menu Progress saat online.'**
  String get progressKeptLocal;

  /// No description provided for @progressDiscardTitle.
  ///
  /// In id, this message translates to:
  /// **'Hapus laporan ini?'**
  String get progressDiscardTitle;

  /// No description provided for @progressDiscardBody.
  ///
  /// In id, this message translates to:
  /// **'Laporan dan fotonya dihapus dari HP. Server belum menerimanya.'**
  String get progressDiscardBody;

  /// No description provided for @progressOnlineOnlyNote.
  ///
  /// In id, this message translates to:
  /// **'Server belum mengizinkan kirim offline: laporan dikirim langsung (butuh internet).'**
  String get progressOnlineOnlyNote;

  /// No description provided for @progressOnlineOnlyOffline.
  ///
  /// In id, this message translates to:
  /// **'Anda offline dan server belum mengizinkan kirim offline. Laporan disimpan di HP dan dikirim saat online.'**
  String get progressOnlineOnlyOffline;

  /// No description provided for @progressEditWindow.
  ///
  /// In id, this message translates to:
  /// **'Bisa diedit sampai {time}.'**
  String progressEditWindow(String time);

  /// No description provided for @progressProject.
  ///
  /// In id, this message translates to:
  /// **'Project'**
  String get progressProject;

  /// No description provided for @progressNoProjects.
  ///
  /// In id, this message translates to:
  /// **'Tidak ada project untuk Anda.'**
  String get progressNoProjects;

  /// No description provided for @progressStagesCached.
  ///
  /// In id, this message translates to:
  /// **'Offline: tahapan dan % dari data terakhir di HP; server memeriksa ulang saat kirim.'**
  String get progressStagesCached;

  /// No description provided for @progressStage.
  ///
  /// In id, this message translates to:
  /// **'Tahapan'**
  String get progressStage;

  /// No description provided for @progressStageOption.
  ///
  /// In id, this message translates to:
  /// **'{name} (bobot {weight}, sekarang {pct})'**
  String progressStageOption(String name, String weight, String pct);

  /// No description provided for @progressPctTitle.
  ///
  /// In id, this message translates to:
  /// **'Progress tahapan {stage}'**
  String progressPctTitle(String stage);

  /// No description provided for @progressPctBefore.
  ///
  /// In id, this message translates to:
  /// **'Sebelum laporan: {value}'**
  String progressPctBefore(String value);

  /// No description provided for @progressPctAfterLabel.
  ///
  /// In id, this message translates to:
  /// **'Progress setelah pekerjaan'**
  String get progressPctAfterLabel;

  /// No description provided for @progressPctDelta.
  ///
  /// In id, this message translates to:
  /// **'Naik {value} dari sebelumnya.'**
  String progressPctDelta(String value);

  /// No description provided for @progressWork.
  ///
  /// In id, this message translates to:
  /// **'Pekerjaan'**
  String get progressWork;

  /// No description provided for @progressWorkHint.
  ///
  /// In id, this message translates to:
  /// **'Pekerjaan yang dilakukan hari ini'**
  String get progressWorkHint;

  /// No description provided for @progressIssues.
  ///
  /// In id, this message translates to:
  /// **'Kendala (opsional)'**
  String get progressIssues;

  /// No description provided for @progressPhotosTitle.
  ///
  /// In id, this message translates to:
  /// **'Foto ({count}/{max})'**
  String progressPhotosTitle(int count, int max);

  /// No description provided for @progressPhotosOnServer.
  ///
  /// In id, this message translates to:
  /// **'{count} foto sudah di server (foto tidak bisa dihapus, hanya ditambah).'**
  String progressPhotosOnServer(int count);

  /// No description provided for @progressAddPhoto.
  ///
  /// In id, this message translates to:
  /// **'Foto'**
  String get progressAddPhoto;

  /// No description provided for @progressReason.
  ///
  /// In id, this message translates to:
  /// **'Alasan edit (wajib)'**
  String get progressReason;

  /// No description provided for @progressReasonHelp.
  ///
  /// In id, this message translates to:
  /// **'Tercatat di riwayat audit laporan.'**
  String get progressReasonHelp;

  /// No description provided for @progressSaveQueue.
  ///
  /// In id, this message translates to:
  /// **'Simpan & kirim'**
  String get progressSaveQueue;

  /// No description provided for @progressSendOnline.
  ///
  /// In id, this message translates to:
  /// **'Kirim laporan'**
  String get progressSendOnline;

  /// No description provided for @progressDetailTitle.
  ///
  /// In id, this message translates to:
  /// **'Laporan progress'**
  String get progressDetailTitle;

  /// No description provided for @progressWeight.
  ///
  /// In id, this message translates to:
  /// **'bobot {value}'**
  String progressWeight(String value);

  /// No description provided for @progressStageBeforeAfter.
  ///
  /// In id, this message translates to:
  /// **'Tahapan (sebelumnya {before})'**
  String progressStageBeforeAfter(String before);

  /// No description provided for @progressProjectBeforeAfter.
  ///
  /// In id, this message translates to:
  /// **'Project (sebelumnya {before})'**
  String progressProjectBeforeAfter(String before);

  /// No description provided for @progressNoPhotos.
  ///
  /// In id, this message translates to:
  /// **'Tanpa foto.'**
  String get progressNoPhotos;

  /// No description provided for @progressDate.
  ///
  /// In id, this message translates to:
  /// **'Tanggal'**
  String get progressDate;

  /// No description provided for @progressReporter.
  ///
  /// In id, this message translates to:
  /// **'Pelapor'**
  String get progressReporter;

  /// No description provided for @progressReceivedAt.
  ///
  /// In id, this message translates to:
  /// **'Diterima server'**
  String get progressReceivedAt;

  /// No description provided for @progressTimeTrust.
  ///
  /// In id, this message translates to:
  /// **'dibuat offline (waktu: {trust})'**
  String progressTimeTrust(String trust);

  /// No description provided for @progressFlags.
  ///
  /// In id, this message translates to:
  /// **'Penanda'**
  String get progressFlags;

  /// No description provided for @progressEditableUntil.
  ///
  /// In id, this message translates to:
  /// **'Bisa diedit s.d.'**
  String get progressEditableUntil;

  /// No description provided for @progressEdit.
  ///
  /// In id, this message translates to:
  /// **'Edit laporan (≤ 24 jam)'**
  String get progressEdit;

  /// No description provided for @progressConflictTitle.
  ///
  /// In id, this message translates to:
  /// **'Konflik laporan'**
  String get progressConflictTitle;

  /// No description provided for @progressConflictGone.
  ///
  /// In id, this message translates to:
  /// **'Konflik sudah diselesaikan.'**
  String get progressConflictGone;

  /// No description provided for @progressPhotosLabel.
  ///
  /// In id, this message translates to:
  /// **'Foto'**
  String get progressPhotosLabel;

  /// No description provided for @progressNewPhotos.
  ///
  /// In id, this message translates to:
  /// **'+{count} foto baru'**
  String progressNewPhotos(int count);

  /// No description provided for @progressUseServer.
  ///
  /// In id, this message translates to:
  /// **'Pakai versi server'**
  String get progressUseServer;

  /// No description provided for @progressResendMine.
  ///
  /// In id, this message translates to:
  /// **'Kirim versi HP (dengan alasan)'**
  String get progressResendMine;

  /// No description provided for @progressNotEditableAnymore.
  ///
  /// In id, this message translates to:
  /// **'Batas edit 24 jam sudah lewat: hanya versi server yang berlaku.'**
  String get progressNotEditableAnymore;

  /// No description provided for @progressDiffers.
  ///
  /// In id, this message translates to:
  /// **'berbeda'**
  String get progressDiffers;

  /// No description provided for @progressServerVersion.
  ///
  /// In id, this message translates to:
  /// **'Server'**
  String get progressServerVersion;

  /// No description provided for @progressMyVersion.
  ///
  /// In id, this message translates to:
  /// **'HP ini'**
  String get progressMyVersion;

  /// No description provided for @progressUsedServer.
  ///
  /// In id, this message translates to:
  /// **'Versi server dipakai; salinan di HP dihapus.'**
  String get progressUsedServer;

  /// No description provided for @progressResent.
  ///
  /// In id, this message translates to:
  /// **'Versi HP dikirim sebagai edit.'**
  String get progressResent;

  /// No description provided for @addendumTitle.
  ///
  /// In id, this message translates to:
  /// **'Addendum RAB'**
  String get addendumTitle;

  /// No description provided for @addendumInboxTitle.
  ///
  /// In id, this message translates to:
  /// **'Addendum RAB menunggu Anda ({count})'**
  String addendumInboxTitle(int count);

  /// No description provided for @addendumWaitingCount.
  ///
  /// In id, this message translates to:
  /// **'{count} menunggu keputusan Anda'**
  String addendumWaitingCount(int count);

  /// No description provided for @addendumNew.
  ///
  /// In id, this message translates to:
  /// **'Addendum baru'**
  String get addendumNew;

  /// No description provided for @addendumNewTitle.
  ///
  /// In id, this message translates to:
  /// **'Ajukan addendum RAB'**
  String get addendumNewTitle;

  /// No description provided for @addendumEmpty.
  ///
  /// In id, this message translates to:
  /// **'Belum ada addendum RAB.'**
  String get addendumEmpty;

  /// No description provided for @addendumAddition.
  ///
  /// In id, this message translates to:
  /// **'Tambahan RAB'**
  String get addendumAddition;

  /// No description provided for @addendumReason.
  ///
  /// In id, this message translates to:
  /// **'Alasan'**
  String get addendumReason;

  /// No description provided for @addendumSubmit.
  ///
  /// In id, this message translates to:
  /// **'Ajukan'**
  String get addendumSubmit;

  /// No description provided for @addendumSaveDraft.
  ///
  /// In id, this message translates to:
  /// **'Simpan sebagai draft'**
  String get addendumSaveDraft;

  /// No description provided for @addendumSubmitted.
  ///
  /// In id, this message translates to:
  /// **'Addendum diajukan. Menunggu Direktur.'**
  String get addendumSubmitted;

  /// No description provided for @addendumSavedDraft.
  ///
  /// In id, this message translates to:
  /// **'Draft addendum tersimpan.'**
  String get addendumSavedDraft;

  /// No description provided for @addendumEdit.
  ///
  /// In id, this message translates to:
  /// **'Ubah draft'**
  String get addendumEdit;

  /// No description provided for @addendumEditTitle.
  ///
  /// In id, this message translates to:
  /// **'Ubah draft addendum'**
  String get addendumEditTitle;

  /// No description provided for @addendumSaveChanges.
  ///
  /// In id, this message translates to:
  /// **'Simpan perubahan'**
  String get addendumSaveChanges;

  /// No description provided for @addendumSaveAndSubmit.
  ///
  /// In id, this message translates to:
  /// **'Simpan & ajukan'**
  String get addendumSaveAndSubmit;

  /// No description provided for @addendumEdited.
  ///
  /// In id, this message translates to:
  /// **'Perubahan draft addendum tersimpan.'**
  String get addendumEdited;

  /// No description provided for @addendumNotEditable.
  ///
  /// In id, this message translates to:
  /// **'Addendum ini sudah tidak bisa diubah (bukan Draft lagi atau bukan milik Anda).'**
  String get addendumNotEditable;

  /// No description provided for @addendumRabBeforeAfter.
  ///
  /// In id, this message translates to:
  /// **'RAB {before} → {after}'**
  String addendumRabBeforeAfter(String before, String after);

  /// No description provided for @addendumCommittedPct.
  ///
  /// In id, this message translates to:
  /// **'Komitmen terhadap RAB {before} → {after}'**
  String addendumCommittedPct(String before, String after);

  /// No description provided for @addendumWaiting.
  ///
  /// In id, this message translates to:
  /// **'Menunggu: {step}'**
  String addendumWaiting(String step);

  /// No description provided for @addendumRejectedBecause.
  ///
  /// In id, this message translates to:
  /// **'Ditolak: {reason}'**
  String addendumRejectedBecause(String reason);

  /// No description provided for @addendumCancelledBecause.
  ///
  /// In id, this message translates to:
  /// **'Dibatalkan: {reason}'**
  String addendumCancelledBecause(String reason);

  /// No description provided for @addendumBy.
  ///
  /// In id, this message translates to:
  /// **'Diajukan oleh {name}'**
  String addendumBy(String name);

  /// No description provided for @addendumSubmittedAt.
  ///
  /// In id, this message translates to:
  /// **'diajukan {time}'**
  String addendumSubmittedAt(String time);

  /// No description provided for @addendumTimeline.
  ///
  /// In id, this message translates to:
  /// **'Riwayat keputusan'**
  String get addendumTimeline;

  /// No description provided for @addendumDecAck.
  ///
  /// In id, this message translates to:
  /// **'Disetujui Direktur'**
  String get addendumDecAck;

  /// No description provided for @addendumDecApproved.
  ///
  /// In id, this message translates to:
  /// **'Disetujui Finance'**
  String get addendumDecApproved;

  /// No description provided for @addendumDecRejected.
  ///
  /// In id, this message translates to:
  /// **'Ditolak'**
  String get addendumDecRejected;

  /// No description provided for @addendumAcknowledge.
  ///
  /// In id, this message translates to:
  /// **'Setujui (Direktur)'**
  String get addendumAcknowledge;

  /// No description provided for @addendumApprove.
  ///
  /// In id, this message translates to:
  /// **'Setujui (Finance)'**
  String get addendumApprove;

  /// No description provided for @addendumReject.
  ///
  /// In id, this message translates to:
  /// **'Tolak'**
  String get addendumReject;

  /// No description provided for @addendumCancel.
  ///
  /// In id, this message translates to:
  /// **'Batalkan addendum'**
  String get addendumCancel;

  /// No description provided for @addendumConfirmBody.
  ///
  /// In id, this message translates to:
  /// **'Keputusan dicatat dengan nama dan tanda tangan profil Anda. Setelah persetujuan terakhir, RAB project bertambah.'**
  String get addendumConfirmBody;

  /// No description provided for @addendumDone.
  ///
  /// In id, this message translates to:
  /// **'Tersimpan.'**
  String get addendumDone;

  /// No description provided for @companyAll.
  ///
  /// In id, this message translates to:
  /// **'Semua PT'**
  String get companyAll;

  /// No description provided for @companyAllMine.
  ///
  /// In id, this message translates to:
  /// **'Semua PT saya'**
  String get companyAllMine;

  /// No description provided for @companySwitcherTitle.
  ///
  /// In id, this message translates to:
  /// **'Pilih PT'**
  String get companySwitcherTitle;

  /// No description provided for @companySwitcherHint.
  ///
  /// In id, this message translates to:
  /// **'Daftar, persetujuan dan ringkasan mengikuti PT yang dipilih. Draft & antrean offline tetap tersimpan di PT masing-masing.'**
  String get companySwitcherHint;

  /// No description provided for @companySwitcherApply.
  ///
  /// In id, this message translates to:
  /// **'Terapkan'**
  String get companySwitcherApply;

  /// No description provided for @companySwitcherNone.
  ///
  /// In id, this message translates to:
  /// **'Pilih minimal satu PT.'**
  String get companySwitcherNone;

  /// No description provided for @companySwitcherTooltip.
  ///
  /// In id, this message translates to:
  /// **'Ganti PT'**
  String get companySwitcherTooltip;

  /// No description provided for @companySwitcherMore.
  ///
  /// In id, this message translates to:
  /// **'{code}+{more}'**
  String companySwitcherMore(String code, int more);

  /// No description provided for @companySwitcherApplied.
  ///
  /// In id, this message translates to:
  /// **'Tampilan: {label}'**
  String companySwitcherApplied(String label);

  /// No description provided for @profileCompanies.
  ///
  /// In id, this message translates to:
  /// **'PT aktif'**
  String get profileCompanies;

  /// No description provided for @profileCompanyRoles.
  ///
  /// In id, this message translates to:
  /// **'{code} — {roles}'**
  String profileCompanyRoles(String code, String roles);

  /// No description provided for @companyPickTitle.
  ///
  /// In id, this message translates to:
  /// **'Untuk PT mana?'**
  String get companyPickTitle;

  /// No description provided for @companyPickHint.
  ///
  /// In id, this message translates to:
  /// **'Project, pusat biaya, kategori dan rekening diambil dari data PT ini.'**
  String get companyPickHint;

  /// No description provided for @companyPickNone.
  ///
  /// In id, this message translates to:
  /// **'Anda tidak bisa membuat pengajuan di PT yang dipilih. Ganti PT di beranda.'**
  String get companyPickNone;

  /// No description provided for @draftCompany.
  ///
  /// In id, this message translates to:
  /// **'PT'**
  String get draftCompany;

  /// No description provided for @companyNeedsChoiceBanner.
  ///
  /// In id, this message translates to:
  /// **'{count} data offline belum punya PT — pilih PT agar bisa dikirim'**
  String companyNeedsChoiceBanner(int count);

  /// No description provided for @companyNeedsChoiceTitle.
  ///
  /// In id, this message translates to:
  /// **'Pilih PT untuk data offline'**
  String get companyNeedsChoiceTitle;

  /// No description provided for @companyNeedsChoiceHint.
  ///
  /// In id, this message translates to:
  /// **'Data ini dibuat sebelum aplikasi mendukung beberapa PT. Pilih PT yang benar untuk setiap data; data tidak dikirim sebelum PT dipilih.'**
  String get companyNeedsChoiceHint;

  /// No description provided for @companyNeedsChoiceAction.
  ///
  /// In id, this message translates to:
  /// **'Pilih PT'**
  String get companyNeedsChoiceAction;

  /// No description provided for @companyAssigned.
  ///
  /// In id, this message translates to:
  /// **'PT disimpan. Data akan dikirim.'**
  String get companyAssigned;

  /// No description provided for @lpjQueueTitle.
  ///
  /// In id, this message translates to:
  /// **'LPJ menunggu verifikasi'**
  String get lpjQueueTitle;

  /// No description provided for @lpjQueueCount.
  ///
  /// In id, this message translates to:
  /// **'{count} LPJ'**
  String lpjQueueCount(int count);

  /// No description provided for @privacyTitle.
  ///
  /// In id, this message translates to:
  /// **'Pemberitahuan privasi'**
  String get privacyTitle;

  /// No description provided for @privacyIntro.
  ///
  /// In id, this message translates to:
  /// **'Baca bagaimana data Anda (termasuk selfie dan lokasi saat absen) dipakai dan disimpan.'**
  String get privacyIntro;

  /// No description provided for @privacyAcknowledge.
  ///
  /// In id, this message translates to:
  /// **'Saya mengerti'**
  String get privacyAcknowledge;

  /// No description provided for @privacyLater.
  ///
  /// In id, this message translates to:
  /// **'Nanti'**
  String get privacyLater;

  /// No description provided for @privacyLaterHint.
  ///
  /// In id, this message translates to:
  /// **'Absensi tetap terkunci sampai Anda menekan \"Saya mengerti\". Pemberitahuan ini muncul lagi saat aplikasi dibuka berikutnya.'**
  String get privacyLaterHint;

  /// No description provided for @privacySending.
  ///
  /// In id, this message translates to:
  /// **'Mengirim…'**
  String get privacySending;

  /// No description provided for @privacyAckDone.
  ///
  /// In id, this message translates to:
  /// **'Terima kasih. Pemberitahuan privasi sudah tercatat dibaca.'**
  String get privacyAckDone;

  /// No description provided for @privacyAckOffline.
  ///
  /// In id, this message translates to:
  /// **'Belum terkirim: tidak ada koneksi. Dikirim ulang otomatis saat online — absensi tetap terkunci sampai terkirim.'**
  String get privacyAckOffline;

  /// No description provided for @privacyAckVersionChanged.
  ///
  /// In id, this message translates to:
  /// **'Pemberitahuan privasi sudah diperbarui. Bacalah versi terbaru lalu tekan \"Saya mengerti\" lagi.'**
  String get privacyAckVersionChanged;

  /// No description provided for @privacyAckUnavailable.
  ///
  /// In id, this message translates to:
  /// **'Server belum mendukung pemberitahuan privasi. Tidak ada yang perlu dikonfirmasi.'**
  String get privacyAckUnavailable;

  /// No description provided for @privacyRetry.
  ///
  /// In id, this message translates to:
  /// **'Coba lagi'**
  String get privacyRetry;

  /// No description provided for @privacyContinue.
  ///
  /// In id, this message translates to:
  /// **'Lanjut'**
  String get privacyContinue;

  /// No description provided for @privacyClose.
  ///
  /// In id, this message translates to:
  /// **'Tutup'**
  String get privacyClose;

  /// No description provided for @privacyNotAvailable.
  ///
  /// In id, this message translates to:
  /// **'Pemberitahuan privasi belum tersedia di server ini.'**
  String get privacyNotAvailable;

  /// No description provided for @privacyNoticeOffline.
  ///
  /// In id, this message translates to:
  /// **'Pemberitahuan privasi belum tersimpan di HP ini. Sambungkan ke internet untuk membacanya.'**
  String get privacyNoticeOffline;

  /// No description provided for @privacyAcknowledgedOn.
  ///
  /// In id, this message translates to:
  /// **'Sudah Anda baca (versi {version}, {date}).'**
  String privacyAcknowledgedOn(int version, String date);

  /// No description provided for @privacyNotAcknowledged.
  ///
  /// In id, this message translates to:
  /// **'Belum Anda baca — absensi terkunci.'**
  String get privacyNotAcknowledged;

  /// No description provided for @privacyOutdated.
  ///
  /// In id, this message translates to:
  /// **'Ada versi baru (versi {version}) — baca dan tekan \"Saya mengerti\".'**
  String privacyOutdated(int version);

  /// No description provided for @privacyAttendanceBlocked.
  ///
  /// In id, this message translates to:
  /// **'Absensi (selfie dan lokasi) belum bisa dipakai. Baca pemberitahuan privasi lalu tekan \"Saya mengerti\".'**
  String get privacyAttendanceBlocked;

  /// No description provided for @privacyRead.
  ///
  /// In id, this message translates to:
  /// **'Baca pemberitahuan privasi'**
  String get privacyRead;

  /// No description provided for @fieldHubTitle.
  ///
  /// In id, this message translates to:
  /// **'Laporan Lapangan'**
  String get fieldHubTitle;

  /// No description provided for @fieldHubSub.
  ///
  /// In id, this message translates to:
  /// **'Servis unit, timesheet, aftersales'**
  String get fieldHubSub;

  /// No description provided for @fieldPendingCount.
  ///
  /// In id, this message translates to:
  /// **'{count} belum terkirim'**
  String fieldPendingCount(int count);

  /// No description provided for @fieldTabNew.
  ///
  /// In id, this message translates to:
  /// **'Buat laporan'**
  String get fieldTabNew;

  /// No description provided for @fieldTabHistory.
  ///
  /// In id, this message translates to:
  /// **'Riwayat saya'**
  String get fieldTabHistory;

  /// No description provided for @fieldOfflineCache.
  ///
  /// In id, this message translates to:
  /// **'Tidak ada sinyal: data unit, kontrak dan PO dari penyimpanan HP (bisa belum terbaru). Laporan tetap bisa dibuat dan dikirim otomatis saat ada sinyal.'**
  String get fieldOfflineCache;

  /// No description provided for @fieldNoProjectsHub.
  ///
  /// In id, this message translates to:
  /// **'Belum ada project kontrak unit atau aftersales yang ditugaskan ke Anda. Hubungi PM/Admin bila ini keliru.'**
  String get fieldNoProjectsHub;

  /// No description provided for @fieldLocalTitle.
  ///
  /// In id, this message translates to:
  /// **'Di HP ini'**
  String get fieldLocalTitle;

  /// No description provided for @fieldServerTitle.
  ///
  /// In id, this message translates to:
  /// **'Terkirim ke server'**
  String get fieldServerTitle;

  /// No description provided for @fieldHistoryOffline.
  ///
  /// In id, this message translates to:
  /// **'Tidak ada sinyal — riwayat dari server tampil saat online.'**
  String get fieldHistoryOffline;

  /// No description provided for @fieldHistoryEmpty.
  ///
  /// In id, this message translates to:
  /// **'Belum ada laporan lapangan Anda.'**
  String get fieldHistoryEmpty;

  /// No description provided for @fieldEditTag.
  ///
  /// In id, this message translates to:
  /// **'Ubah {doc}'**
  String fieldEditTag(String doc);

  /// No description provided for @fieldConflictHint.
  ///
  /// In id, this message translates to:
  /// **'Sudah ada perubahan di server. Ketuk untuk memilih versi yang dipakai.'**
  String get fieldConflictHint;

  /// No description provided for @fieldEditableTag.
  ///
  /// In id, this message translates to:
  /// **'Bisa diubah ≤ 24 jam'**
  String get fieldEditableTag;

  /// No description provided for @fieldFlagOffline.
  ///
  /// In id, this message translates to:
  /// **'Offline'**
  String get fieldFlagOffline;

  /// No description provided for @fieldFlagBackdated.
  ///
  /// In id, this message translates to:
  /// **'Tanggal mundur'**
  String get fieldFlagBackdated;

  /// No description provided for @fieldFlagHmGap.
  ///
  /// In id, this message translates to:
  /// **'Selisih HM'**
  String get fieldFlagHmGap;

  /// No description provided for @fieldFlagBreakdown.
  ///
  /// In id, this message translates to:
  /// **'Breakdown ≥ 4 jam'**
  String get fieldFlagBreakdown;

  /// No description provided for @fieldFlagCorrected.
  ///
  /// In id, this message translates to:
  /// **'Dikoreksi'**
  String get fieldFlagCorrected;

  /// No description provided for @fieldValueShown.
  ///
  /// In id, this message translates to:
  /// **'Nilai: {value}'**
  String fieldValueShown(String value);

  /// No description provided for @fieldReporter.
  ///
  /// In id, this message translates to:
  /// **'Pelapor: {name}'**
  String fieldReporter(String name);

  /// No description provided for @fieldEditUntil.
  ///
  /// In id, this message translates to:
  /// **'Ubah (sampai {time})'**
  String fieldEditUntil(String time);

  /// No description provided for @fieldNotEditable.
  ///
  /// In id, this message translates to:
  /// **'Sudah lewat 24 jam: perubahan hanya lewat koreksi PM/Direktur di web.'**
  String get fieldNotEditable;

  /// No description provided for @fieldNotFound.
  ///
  /// In id, this message translates to:
  /// **'Laporan tidak ditemukan di HP ini.'**
  String get fieldNotFound;

  /// No description provided for @fieldStateDraft.
  ///
  /// In id, this message translates to:
  /// **'Draft'**
  String get fieldStateDraft;

  /// No description provided for @fieldStateQueued.
  ///
  /// In id, this message translates to:
  /// **'Menunggu sinyal'**
  String get fieldStateQueued;

  /// No description provided for @fieldStateSent.
  ///
  /// In id, this message translates to:
  /// **'Terkirim'**
  String get fieldStateSent;

  /// No description provided for @fieldStateConflict.
  ///
  /// In id, this message translates to:
  /// **'Konflik'**
  String get fieldStateConflict;

  /// No description provided for @fieldStateRejected.
  ///
  /// In id, this message translates to:
  /// **'Ditolak'**
  String get fieldStateRejected;

  /// No description provided for @fieldDraftSaved.
  ///
  /// In id, this message translates to:
  /// **'Draft tersimpan'**
  String get fieldDraftSaved;

  /// No description provided for @fieldQueuedOnline.
  ///
  /// In id, this message translates to:
  /// **'Laporan disimpan dan sedang dikirim.'**
  String get fieldQueuedOnline;

  /// No description provided for @fieldQueuedOffline.
  ///
  /// In id, this message translates to:
  /// **'Laporan disimpan di HP dan dikirim otomatis saat ada sinyal.'**
  String get fieldQueuedOffline;

  /// No description provided for @fieldFixErrors.
  ///
  /// In id, this message translates to:
  /// **'Periksa isian yang ditandai merah.'**
  String get fieldFixErrors;

  /// No description provided for @fieldDiscardTitle.
  ///
  /// In id, this message translates to:
  /// **'Hapus draft?'**
  String get fieldDiscardTitle;

  /// No description provided for @fieldDiscardBody.
  ///
  /// In id, this message translates to:
  /// **'Draft dan fotonya dihapus dari HP ini. Server belum menerima laporan ini.'**
  String get fieldDiscardBody;

  /// No description provided for @fieldDiscarded.
  ///
  /// In id, this message translates to:
  /// **'Draft dihapus.'**
  String get fieldDiscarded;

  /// No description provided for @fieldPhotoFailed.
  ///
  /// In id, this message translates to:
  /// **'Foto gagal disimpan. Coba lagi.'**
  String get fieldPhotoFailed;

  /// No description provided for @fieldAddPhoto.
  ///
  /// In id, this message translates to:
  /// **'Ambil foto'**
  String get fieldAddPhoto;

  /// No description provided for @fieldEditWindow.
  ///
  /// In id, this message translates to:
  /// **'Bisa diubah sampai {time}.'**
  String fieldEditWindow(String time);

  /// No description provided for @fieldEditReason.
  ///
  /// In id, this message translates to:
  /// **'Alasan perubahan (opsional)'**
  String get fieldEditReason;

  /// No description provided for @fieldEditReasonHelp.
  ///
  /// In id, this message translates to:
  /// **'Tercatat di riwayat audit.'**
  String get fieldEditReasonHelp;

  /// No description provided for @fieldSaveEdit.
  ///
  /// In id, this message translates to:
  /// **'Simpan perubahan'**
  String get fieldSaveEdit;

  /// No description provided for @fieldReportNotes.
  ///
  /// In id, this message translates to:
  /// **'Catatan'**
  String get fieldReportNotes;

  /// No description provided for @fieldDate.
  ///
  /// In id, this message translates to:
  /// **'Tanggal'**
  String get fieldDate;

  /// No description provided for @fieldProjectContract.
  ///
  /// In id, this message translates to:
  /// **'Project / kontrak'**
  String get fieldProjectContract;

  /// No description provided for @fieldNoProjects.
  ///
  /// In id, this message translates to:
  /// **'Tidak ada project kontrak unit / aftersales untuk Anda.'**
  String get fieldNoProjects;

  /// No description provided for @fieldProjectUnavailable.
  ///
  /// In id, this message translates to:
  /// **'Project ini tidak lagi tersedia untuk laporan lapangan Anda (penugasan atau jenis project berubah).'**
  String get fieldProjectUnavailable;

  /// No description provided for @fieldUnit.
  ///
  /// In id, this message translates to:
  /// **'Unit'**
  String get fieldUnit;

  /// No description provided for @fieldPickUnit.
  ///
  /// In id, this message translates to:
  /// **'Pilih unit'**
  String get fieldPickUnit;

  /// No description provided for @fieldChoose.
  ///
  /// In id, this message translates to:
  /// **'Pilih'**
  String get fieldChoose;

  /// No description provided for @fieldChange.
  ///
  /// In id, this message translates to:
  /// **'Ganti'**
  String get fieldChange;

  /// No description provided for @fieldNoUnits.
  ///
  /// In id, this message translates to:
  /// **'Belum ada unit untuk project ini di HP. Buka saat online untuk memuat data unit.'**
  String get fieldNoUnits;

  /// No description provided for @fieldUnitSearch.
  ///
  /// In id, this message translates to:
  /// **'Cari kode unit / plat / tipe'**
  String get fieldUnitSearch;

  /// No description provided for @fieldUnitNone.
  ///
  /// In id, this message translates to:
  /// **'Unit tidak ditemukan.'**
  String get fieldUnitNone;

  /// No description provided for @fieldUnitOwnerOwn.
  ///
  /// In id, this message translates to:
  /// **'Milik sendiri'**
  String get fieldUnitOwnerOwn;

  /// No description provided for @fieldUnitOwnerCustomer.
  ///
  /// In id, this message translates to:
  /// **'Milik pelanggan ({name})'**
  String fieldUnitOwnerCustomer(String name);

  /// No description provided for @fieldUnitLastHm.
  ///
  /// In id, this message translates to:
  /// **'HM terakhir {hm}'**
  String fieldUnitLastHm(String hm);

  /// No description provided for @fieldHmAtService.
  ///
  /// In id, this message translates to:
  /// **'HM saat servis'**
  String get fieldHmAtService;

  /// No description provided for @fieldHmLast.
  ///
  /// In id, this message translates to:
  /// **'HM terakhir unit {hm}'**
  String fieldHmLast(String hm);

  /// No description provided for @fieldHmBelow.
  ///
  /// In id, this message translates to:
  /// **'Lebih kecil dari HM terakhir unit ({hm}). Server akan menolak; koreksi HM lama oleh PM/Direktur.'**
  String fieldHmBelow(String hm);

  /// No description provided for @fieldStart.
  ///
  /// In id, this message translates to:
  /// **'Mulai'**
  String get fieldStart;

  /// No description provided for @fieldEnd.
  ///
  /// In id, this message translates to:
  /// **'Selesai'**
  String get fieldEnd;

  /// No description provided for @fieldWork.
  ///
  /// In id, this message translates to:
  /// **'Pekerjaan'**
  String get fieldWork;

  /// No description provided for @fieldServiceType.
  ///
  /// In id, this message translates to:
  /// **'Jenis servis'**
  String get fieldServiceType;

  /// No description provided for @fieldServiceTypeHelp.
  ///
  /// In id, this message translates to:
  /// **'Boleh pilih lebih dari satu.'**
  String get fieldServiceTypeHelp;

  /// No description provided for @fieldServiceTypeInactive.
  ///
  /// In id, this message translates to:
  /// **'{name} (nonaktif)'**
  String fieldServiceTypeInactive(String name);

  /// No description provided for @fieldServiceTypesEmpty.
  ///
  /// In id, this message translates to:
  /// **'Belum ada jenis servis untuk PT ini. Buka Laporan Lapangan saat online (tarik ke bawah), atau minta Admin menambahkannya di web.'**
  String get fieldServiceTypesEmpty;

  /// No description provided for @fieldComplaint.
  ///
  /// In id, this message translates to:
  /// **'Keluhan'**
  String get fieldComplaint;

  /// No description provided for @fieldAction.
  ///
  /// In id, this message translates to:
  /// **'Tindakan / pekerjaan'**
  String get fieldAction;

  /// No description provided for @fieldHelpers.
  ///
  /// In id, this message translates to:
  /// **'Helper (opsional)'**
  String get fieldHelpers;

  /// No description provided for @fieldSpareparts.
  ///
  /// In id, this message translates to:
  /// **'Sparepart dipakai'**
  String get fieldSpareparts;

  /// No description provided for @fieldPartNameHeader.
  ///
  /// In id, this message translates to:
  /// **'Nama sparepart'**
  String get fieldPartNameHeader;

  /// No description provided for @fieldPartNameHint.
  ///
  /// In id, this message translates to:
  /// **'Nama sparepart'**
  String get fieldPartNameHint;

  /// No description provided for @fieldPartNoHint.
  ///
  /// In id, this message translates to:
  /// **'No. part (opsional)'**
  String get fieldPartNoHint;

  /// No description provided for @fieldUomHint.
  ///
  /// In id, this message translates to:
  /// **'set'**
  String get fieldUomHint;

  /// No description provided for @fieldAddSparepart.
  ///
  /// In id, this message translates to:
  /// **'Tambah sparepart'**
  String get fieldAddSparepart;

  /// No description provided for @fieldSparepartsNote.
  ///
  /// In id, this message translates to:
  /// **'Catatan saja — stok sparepart tidak dikelola di aplikasi.'**
  String get fieldSparepartsNote;

  /// No description provided for @fieldUnitStatusAfter.
  ///
  /// In id, this message translates to:
  /// **'Status unit setelah servis'**
  String get fieldUnitStatusAfter;

  /// No description provided for @fieldPmNotified.
  ///
  /// In id, this message translates to:
  /// **'PM akan diberi notifikasi: unit {unit} menunggu part.'**
  String fieldPmNotified(String unit);

  /// No description provided for @fieldPhotos.
  ///
  /// In id, this message translates to:
  /// **'Foto'**
  String get fieldPhotos;

  /// No description provided for @fieldPhotoBefore.
  ///
  /// In id, this message translates to:
  /// **'Foto sebelum servis'**
  String get fieldPhotoBefore;

  /// No description provided for @fieldPhotoAfter.
  ///
  /// In id, this message translates to:
  /// **'Foto sesudah servis'**
  String get fieldPhotoAfter;

  /// No description provided for @fieldPhotoBeforeCount.
  ///
  /// In id, this message translates to:
  /// **'Sebelum ({count})'**
  String fieldPhotoBeforeCount(int count);

  /// No description provided for @fieldPhotoAfterCount.
  ///
  /// In id, this message translates to:
  /// **'Sesudah ({count})'**
  String fieldPhotoAfterCount(int count);

  /// No description provided for @fieldPhotoLimit.
  ///
  /// In id, this message translates to:
  /// **'Maksimal {max} foto per laporan.'**
  String fieldPhotoLimit(int max);

  /// No description provided for @fieldPhotoSourceTitle.
  ///
  /// In id, this message translates to:
  /// **'Tambah foto'**
  String get fieldPhotoSourceTitle;

  /// No description provided for @fieldPhotoFromCamera.
  ///
  /// In id, this message translates to:
  /// **'Ambil dari kamera'**
  String get fieldPhotoFromCamera;

  /// No description provided for @fieldPhotoFromGallery.
  ///
  /// In id, this message translates to:
  /// **'Pilih dari galeri (bisa lebih dari satu)'**
  String get fieldPhotoFromGallery;

  /// No description provided for @fieldPhotoGalleryTrimmed.
  ///
  /// In id, this message translates to:
  /// **'{added} foto ditambahkan; sisanya tidak, batas {max} foto per laporan.'**
  String fieldPhotoGalleryTrimmed(int added, int max);

  /// No description provided for @fieldPhotosOnServer.
  ///
  /// In id, this message translates to:
  /// **'{count} foto sudah ada di server (foto tidak bisa dihapus).'**
  String fieldPhotosOnServer(int count);

  /// No description provided for @fieldPartsCount.
  ///
  /// In id, this message translates to:
  /// **'{count} sparepart'**
  String fieldPartsCount(int count);

  /// No description provided for @fieldPhotoCount.
  ///
  /// In id, this message translates to:
  /// **'{count} foto'**
  String fieldPhotoCount(int count);

  /// No description provided for @fieldServiceTitle.
  ///
  /// In id, this message translates to:
  /// **'Laporan Servis Unit'**
  String get fieldServiceTitle;

  /// No description provided for @fieldServiceEditTitle.
  ///
  /// In id, this message translates to:
  /// **'Ubah Laporan Servis'**
  String get fieldServiceEditTitle;

  /// No description provided for @fieldServiceSubmit.
  ///
  /// In id, this message translates to:
  /// **'Kirim laporan servis'**
  String get fieldServiceSubmit;

  /// No description provided for @fieldTimesheetTitle.
  ///
  /// In id, this message translates to:
  /// **'Timesheet Unit'**
  String get fieldTimesheetTitle;

  /// No description provided for @fieldTimesheetEditTitle.
  ///
  /// In id, this message translates to:
  /// **'Ubah Timesheet Unit'**
  String get fieldTimesheetEditTitle;

  /// No description provided for @fieldContract.
  ///
  /// In id, this message translates to:
  /// **'Kontrak'**
  String get fieldContract;

  /// No description provided for @fieldNoContracts.
  ///
  /// In id, this message translates to:
  /// **'Tidak ada project kontrak unit untuk Anda.'**
  String get fieldNoContracts;

  /// No description provided for @fieldNoContractUnits.
  ///
  /// In id, this message translates to:
  /// **'Tidak ada unit kontrak yang aktif pada {date}. Buka saat online untuk memuat data kontrak.'**
  String fieldNoContractUnits(String date);

  /// No description provided for @fieldTabFilled.
  ///
  /// In id, this message translates to:
  /// **'terisi'**
  String get fieldTabFilled;

  /// No description provided for @fieldTabMissing.
  ///
  /// In id, this message translates to:
  /// **'belum'**
  String get fieldTabMissing;

  /// No description provided for @fieldTimesheetAlreadySent.
  ///
  /// In id, this message translates to:
  /// **'Timesheet unit ini untuk tanggal tersebut sudah ada di server. Perubahan lewat Riwayat saya (≤ 24 jam) atau koreksi PM.'**
  String get fieldTimesheetAlreadySent;

  /// No description provided for @fieldHourMeter.
  ///
  /// In id, this message translates to:
  /// **'Hour meter (HM)'**
  String get fieldHourMeter;

  /// No description provided for @fieldHmStart.
  ///
  /// In id, this message translates to:
  /// **'HM awal'**
  String get fieldHmStart;

  /// No description provided for @fieldHmEnd.
  ///
  /// In id, this message translates to:
  /// **'HM akhir'**
  String get fieldHmEnd;

  /// No description provided for @fieldHmPrefilled.
  ///
  /// In id, this message translates to:
  /// **'HM awal otomatis dari HM akhir terakhir yang tercatat: {date} ({hm}).'**
  String fieldHmPrefilled(String date, String hm);

  /// No description provided for @fieldHmUsed.
  ///
  /// In id, this message translates to:
  /// **'Selisih HM: {hours} jam'**
  String fieldHmUsed(String hours);

  /// No description provided for @fieldHmGap.
  ///
  /// In id, this message translates to:
  /// **'HM awal berbeda dengan HM akhir sebelumnya ({hm}). Boleh dikirim, akan ditandai \"Selisih HM\" untuk dicek PM.'**
  String fieldHmGap(String hm);

  /// No description provided for @fieldHmPhoto.
  ///
  /// In id, this message translates to:
  /// **'Foto meter HM'**
  String get fieldHmPhoto;

  /// No description provided for @fieldHmPhotoRequired.
  ///
  /// In id, this message translates to:
  /// **'Foto meter HM akhir (wajib bila HM diisi)'**
  String get fieldHmPhotoRequired;

  /// No description provided for @fieldHmPhotoFixed.
  ///
  /// In id, this message translates to:
  /// **'Foto meter HM sudah di server (tidak bisa diganti).'**
  String get fieldHmPhotoFixed;

  /// No description provided for @fieldHmOptional.
  ///
  /// In id, this message translates to:
  /// **'HM opsional — isi saat pencatatan HM mingguan. Bila diisi, HM awal dan HM akhir wajib keduanya, plus foto meter HM. HM awal otomatis tidak dikirim selama HM akhir kosong.'**
  String get fieldHmOptional;

  /// No description provided for @fieldTimesheetBackdateWide.
  ///
  /// In id, this message translates to:
  /// **'Sebagai PM project / Direktur Anda dapat mengisi timesheet sejak {date} (selama periode kontrak unit).'**
  String fieldTimesheetBackdateWide(String date);

  /// No description provided for @fieldOperatingHours.
  ///
  /// In id, this message translates to:
  /// **'Jam operasi'**
  String get fieldOperatingHours;

  /// No description provided for @fieldWorkHours.
  ///
  /// In id, this message translates to:
  /// **'Kerja'**
  String get fieldWorkHours;

  /// No description provided for @fieldStandbyHours.
  ///
  /// In id, this message translates to:
  /// **'Standby'**
  String get fieldStandbyHours;

  /// No description provided for @fieldBreakdownHours.
  ///
  /// In id, this message translates to:
  /// **'Breakdown'**
  String get fieldBreakdownHours;

  /// No description provided for @fieldHoursTotal.
  ///
  /// In id, this message translates to:
  /// **'Total {total} dari 24 jam'**
  String fieldHoursTotal(String total);

  /// No description provided for @fieldHoursOver.
  ///
  /// In id, this message translates to:
  /// **'Total {total} jam — melebihi 24 jam'**
  String fieldHoursOver(String total);

  /// No description provided for @fieldHoursLegend.
  ///
  /// In id, this message translates to:
  /// **'kerja (biru) · standby (kuning) · breakdown (merah)'**
  String get fieldHoursLegend;

  /// No description provided for @fieldBreakdownReason.
  ///
  /// In id, this message translates to:
  /// **'Alasan breakdown'**
  String get fieldBreakdownReason;

  /// No description provided for @fieldBreakdownReasonHint.
  ///
  /// In id, this message translates to:
  /// **'Mis. hidrolik bocor, menunggu part'**
  String get fieldBreakdownReasonHint;

  /// No description provided for @fieldNoBreakdown.
  ///
  /// In id, this message translates to:
  /// **'— (tidak ada breakdown)'**
  String get fieldNoBreakdown;

  /// No description provided for @fieldSuggestService.
  ///
  /// In id, this message translates to:
  /// **'Breakdown {hours} jam. Sebaiknya buat laporan servis untuk unit ini.'**
  String fieldSuggestService(String hours);

  /// No description provided for @fieldCreateServiceReport.
  ///
  /// In id, this message translates to:
  /// **'Buat laporan servis'**
  String get fieldCreateServiceReport;

  /// No description provided for @fieldOperatorFuel.
  ///
  /// In id, this message translates to:
  /// **'Operator & BBM'**
  String get fieldOperatorFuel;

  /// No description provided for @fieldCopyYesterday.
  ///
  /// In id, this message translates to:
  /// **'Salin dari kemarin'**
  String get fieldCopyYesterday;

  /// No description provided for @fieldCopyNone.
  ///
  /// In id, this message translates to:
  /// **'Belum ada timesheet sebelumnya untuk unit ini.'**
  String get fieldCopyNone;

  /// No description provided for @fieldCopied.
  ///
  /// In id, this message translates to:
  /// **'Operator dan lokasi disalin dari {date}.'**
  String fieldCopied(String date);

  /// No description provided for @fieldOperatorName.
  ///
  /// In id, this message translates to:
  /// **'Nama operator'**
  String get fieldOperatorName;

  /// No description provided for @fieldFuel.
  ///
  /// In id, this message translates to:
  /// **'BBM (liter)'**
  String get fieldFuel;

  /// No description provided for @fieldLocation.
  ///
  /// In id, this message translates to:
  /// **'Lokasi'**
  String get fieldLocation;

  /// No description provided for @fieldNextUnit.
  ///
  /// In id, this message translates to:
  /// **'Unit berikutnya: {unit} belum diisi'**
  String fieldNextUnit(String unit);

  /// No description provided for @fieldNextNone.
  ///
  /// In id, this message translates to:
  /// **'Semua unit kontrak sudah terisi untuk tanggal ini.'**
  String get fieldNextNone;

  /// No description provided for @fieldSaveAndNext.
  ///
  /// In id, this message translates to:
  /// **'Simpan & lanjut ke {unit}'**
  String fieldSaveAndNext(String unit);

  /// No description provided for @fieldTimesheetSave.
  ///
  /// In id, this message translates to:
  /// **'Simpan timesheet'**
  String get fieldTimesheetSave;

  /// No description provided for @fieldActivityTitle.
  ///
  /// In id, this message translates to:
  /// **'Aktivitas Aftersales'**
  String get fieldActivityTitle;

  /// No description provided for @fieldActivityEditTitle.
  ///
  /// In id, this message translates to:
  /// **'Ubah Aktivitas Aftersales'**
  String get fieldActivityEditTitle;

  /// No description provided for @fieldActivityNew.
  ///
  /// In id, this message translates to:
  /// **'Aktivitas baru'**
  String get fieldActivityNew;

  /// No description provided for @fieldActivityEdit.
  ///
  /// In id, this message translates to:
  /// **'Ubah aktivitas'**
  String get fieldActivityEdit;

  /// No description provided for @fieldNoAftersalesProjects.
  ///
  /// In id, this message translates to:
  /// **'Tidak ada project aftersales untuk Anda.'**
  String get fieldNoAftersalesProjects;

  /// No description provided for @fieldCustomer.
  ///
  /// In id, this message translates to:
  /// **'Pelanggan'**
  String get fieldCustomer;

  /// No description provided for @fieldNoCustomers.
  ///
  /// In id, this message translates to:
  /// **'Belum ada daftar pelanggan di HP. Buka saat online untuk memuat daftar pelanggan PT (perlu ditugaskan ke project aftersales).'**
  String get fieldNoCustomers;

  /// No description provided for @fieldActivityKind.
  ///
  /// In id, this message translates to:
  /// **'Jenis aktivitas'**
  String get fieldActivityKind;

  /// No description provided for @fieldForPo.
  ///
  /// In id, this message translates to:
  /// **'Untuk PO (PO terbuka pelanggan ini)'**
  String get fieldForPo;

  /// No description provided for @fieldNoOpenPos.
  ///
  /// In id, this message translates to:
  /// **'Tidak ada PO terbuka untuk pelanggan ini.'**
  String get fieldNoOpenPos;

  /// No description provided for @fieldDocQuote.
  ///
  /// In id, this message translates to:
  /// **'No. penawaran'**
  String get fieldDocQuote;

  /// No description provided for @fieldDocPo.
  ///
  /// In id, this message translates to:
  /// **'No. PO'**
  String get fieldDocPo;

  /// No description provided for @fieldDocDelivery.
  ///
  /// In id, this message translates to:
  /// **'No. surat jalan'**
  String get fieldDocDelivery;

  /// No description provided for @fieldDocInvoice.
  ///
  /// In id, this message translates to:
  /// **'No. invoice'**
  String get fieldDocInvoice;

  /// No description provided for @fieldDocOther.
  ///
  /// In id, this message translates to:
  /// **'No. dokumen'**
  String get fieldDocOther;

  /// No description provided for @fieldItems.
  ///
  /// In id, this message translates to:
  /// **'Item'**
  String get fieldItems;

  /// No description provided for @fieldItemsDelivered.
  ///
  /// In id, this message translates to:
  /// **'Item dikirim'**
  String get fieldItemsDelivered;

  /// No description provided for @fieldAddItem.
  ///
  /// In id, this message translates to:
  /// **'Tambah item'**
  String get fieldAddItem;

  /// No description provided for @fieldPoDelivered.
  ///
  /// In id, this message translates to:
  /// **'PO ini sudah terkirim semua'**
  String get fieldPoDelivered;

  /// No description provided for @fieldPoDeliveredHelp.
  ///
  /// In id, this message translates to:
  /// **'Tidak dicentang = terkirim sebagian (PO tetap terbuka).'**
  String get fieldPoDeliveredHelp;

  /// No description provided for @fieldFollowUpPick.
  ///
  /// In id, this message translates to:
  /// **'Tanggal follow-up (opsional)'**
  String get fieldFollowUpPick;

  /// No description provided for @fieldFollowUpOn.
  ///
  /// In id, this message translates to:
  /// **'Follow-up {date}'**
  String fieldFollowUpOn(String date);

  /// No description provided for @fieldFollowUpShort.
  ///
  /// In id, this message translates to:
  /// **'follow-up {date}'**
  String fieldFollowUpShort(String date);

  /// No description provided for @fieldFollowUpHelp.
  ///
  /// In id, this message translates to:
  /// **'Anda dan PM diingatkan pada tanggal follow-up.'**
  String get fieldFollowUpHelp;

  /// No description provided for @fieldReceiver.
  ///
  /// In id, this message translates to:
  /// **'Penerima'**
  String get fieldReceiver;

  /// No description provided for @fieldValue.
  ///
  /// In id, this message translates to:
  /// **'Nilai Rp (opsional)'**
  String get fieldValue;

  /// No description provided for @fieldValueHelp.
  ///
  /// In id, this message translates to:
  /// **'Hanya terlihat oleh Anda dan Direktur/Finance.'**
  String get fieldValueHelp;

  /// No description provided for @fieldProofPhoto.
  ///
  /// In id, this message translates to:
  /// **'Foto surat jalan / serah terima'**
  String get fieldProofPhoto;

  /// No description provided for @fieldProofPhotos.
  ///
  /// In id, this message translates to:
  /// **'Foto surat jalan / serah terima ({count}/{max})'**
  String fieldProofPhotos(int count, int max);

  /// No description provided for @fieldActivitySubmit.
  ///
  /// In id, this message translates to:
  /// **'Simpan aktivitas'**
  String get fieldActivitySubmit;

  /// No description provided for @fieldToday.
  ///
  /// In id, this message translates to:
  /// **'Hari ini ({count})'**
  String fieldToday(int count);

  /// No description provided for @fieldTodayEmpty.
  ///
  /// In id, this message translates to:
  /// **'Belum ada aktivitas pada tanggal ini.'**
  String get fieldTodayEmpty;

  /// No description provided for @fieldTodayOffline.
  ///
  /// In id, this message translates to:
  /// **'Tidak ada sinyal — aktivitas di server tampil saat online.'**
  String get fieldTodayOffline;

  /// No description provided for @fieldNeedsFollowUp.
  ///
  /// In id, this message translates to:
  /// **'Perlu ditindaklanjuti'**
  String get fieldNeedsFollowUp;

  /// No description provided for @fieldOpenPosCount.
  ///
  /// In id, this message translates to:
  /// **'{count} PO belum terkirim'**
  String fieldOpenPosCount(int count);

  /// No description provided for @fieldFollowUpsToday.
  ///
  /// In id, this message translates to:
  /// **'{count} penawaran follow-up hari ini'**
  String fieldFollowUpsToday(int count);

  /// No description provided for @fieldPoStatus.
  ///
  /// In id, this message translates to:
  /// **'Status PO'**
  String get fieldPoStatus;

  /// No description provided for @fieldConflictTitle.
  ///
  /// In id, this message translates to:
  /// **'Konflik laporan lapangan'**
  String get fieldConflictTitle;

  /// No description provided for @fieldConflictGone.
  ///
  /// In id, this message translates to:
  /// **'Konflik sudah selesai.'**
  String get fieldConflictGone;

  /// No description provided for @fieldUseServer.
  ///
  /// In id, this message translates to:
  /// **'Pakai versi server'**
  String get fieldUseServer;

  /// No description provided for @fieldResendMine.
  ///
  /// In id, this message translates to:
  /// **'Kirim ulang versi saya'**
  String get fieldResendMine;

  /// No description provided for @fieldNotEditableAnymore.
  ///
  /// In id, this message translates to:
  /// **'Sudah lewat 24 jam: versi HP tidak bisa dikirim ulang. Minta koreksi PM/Direktur.'**
  String get fieldNotEditableAnymore;

  /// No description provided for @fieldUsedServer.
  ///
  /// In id, this message translates to:
  /// **'Versi server dipakai; salinan di HP dihapus.'**
  String get fieldUsedServer;

  /// No description provided for @fieldResent.
  ///
  /// In id, this message translates to:
  /// **'Versi HP dikirim ulang.'**
  String get fieldResent;

  /// No description provided for @fieldResendReason.
  ///
  /// In id, this message translates to:
  /// **'Alasan kirim ulang'**
  String get fieldResendReason;

  /// No description provided for @fieldResendReasonHelp.
  ///
  /// In id, this message translates to:
  /// **'Wajib, min. 3 karakter (tercatat di audit).'**
  String get fieldResendReasonHelp;

  /// No description provided for @fieldDiffers.
  ///
  /// In id, this message translates to:
  /// **'berbeda'**
  String get fieldDiffers;

  /// No description provided for @fieldServerVersion.
  ///
  /// In id, this message translates to:
  /// **'Server'**
  String get fieldServerVersion;

  /// No description provided for @fieldMyVersion.
  ///
  /// In id, this message translates to:
  /// **'HP ini'**
  String get fieldMyVersion;

  /// No description provided for @fieldNewPhotos.
  ///
  /// In id, this message translates to:
  /// **'{count} foto baru'**
  String fieldNewPhotos(int count);

  /// No description provided for @dailyTitle.
  ///
  /// In id, this message translates to:
  /// **'Laporan Harian'**
  String get dailyTitle;

  /// No description provided for @dailyEditTitle.
  ///
  /// In id, this message translates to:
  /// **'Ubah Laporan Harian'**
  String get dailyEditTitle;

  /// No description provided for @dailyWeather.
  ///
  /// In id, this message translates to:
  /// **'Cuaca & jam hilang'**
  String get dailyWeather;

  /// No description provided for @dailyMorning.
  ///
  /// In id, this message translates to:
  /// **'Pagi'**
  String get dailyMorning;

  /// No description provided for @dailyNoon.
  ///
  /// In id, this message translates to:
  /// **'Siang'**
  String get dailyNoon;

  /// No description provided for @dailyAfternoon.
  ///
  /// In id, this message translates to:
  /// **'Sore'**
  String get dailyAfternoon;

  /// No description provided for @dailyRainHours.
  ///
  /// In id, this message translates to:
  /// **'Jam hujan'**
  String get dailyRainHours;

  /// No description provided for @dailyStopHours.
  ///
  /// In id, this message translates to:
  /// **'Jam kerja berhenti'**
  String get dailyStopHours;

  /// No description provided for @dailyWorkSection.
  ///
  /// In id, this message translates to:
  /// **'Volume pekerjaan hari ini'**
  String get dailyWorkSection;

  /// No description provided for @dailyPickProject.
  ///
  /// In id, this message translates to:
  /// **'Pilih project konstruksi dulu.'**
  String get dailyPickProject;

  /// No description provided for @dailyNoRap.
  ///
  /// In id, this message translates to:
  /// **'Project ini belum punya RAP di HP. Tarik ke bawah untuk memuat ulang; bila tetap kosong, minta PM/Direktur mengisi RAP di web.'**
  String get dailyNoRap;

  /// No description provided for @dailyRealised.
  ///
  /// In id, this message translates to:
  /// **'Realisasi {done} / {volume} {uom}'**
  String dailyRealised(String done, String volume, String uom);

  /// No description provided for @dailyOverRap.
  ///
  /// In id, this message translates to:
  /// **'Melebihi RAP: {total} dari {volume} {uom} — isi catatan.'**
  String dailyOverRap(String total, String volume, String uom);

  /// No description provided for @dailyOverRapNotify.
  ///
  /// In id, this message translates to:
  /// **'Ada volume melebihi RAP: laporan tetap dikirim, ditandai \"melebihi RAP\" dan PM project diberi notifikasi.'**
  String get dailyOverRapNotify;

  /// No description provided for @dailyMaterialSection.
  ///
  /// In id, this message translates to:
  /// **'Material'**
  String get dailyMaterialSection;

  /// No description provided for @dailyMaterialHelp.
  ///
  /// In id, this message translates to:
  /// **'Masuk = diterima di lokasi hari ini; terpakai = dipakai hari ini. Material tidak dihitung ke progress.'**
  String get dailyMaterialHelp;

  /// No description provided for @dailyReceived.
  ///
  /// In id, this message translates to:
  /// **'Masuk'**
  String get dailyReceived;

  /// No description provided for @dailyUsed.
  ///
  /// In id, this message translates to:
  /// **'Terpakai'**
  String get dailyUsed;

  /// No description provided for @dailyStock.
  ///
  /// In id, this message translates to:
  /// **'Stok {stock} {uom}'**
  String dailyStock(String stock, String uom);

  /// No description provided for @dailyManpower.
  ///
  /// In id, this message translates to:
  /// **'Tenaga & alat'**
  String get dailyManpower;

  /// No description provided for @dailyEquipment.
  ///
  /// In id, this message translates to:
  /// **'Alat (unit · jam kerja)'**
  String get dailyEquipment;

  /// No description provided for @dailyHours.
  ///
  /// In id, this message translates to:
  /// **'Jam'**
  String get dailyHours;

  /// No description provided for @dailyWorkers.
  ///
  /// In id, this message translates to:
  /// **'{count} pekerja'**
  String dailyWorkers(int count);

  /// No description provided for @dailyNoResources.
  ///
  /// In id, this message translates to:
  /// **'Jenis tenaga/alat belum dimuat. Tarik ke bawah saat ada sinyal.'**
  String get dailyNoResources;

  /// No description provided for @dailyNotesSection.
  ///
  /// In id, this message translates to:
  /// **'Kendala, catatan & foto'**
  String get dailyNotesSection;

  /// No description provided for @dailyIssues.
  ///
  /// In id, this message translates to:
  /// **'Kendala'**
  String get dailyIssues;

  /// No description provided for @dailyNotesRequired.
  ///
  /// In id, this message translates to:
  /// **'Wajib karena ada volume melebihi RAP.'**
  String get dailyNotesRequired;

  /// No description provided for @dailyPhoto.
  ///
  /// In id, this message translates to:
  /// **'Foto pekerjaan'**
  String get dailyPhoto;

  /// No description provided for @dailyPhotos.
  ///
  /// In id, this message translates to:
  /// **'Foto pekerjaan ({count}/{max})'**
  String dailyPhotos(int count, int max);

  /// No description provided for @dailySubmit.
  ///
  /// In id, this message translates to:
  /// **'Kirim laporan harian'**
  String get dailySubmit;

  /// No description provided for @dailySummary.
  ///
  /// In id, this message translates to:
  /// **'{items} item pekerjaan · {workers} pekerja · {photos} foto'**
  String dailySummary(int items, int workers, int photos);

  /// No description provided for @dailyNoProjects.
  ///
  /// In id, this message translates to:
  /// **'Tidak ada project konstruksi yang bisa Anda laporkan (Staff: project yang ditugaskan; PM: project tim).'**
  String get dailyNoProjects;

  /// No description provided for @dailySameDay.
  ///
  /// In id, this message translates to:
  /// **'Sudah ada laporan harian Anda untuk project & tanggal ini di HP. Buka laporan itu.'**
  String get dailySameDay;

  /// No description provided for @dailyFlagOverRap.
  ///
  /// In id, this message translates to:
  /// **'Melebihi RAP'**
  String get dailyFlagOverRap;

  /// No description provided for @dailyFlagDuplicate.
  ///
  /// In id, this message translates to:
  /// **'Kemungkinan dobel'**
  String get dailyFlagDuplicate;

  /// No description provided for @dailyWorkItem.
  ///
  /// In id, this message translates to:
  /// **'Volume {item}'**
  String dailyWorkItem(String item);

  /// No description provided for @dailyWorkerCount.
  ///
  /// In id, this message translates to:
  /// **'Jumlah pekerja'**
  String get dailyWorkerCount;

  /// No description provided for @sectionRequestDetails.
  ///
  /// In id, this message translates to:
  /// **'Rincian pengajuan'**
  String get sectionRequestDetails;

  /// No description provided for @sectionRequester.
  ///
  /// In id, this message translates to:
  /// **'Pemohon'**
  String get sectionRequester;

  /// No description provided for @bankNameLabel.
  ///
  /// In id, this message translates to:
  /// **'Bank'**
  String get bankNameLabel;

  /// No description provided for @bankHolderLabel.
  ///
  /// In id, this message translates to:
  /// **'Atas nama'**
  String get bankHolderLabel;

  /// No description provided for @bankNumberLabel.
  ///
  /// In id, this message translates to:
  /// **'Nomor rekening'**
  String get bankNumberLabel;

  /// No description provided for @bankShowNumber.
  ///
  /// In id, this message translates to:
  /// **'Tampilkan nomor rekening'**
  String get bankShowNumber;

  /// No description provided for @bankHideNumber.
  ///
  /// In id, this message translates to:
  /// **'Sembunyikan nomor rekening'**
  String get bankHideNumber;

  /// No description provided for @docNoCopied.
  ///
  /// In id, this message translates to:
  /// **'Nomor {docNo} disalin.'**
  String docNoCopied(String docNo);

  /// No description provided for @docNoCopyHint.
  ///
  /// In id, this message translates to:
  /// **'Ketuk untuk menyalin nomor'**
  String get docNoCopyHint;

  /// No description provided for @docNoOpenHint.
  ///
  /// In id, this message translates to:
  /// **'Ketuk untuk membuka dokumen'**
  String get docNoOpenHint;

  /// No description provided for @receiptOpenPhoto.
  ///
  /// In id, this message translates to:
  /// **'Buka foto nota'**
  String get receiptOpenPhoto;

  /// No description provided for @receiptLineCaption.
  ///
  /// In id, this message translates to:
  /// **'Baris {no}'**
  String receiptLineCaption(int no);

  /// No description provided for @attendanceSelfieView.
  ///
  /// In id, this message translates to:
  /// **'Lihat selfie'**
  String get attendanceSelfieView;

  /// No description provided for @attendanceSelfieUnavailable.
  ///
  /// In id, this message translates to:
  /// **'Selfie tidak tersedia (mungkin sudah melewati masa retensi).'**
  String get attendanceSelfieUnavailable;

  /// No description provided for @pickHint.
  ///
  /// In id, this message translates to:
  /// **'Pilih {field}'**
  String pickHint(String field);

  /// No description provided for @pickEmployee.
  ///
  /// In id, this message translates to:
  /// **'Pilih karyawan'**
  String get pickEmployee;

  /// No description provided for @pickPo.
  ///
  /// In id, this message translates to:
  /// **'Pilih PO terbuka'**
  String get pickPo;

  /// No description provided for @pickLocation.
  ///
  /// In id, this message translates to:
  /// **'Pilih lokasi'**
  String get pickLocation;

  /// No description provided for @fieldRapItem.
  ///
  /// In id, this message translates to:
  /// **'Item RAP'**
  String get fieldRapItem;

  /// No description provided for @rapPickHint.
  ///
  /// In id, this message translates to:
  /// **'Pilih item RAP'**
  String get rapPickHint;

  /// No description provided for @rapOverBudgetChip.
  ///
  /// In id, this message translates to:
  /// **'Melebihi RAP'**
  String get rapOverBudgetChip;

  /// No description provided for @rapOverDetail.
  ///
  /// In id, this message translates to:
  /// **'Total {total} melebihi sisa RAP {remaining}'**
  String rapOverDetail(String total, String remaining);

  /// No description provided for @rapRemaining.
  ///
  /// In id, this message translates to:
  /// **'Sisa {amount}'**
  String rapRemaining(String amount);

  /// No description provided for @rapOf.
  ///
  /// In id, this message translates to:
  /// **'dari {amount}'**
  String rapOf(String amount);

  /// No description provided for @rapPickProjectFirst.
  ///
  /// In id, this message translates to:
  /// **'Pilih project pengajuan dulu.'**
  String get rapPickProjectFirst;

  /// No description provided for @rapOfflineNoBudget.
  ///
  /// In id, this message translates to:
  /// **'Offline: sisa anggaran RAP tampil lagi saat online.'**
  String get rapOfflineNoBudget;

  /// No description provided for @rapNoItems.
  ///
  /// In id, this message translates to:
  /// **'Project ini belum punya RAP (project tanpa RAB: item RAP tidak wajib).'**
  String get rapNoItems;

  /// D4 (owner 2026-10-11): project with a RAB but no RAP — submit is refused. Same text as the server and the web.
  ///
  /// In id, this message translates to:
  /// **'Project belum punya RAP — hubungi PM'**
  String get rapMissingBlock;

  /// No description provided for @rapMissingBlockDetail.
  ///
  /// In id, this message translates to:
  /// **'Pengajuan ini bisa disimpan sebagai draft, tetapi baru bisa dikirim setelah PM mengisi RAP project.'**
  String get rapMissingBlockDetail;

  /// No description provided for @rapMissingProjectDetail.
  ///
  /// In id, this message translates to:
  /// **'Project ini punya RAB, jadi wajib punya RAP: pengajuan project ini baru bisa dikirim setelah PM / Direktur mengisi RAP.'**
  String get rapMissingProjectDetail;

  /// No description provided for @noSearchResults.
  ///
  /// In id, this message translates to:
  /// **'Tidak ada yang cocok.'**
  String get noSearchResults;

  /// No description provided for @lineNeedsRapItem.
  ///
  /// In id, this message translates to:
  /// **'Baris ini belum terhubung ke item RAP. Pilih item RAP project sebelum diajukan.'**
  String get lineNeedsRapItem;

  /// No description provided for @lineNeedsRapItemShort.
  ///
  /// In id, this message translates to:
  /// **'Pilih item RAP'**
  String get lineNeedsRapItemShort;

  /// No description provided for @projectChangeClearsRap.
  ///
  /// In id, this message translates to:
  /// **'Item RAP pada {count} baris milik project sebelumnya dan akan dikosongkan. Tetap ganti project?'**
  String projectChangeClearsRap(int count);

  /// No description provided for @projectChangeConfirm.
  ///
  /// In id, this message translates to:
  /// **'Ganti project'**
  String get projectChangeConfirm;

  /// No description provided for @draftCostCenterLegacy.
  ///
  /// In id, this message translates to:
  /// **'Pusat biaya lama tidak dipakai lagi: pusat biaya kini akun kas project. Pilih project (pembayaran vendor / antar-PT boleh tanpa project).'**
  String get draftCostCenterLegacy;

  /// No description provided for @draftLinesNeedRap.
  ///
  /// In id, this message translates to:
  /// **'{count} baris belum memilih item RAP — lengkapi sebelum diajukan.'**
  String draftLinesNeedRap(int count);

  /// No description provided for @searchClear.
  ///
  /// In id, this message translates to:
  /// **'Hapus pencarian'**
  String get searchClear;

  /// No description provided for @projectsTitle.
  ///
  /// In id, this message translates to:
  /// **'Proyek'**
  String get projectsTitle;

  /// No description provided for @projectsSearchHint.
  ///
  /// In id, this message translates to:
  /// **'Cari kode atau nama project…'**
  String get projectsSearchHint;

  /// No description provided for @projectStatusActive.
  ///
  /// In id, this message translates to:
  /// **'Semua aktif'**
  String get projectStatusActive;

  /// No description provided for @projectsEmpty.
  ///
  /// In id, this message translates to:
  /// **'Belum ada project yang dapat Anda lihat.'**
  String get projectsEmpty;

  /// No description provided for @projectsNoMatch.
  ///
  /// In id, this message translates to:
  /// **'Tidak ada yang cocok dengan pencarian / filter.'**
  String get projectsNoMatch;

  /// No description provided for @projectPm.
  ///
  /// In id, this message translates to:
  /// **'PM'**
  String get projectPm;

  /// No description provided for @projectRapUsed.
  ///
  /// In id, this message translates to:
  /// **'Realisasi RAP'**
  String get projectRapUsed;

  /// No description provided for @projectRapOverItems.
  ///
  /// In id, this message translates to:
  /// **'{count} item RAP melebihi rencana'**
  String projectRapOverItems(int count);

  /// No description provided for @projectTitle.
  ///
  /// In id, this message translates to:
  /// **'Project'**
  String get projectTitle;

  /// No description provided for @projectTabInfo.
  ///
  /// In id, this message translates to:
  /// **'Proyek'**
  String get projectTabInfo;

  /// No description provided for @projectTabRap.
  ///
  /// In id, this message translates to:
  /// **'RAP'**
  String get projectTabRap;

  /// No description provided for @projectTabRequests.
  ///
  /// In id, this message translates to:
  /// **'Pengajuan'**
  String get projectTabRequests;

  /// No description provided for @projectCode.
  ///
  /// In id, this message translates to:
  /// **'Kode'**
  String get projectCode;

  /// No description provided for @projectName.
  ///
  /// In id, this message translates to:
  /// **'Nama project'**
  String get projectName;

  /// No description provided for @projectKind.
  ///
  /// In id, this message translates to:
  /// **'Jenis project'**
  String get projectKind;

  /// No description provided for @projectStatus.
  ///
  /// In id, this message translates to:
  /// **'Status'**
  String get projectStatus;

  /// No description provided for @projectContractValue.
  ///
  /// In id, this message translates to:
  /// **'Nilai kontrak (RAB)'**
  String get projectContractValue;

  /// No description provided for @projectClient.
  ///
  /// In id, this message translates to:
  /// **'Klien'**
  String get projectClient;

  /// No description provided for @projectPeriod.
  ///
  /// In id, this message translates to:
  /// **'Periode'**
  String get projectPeriod;

  /// No description provided for @projectProgress.
  ///
  /// In id, this message translates to:
  /// **'Progress fisik'**
  String get projectProgress;

  /// No description provided for @projectAddress.
  ///
  /// In id, this message translates to:
  /// **'Alamat'**
  String get projectAddress;

  /// No description provided for @projectRapSummary.
  ///
  /// In id, this message translates to:
  /// **'Ringkasan RAP'**
  String get projectRapSummary;

  /// No description provided for @rapItemsCount.
  ///
  /// In id, this message translates to:
  /// **'{count} item RAP'**
  String rapItemsCount(int count);

  /// No description provided for @rapPlanned.
  ///
  /// In id, this message translates to:
  /// **'Rencana'**
  String get rapPlanned;

  /// No description provided for @rapRealised.
  ///
  /// In id, this message translates to:
  /// **'Realisasi'**
  String get rapRealised;

  /// No description provided for @rapRemainingLabel.
  ///
  /// In id, this message translates to:
  /// **'Sisa'**
  String get rapRemainingLabel;

  /// No description provided for @rapNoPrices.
  ///
  /// In id, this message translates to:
  /// **'Nilai RAP hanya terlihat oleh Direktur, Admin, Finance dan PM project.'**
  String get rapNoPrices;

  /// No description provided for @rapNoItemsProject.
  ///
  /// In id, this message translates to:
  /// **'Project ini belum punya item RAP.'**
  String get rapNoItemsProject;

  /// No description provided for @rapInactive.
  ///
  /// In id, this message translates to:
  /// **'Nonaktif'**
  String get rapInactive;

  /// No description provided for @requestsSearchHint.
  ///
  /// In id, this message translates to:
  /// **'Cari nomor atau judul…'**
  String get requestsSearchHint;

  /// No description provided for @filterStatus.
  ///
  /// In id, this message translates to:
  /// **'Status'**
  String get filterStatus;

  /// No description provided for @filterAllStatuses.
  ///
  /// In id, this message translates to:
  /// **'Semua status'**
  String get filterAllStatuses;

  /// No description provided for @projectNoRequests.
  ///
  /// In id, this message translates to:
  /// **'Belum ada pengajuan untuk project ini.'**
  String get projectNoRequests;

  /// No description provided for @homeProjectsSub.
  ///
  /// In id, this message translates to:
  /// **'Info, RAP & pengajuan'**
  String get homeProjectsSub;

  /// No description provided for @financeTitle.
  ///
  /// In id, this message translates to:
  /// **'Finance'**
  String get financeTitle;

  /// No description provided for @homeFinanceSub.
  ///
  /// In id, this message translates to:
  /// **'Antrian transfer & LPJ'**
  String get homeFinanceSub;

  /// No description provided for @financeQueueCount.
  ///
  /// In id, this message translates to:
  /// **'{count} siap ditransfer'**
  String financeQueueCount(int count);

  /// No description provided for @transferQueueTitle.
  ///
  /// In id, this message translates to:
  /// **'Antrian Transfer'**
  String get transferQueueTitle;

  /// No description provided for @lpjVerifyTitle.
  ///
  /// In id, this message translates to:
  /// **'Verifikasi LPJ'**
  String get lpjVerifyTitle;

  /// No description provided for @slaAgeUnknown.
  ///
  /// In id, this message translates to:
  /// **'Umur sejak disetujui: —'**
  String get slaAgeUnknown;

  /// No description provided for @slaAge.
  ///
  /// In id, this message translates to:
  /// **'{age} sejak disetujui'**
  String slaAge(String age);

  /// No description provided for @slaOver.
  ///
  /// In id, this message translates to:
  /// **'lewat SLA {hours} jam'**
  String slaOver(String hours);

  /// No description provided for @transferSearchHint.
  ///
  /// In id, this message translates to:
  /// **'Nomor, judul, pemilik rekening…'**
  String get transferSearchHint;

  /// No description provided for @filterAllTypes.
  ///
  /// In id, this message translates to:
  /// **'Semua jenis'**
  String get filterAllTypes;

  /// No description provided for @slaOverFilter.
  ///
  /// In id, this message translates to:
  /// **'Lewat SLA'**
  String get slaOverFilter;

  /// No description provided for @transferQueueEmpty.
  ///
  /// In id, this message translates to:
  /// **'Antrian transfer kosong.'**
  String get transferQueueEmpty;

  /// No description provided for @listShownOf.
  ///
  /// In id, this message translates to:
  /// **'{shown} dari {total} pengajuan'**
  String listShownOf(int shown, int total);

  /// No description provided for @costCenterByFinance.
  ///
  /// In id, this message translates to:
  /// **'dipilih Finance (tanpa project)'**
  String get costCenterByFinance;

  /// No description provided for @bankVerified.
  ///
  /// In id, this message translates to:
  /// **'Terverifikasi'**
  String get bankVerified;

  /// No description provided for @bankUnverified.
  ///
  /// In id, this message translates to:
  /// **'Belum diverifikasi'**
  String get bankUnverified;

  /// No description provided for @openFlags.
  ///
  /// In id, this message translates to:
  /// **'Flag terbuka: {count}'**
  String openFlags(int count);

  /// No description provided for @transferRecord.
  ///
  /// In id, this message translates to:
  /// **'Catat transfer'**
  String get transferRecord;

  /// No description provided for @lpjQueueEmpty.
  ///
  /// In id, this message translates to:
  /// **'Tidak ada LPJ yang menunggu verifikasi.'**
  String get lpjQueueEmpty;

  /// No description provided for @lpjReadOnlyHint.
  ///
  /// In id, this message translates to:
  /// **'Buka pengajuan untuk memeriksa nota dan memverifikasi LPJ.'**
  String get lpjReadOnlyHint;

  /// No description provided for @transferNotInQueue.
  ///
  /// In id, this message translates to:
  /// **'Pengajuan ini tidak lagi ada di antrian transfer (mungkin sudah ditransfer).'**
  String get transferNotInQueue;

  /// No description provided for @transferAtLabel.
  ///
  /// In id, this message translates to:
  /// **'Tanggal & jam transfer'**
  String get transferAtLabel;

  /// No description provided for @transferAtHelp.
  ///
  /// In id, this message translates to:
  /// **'Sesuai bukti transfer bank.'**
  String get transferAtHelp;

  /// No description provided for @transferAtHint.
  ///
  /// In id, this message translates to:
  /// **'Pilih tanggal & jam'**
  String get transferAtHint;

  /// No description provided for @transferRecorded.
  ///
  /// In id, this message translates to:
  /// **'Transfer tercatat.'**
  String get transferRecorded;

  /// No description provided for @transferRecordedNo.
  ///
  /// In id, this message translates to:
  /// **'Transfer {no} tercatat.'**
  String transferRecordedNo(String no);

  /// No description provided for @overrideConfirm.
  ///
  /// In id, this message translates to:
  /// **'Tetap simpan'**
  String get overrideConfirm;

  /// No description provided for @overrideCancelled.
  ///
  /// In id, this message translates to:
  /// **'Belum disimpan — konfirmasi dibatalkan.'**
  String get overrideCancelled;

  /// No description provided for @transferAmountText.
  ///
  /// In id, this message translates to:
  /// **'Transfer {amount}'**
  String transferAmountText(String amount);

  /// No description provided for @transferAmountHelp.
  ///
  /// In id, this message translates to:
  /// **'Nominal disetujui — ditetapkan server, tidak dapat diubah.'**
  String get transferAmountHelp;

  /// No description provided for @bankDestination.
  ///
  /// In id, this message translates to:
  /// **'Rekening tujuan'**
  String get bankDestination;

  /// No description provided for @cashAccountLabel.
  ///
  /// In id, this message translates to:
  /// **'Akun kas'**
  String get cashAccountLabel;

  /// No description provided for @bankRefLabel.
  ///
  /// In id, this message translates to:
  /// **'No. referensi bank'**
  String get bankRefLabel;

  /// No description provided for @bankRefHint.
  ///
  /// In id, this message translates to:
  /// **'mis. nomor referensi di bukti'**
  String get bankRefHint;

  /// No description provided for @transferProofLabel.
  ///
  /// In id, this message translates to:
  /// **'Bukti transfer'**
  String get transferProofLabel;

  /// No description provided for @proofRetake.
  ///
  /// In id, this message translates to:
  /// **'Foto ulang'**
  String get proofRetake;

  /// No description provided for @transferProofHelp.
  ///
  /// In id, this message translates to:
  /// **'Foto bukti transfer bank (kamera atau galeri); dikompres sebelum diunggah.'**
  String get transferProofHelp;

  /// No description provided for @transferProofReplace.
  ///
  /// In id, this message translates to:
  /// **'Ganti bukti transfer'**
  String get transferProofReplace;

  /// No description provided for @transferProofReplaceNote.
  ///
  /// In id, this message translates to:
  /// **'Hanya file bukti yang diganti. Nominal, tanggal, akun, No. referensi bank dan KK tetap. Bukti lama tetap tersimpan di Riwayat.'**
  String get transferProofReplaceNote;

  /// No description provided for @transferProofNewLabel.
  ///
  /// In id, this message translates to:
  /// **'Bukti transfer baru'**
  String get transferProofNewLabel;

  /// No description provided for @transferProofReplaceReason.
  ///
  /// In id, this message translates to:
  /// **'Alasan'**
  String get transferProofReplaceReason;

  /// No description provided for @transferProofReplaceReasonHint.
  ///
  /// In id, this message translates to:
  /// **'Wajib, minimal 3 karakter. Tercatat di audit log.'**
  String get transferProofReplaceReasonHint;

  /// No description provided for @transferProofReplaceDone.
  ///
  /// In id, this message translates to:
  /// **'Bukti transfer {docNo} diganti. Bukti lama tetap tersimpan di Riwayat.'**
  String transferProofReplaceDone(String docNo);

  /// No description provided for @processing.
  ///
  /// In id, this message translates to:
  /// **'Memproses…'**
  String get processing;

  /// No description provided for @overdraftTitle.
  ///
  /// In id, this message translates to:
  /// **'Saldo akun kas akan minus'**
  String get overdraftTitle;

  /// No description provided for @overdraftFigures.
  ///
  /// In id, this message translates to:
  /// **'Saldo saat ini {balance}; sesudah transaksi ini {after}.'**
  String overdraftFigures(String balance, String after);

  /// No description provided for @overdraftGeneric.
  ///
  /// In id, this message translates to:
  /// **'Saldo akun akan menjadi minus.'**
  String get overdraftGeneric;

  /// No description provided for @overdraftNote.
  ///
  /// In id, this message translates to:
  /// **'Pastikan dana memang tersedia (mis. setoran belum dicatat). Konfirmasi Anda tercatat di audit log.'**
  String get overdraftNote;

  /// No description provided for @unverifiedTitle.
  ///
  /// In id, this message translates to:
  /// **'Rekening tujuan belum diverifikasi'**
  String get unverifiedTitle;

  /// No description provided for @unverifiedLine.
  ///
  /// In id, this message translates to:
  /// **'Rekening {account} berstatus \"Belum diverifikasi\".'**
  String unverifiedLine(String account);

  /// No description provided for @unverifiedDestination.
  ///
  /// In id, this message translates to:
  /// **'tujuan'**
  String get unverifiedDestination;

  /// No description provided for @unverifiedNote.
  ///
  /// In id, this message translates to:
  /// **'Periksa nomor rekening dan nama pemilik dengan karyawan sebelum mentransfer. Konfirmasi Anda tercatat di audit log.'**
  String get unverifiedNote;

  /// No description provided for @proofCamera.
  ///
  /// In id, this message translates to:
  /// **'Kamera'**
  String get proofCamera;

  /// No description provided for @rapOverBy.
  ///
  /// In id, this message translates to:
  /// **'Lebih {amount}'**
  String rapOverBy(String amount);

  /// No description provided for @loanTitle.
  ///
  /// In id, this message translates to:
  /// **'Pinjaman antar project'**
  String get loanTitle;

  /// No description provided for @loanTab.
  ///
  /// In id, this message translates to:
  /// **'Pinjaman'**
  String get loanTab;

  /// No description provided for @loanEmpty.
  ///
  /// In id, this message translates to:
  /// **'Belum ada pinjaman antar project.'**
  String get loanEmpty;

  /// No description provided for @loanInboxEmpty.
  ///
  /// In id, this message translates to:
  /// **'Tidak ada pinjaman antar project yang menunggu keputusan Anda.'**
  String get loanInboxEmpty;

  /// No description provided for @loanInboxTitle.
  ///
  /// In id, this message translates to:
  /// **'Pinjaman antar project ({count})'**
  String loanInboxTitle(int count);

  /// No description provided for @loanNew.
  ///
  /// In id, this message translates to:
  /// **'Ajukan pinjaman'**
  String get loanNew;

  /// No description provided for @loanNewTitle.
  ///
  /// In id, this message translates to:
  /// **'Ajukan pinjaman antar project'**
  String get loanNewTitle;

  /// No description provided for @loanEditTitle.
  ///
  /// In id, this message translates to:
  /// **'Ubah draft pinjaman'**
  String get loanEditTitle;

  /// No description provided for @loanNotEditable.
  ///
  /// In id, this message translates to:
  /// **'Pinjaman ini sudah tidak bisa diubah (bukan Draft lagi atau bukan milik Anda).'**
  String get loanNotEditable;

  /// No description provided for @loanNoBorrower.
  ///
  /// In id, this message translates to:
  /// **'Pinjaman antar project diajukan oleh PM project peminjam, Finance atau Admin. Anda belum menjadi PM project yang aktif.'**
  String get loanNoBorrower;

  /// No description provided for @loanBorrower.
  ///
  /// In id, this message translates to:
  /// **'Project peminjam'**
  String get loanBorrower;

  /// No description provided for @loanLender.
  ///
  /// In id, this message translates to:
  /// **'Project pemberi pinjaman'**
  String get loanLender;

  /// No description provided for @loanKind.
  ///
  /// In id, this message translates to:
  /// **'Jenis'**
  String get loanKind;

  /// No description provided for @loanKindDana.
  ///
  /// In id, this message translates to:
  /// **'Dana'**
  String get loanKindDana;

  /// No description provided for @loanKindBarang.
  ///
  /// In id, this message translates to:
  /// **'Barang/material'**
  String get loanKindBarang;

  /// No description provided for @loanAmount.
  ///
  /// In id, this message translates to:
  /// **'Nilai pinjaman'**
  String get loanAmount;

  /// No description provided for @loanReason.
  ///
  /// In id, this message translates to:
  /// **'Alasan'**
  String get loanReason;

  /// No description provided for @loanDate.
  ///
  /// In id, this message translates to:
  /// **'Tanggal pinjaman'**
  String get loanDate;

  /// No description provided for @loanDueDate.
  ///
  /// In id, this message translates to:
  /// **'Jatuh tempo'**
  String get loanDueDate;

  /// No description provided for @loanRepaid.
  ///
  /// In id, this message translates to:
  /// **'Sudah kembali'**
  String get loanRepaid;

  /// No description provided for @loanOutstanding.
  ///
  /// In id, this message translates to:
  /// **'Sisa pinjaman'**
  String get loanOutstanding;

  /// No description provided for @loanSaveDraft.
  ///
  /// In id, this message translates to:
  /// **'Simpan draft'**
  String get loanSaveDraft;

  /// No description provided for @loanSaveChanges.
  ///
  /// In id, this message translates to:
  /// **'Simpan perubahan'**
  String get loanSaveChanges;

  /// No description provided for @loanSubmit.
  ///
  /// In id, this message translates to:
  /// **'Ajukan pinjaman'**
  String get loanSubmit;

  /// No description provided for @loanSubmitConfirmTitle.
  ///
  /// In id, this message translates to:
  /// **'Ajukan pinjaman?'**
  String get loanSubmitConfirmTitle;

  /// No description provided for @loanSubmitConfirmBody.
  ///
  /// In id, this message translates to:
  /// **'Nomor PJ diberikan dan pinjaman dana langsung masuk Antrian Transfer Finance, tanpa persetujuan. Isi pinjaman tidak dapat diubah lagi.'**
  String get loanSubmitConfirmBody;

  /// No description provided for @loanSubmitted.
  ///
  /// In id, this message translates to:
  /// **'Pinjaman diajukan. Untuk dana, Finance mentransfer lewat Antrian Transfer.'**
  String get loanSubmitted;

  /// No description provided for @loanSavedDraft.
  ///
  /// In id, this message translates to:
  /// **'Draft pinjaman tersimpan.'**
  String get loanSavedDraft;

  /// No description provided for @loanEdit.
  ///
  /// In id, this message translates to:
  /// **'Ubah draft'**
  String get loanEdit;

  /// No description provided for @loanCancel.
  ///
  /// In id, this message translates to:
  /// **'Batalkan'**
  String get loanCancel;

  /// No description provided for @loanCancelTitle.
  ///
  /// In id, this message translates to:
  /// **'Batalkan pinjaman?'**
  String get loanCancelTitle;

  /// No description provided for @loanCancelPrompt.
  ///
  /// In id, this message translates to:
  /// **'Pinjaman dibatalkan (tidak dihapus). Alasan wajib.'**
  String get loanCancelPrompt;

  /// No description provided for @loanCancelReversePrompt.
  ///
  /// In id, this message translates to:
  /// **'Dana sudah ditransfer: kas keluar dan kas masuknya dibalik otomatis, dan pinjaman dibatalkan. Transfer bank yang sebenarnya harus dikembalikan sendiri. Alasan wajib.'**
  String get loanCancelReversePrompt;

  /// No description provided for @loanApprove.
  ///
  /// In id, this message translates to:
  /// **'Setujui'**
  String get loanApprove;

  /// No description provided for @loanReject.
  ///
  /// In id, this message translates to:
  /// **'Tolak'**
  String get loanReject;

  /// No description provided for @loanApproveTitle.
  ///
  /// In id, this message translates to:
  /// **'Setujui {docNo}?'**
  String loanApproveTitle(String docNo);

  /// No description provided for @loanApproveBody.
  ///
  /// In id, this message translates to:
  /// **'{borrower} meminjam {amount} dari {lender}. Persetujuan Direktur lalu Owner; untuk dana, Finance kemudian mentransfer lewat Antrian Transfer: kas keluar dari pusat biaya pemberi dan kas masuk ke pusat biaya peminjam.'**
  String loanApproveBody(String borrower, String amount, String lender);

  /// No description provided for @loanRejectTitle.
  ///
  /// In id, this message translates to:
  /// **'Tolak {docNo}?'**
  String loanRejectTitle(String docNo);

  /// No description provided for @loanRejectPrompt.
  ///
  /// In id, this message translates to:
  /// **'Alasan penolakan dikirim ke PM peminjam.'**
  String get loanRejectPrompt;

  /// No description provided for @loanDone.
  ///
  /// In id, this message translates to:
  /// **'Tersimpan.'**
  String get loanDone;

  /// No description provided for @loanOverdueDays.
  ///
  /// In id, this message translates to:
  /// **'Terlambat · {days} hari'**
  String loanOverdueDays(int days);

  /// No description provided for @loanRoleBorrower.
  ///
  /// In id, this message translates to:
  /// **'Meminjam'**
  String get loanRoleBorrower;

  /// No description provided for @loanRoleLender.
  ///
  /// In id, this message translates to:
  /// **'Meminjamkan'**
  String get loanRoleLender;

  /// No description provided for @loanFlow.
  ///
  /// In id, this message translates to:
  /// **'{lender} → {borrower}'**
  String loanFlow(String lender, String borrower);

  /// No description provided for @loanRepayments.
  ///
  /// In id, this message translates to:
  /// **'Pengembalian'**
  String get loanRepayments;

  /// No description provided for @loanRepaymentSeq.
  ///
  /// In id, this message translates to:
  /// **'Pengembalian ke-{n}'**
  String loanRepaymentSeq(int n);

  /// No description provided for @loanRepaymentVoid.
  ///
  /// In id, this message translates to:
  /// **'Dibatalkan (void)'**
  String get loanRepaymentVoid;

  /// No description provided for @loanRepaymentVoidReason.
  ///
  /// In id, this message translates to:
  /// **'Dibatalkan (void): {reason}'**
  String loanRepaymentVoidReason(String reason);

  /// No description provided for @loanRepaymentsEmpty.
  ///
  /// In id, this message translates to:
  /// **'Belum ada pengembalian.'**
  String get loanRepaymentsEmpty;

  /// No description provided for @loanRepaymentsWebHint.
  ///
  /// In id, this message translates to:
  /// **'Pengembalian dicatat di web oleh PM peminjam atau Finance.'**
  String get loanRepaymentsWebHint;

  /// No description provided for @loanRecordedBy.
  ///
  /// In id, this message translates to:
  /// **'dicatat {name}'**
  String loanRecordedBy(String name);

  /// No description provided for @loanTimeline.
  ///
  /// In id, this message translates to:
  /// **'Alur pinjaman'**
  String get loanTimeline;

  /// No description provided for @loanStepSubmitted.
  ///
  /// In id, this message translates to:
  /// **'Diajukan PM peminjam'**
  String get loanStepSubmitted;

  /// No description provided for @loanStepDirektur.
  ///
  /// In id, this message translates to:
  /// **'Persetujuan Direktur'**
  String get loanStepDirektur;

  /// No description provided for @loanStepWaiting.
  ///
  /// In id, this message translates to:
  /// **'Menunggu'**
  String get loanStepWaiting;

  /// No description provided for @loanStepNotYet.
  ///
  /// In id, this message translates to:
  /// **'Belum'**
  String get loanStepNotYet;

  /// No description provided for @loanDecApproved.
  ///
  /// In id, this message translates to:
  /// **'Disetujui'**
  String get loanDecApproved;

  /// No description provided for @loanDecRejected.
  ///
  /// In id, this message translates to:
  /// **'Ditolak'**
  String get loanDecRejected;

  /// No description provided for @loanOutstandingOf.
  ///
  /// In id, this message translates to:
  /// **'Sisa {amount}'**
  String loanOutstandingOf(String amount);

  /// No description provided for @loanDueOn.
  ///
  /// In id, this message translates to:
  /// **'Jatuh tempo {date}'**
  String loanDueOn(String date);

  /// No description provided for @fieldPayeeType.
  ///
  /// In id, this message translates to:
  /// **'Jenis penerima'**
  String get fieldPayeeType;

  /// No description provided for @payeeKaryawan.
  ///
  /// In id, this message translates to:
  /// **'Karyawan'**
  String get payeeKaryawan;

  /// No description provided for @payeeVendor.
  ///
  /// In id, this message translates to:
  /// **'Vendor'**
  String get payeeVendor;

  /// No description provided for @fieldVendor.
  ///
  /// In id, this message translates to:
  /// **'Vendor'**
  String get fieldVendor;

  /// No description provided for @fieldVendorBankAccount.
  ///
  /// In id, this message translates to:
  /// **'Rekening vendor'**
  String get fieldVendorBankAccount;

  /// No description provided for @fieldInvoiceNo.
  ///
  /// In id, this message translates to:
  /// **'Nomor invoice'**
  String get fieldInvoiceNo;

  /// No description provided for @fieldInvoiceDate.
  ///
  /// In id, this message translates to:
  /// **'Tanggal invoice'**
  String get fieldInvoiceDate;

  /// No description provided for @fieldInvoiceDueDate.
  ///
  /// In id, this message translates to:
  /// **'Jatuh tempo'**
  String get fieldInvoiceDueDate;

  /// No description provided for @fieldInvoiceFile.
  ///
  /// In id, this message translates to:
  /// **'Foto invoice'**
  String get fieldInvoiceFile;

  /// No description provided for @invoiceCamera.
  ///
  /// In id, this message translates to:
  /// **'Kamera'**
  String get invoiceCamera;

  /// No description provided for @invoiceGallery.
  ///
  /// In id, this message translates to:
  /// **'Galeri'**
  String get invoiceGallery;

  /// No description provided for @invoiceAttached.
  ///
  /// In id, this message translates to:
  /// **'Foto invoice terlampir'**
  String get invoiceAttached;

  /// No description provided for @invoiceOnServer.
  ///
  /// In id, this message translates to:
  /// **'Invoice tersimpan di server'**
  String get invoiceOnServer;

  /// No description provided for @invoiceMissing.
  ///
  /// In id, this message translates to:
  /// **'Belum ada foto invoice'**
  String get invoiceMissing;

  /// No description provided for @vendorPaymentHint.
  ///
  /// In id, this message translates to:
  /// **'Pembayaran vendor: Finance mentransfer ke rekening vendor; invoice = bukti — tanpa nota per baris dan tanpa LPJ.'**
  String get vendorPaymentHint;

  /// No description provided for @sectionVendorPayment.
  ///
  /// In id, this message translates to:
  /// **'Pembayaran vendor'**
  String get sectionVendorPayment;

  /// No description provided for @vendorAccountsNone.
  ///
  /// In id, this message translates to:
  /// **'Vendor ini belum punya rekening aktif — minta Finance / Admin menambahkannya.'**
  String get vendorAccountsNone;

  /// No description provided for @payeePtGrup.
  ///
  /// In id, this message translates to:
  /// **'PT grup'**
  String get payeePtGrup;

  /// No description provided for @fieldPayeeCompany.
  ///
  /// In id, this message translates to:
  /// **'PT penerima'**
  String get fieldPayeeCompany;

  /// No description provided for @payeeCompanyPickHint.
  ///
  /// In id, this message translates to:
  /// **'Pilih PT penerima'**
  String get payeeCompanyPickHint;

  /// No description provided for @intercompanyPaymentHint.
  ///
  /// In id, this message translates to:
  /// **'Pembayaran antar-PT: Finance mentransfer ke rekening penerimaan antar-PT milik PT penerima; kas masuk di PT itu tercatat otomatis. Dokumen PT penerima (tagihan / memo) = bukti — tanpa nota per baris dan tanpa LPJ.'**
  String get intercompanyPaymentHint;

  /// No description provided for @intercompanyPayeesNone.
  ///
  /// In id, this message translates to:
  /// **'Belum ada PT lain yang menetapkan rekening penerimaan antar-PT — minta Finance / Admin PT penerima menandainya.'**
  String get intercompanyPayeesNone;

  /// No description provided for @intercompanyPayeeGone.
  ///
  /// In id, this message translates to:
  /// **'PT ini tidak ada lagi di daftar penerima antar-PT (mis. rekening penerimaannya dicabut). Pilih ulang PT penerima.'**
  String get intercompanyPayeeGone;

  /// No description provided for @intercompanyReceivingAccount.
  ///
  /// In id, this message translates to:
  /// **'Rekening penerimaan antar-PT'**
  String get intercompanyReceivingAccount;

  /// No description provided for @fieldDocumentNo.
  ///
  /// In id, this message translates to:
  /// **'Nomor dokumen'**
  String get fieldDocumentNo;

  /// No description provided for @fieldDocumentDate.
  ///
  /// In id, this message translates to:
  /// **'Tanggal dokumen'**
  String get fieldDocumentDate;

  /// No description provided for @fieldDocumentFile.
  ///
  /// In id, this message translates to:
  /// **'Foto dokumen'**
  String get fieldDocumentFile;

  /// No description provided for @documentNoHelp.
  ///
  /// In id, this message translates to:
  /// **'Tagihan / memo dari PT penerima'**
  String get documentNoHelp;

  /// No description provided for @documentAttached.
  ///
  /// In id, this message translates to:
  /// **'Foto dokumen terlampir'**
  String get documentAttached;

  /// No description provided for @documentOnServer.
  ///
  /// In id, this message translates to:
  /// **'Dokumen tersimpan di server'**
  String get documentOnServer;

  /// No description provided for @documentMissing.
  ///
  /// In id, this message translates to:
  /// **'Belum ada foto dokumen'**
  String get documentMissing;

  /// No description provided for @sectionIntercompanyPayment.
  ///
  /// In id, this message translates to:
  /// **'Pembayaran antar-PT'**
  String get sectionIntercompanyPayment;

  /// No description provided for @intercompanyEntryLabel.
  ///
  /// In id, this message translates to:
  /// **'Kas masuk di PT {pt}'**
  String intercompanyEntryLabel(String pt);

  /// No description provided for @intercompanyEntryVoided.
  ///
  /// In id, this message translates to:
  /// **'{no} (dibatalkan — jurnal balik tercatat)'**
  String intercompanyEntryVoided(String no);

  /// No description provided for @intercompanyBadge.
  ///
  /// In id, this message translates to:
  /// **'Antar PT: {pt}'**
  String intercompanyBadge(String pt);

  /// No description provided for @transferIntercompanyNote.
  ///
  /// In id, this message translates to:
  /// **'Antar PT: kas masuk di PT {pt} tercatat otomatis dengan tanggal transfer ini.'**
  String transferIntercompanyNote(String pt);

  /// No description provided for @transferRecordedIntercompany.
  ///
  /// In id, this message translates to:
  /// **'Transfer {trf} tercatat. Kas masuk {km} dibuat di PT {pt}.'**
  String transferRecordedIntercompany(String trf, String km, String pt);

  /// No description provided for @kpiCashFlowAntarPt.
  ///
  /// In id, this message translates to:
  /// **'Termasuk Antar PT: masuk {masuk} · keluar {keluar}'**
  String kpiCashFlowAntarPt(String masuk, String keluar);

  /// ADR 0028: chip on the Direktur cash-flow card that leaves both legs of payments between PTs out (web: Tampilkan tanpa antar-PT).
  ///
  /// In id, this message translates to:
  /// **'Tanpa antar-PT'**
  String get kpiCashFlowWithoutAntarPt;

  /// No description provided for @kpiCashFlowAntarPtExcluded.
  ///
  /// In id, this message translates to:
  /// **'Tanpa antar-PT: masuk {masuk} · keluar {keluar} tidak dihitung'**
  String kpiCashFlowAntarPtExcluded(String masuk, String keluar);

  /// ADR 0029: title of the fund panel on the request detail / decision sheet.
  ///
  /// In id, this message translates to:
  /// **'Ketersediaan dana PT {pt}'**
  String fundPanelTitle(String pt);

  /// No description provided for @fundNotEnabled.
  ///
  /// In id, this message translates to:
  /// **'Cek dana PT ini belum aktif (informasi saja).'**
  String get fundNotEnabled;

  /// No description provided for @fundNotFinal.
  ///
  /// In id, this message translates to:
  /// **'Cek akhir di persetujuan Owner.'**
  String get fundNotFinal;

  /// No description provided for @fundBalance.
  ///
  /// In id, this message translates to:
  /// **'Saldo dana'**
  String get fundBalance;

  /// No description provided for @fundAccounts.
  ///
  /// In id, this message translates to:
  /// **'{count} akun'**
  String fundAccounts(int count);

  /// ADR 0031 amendment: heading of the Pusat Biaya figures in the fund panel (web FundPanel.tsx).
  ///
  /// In id, this message translates to:
  /// **'Pusat biaya: {name}'**
  String fundPbTitle(String name);

  /// No description provided for @fundPbBalance.
  ///
  /// In id, this message translates to:
  /// **'Saldo akun'**
  String get fundPbBalance;

  /// No description provided for @fundPbAvailable.
  ///
  /// In id, this message translates to:
  /// **'Dana bebas'**
  String get fundPbAvailable;

  /// ADR 0031 amendment: heading of the PT figures after the Pusat Biaya ones.
  ///
  /// In id, this message translates to:
  /// **'Seluruh PT {pt}'**
  String fundPtSection(String pt);

  /// No description provided for @fundCommitments.
  ///
  /// In id, this message translates to:
  /// **'Komitmen'**
  String get fundCommitments;

  /// No description provided for @fundCommitmentDetails.
  ///
  /// In id, this message translates to:
  /// **'Rincian komitmen ({count})'**
  String fundCommitmentDetails(int count);

  /// No description provided for @fundAvailable.
  ///
  /// In id, this message translates to:
  /// **'Dana tersedia'**
  String get fundAvailable;

  /// No description provided for @fundNeeded.
  ///
  /// In id, this message translates to:
  /// **'Dibutuhkan'**
  String get fundNeeded;

  /// No description provided for @fundShortLabel.
  ///
  /// In id, this message translates to:
  /// **'Kurang'**
  String get fundShortLabel;

  /// No description provided for @fundStatusLabel.
  ///
  /// In id, this message translates to:
  /// **'Status'**
  String get fundStatusLabel;

  /// No description provided for @fundGap.
  ///
  /// In id, this message translates to:
  /// **'Kurang {amount}'**
  String fundGap(String amount);

  /// No description provided for @fundEnough.
  ///
  /// In id, this message translates to:
  /// **'Cukup'**
  String get fundEnough;

  /// No description provided for @fundWaiting.
  ///
  /// In id, this message translates to:
  /// **'Pengajuan lain menunggu persetujuan akhir di PT ini: {count}, total {amount} (belum dicadangkan — yang disetujui lebih dulu memakai dana lebih dulu).'**
  String fundWaiting(int count, String amount);

  /// No description provided for @fundLoansTitle.
  ///
  /// In id, this message translates to:
  /// **'Pinjaman antar-PT untuk pengajuan ini'**
  String get fundLoansTitle;

  /// No description provided for @fundInstructLoan.
  ///
  /// In id, this message translates to:
  /// **'Perintahkan pinjaman antar-PT'**
  String get fundInstructLoan;

  /// ADR 0029: approval inbox badge (fundShort).
  ///
  /// In id, this message translates to:
  /// **'Dana kurang {amount}'**
  String fundShortBadge(String amount);

  /// No description provided for @icLoanTitle.
  ///
  /// In id, this message translates to:
  /// **'Pinjaman antar-PT'**
  String get icLoanTitle;

  /// No description provided for @icLoanInstructTitle.
  ///
  /// In id, this message translates to:
  /// **'Perintahkan pinjaman antar-PT'**
  String get icLoanInstructTitle;

  /// No description provided for @icLoanInstructNote.
  ///
  /// In id, this message translates to:
  /// **'Nomor PJA dari PT pemberi. Finance PT pemberi mencairkan dari Antrian Transfer; Owner menyetujui ulang pengajuan setelah dana masuk.'**
  String get icLoanInstructNote;

  /// No description provided for @icLoanBorrower.
  ///
  /// In id, this message translates to:
  /// **'PT peminjam'**
  String get icLoanBorrower;

  /// No description provided for @icLoanLender.
  ///
  /// In id, this message translates to:
  /// **'PT pemberi'**
  String get icLoanLender;

  /// No description provided for @icLoanAvailable.
  ///
  /// In id, this message translates to:
  /// **'Dana tersedia {amount}'**
  String icLoanAvailable(String amount);

  /// No description provided for @icLoanBorrowerNoAccount.
  ///
  /// In id, this message translates to:
  /// **'PT peminjam belum menetapkan rekening penerimaan antar-PT — pinjaman tidak dapat diterima.'**
  String get icLoanBorrowerNoAccount;

  /// No description provided for @icLoanNoLenders.
  ///
  /// In id, this message translates to:
  /// **'Tidak ada PT lain di mana Anda Owner atau Finance.'**
  String get icLoanNoLenders;

  /// No description provided for @icLoanNotOwner.
  ///
  /// In id, this message translates to:
  /// **'Pinjaman antar-PT diperintahkan oleh Owner atau Finance (peran di PT pemberi dan PT peminjam).'**
  String get icLoanNotOwner;

  /// No description provided for @icLoanLenderShort.
  ///
  /// In id, this message translates to:
  /// **'Dana tersedia tidak cukup untuk nilai ini'**
  String get icLoanLenderShort;

  /// No description provided for @icLoanLenderNoAccount.
  ///
  /// In id, this message translates to:
  /// **'Pengembalian belum dapat dicatat sampai PT ini menetapkan rekening penerimaan antar-PT.'**
  String get icLoanLenderNoAccount;

  /// No description provided for @icLoanAmount.
  ///
  /// In id, this message translates to:
  /// **'Nilai pinjaman'**
  String get icLoanAmount;

  /// No description provided for @icLoanAmountGap.
  ///
  /// In id, this message translates to:
  /// **'Default = kekurangan dana {amount}'**
  String icLoanAmountGap(String amount);

  /// No description provided for @icLoanAmountAbove.
  ///
  /// In id, this message translates to:
  /// **'Di atas kekurangan dana — sisanya menambah dana tersedia PT peminjam.'**
  String get icLoanAmountAbove;

  /// No description provided for @icLoanAmountBelow.
  ///
  /// In id, this message translates to:
  /// **'Di bawah kekurangan dana — masih kurang {amount}; pinjaman dari PT lain dapat menutupnya.'**
  String icLoanAmountBelow(String amount);

  /// No description provided for @icLoanDueDate.
  ///
  /// In id, this message translates to:
  /// **'Jatuh tempo'**
  String get icLoanDueDate;

  /// No description provided for @icLoanDueHelp.
  ///
  /// In id, this message translates to:
  /// **'Default 30 hari · tanpa bunga'**
  String get icLoanDueHelp;

  /// No description provided for @icLoanReason.
  ///
  /// In id, this message translates to:
  /// **'Alasan'**
  String get icLoanReason;

  /// No description provided for @icLoanRequests.
  ///
  /// In id, this message translates to:
  /// **'Pengajuan terkait'**
  String get icLoanRequests;

  /// No description provided for @icLoanRequestsNone.
  ///
  /// In id, this message translates to:
  /// **'Tidak ada pengajuan yang menunggu persetujuan akhir di PT ini.'**
  String get icLoanRequestsNone;

  /// ADR 0029: sets the amount to Σ needed − available of every waiting request and ticks them.
  ///
  /// In id, this message translates to:
  /// **'Hitung untuk semua ({amount})'**
  String icLoanCalcAll(String amount);

  /// No description provided for @icLoanSubmit.
  ///
  /// In id, this message translates to:
  /// **'Perintahkan pinjaman'**
  String get icLoanSubmit;

  /// No description provided for @icLoanConfirmTitle.
  ///
  /// In id, this message translates to:
  /// **'Perintahkan pinjaman antar-PT?'**
  String get icLoanConfirmTitle;

  /// No description provided for @icLoanConfirmBody.
  ///
  /// In id, this message translates to:
  /// **'PT {lender} meminjamkan {amount} ke PT {borrower}. Nilai dicadangkan di PT pemberi sampai Finance-nya mencairkan.'**
  String icLoanConfirmBody(String lender, String amount, String borrower);

  /// No description provided for @icLoanInstructed.
  ///
  /// In id, this message translates to:
  /// **'Perintah pinjaman {docNo} dikirim ke Finance PT pemberi.'**
  String icLoanInstructed(String docNo);

  /// No description provided for @icLoanFlow.
  ///
  /// In id, this message translates to:
  /// **'PT {lender} → PT {borrower}'**
  String icLoanFlow(String lender, String borrower);

  /// No description provided for @icLoanSideLender.
  ///
  /// In id, this message translates to:
  /// **'Piutang antar-PT'**
  String get icLoanSideLender;

  /// No description provided for @icLoanSideBorrower.
  ///
  /// In id, this message translates to:
  /// **'Hutang antar-PT'**
  String get icLoanSideBorrower;

  /// No description provided for @icLoanRepaid.
  ///
  /// In id, this message translates to:
  /// **'Sudah kembali'**
  String get icLoanRepaid;

  /// No description provided for @icLoanOutstanding.
  ///
  /// In id, this message translates to:
  /// **'Sisa pinjaman'**
  String get icLoanOutstanding;

  /// No description provided for @icLoanInstructionDate.
  ///
  /// In id, this message translates to:
  /// **'Tanggal perintah'**
  String get icLoanInstructionDate;

  /// No description provided for @icLoanNoInterest.
  ///
  /// In id, this message translates to:
  /// **'tanpa bunga'**
  String get icLoanNoInterest;

  /// No description provided for @icLoanCreatedBy.
  ///
  /// In id, this message translates to:
  /// **'Diperintahkan oleh'**
  String get icLoanCreatedBy;

  /// No description provided for @icLoanG1Blocked.
  ///
  /// In id, this message translates to:
  /// **'Anda yang memerintahkan pinjaman ini — pencairan harus dicatat Finance lain (G1).'**
  String get icLoanG1Blocked;

  /// No description provided for @icLoanNoLenderAccount.
  ///
  /// In id, this message translates to:
  /// **'PT {pt} belum menetapkan rekening penerimaan antar-PT — pengembalian belum dapat dicatat.'**
  String icLoanNoLenderAccount(String pt);

  /// No description provided for @icLoanCancelledBecause.
  ///
  /// In id, this message translates to:
  /// **'Perintah dibatalkan: {reason}'**
  String icLoanCancelledBecause(String reason);

  /// No description provided for @icLoanMovements.
  ///
  /// In id, this message translates to:
  /// **'Pencairan & pengembalian'**
  String get icLoanMovements;

  /// No description provided for @icLoanMovementsEmpty.
  ///
  /// In id, this message translates to:
  /// **'Belum dicairkan.'**
  String get icLoanMovementsEmpty;

  /// No description provided for @icLoanMovementVoid.
  ///
  /// In id, this message translates to:
  /// **'Dibatalkan (void)'**
  String get icLoanMovementVoid;

  /// No description provided for @icLoanMovementVoidReason.
  ///
  /// In id, this message translates to:
  /// **'Dibatalkan (void): {reason}'**
  String icLoanMovementVoidReason(String reason);

  /// No description provided for @icLoanWebOnlyHint.
  ///
  /// In id, this message translates to:
  /// **'Pembatalan perintah, pengembalian dan void dicatat di web (Keuangan → Pinjaman antar-PT).'**
  String get icLoanWebOnlyHint;

  /// No description provided for @icLoanDisburse.
  ///
  /// In id, this message translates to:
  /// **'Catat pencairan'**
  String get icLoanDisburse;

  /// No description provided for @icLoanDisburseTitle.
  ///
  /// In id, this message translates to:
  /// **'Pencairan pinjaman antar-PT'**
  String get icLoanDisburseTitle;

  /// No description provided for @icLoanDisburseAmount.
  ///
  /// In id, this message translates to:
  /// **'Transfer {amount} dari PT {lender} ke rekening penerimaan antar-PT PT {borrower}'**
  String icLoanDisburseAmount(String amount, String lender, String borrower);

  /// No description provided for @icLoanDisburseHelp.
  ///
  /// In id, this message translates to:
  /// **'Nilai = nilai pinjaman (satu kali pencairan). KK di PT pemberi; kas masuk \"Antar PT\" di PT peminjam tercatat otomatis.'**
  String get icLoanDisburseHelp;

  /// No description provided for @icLoanDestinationNone.
  ///
  /// In id, this message translates to:
  /// **'PT peminjam belum menetapkan rekening penerimaan antar-PT — pencairan akan ditolak.'**
  String get icLoanDestinationNone;

  /// No description provided for @icLoanAccountHelp.
  ///
  /// In id, this message translates to:
  /// **'Hanya akun kantor pusat (tanpa site).'**
  String get icLoanAccountHelp;

  /// No description provided for @icLoanNoAccounts.
  ///
  /// In id, this message translates to:
  /// **'Tidak ada akun kas aktif tanpa site di PT pemberi.'**
  String get icLoanNoAccounts;

  /// No description provided for @icLoanNotInQueue.
  ///
  /// In id, this message translates to:
  /// **'Pinjaman ini tidak (lagi) menunggu pencairan oleh Anda.'**
  String get icLoanNotInQueue;

  /// No description provided for @icLoanDisbursed.
  ///
  /// In id, this message translates to:
  /// **'Pencairan {docNo} tercatat: {kk} di PT pemberi, {km} di PT peminjam.'**
  String icLoanDisbursed(String docNo, String kk, String km);

  /// No description provided for @icLoanDisbursedShort.
  ///
  /// In id, this message translates to:
  /// **'Pencairan {docNo} tercatat.'**
  String icLoanDisbursedShort(String docNo);

  /// No description provided for @icLoanQueueTitle.
  ///
  /// In id, this message translates to:
  /// **'Pencairan pinjaman antar-PT ({count})'**
  String icLoanQueueTitle(int count);

  /// No description provided for @homeMenuTitle.
  ///
  /// In id, this message translates to:
  /// **'Menu'**
  String get homeMenuTitle;

  /// No description provided for @homeMenuEmpty.
  ///
  /// In id, this message translates to:
  /// **'Akun Anda belum punya akses ke modul mana pun. Hubungi Admin.'**
  String get homeMenuEmpty;

  /// No description provided for @dashboardEmpty.
  ///
  /// In id, this message translates to:
  /// **'Belum ada dashboard untuk peran Anda.'**
  String get dashboardEmpty;

  /// No description provided for @menuComingSoon.
  ///
  /// In id, this message translates to:
  /// **'{label} segera hadir di APK. Sementara buka lewat web.'**
  String menuComingSoon(String label);

  /// No description provided for @menuComingSoonShort.
  ///
  /// In id, this message translates to:
  /// **'Segera hadir di APK'**
  String get menuComingSoonShort;

  /// No description provided for @profileQueueEmpty.
  ///
  /// In id, this message translates to:
  /// **'Semua data sudah terkirim'**
  String get profileQueueEmpty;

  /// No description provided for @profileQueueCount.
  ///
  /// In id, this message translates to:
  /// **'{count} item belum terkirim'**
  String profileQueueCount(int count);

  /// No description provided for @accountTitle.
  ///
  /// In id, this message translates to:
  /// **'Profil & tanda tangan'**
  String get accountTitle;

  /// No description provided for @accountSubtitle.
  ///
  /// In id, this message translates to:
  /// **'Data akun dan tanda tangan untuk pengajuan'**
  String get accountSubtitle;

  /// No description provided for @accountName.
  ///
  /// In id, this message translates to:
  /// **'Nama'**
  String get accountName;

  /// No description provided for @accountEmail.
  ///
  /// In id, this message translates to:
  /// **'Email'**
  String get accountEmail;

  /// No description provided for @accountPhone.
  ///
  /// In id, this message translates to:
  /// **'No. HP'**
  String get accountPhone;

  /// No description provided for @accountDisplayName.
  ///
  /// In id, this message translates to:
  /// **'Nama tampilan'**
  String get accountDisplayName;

  /// No description provided for @accountAdminManaged.
  ///
  /// In id, this message translates to:
  /// **'Nama, email, dan No. HP hanya dapat diubah oleh Admin.'**
  String get accountAdminManaged;

  /// No description provided for @accountSignature.
  ///
  /// In id, this message translates to:
  /// **'Tanda tangan'**
  String get accountSignature;

  /// No description provided for @accountSignatureHint.
  ///
  /// In id, this message translates to:
  /// **'Dipakai otomatis saat mengirim atau menyetujui pengajuan. Gambar PNG berlatar putih/transparan.'**
  String get accountSignatureHint;

  /// No description provided for @accountSignatureNone.
  ///
  /// In id, this message translates to:
  /// **'Belum ada tanda tangan profil.'**
  String get accountSignatureNone;

  /// No description provided for @accountSignatureDraw.
  ///
  /// In id, this message translates to:
  /// **'Gambar'**
  String get accountSignatureDraw;

  /// No description provided for @accountSignatureUpload.
  ///
  /// In id, this message translates to:
  /// **'Pilih gambar'**
  String get accountSignatureUpload;

  /// No description provided for @accountSignatureRemove.
  ///
  /// In id, this message translates to:
  /// **'Hapus'**
  String get accountSignatureRemove;

  /// No description provided for @accountSignatureRemoveConfirm.
  ///
  /// In id, this message translates to:
  /// **'Hapus tanda tangan profil? Saat memutuskan pengajuan, Anda perlu menggambar tanda tangan di layar.'**
  String get accountSignatureRemoveConfirm;

  /// No description provided for @accountSignatureSaved.
  ///
  /// In id, this message translates to:
  /// **'Tanda tangan disimpan.'**
  String get accountSignatureSaved;

  /// No description provided for @accountSignatureRemoved.
  ///
  /// In id, this message translates to:
  /// **'Tanda tangan dihapus.'**
  String get accountSignatureRemoved;

  /// No description provided for @accountSignatureDrawTitle.
  ///
  /// In id, this message translates to:
  /// **'Gambar tanda tangan'**
  String get accountSignatureDrawTitle;

  /// No description provided for @accountSignatureNotPng.
  ///
  /// In id, this message translates to:
  /// **'Gambar tidak dapat dibaca. Pilih file PNG atau JPG lain.'**
  String get accountSignatureNotPng;

  /// No description provided for @securityTitle.
  ///
  /// In id, this message translates to:
  /// **'Keamanan akun'**
  String get securityTitle;

  /// No description provided for @securityLead.
  ///
  /// In id, this message translates to:
  /// **'Pengaturan ini hanya untuk akun Anda sendiri. 2FA bersifat pilihan: Anda yang memutuskan untuk mengaktifkan atau menonaktifkannya.'**
  String get securityLead;

  /// No description provided for @security2faTitle.
  ///
  /// In id, this message translates to:
  /// **'Verifikasi dua langkah (2FA)'**
  String get security2faTitle;

  /// No description provided for @security2faActive.
  ///
  /// In id, this message translates to:
  /// **'2FA aktif'**
  String get security2faActive;

  /// No description provided for @security2faInactive.
  ///
  /// In id, this message translates to:
  /// **'2FA nonaktif'**
  String get security2faInactive;

  /// No description provided for @security2faUnknown.
  ///
  /// In id, this message translates to:
  /// **'Status tidak diketahui'**
  String get security2faUnknown;

  /// No description provided for @security2faActiveText.
  ///
  /// In id, this message translates to:
  /// **'Setiap login di web dan aplikasi Android meminta kode 6 digit dari aplikasi autentikator Anda setelah kata sandi.'**
  String get security2faActiveText;

  /// No description provided for @security2faInactiveText.
  ///
  /// In id, this message translates to:
  /// **'Dengan 2FA, login juga meminta kode 6 digit dari aplikasi autentikator di HP Anda — kata sandi yang bocor saja tidak cukup untuk masuk.'**
  String get security2faInactiveText;

  /// No description provided for @security2faUnknownText.
  ///
  /// In id, this message translates to:
  /// **'Status 2FA tidak dapat diperiksa saat ini (server login tidak terjangkau). Anda tetap dapat mengaktifkan 2FA lewat web; menonaktifkan hanya bisa setelah status terbaca.'**
  String get security2faUnknownText;

  /// No description provided for @securityStep1.
  ///
  /// In id, this message translates to:
  /// **'Pasang aplikasi autentikator di HP (mis. Google Authenticator, Microsoft Authenticator, atau FreeOTP).'**
  String get securityStep1;

  /// No description provided for @securityStep2.
  ///
  /// In id, this message translates to:
  /// **'Tekan Aktifkan 2FA. Halaman Keamanan akun di web terbuka di browser; login, lalu pindai kode QR.'**
  String get securityStep2;

  /// No description provided for @securityStep3.
  ///
  /// In id, this message translates to:
  /// **'Masukkan kode 6 digit dari aplikasi dan beri nama perangkat, lalu kembali ke aplikasi ini.'**
  String get securityStep3;

  /// No description provided for @securityEnable.
  ///
  /// In id, this message translates to:
  /// **'Aktifkan 2FA'**
  String get securityEnable;

  /// No description provided for @securityManage.
  ///
  /// In id, this message translates to:
  /// **'Nonaktifkan / kelola di web'**
  String get securityManage;

  /// No description provided for @securityWebNote.
  ///
  /// In id, this message translates to:
  /// **'Perubahan 2FA dilakukan di halaman web Keamanan akun (Anda diminta login ulang di browser). Status di sini diperbarui saat Anda kembali ke aplikasi.'**
  String get securityWebNote;

  /// No description provided for @securityAuthenticatorDefault.
  ///
  /// In id, this message translates to:
  /// **'Aplikasi autentikator'**
  String get securityAuthenticatorDefault;

  /// No description provided for @securityTipsTitle.
  ///
  /// In id, this message translates to:
  /// **'Perlu diketahui'**
  String get securityTipsTitle;

  /// No description provided for @securityTip1.
  ///
  /// In id, this message translates to:
  /// **'Aplikasi Android: bila 2FA aktif, isi kolom \"Kode autentikator\" yang muncul setelah login pertama gagal.'**
  String get securityTip1;

  /// No description provided for @securityTip2.
  ///
  /// In id, this message translates to:
  /// **'HP hilang atau aplikasi autentikator terhapus? Hubungi Admin untuk mereset 2FA akun Anda.'**
  String get securityTip2;

  /// No description provided for @securityTip3.
  ///
  /// In id, this message translates to:
  /// **'Setiap perubahan 2FA dicatat di audit log.'**
  String get securityTip3;

  /// No description provided for @securityRegisteredOn.
  ///
  /// In id, this message translates to:
  /// **'Didaftarkan {date}'**
  String securityRegisteredOn(String date);

  /// No description provided for @securityBrowserFailed.
  ///
  /// In id, this message translates to:
  /// **'Browser tidak dapat dibuka. Buka {url} di browser HP.'**
  String securityBrowserFailed(String url);

  /// No description provided for @reasonLabel.
  ///
  /// In id, this message translates to:
  /// **'Alasan'**
  String get reasonLabel;

  /// No description provided for @inactiveSuffix.
  ///
  /// In id, this message translates to:
  /// **'(nonaktif)'**
  String get inactiveSuffix;

  /// No description provided for @cashTitle.
  ///
  /// In id, this message translates to:
  /// **'Buku kas'**
  String get cashTitle;

  /// No description provided for @closingTitle.
  ///
  /// In id, this message translates to:
  /// **'Tutup buku'**
  String get closingTitle;

  /// No description provided for @cashIn.
  ///
  /// In id, this message translates to:
  /// **'Kas masuk'**
  String get cashIn;

  /// No description provided for @cashOut.
  ///
  /// In id, this message translates to:
  /// **'Kas keluar'**
  String get cashOut;

  /// No description provided for @cashInLower.
  ///
  /// In id, this message translates to:
  /// **'kas masuk'**
  String get cashInLower;

  /// No description provided for @cashOutLower.
  ///
  /// In id, this message translates to:
  /// **'kas keluar'**
  String get cashOutLower;

  /// No description provided for @cashLockOne.
  ///
  /// In id, this message translates to:
  /// **'tutup buku {text}'**
  String cashLockOne(String text);

  /// No description provided for @cashLockNone.
  ///
  /// In id, this message translates to:
  /// **'belum ada'**
  String get cashLockNone;

  /// No description provided for @cashLockUntil.
  ///
  /// In id, this message translates to:
  /// **'s/d {date}'**
  String cashLockUntil(String date);

  /// No description provided for @cashAsOf.
  ///
  /// In id, this message translates to:
  /// **'Buku kas per {date} (WITA)'**
  String cashAsOf(String date);

  /// No description provided for @cashIcReceiving.
  ///
  /// In id, this message translates to:
  /// **'Rekening penerimaan antar-PT: {text}'**
  String cashIcReceiving(String text);

  /// No description provided for @cashIcReceivingNone.
  ///
  /// In id, this message translates to:
  /// **'belum ditetapkan (Master Data › Akun kas/bank)'**
  String get cashIcReceivingNone;

  /// No description provided for @cashReadOnly.
  ///
  /// In id, this message translates to:
  /// **'Tampilan baca untuk Direktur. Pencatatan, edit dan void kas dilakukan oleh Finance.'**
  String get cashReadOnly;

  /// No description provided for @cashReadOnlyMulti.
  ///
  /// In id, this message translates to:
  /// **'Tampilan baca untuk Direktur. Pencatatan, edit dan void kas dilakukan oleh Finance PT tersebut.'**
  String get cashReadOnlyMulti;

  /// No description provided for @cashSearchHint.
  ///
  /// In id, this message translates to:
  /// **'Cari nomor atau keterangan'**
  String get cashSearchHint;

  /// No description provided for @cashBookSub.
  ///
  /// In id, this message translates to:
  /// **'{count} transaksi{filtered} · terbaru dulu · baris void tetap tampil, jurnal baliknya tertaut'**
  String cashBookSub(int count, String filtered);

  /// No description provided for @cashFiltered.
  ///
  /// In id, this message translates to:
  /// **' (terfilter)'**
  String get cashFiltered;

  /// No description provided for @cashEmpty.
  ///
  /// In id, this message translates to:
  /// **'Belum ada transaksi kas.'**
  String get cashEmpty;

  /// No description provided for @cashEmptyFiltered.
  ///
  /// In id, this message translates to:
  /// **'Tidak ada transaksi untuk filter ini.'**
  String get cashEmptyFiltered;

  /// No description provided for @cashClearFilter.
  ///
  /// In id, this message translates to:
  /// **'Hapus filter'**
  String get cashClearFilter;

  /// No description provided for @cashShownOf.
  ///
  /// In id, this message translates to:
  /// **'{shown} dari {total} transaksi'**
  String cashShownOf(int shown, int total);

  /// No description provided for @cashTotal.
  ///
  /// In id, this message translates to:
  /// **'Saldo kas total'**
  String get cashTotal;

  /// No description provided for @cashTotalSub.
  ///
  /// In id, this message translates to:
  /// **'{count} akun · saldo awal + masuk − keluar'**
  String cashTotalSub(int count);

  /// No description provided for @cashFlows.
  ///
  /// In id, this message translates to:
  /// **'{period}: masuk {tin} · keluar {tout}'**
  String cashFlows(String period, String tin, String tout);

  /// No description provided for @cashFilterPt.
  ///
  /// In id, this message translates to:
  /// **'PT'**
  String get cashFilterPt;

  /// No description provided for @cashAllPts.
  ///
  /// In id, this message translates to:
  /// **'Semua PT'**
  String get cashAllPts;

  /// No description provided for @cashFilterAccount.
  ///
  /// In id, this message translates to:
  /// **'Akun'**
  String get cashFilterAccount;

  /// No description provided for @cashFilterAccounts.
  ///
  /// In id, this message translates to:
  /// **'{count} akun'**
  String cashFilterAccounts(int count);

  /// No description provided for @cashAllAccounts.
  ///
  /// In id, this message translates to:
  /// **'Semua akun'**
  String get cashAllAccounts;

  /// No description provided for @cashFilterPeriod.
  ///
  /// In id, this message translates to:
  /// **'Periode'**
  String get cashFilterPeriod;

  /// No description provided for @cashAllPeriods.
  ///
  /// In id, this message translates to:
  /// **'Semua periode'**
  String get cashAllPeriods;

  /// No description provided for @cashFilterSource.
  ///
  /// In id, this message translates to:
  /// **'Sumber'**
  String get cashFilterSource;

  /// No description provided for @cashAllSources.
  ///
  /// In id, this message translates to:
  /// **'Semua sumber'**
  String get cashAllSources;

  /// No description provided for @cashStatusVoid.
  ///
  /// In id, this message translates to:
  /// **'Void'**
  String get cashStatusVoid;

  /// No description provided for @cashStatusReversal.
  ///
  /// In id, this message translates to:
  /// **'Jurnal balik'**
  String get cashStatusReversal;

  /// No description provided for @cashStatusPosted.
  ///
  /// In id, this message translates to:
  /// **'Posted'**
  String get cashStatusPosted;

  /// No description provided for @cashVoidReason.
  ///
  /// In id, this message translates to:
  /// **'Void: {reason}'**
  String cashVoidReason(String reason);

  /// No description provided for @cashReversedBy.
  ///
  /// In id, this message translates to:
  /// **'dibalik oleh {no}'**
  String cashReversedBy(String no);

  /// No description provided for @cashReversalOf.
  ///
  /// In id, this message translates to:
  /// **'Jurnal balik dari {no}'**
  String cashReversalOf(String no);

  /// No description provided for @cashRequestLink.
  ///
  /// In id, this message translates to:
  /// **'Pengajuan {no}'**
  String cashRequestLink(String no);

  /// No description provided for @cashVoidTitle.
  ///
  /// In id, this message translates to:
  /// **'Void {no}?'**
  String cashVoidTitle(String no);

  /// No description provided for @cashVoidBody.
  ///
  /// In id, this message translates to:
  /// **'Transaksi asli tetap tercatat dengan status Void, dan sistem membuat jurnal balik {dir} {amount} {dated}. Saldo akun kembali seperti sebelum transaksi ini.'**
  String cashVoidBody(String dir, String amount, String dated);

  /// No description provided for @cashVoidDatedToday.
  ///
  /// In id, this message translates to:
  /// **'bertanggal hari ini (periode aslinya sudah ditutup)'**
  String get cashVoidDatedToday;

  /// No description provided for @cashVoidDatedOn.
  ///
  /// In id, this message translates to:
  /// **'bertanggal {date}'**
  String cashVoidDatedOn(String date);

  /// No description provided for @cashVoidConfirm.
  ///
  /// In id, this message translates to:
  /// **'Void transaksi'**
  String get cashVoidConfirm;

  /// No description provided for @cashVoided.
  ///
  /// In id, this message translates to:
  /// **'{no} di-void.'**
  String cashVoided(String no);

  /// No description provided for @cashVoidedWith.
  ///
  /// In id, this message translates to:
  /// **'{no} di-void · jurnal balik {reversal}.'**
  String cashVoidedWith(String no, String reversal);

  /// No description provided for @cashProofOf.
  ///
  /// In id, this message translates to:
  /// **'Bukti {no}'**
  String cashProofOf(String no);

  /// No description provided for @cashProofNotImage.
  ///
  /// In id, this message translates to:
  /// **'Bukti ini bukan gambar (PDF). Buka di web untuk melihatnya.'**
  String get cashProofNotImage;

  /// No description provided for @cashPt.
  ///
  /// In id, this message translates to:
  /// **'PT'**
  String get cashPt;

  /// No description provided for @cashDate.
  ///
  /// In id, this message translates to:
  /// **'Tanggal'**
  String get cashDate;

  /// No description provided for @cashKind.
  ///
  /// In id, this message translates to:
  /// **'Jenis transaksi'**
  String get cashKind;

  /// No description provided for @cashAmount.
  ///
  /// In id, this message translates to:
  /// **'Nominal'**
  String get cashAmount;

  /// No description provided for @cashSourceIn.
  ///
  /// In id, this message translates to:
  /// **'Sumber kas masuk'**
  String get cashSourceIn;

  /// No description provided for @cashCategory.
  ///
  /// In id, this message translates to:
  /// **'Kategori biaya'**
  String get cashCategory;

  /// No description provided for @cashProject.
  ///
  /// In id, this message translates to:
  /// **'Project'**
  String get cashProject;

  /// No description provided for @cashCostCenter.
  ///
  /// In id, this message translates to:
  /// **'Pusat biaya'**
  String get cashCostCenter;

  /// No description provided for @cashVehicle.
  ///
  /// In id, this message translates to:
  /// **'Kendaraan'**
  String get cashVehicle;

  /// No description provided for @cashDescription.
  ///
  /// In id, this message translates to:
  /// **'Keterangan'**
  String get cashDescription;

  /// No description provided for @cashSource.
  ///
  /// In id, this message translates to:
  /// **'Sumber'**
  String get cashSource;

  /// No description provided for @cashProof.
  ///
  /// In id, this message translates to:
  /// **'Bukti'**
  String get cashProof;

  /// No description provided for @cashEdit.
  ///
  /// In id, this message translates to:
  /// **'Edit'**
  String get cashEdit;

  /// No description provided for @cashVoid.
  ///
  /// In id, this message translates to:
  /// **'Void'**
  String get cashVoid;

  /// No description provided for @cashNewTitle.
  ///
  /// In id, this message translates to:
  /// **'Catat kas masuk / keluar'**
  String get cashNewTitle;

  /// No description provided for @cashNoWrite.
  ///
  /// In id, this message translates to:
  /// **'Pencatatan kas hanya oleh Finance PT ini.'**
  String get cashNoWrite;

  /// No description provided for @cashPickPt.
  ///
  /// In id, this message translates to:
  /// **'Anda Finance di beberapa PT. Pilih PT transaksi ini — akun, project, pusat biaya dan kategori mengikuti PT tersebut.'**
  String get cashPickPt;

  /// No description provided for @cashEntryNotFound.
  ///
  /// In id, this message translates to:
  /// **'Transaksi tidak ditemukan. Buka Edit dari Buku kas.'**
  String get cashEntryNotFound;

  /// No description provided for @cashEditTitle.
  ///
  /// In id, this message translates to:
  /// **'Edit {no}'**
  String cashEditTitle(String no);

  /// No description provided for @cashNotEditableVoid.
  ///
  /// In id, this message translates to:
  /// **'Transaksi sudah di-void.'**
  String get cashNotEditableVoid;

  /// No description provided for @cashNotEditableSource.
  ///
  /// In id, this message translates to:
  /// **'Hanya transaksi kas manual yang dapat diedit.'**
  String get cashNotEditableSource;

  /// No description provided for @cashNotEditableClosed.
  ///
  /// In id, this message translates to:
  /// **'Periode transaksi sudah ditutup (tutup buku s/d {date}). Koreksi dengan Void — jurnal balik dicatat di periode berjalan.'**
  String cashNotEditableClosed(String date);

  /// No description provided for @cashCheckFields.
  ///
  /// In id, this message translates to:
  /// **'Periksa isian yang ditandai.'**
  String get cashCheckFields;

  /// No description provided for @cashNoChanges.
  ///
  /// In id, this message translates to:
  /// **'Tidak ada perubahan untuk disimpan.'**
  String get cashNoChanges;

  /// No description provided for @cashSaved.
  ///
  /// In id, this message translates to:
  /// **'{no} tersimpan · {dir} {amount}.'**
  String cashSaved(String no, String dir, String amount);

  /// No description provided for @cashUpdated.
  ///
  /// In id, this message translates to:
  /// **'{no} diperbarui.'**
  String cashUpdated(String no);

  /// No description provided for @cashOverdraftCancelled.
  ///
  /// In id, this message translates to:
  /// **'Belum disimpan — saldo akun akan minus. Periksa nominal atau akun, lalu simpan lagi.'**
  String get cashOverdraftCancelled;

  /// No description provided for @cashEditNote.
  ///
  /// In id, this message translates to:
  /// **'Keterangan, sumber/kategori, pembebanan, kendaraan dan bukti. Tanggal, akun dan nominal terkunci. Alasan wajib.'**
  String get cashEditNote;

  /// No description provided for @cashNewNote.
  ///
  /// In id, this message translates to:
  /// **'Nomor KM/KK diberikan otomatis saat disimpan. Saldo akun langsung berubah.'**
  String get cashNewNote;

  /// No description provided for @cashDateNoLock.
  ///
  /// In id, this message translates to:
  /// **'Belum ada periode yang ditutup.'**
  String get cashDateNoLock;

  /// No description provided for @cashDateLock.
  ///
  /// In id, this message translates to:
  /// **'Tutup buku s/d {date}: tanggal sebelumnya ditolak.'**
  String cashDateLock(String date);

  /// No description provided for @cashDateOpening.
  ///
  /// In id, this message translates to:
  /// **'Saldo awal akun per {date}: tanggal sebelumnya ditolak.'**
  String cashDateOpening(String date);

  /// No description provided for @cashDateNoFuture.
  ///
  /// In id, this message translates to:
  /// **'Tidak boleh di masa depan.'**
  String get cashDateNoFuture;

  /// No description provided for @cashLockedHelp.
  ///
  /// In id, this message translates to:
  /// **'Tanggal, akun dan nominal terkunci — koreksi dengan Void lalu catat ulang.'**
  String get cashLockedHelp;

  /// No description provided for @cashAmountHelp.
  ///
  /// In id, this message translates to:
  /// **'Rupiah tanpa desimal; titik sebagai pemisah ribuan'**
  String get cashAmountHelp;

  /// No description provided for @cashScope.
  ///
  /// In id, this message translates to:
  /// **'Dibebankan ke'**
  String get cashScope;

  /// No description provided for @cashScopeNone.
  ///
  /// In id, this message translates to:
  /// **'Tidak ada'**
  String get cashScopeNone;

  /// No description provided for @cashScopeHelp.
  ///
  /// In id, this message translates to:
  /// **'Pusat biaya = akun kas yang dipilih. Pilih project bila biaya ini milik project tertentu.'**
  String get cashScopeHelp;

  /// No description provided for @cashVehicleOptional.
  ///
  /// In id, this message translates to:
  /// **'Kendaraan (opsional)'**
  String get cashVehicleOptional;

  /// No description provided for @cashVehicleNone.
  ///
  /// In id, this message translates to:
  /// **'— tanpa kendaraan —'**
  String get cashVehicleNone;

  /// No description provided for @cashVehicleHint.
  ///
  /// In id, this message translates to:
  /// **'Kategori ini biasanya dicatat per kendaraan.'**
  String get cashVehicleHint;

  /// No description provided for @cashProofReplace.
  ///
  /// In id, this message translates to:
  /// **'Ganti bukti (opsional)'**
  String get cashProofReplace;

  /// No description provided for @cashProofOptional.
  ///
  /// In id, this message translates to:
  /// **'Bukti (opsional)'**
  String get cashProofOptional;

  /// No description provided for @cashProofCurrent.
  ///
  /// In id, this message translates to:
  /// **'Lihat bukti saat ini'**
  String get cashProofCurrent;

  /// No description provided for @cashProofHelp.
  ///
  /// In id, this message translates to:
  /// **'Foto bukti dari kamera atau galeri, diperkecil otomatis. Bukti PDF diunggah lewat web.'**
  String get cashProofHelp;

  /// No description provided for @cashReason.
  ///
  /// In id, this message translates to:
  /// **'Alasan perubahan'**
  String get cashReason;

  /// No description provided for @cashReasonHelp.
  ///
  /// In id, this message translates to:
  /// **'Tercatat di audit log bersama nilai lama dan baru.'**
  String get cashReasonHelp;

  /// No description provided for @cashRulesTitle.
  ///
  /// In id, this message translates to:
  /// **'Aturan'**
  String get cashRulesTitle;

  /// No description provided for @cashRule1.
  ///
  /// In id, this message translates to:
  /// **'Kas masuk wajib sumber; kas keluar wajib kategori.'**
  String get cashRule1;

  /// No description provided for @cashRule2.
  ///
  /// In id, this message translates to:
  /// **'Pusat biaya = akun kas transaksi; pilih project bila biayanya milik project tertentu.'**
  String get cashRule2;

  /// No description provided for @cashRule3.
  ///
  /// In id, this message translates to:
  /// **'Tanggal tidak boleh di masa depan atau di periode yang sudah ditutup.'**
  String get cashRule3;

  /// No description provided for @cashRule3Lock.
  ///
  /// In id, this message translates to:
  /// **'Tanggal tidak boleh di masa depan atau di periode yang sudah ditutup (s/d {date}).'**
  String cashRule3Lock(String date);

  /// No description provided for @cashRule4.
  ///
  /// In id, this message translates to:
  /// **'Setelah tersimpan, nominal/tanggal/akun tidak bisa diedit — gunakan Void lalu catat ulang.'**
  String get cashRule4;

  /// No description provided for @cashSaving.
  ///
  /// In id, this message translates to:
  /// **'Menyimpan…'**
  String get cashSaving;

  /// No description provided for @cashSaveChanges.
  ///
  /// In id, this message translates to:
  /// **'Simpan perubahan'**
  String get cashSaveChanges;

  /// No description provided for @cashSaveIn.
  ///
  /// In id, this message translates to:
  /// **'Simpan kas masuk'**
  String get cashSaveIn;

  /// No description provided for @cashSaveOut.
  ///
  /// In id, this message translates to:
  /// **'Simpan kas keluar'**
  String get cashSaveOut;

  /// No description provided for @closingCloseTitle.
  ///
  /// In id, this message translates to:
  /// **'Tutup buku {period}{pt}?'**
  String closingCloseTitle(String period, String pt);

  /// No description provided for @closingCloseBody.
  ///
  /// In id, this message translates to:
  /// **'Semua transaksi kas dan transfer bertanggal s/d {date} dikunci: tidak dapat dicatat, diedit, atau di-void dengan tanggal itu. Koreksi setelahnya dicatat sebagai jurnal balik di periode berjalan. Membuka kembali hanya oleh Direktur.'**
  String closingCloseBody(String date);

  /// No description provided for @closingOnlyPt.
  ///
  /// In id, this message translates to:
  /// **'Hanya PT {name} yang dikunci.'**
  String closingOnlyPt(String name);

  /// No description provided for @closingNote.
  ///
  /// In id, this message translates to:
  /// **'Catatan (opsional)'**
  String get closingNote;

  /// No description provided for @closingClosed.
  ///
  /// In id, this message translates to:
  /// **'{period} ditutup.'**
  String closingClosed(String period);

  /// No description provided for @closingReopenTitle.
  ///
  /// In id, this message translates to:
  /// **'Buka kembali {period}{pt}?'**
  String closingReopenTitle(String period, String pt);

  /// No description provided for @closingReopenBody.
  ///
  /// In id, this message translates to:
  /// **'Periode ini dapat diposting dan dikoreksi lagi sampai ditutup kembali. Alasan wajib dan tercatat di audit log.'**
  String get closingReopenBody;

  /// No description provided for @closingReopen.
  ///
  /// In id, this message translates to:
  /// **'Buka kembali'**
  String get closingReopen;

  /// No description provided for @closingReopened.
  ///
  /// In id, this message translates to:
  /// **'{period} dibuka kembali.'**
  String closingReopened(String period);

  /// No description provided for @closingPickPt.
  ///
  /// In id, this message translates to:
  /// **'Tutup buku dilakukan per PT: menutup satu PT tidak mengunci PT lain. Pilih PT yang akan dikelola.'**
  String get closingPickPt;

  /// No description provided for @closingLockedUntil.
  ///
  /// In id, this message translates to:
  /// **'Terkunci s/d {date}'**
  String closingLockedUntil(String date);

  /// No description provided for @closingNoLock.
  ///
  /// In id, this message translates to:
  /// **'belum ada'**
  String get closingNoLock;

  /// No description provided for @closingNoLockShort.
  ///
  /// In id, this message translates to:
  /// **'Belum ada'**
  String get closingNoLockShort;

  /// No description provided for @closingLead.
  ///
  /// In id, this message translates to:
  /// **'Tutup bulan yang sudah lewat. Buka kembali hanya oleh Direktur, untuk periode tertutup terakhir, dengan alasan.'**
  String get closingLead;

  /// No description provided for @closingKpiLock.
  ///
  /// In id, this message translates to:
  /// **'Terkunci s/d'**
  String get closingKpiLock;

  /// No description provided for @closingKpiLockSub.
  ///
  /// In id, this message translates to:
  /// **'Posting bertanggal ≤ tanggal ini ditolak.'**
  String get closingKpiLockSub;

  /// No description provided for @closingKpiLast.
  ///
  /// In id, this message translates to:
  /// **'Periode tertutup terakhir'**
  String get closingKpiLast;

  /// No description provided for @closingKpiLastSub.
  ///
  /// In id, this message translates to:
  /// **'{count} kali tutup/buka tercatat'**
  String closingKpiLastSub(int count);

  /// No description provided for @closingKpiClosable.
  ///
  /// In id, this message translates to:
  /// **'Bulan siap ditutup'**
  String get closingKpiClosable;

  /// No description provided for @closingKpiClosableNone.
  ///
  /// In id, this message translates to:
  /// **'Tidak ada — bulan berjalan belum bisa ditutup.'**
  String get closingKpiClosableNone;

  /// No description provided for @closingPerMonth.
  ///
  /// In id, this message translates to:
  /// **'Per bulan'**
  String get closingPerMonth;

  /// No description provided for @closingPerMonthSub1.
  ///
  /// In id, this message translates to:
  /// **'13 bulan terakhir'**
  String get closingPerMonthSub1;

  /// No description provided for @closingBooksStart.
  ///
  /// In id, this message translates to:
  /// **'sejak buku kas dimulai ({date}).'**
  String closingBooksStart(String date);

  /// No description provided for @closingPerMonthSub2.
  ///
  /// In id, this message translates to:
  /// **'Masuk/Keluar tanpa pasangan void; koreksi void terpisah.'**
  String get closingPerMonthSub2;

  /// No description provided for @closingNoData.
  ///
  /// In id, this message translates to:
  /// **'Belum ada data.'**
  String get closingNoData;

  /// No description provided for @closingHistory.
  ///
  /// In id, this message translates to:
  /// **'Riwayat'**
  String get closingHistory;

  /// No description provided for @closingHistorySub.
  ///
  /// In id, this message translates to:
  /// **'Tutup & buka kembali'**
  String get closingHistorySub;

  /// No description provided for @closingHistoryEmpty.
  ///
  /// In id, this message translates to:
  /// **'Belum pernah tutup buku.'**
  String get closingHistoryEmpty;

  /// No description provided for @closingStateClosed.
  ///
  /// In id, this message translates to:
  /// **'Ditutup'**
  String get closingStateClosed;

  /// No description provided for @closingStateReopened.
  ///
  /// In id, this message translates to:
  /// **'Dibuka kembali'**
  String get closingStateReopened;

  /// No description provided for @closingStateLocked.
  ///
  /// In id, this message translates to:
  /// **'Terkunci'**
  String get closingStateLocked;

  /// No description provided for @closingStateCurrent.
  ///
  /// In id, this message translates to:
  /// **'Berjalan'**
  String get closingStateCurrent;

  /// No description provided for @closingStateOpen.
  ///
  /// In id, this message translates to:
  /// **'Terbuka'**
  String get closingStateOpen;

  /// No description provided for @closingNoteText.
  ///
  /// In id, this message translates to:
  /// **'Catatan: {note}'**
  String closingNoteText(String note);

  /// No description provided for @closingReopenedBy.
  ///
  /// In id, this message translates to:
  /// **'Dibuka {name} · {at} — {reason}'**
  String closingReopenedBy(String name, String at, String reason);

  /// No description provided for @closingCount.
  ///
  /// In id, this message translates to:
  /// **'{count} transaksi{voids}'**
  String closingCount(int count, String voids);

  /// No description provided for @closingVoids.
  ///
  /// In id, this message translates to:
  /// **' ({count} void)'**
  String closingVoids(int count);

  /// No description provided for @closingFigures.
  ///
  /// In id, this message translates to:
  /// **'Masuk {tin} · Keluar {tout} · Bersih {net}'**
  String closingFigures(String tin, String tout, String net);

  /// No description provided for @closingKoreksi.
  ///
  /// In id, this message translates to:
  /// **'Koreksi (void): {amount} ({count} baris)'**
  String closingKoreksi(String amount, int count);

  /// No description provided for @closingReopenDirektur.
  ///
  /// In id, this message translates to:
  /// **'Buka kembali: Direktur'**
  String get closingReopenDirektur;

  /// No description provided for @voidTransferTab.
  ///
  /// In id, this message translates to:
  /// **'Transfer tercatat'**
  String get voidTransferTab;

  /// No description provided for @voidTransferTitle.
  ///
  /// In id, this message translates to:
  /// **'Void transfer {no}?'**
  String voidTransferTitle(String no);

  /// No description provided for @voidTransferBody.
  ///
  /// In id, this message translates to:
  /// **'KK transfer ini dibalik dengan jurnal balik (saldo akun kembali), transfer ditandai Void, dan pengajuan {request} kembali ke {back} untuk ditransfer ulang.'**
  String voidTransferBody(String request, String back);

  /// No description provided for @voidTransferBackAdvance.
  ///
  /// In id, this message translates to:
  /// **'Disetujui (Antri Transfer)'**
  String get voidTransferBackAdvance;

  /// No description provided for @voidTransferBackReimburse.
  ///
  /// In id, this message translates to:
  /// **'Nota Terverifikasi (Antri Transfer)'**
  String get voidTransferBackReimburse;

  /// No description provided for @voidTransfer.
  ///
  /// In id, this message translates to:
  /// **'Void transfer'**
  String get voidTransfer;

  /// No description provided for @voidTransferDone.
  ///
  /// In id, this message translates to:
  /// **'Transfer {no} di-void. Pengajuan kembali ke Antrian Transfer.'**
  String voidTransferDone(String no);

  /// No description provided for @voidTransferSearchHint.
  ///
  /// In id, this message translates to:
  /// **'Cari nomor transfer atau pengajuan'**
  String get voidTransferSearchHint;

  /// No description provided for @voidTransferLead.
  ///
  /// In id, this message translates to:
  /// **'Transfer tercatat — dapat dibatalkan ({count})'**
  String voidTransferLead(int count);

  /// No description provided for @voidTransferNote.
  ///
  /// In id, this message translates to:
  /// **'Void transfer membuat jurnal balik untuk KK-nya (KK asli tetap tampil sebagai Void) dan mengembalikan pengajuan ke antrian: Pengajuan Baru → Disetujui, Reimburse → Nota Terverifikasi.'**
  String get voidTransferNote;

  /// No description provided for @voidTransferEmpty.
  ///
  /// In id, this message translates to:
  /// **'Tidak ada transfer yang bisa dibatalkan.'**
  String get voidTransferEmpty;

  /// No description provided for @voidTransferFinanceOnly.
  ///
  /// In id, this message translates to:
  /// **'Void: Finance PT ini'**
  String get voidTransferFinanceOnly;

  /// No description provided for @loanListTitle.
  ///
  /// In id, this message translates to:
  /// **'Pinjaman antar project'**
  String get loanListTitle;

  /// No description provided for @loanListNote.
  ///
  /// In id, this message translates to:
  /// **'Diajukan PM project peminjam, Finance atau Admin, tanpa persetujuan · dana ditransfer Finance lewat Antrian Transfer (kas keluar/masuk) · otomatis bila transfer dibayar dari akun lain'**
  String get loanListNote;

  /// No description provided for @loanKpiPending.
  ///
  /// In id, this message translates to:
  /// **'Menunggu transfer'**
  String get loanKpiPending;

  /// No description provided for @loanKpiPendingNone.
  ///
  /// In id, this message translates to:
  /// **'Antrian Transfer Finance'**
  String get loanKpiPendingNone;

  /// No description provided for @loanKpiPendingMine.
  ///
  /// In id, this message translates to:
  /// **'{count} menunggu keputusan Anda'**
  String loanKpiPendingMine(int count);

  /// No description provided for @loanKpiOutstandingSub.
  ///
  /// In id, this message translates to:
  /// **'Disetujui {amount} · kembali {repaid}'**
  String loanKpiOutstandingSub(String amount, String repaid);

  /// No description provided for @loanOverdueOnly.
  ///
  /// In id, this message translates to:
  /// **'Terlambat'**
  String get loanOverdueOnly;

  /// No description provided for @loanKpiOverdueNone.
  ///
  /// In id, this message translates to:
  /// **'Tidak ada yang terlambat ✓'**
  String get loanKpiOverdueNone;

  /// No description provided for @loanKpiOverdueSum.
  ///
  /// In id, this message translates to:
  /// **'Sisa terlambat {amount}'**
  String loanKpiOverdueSum(String amount);

  /// No description provided for @loanWaitingMine.
  ///
  /// In id, this message translates to:
  /// **'Menunggu saya ({count})'**
  String loanWaitingMine(int count);

  /// No description provided for @loanListSearchHint.
  ///
  /// In id, this message translates to:
  /// **'Nomor atau alasan…'**
  String get loanListSearchHint;

  /// No description provided for @loanFilterBorrower.
  ///
  /// In id, this message translates to:
  /// **'Peminjam'**
  String get loanFilterBorrower;

  /// No description provided for @loanFilterLender.
  ///
  /// In id, this message translates to:
  /// **'Pemberi'**
  String get loanFilterLender;

  /// No description provided for @loanListEmpty.
  ///
  /// In id, this message translates to:
  /// **'Belum ada pinjaman antar project.'**
  String get loanListEmpty;

  /// No description provided for @loanListEmptyFiltered.
  ///
  /// In id, this message translates to:
  /// **'Tidak ada pinjaman untuk filter ini.'**
  String get loanListEmptyFiltered;

  /// No description provided for @icLoanListTitle.
  ///
  /// In id, this message translates to:
  /// **'Pinjaman antar-PT'**
  String get icLoanListTitle;

  /// No description provided for @icLoanListNote.
  ///
  /// In id, this message translates to:
  /// **'Diperintahkan Owner atau Finance · dicairkan Finance PT pemberi · dikembalikan Finance PT peminjam · uang nyata antar PT grup (KK + KM otomatis), tanpa bunga'**
  String get icLoanListNote;

  /// No description provided for @icLoanKpiReceivable.
  ///
  /// In id, this message translates to:
  /// **'Piutang antar-PT (sisa)'**
  String get icLoanKpiReceivable;

  /// No description provided for @icLoanKpiPayable.
  ///
  /// In id, this message translates to:
  /// **'Hutang antar-PT (sisa)'**
  String get icLoanKpiPayable;

  /// No description provided for @icLoanKpiOverdueSub.
  ///
  /// In id, this message translates to:
  /// **'Sisa yang lewat jatuh tempo'**
  String get icLoanKpiOverdueSub;

  /// No description provided for @icLoanQueueWaiting.
  ///
  /// In id, this message translates to:
  /// **'Menunggu pencairan Anda ({count})'**
  String icLoanQueueWaiting(int count);

  /// No description provided for @icLoanListSearchHint.
  ///
  /// In id, this message translates to:
  /// **'Nomor, alasan, kode PT…'**
  String get icLoanListSearchHint;

  /// No description provided for @icLoanListEmpty.
  ///
  /// In id, this message translates to:
  /// **'Belum ada pinjaman antar-PT.'**
  String get icLoanListEmpty;

  /// No description provided for @icLoanListEmptyFiltered.
  ///
  /// In id, this message translates to:
  /// **'Tidak ada pinjaman untuk filter ini.'**
  String get icLoanListEmptyFiltered;

  /// No description provided for @icLoanCardFigures.
  ///
  /// In id, this message translates to:
  /// **'{amount} · sisa {outstanding}'**
  String icLoanCardFigures(String amount, String outstanding);

  /// No description provided for @loanRepay.
  ///
  /// In id, this message translates to:
  /// **'Catat pengembalian'**
  String get loanRepay;

  /// No description provided for @loanRepayTitle.
  ///
  /// In id, this message translates to:
  /// **'Catat pengembalian {title}'**
  String loanRepayTitle(String title);

  /// No description provided for @loanRepayOutstanding.
  ///
  /// In id, this message translates to:
  /// **'Sisa pinjaman {amount}'**
  String loanRepayOutstanding(String amount);

  /// No description provided for @loanRepayDate.
  ///
  /// In id, this message translates to:
  /// **'Tanggal pengembalian'**
  String get loanRepayDate;

  /// No description provided for @loanRepayNote.
  ///
  /// In id, this message translates to:
  /// **'Catatan'**
  String get loanRepayNote;

  /// No description provided for @loanRepaySave.
  ///
  /// In id, this message translates to:
  /// **'Simpan pengembalian'**
  String get loanRepaySave;

  /// No description provided for @loanRepayDone.
  ///
  /// In id, this message translates to:
  /// **'Pengembalian {amount} tercatat.'**
  String loanRepayDone(String amount);

  /// No description provided for @loanRepaymentVoidTitle.
  ///
  /// In id, this message translates to:
  /// **'Void pengembalian ke-{seq}?'**
  String loanRepaymentVoidTitle(int seq);

  /// No description provided for @loanRepaymentVoidBody.
  ///
  /// In id, this message translates to:
  /// **'Pengembalian {amount} dibatalkan (tidak dihapus); sisa pinjaman bertambah lagi. Alasan wajib.'**
  String loanRepaymentVoidBody(String amount);

  /// No description provided for @loanRepaymentVoidConfirm.
  ///
  /// In id, this message translates to:
  /// **'Void pengembalian'**
  String get loanRepaymentVoidConfirm;

  /// No description provided for @loanRepaymentVoided.
  ///
  /// In id, this message translates to:
  /// **'Pengembalian di-void.'**
  String get loanRepaymentVoided;

  /// No description provided for @icLoanCancelWebHint.
  ///
  /// In id, this message translates to:
  /// **'Pembatalan perintah pinjaman dilakukan di web (Keuangan → Pinjaman antar-PT).'**
  String get icLoanCancelWebHint;

  /// No description provided for @icLoanVoidDisbursementTitle.
  ///
  /// In id, this message translates to:
  /// **'Void pencairan {no}?'**
  String icLoanVoidDisbursementTitle(String no);

  /// No description provided for @icLoanVoidDisbursementBody.
  ///
  /// In id, this message translates to:
  /// **'KK di PT {lender} dan KM di PT {borrower} dibalik (jurnal balik), pinjaman kembali menunggu pencairan. Pengajuan yang sudah disetujui tetap disetujui. Untuk pengembalian dana pakai Catat pengembalian, bukan void.'**
  String icLoanVoidDisbursementBody(String lender, String borrower);

  /// No description provided for @icLoanVoidDisbursement.
  ///
  /// In id, this message translates to:
  /// **'Void pencairan'**
  String get icLoanVoidDisbursement;

  /// No description provided for @icLoanVoidRepaymentTitle.
  ///
  /// In id, this message translates to:
  /// **'Void {label}?'**
  String icLoanVoidRepaymentTitle(String label);

  /// No description provided for @icLoanVoidRepaymentBody.
  ///
  /// In id, this message translates to:
  /// **'KK di PT {borrower} dan KM di PT {lender} dibalik; sisa pinjaman bertambah lagi.'**
  String icLoanVoidRepaymentBody(String borrower, String lender);

  /// No description provided for @icLoanVoidShortfallConfirm.
  ///
  /// In id, this message translates to:
  /// **'Saya mengerti dana tersedia PT {borrower} bisa menjadi minus (dana sudah terpakai / dijanjikan).'**
  String icLoanVoidShortfallConfirm(String borrower);

  /// No description provided for @icLoanVoidedDisbursement.
  ///
  /// In id, this message translates to:
  /// **'Pencairan di-void. Pinjaman kembali menunggu pencairan.'**
  String get icLoanVoidedDisbursement;

  /// No description provided for @icLoanRepayTitle.
  ///
  /// In id, this message translates to:
  /// **'Catat pengembalian'**
  String get icLoanRepayTitle;

  /// No description provided for @icLoanNotRepayable.
  ///
  /// In id, this message translates to:
  /// **'Pengembalian pinjaman ini dicatat oleh Finance PT peminjam.'**
  String get icLoanNotRepayable;

  /// No description provided for @icLoanRepayAmount.
  ///
  /// In id, this message translates to:
  /// **'Sisa {amount} · PT {borrower} → PT {lender}'**
  String icLoanRepayAmount(String amount, String borrower, String lender);

  /// No description provided for @icLoanRepayHelp.
  ///
  /// In id, this message translates to:
  /// **'Dibayar dari akun PT peminjam ke rekening penerimaan antar-PT PT pemberi; KK dan KM dicatat otomatis.'**
  String get icLoanRepayHelp;

  /// No description provided for @icLoanRepayDone.
  ///
  /// In id, this message translates to:
  /// **'{no}: pengembalian {amount} tercatat.'**
  String icLoanRepayDone(String no, String amount);

  /// No description provided for @recordsTitle.
  ///
  /// In id, this message translates to:
  /// **'Data'**
  String get recordsTitle;

  /// No description provided for @recordsCount.
  ///
  /// In id, this message translates to:
  /// **'{count} data · terbaru dulu'**
  String recordsCount(int count);

  /// No description provided for @recordsEmpty.
  ///
  /// In id, this message translates to:
  /// **'Belum ada data.'**
  String get recordsEmpty;

  /// No description provided for @recordsEmptySearch.
  ///
  /// In id, this message translates to:
  /// **'Tidak ada data untuk pencarian ini.'**
  String get recordsEmptySearch;

  /// No description provided for @recordsShownOf.
  ///
  /// In id, this message translates to:
  /// **'{shown} dari {total} data'**
  String recordsShownOf(int shown, int total);

  /// No description provided for @recordsReadOnly.
  ///
  /// In id, this message translates to:
  /// **'Tampilan baca. Data ini diubah lewat alurnya masing-masing (atau di web).'**
  String get recordsReadOnly;

  /// No description provided for @reportsTitle.
  ///
  /// In id, this message translates to:
  /// **'Laporan'**
  String get reportsTitle;

  /// No description provided for @reportsNone.
  ///
  /// In id, this message translates to:
  /// **'Laporan kantor tidak tersedia untuk peran Anda.'**
  String get reportsNone;

  /// No description provided for @reportsExportLine.
  ///
  /// In id, this message translates to:
  /// **'Export: {formats}'**
  String reportsExportLine(String formats);

  /// No description provided for @reportsFilter.
  ///
  /// In id, this message translates to:
  /// **'Filter'**
  String get reportsFilter;

  /// No description provided for @reportsApply.
  ///
  /// In id, this message translates to:
  /// **'Terapkan'**
  String get reportsApply;

  /// No description provided for @reportsReset.
  ///
  /// In id, this message translates to:
  /// **'Reset'**
  String get reportsReset;

  /// No description provided for @reportsAll.
  ///
  /// In id, this message translates to:
  /// **'Semua'**
  String get reportsAll;

  /// No description provided for @reportsTooBig.
  ///
  /// In id, this message translates to:
  /// **'{format} (terlalu banyak baris)'**
  String reportsTooBig(String format);

  /// No description provided for @reportsRowCount.
  ///
  /// In id, this message translates to:
  /// **'{count} baris'**
  String reportsRowCount(int count);

  /// No description provided for @reportsTeamScope.
  ///
  /// In id, this message translates to:
  /// **'cakupan tim saya'**
  String get reportsTeamScope;

  /// No description provided for @reportsFirstPage.
  ///
  /// In id, this message translates to:
  /// **'« Halaman pertama'**
  String get reportsFirstPage;

  /// No description provided for @reportsNextPage.
  ///
  /// In id, this message translates to:
  /// **'Berikutnya ›'**
  String get reportsNextPage;

  /// No description provided for @reportsEmpty.
  ///
  /// In id, this message translates to:
  /// **'Tidak ada data untuk filter ini.'**
  String get reportsEmpty;

  /// No description provided for @reportsTotal.
  ///
  /// In id, this message translates to:
  /// **'Total'**
  String get reportsTotal;

  /// No description provided for @reportsDownloaded.
  ///
  /// In id, this message translates to:
  /// **'{name} sudah diunduh.'**
  String reportsDownloaded(String name);

  /// No description provided for @reportsOpen.
  ///
  /// In id, this message translates to:
  /// **'Buka'**
  String get reportsOpen;

  /// No description provided for @reportsShare.
  ///
  /// In id, this message translates to:
  /// **'Bagikan'**
  String get reportsShare;

  /// No description provided for @reportsSaveDownloads.
  ///
  /// In id, this message translates to:
  /// **'Simpan ke folder Unduhan'**
  String get reportsSaveDownloads;

  /// No description provided for @reportsSavedDownloads.
  ///
  /// In id, this message translates to:
  /// **'Tersimpan di Unduhan/ProyekKas.'**
  String get reportsSavedDownloads;

  /// No description provided for @reportsSaveDownloadsFailed.
  ///
  /// In id, this message translates to:
  /// **'Tidak dapat menyimpan ke Unduhan (Android 10 ke atas). Pakai Bagikan.'**
  String get reportsSaveDownloadsFailed;

  /// No description provided for @reportsSaveFailed.
  ///
  /// In id, this message translates to:
  /// **'File tidak dapat disimpan di HP.'**
  String get reportsSaveFailed;

  /// No description provided for @reportsNoApp.
  ///
  /// In id, this message translates to:
  /// **'Tidak ada aplikasi di HP yang dapat membuka file ini.'**
  String get reportsNoApp;

  /// No description provided for @recordAdd.
  ///
  /// In id, this message translates to:
  /// **'Tambah'**
  String get recordAdd;

  /// No description provided for @recordEdit.
  ///
  /// In id, this message translates to:
  /// **'Ubah'**
  String get recordEdit;

  /// No description provided for @recordDelete.
  ///
  /// In id, this message translates to:
  /// **'Hapus'**
  String get recordDelete;

  /// No description provided for @recordNewTitle.
  ///
  /// In id, this message translates to:
  /// **'{label} baru'**
  String recordNewTitle(String label);

  /// No description provided for @recordEditTitle.
  ///
  /// In id, this message translates to:
  /// **'Ubah {label}'**
  String recordEditTitle(String label);

  /// No description provided for @recordNoRight.
  ///
  /// In id, this message translates to:
  /// **'Anda tidak berhak mengubah data ini.'**
  String get recordNoRight;

  /// No description provided for @recordWebOnly.
  ///
  /// In id, this message translates to:
  /// **'Data ini memiliki isian yang hanya dapat diubah di web.'**
  String get recordWebOnly;

  /// No description provided for @recordCheckFields.
  ///
  /// In id, this message translates to:
  /// **'Periksa isian yang ditandai.'**
  String get recordCheckFields;

  /// No description provided for @recordNoChanges.
  ///
  /// In id, this message translates to:
  /// **'Tidak ada perubahan untuk disimpan.'**
  String get recordNoChanges;

  /// No description provided for @recordSaved.
  ///
  /// In id, this message translates to:
  /// **'{title} tersimpan.'**
  String recordSaved(String title);

  /// No description provided for @recordNone.
  ///
  /// In id, this message translates to:
  /// **'— tidak ada —'**
  String get recordNone;

  /// No description provided for @recordPick.
  ///
  /// In id, this message translates to:
  /// **'Pilih…'**
  String get recordPick;

  /// No description provided for @recordPickDone.
  ///
  /// In id, this message translates to:
  /// **'Pilih ({count})'**
  String recordPickDone(int count);

  /// No description provided for @recordDeleteTitle.
  ///
  /// In id, this message translates to:
  /// **'Hapus data ini?'**
  String get recordDeleteTitle;

  /// No description provided for @recordDeleteBody.
  ///
  /// In id, this message translates to:
  /// **'Data dihapus (soft delete) dan tidak tampil lagi di daftar; Admin dapat memulihkannya. Alasan wajib dan tercatat di audit log.'**
  String get recordDeleteBody;

  /// No description provided for @recordDeleted.
  ///
  /// In id, this message translates to:
  /// **'Data dihapus.'**
  String get recordDeleted;

  /// No description provided for @recordDeactivateTitle.
  ///
  /// In id, this message translates to:
  /// **'Data masih dipakai — nonaktifkan?'**
  String get recordDeactivateTitle;

  /// No description provided for @recordDeactivate.
  ///
  /// In id, this message translates to:
  /// **'Nonaktifkan'**
  String get recordDeactivate;

  /// No description provided for @recordDeactivated.
  ///
  /// In id, this message translates to:
  /// **'Data dinonaktifkan.'**
  String get recordDeactivated;

  /// No description provided for @rapManageTitle.
  ///
  /// In id, this message translates to:
  /// **'Kelola RAP'**
  String get rapManageTitle;

  /// No description provided for @rapImport.
  ///
  /// In id, this message translates to:
  /// **'Impor Excel'**
  String get rapImport;

  /// No description provided for @rapImportTooLarge.
  ///
  /// In id, this message translates to:
  /// **'File RAP maksimal 2 MB (.xlsx).'**
  String get rapImportTooLarge;

  /// No description provided for @rapImported.
  ///
  /// In id, this message translates to:
  /// **'RAP diperbarui dari file Excel.'**
  String get rapImported;

  /// No description provided for @rapImportCommit.
  ///
  /// In id, this message translates to:
  /// **'Terapkan file'**
  String get rapImportCommit;

  /// No description provided for @rapDownloadTemplate.
  ///
  /// In id, this message translates to:
  /// **'Unduh template (.xlsx)'**
  String get rapDownloadTemplate;

  /// No description provided for @rapDownloadRap.
  ///
  /// In id, this message translates to:
  /// **'Unduh RAP (.xlsx)'**
  String get rapDownloadRap;

  /// No description provided for @rapApplyTemplate.
  ///
  /// In id, this message translates to:
  /// **'Terapkan template RAP'**
  String get rapApplyTemplate;

  /// No description provided for @rapApplyTemplateHint.
  ///
  /// In id, this message translates to:
  /// **'Item template disalin ke RAP proyek ini (hanya untuk RAP yang masih kosong).'**
  String get rapApplyTemplateHint;

  /// No description provided for @rapNoTemplates.
  ///
  /// In id, this message translates to:
  /// **'Belum ada template RAP.'**
  String get rapNoTemplates;

  /// No description provided for @rapTemplateApplied.
  ///
  /// In id, this message translates to:
  /// **'Template diterapkan.'**
  String get rapTemplateApplied;

  /// No description provided for @rapSaveTemplate.
  ///
  /// In id, this message translates to:
  /// **'Simpan sebagai template'**
  String get rapSaveTemplate;

  /// No description provided for @rapSaveTemplateHint.
  ///
  /// In id, this message translates to:
  /// **'Item RAP proyek ini disimpan sebagai template baru (tanpa realisasi).'**
  String get rapSaveTemplateHint;

  /// No description provided for @rapTemplateName.
  ///
  /// In id, this message translates to:
  /// **'Nama template'**
  String get rapTemplateName;

  /// No description provided for @rapTemplateSaved.
  ///
  /// In id, this message translates to:
  /// **'Template {name} tersimpan.'**
  String rapTemplateSaved(String name);

  /// No description provided for @rapAddItem.
  ///
  /// In id, this message translates to:
  /// **'Tambah item'**
  String get rapAddItem;

  /// No description provided for @rapEditItem.
  ///
  /// In id, this message translates to:
  /// **'Ubah item {code}'**
  String rapEditItem(String code);

  /// No description provided for @rapItemSaved.
  ///
  /// In id, this message translates to:
  /// **'Item {code} tersimpan.'**
  String rapItemSaved(String code);

  /// No description provided for @rapLockedDirektur.
  ///
  /// In id, this message translates to:
  /// **'RAP terkunci (sudah ada realisasi laporan harian). Perubahan oleh Direktur/Admin wajib dengan alasan.'**
  String get rapLockedDirektur;

  /// No description provided for @rapLockedPm.
  ///
  /// In id, this message translates to:
  /// **'RAP terkunci (sudah ada realisasi laporan harian). Perubahan hanya oleh Direktur/Admin.'**
  String get rapLockedPm;

  /// No description provided for @rapReadOnly.
  ///
  /// In id, this message translates to:
  /// **'Tampilan baca. RAP diubah oleh PM proyek atau Direktur.'**
  String get rapReadOnly;

  /// No description provided for @rapValueLine.
  ///
  /// In id, this message translates to:
  /// **'Nilai RAP {value}'**
  String rapValueLine(String value);

  /// No description provided for @rapValueVsBudget.
  ///
  /// In id, this message translates to:
  /// **'Nilai RAP {value} · RAB {budget}'**
  String rapValueVsBudget(String value, String budget);

  /// No description provided for @rapKindWork.
  ///
  /// In id, this message translates to:
  /// **'Pekerjaan'**
  String get rapKindWork;

  /// No description provided for @rapKindMaterial.
  ///
  /// In id, this message translates to:
  /// **'Material'**
  String get rapKindMaterial;

  /// No description provided for @rapWeight.
  ///
  /// In id, this message translates to:
  /// **'bobot {pct}%'**
  String rapWeight(String pct);

  /// No description provided for @rapInUse.
  ///
  /// In id, this message translates to:
  /// **'Sudah terpakai — perubahan wajib alasan'**
  String get rapInUse;

  /// No description provided for @rapCode.
  ///
  /// In id, this message translates to:
  /// **'Kode'**
  String get rapCode;

  /// No description provided for @rapDescription.
  ///
  /// In id, this message translates to:
  /// **'Uraian'**
  String get rapDescription;

  /// No description provided for @rapStage.
  ///
  /// In id, this message translates to:
  /// **'Tahapan'**
  String get rapStage;

  /// No description provided for @rapUom.
  ///
  /// In id, this message translates to:
  /// **'Satuan'**
  String get rapUom;

  /// No description provided for @rapVolume.
  ///
  /// In id, this message translates to:
  /// **'Volume'**
  String get rapVolume;

  /// No description provided for @rapUnitPrice.
  ///
  /// In id, this message translates to:
  /// **'Harga satuan'**
  String get rapUnitPrice;

  /// No description provided for @rapWeightLabel.
  ///
  /// In id, this message translates to:
  /// **'Bobot'**
  String get rapWeightLabel;

  /// No description provided for @rapActive.
  ///
  /// In id, this message translates to:
  /// **'Aktif'**
  String get rapActive;

  /// No description provided for @rapActiveHint.
  ///
  /// In id, this message translates to:
  /// **'Item tidak pernah dihapus — nonaktifkan bila tidak dipakai lagi.'**
  String get rapActiveHint;

  /// No description provided for @rapReason.
  ///
  /// In id, this message translates to:
  /// **'Alasan perubahan'**
  String get rapReason;

  /// No description provided for @rapReasonLocked.
  ///
  /// In id, this message translates to:
  /// **'Wajib: RAP terkunci. Tercatat di audit log.'**
  String get rapReasonLocked;

  /// No description provided for @rapReasonUsed.
  ///
  /// In id, this message translates to:
  /// **'Wajib: item sudah terpakai. Tercatat di audit log.'**
  String get rapReasonUsed;

  /// No description provided for @rapPreviewTitle.
  ///
  /// In id, this message translates to:
  /// **'Pratinjau {file}'**
  String rapPreviewTitle(String file);

  /// No description provided for @rapPreviewCounts.
  ///
  /// In id, this message translates to:
  /// **'Baru {n}, berubah {c}, tetap {u}, dinonaktifkan {d}.'**
  String rapPreviewCounts(int n, int c, int u, int d);

  /// No description provided for @rapPreviewNewStages.
  ///
  /// In id, this message translates to:
  /// **'Tahapan baru: {names}'**
  String rapPreviewNewStages(String names);

  /// No description provided for @rapPreviewUsed.
  ///
  /// In id, this message translates to:
  /// **'Item terpakai yang berubah: {codes} (alasan wajib).'**
  String rapPreviewUsed(String codes);

  /// No description provided for @rapPreviewIssues.
  ///
  /// In id, this message translates to:
  /// **'File belum dapat diterapkan — perbaiki baris berikut:'**
  String get rapPreviewIssues;

  /// No description provided for @clientNewTitle.
  ///
  /// In id, this message translates to:
  /// **'Klien baru'**
  String get clientNewTitle;

  /// No description provided for @clientName.
  ///
  /// In id, this message translates to:
  /// **'Nama'**
  String get clientName;

  /// No description provided for @clientAddress.
  ///
  /// In id, this message translates to:
  /// **'Alamat'**
  String get clientAddress;

  /// No description provided for @clientNameRequired.
  ///
  /// In id, this message translates to:
  /// **'Nama wajib diisi.'**
  String get clientNameRequired;

  /// No description provided for @clientPtRequired.
  ///
  /// In id, this message translates to:
  /// **'PT wajib dipilih.'**
  String get clientPtRequired;

  /// No description provided for @clientContacts.
  ///
  /// In id, this message translates to:
  /// **'Kontak PIC'**
  String get clientContacts;

  /// No description provided for @clientContact.
  ///
  /// In id, this message translates to:
  /// **'Kontak PIC'**
  String get clientContact;

  /// No description provided for @clientNoContacts.
  ///
  /// In id, this message translates to:
  /// **'Belum ada kontak PIC.'**
  String get clientNoContacts;

  /// No description provided for @clientPrimary.
  ///
  /// In id, this message translates to:
  /// **'Utama'**
  String get clientPrimary;

  /// No description provided for @clientPosition.
  ///
  /// In id, this message translates to:
  /// **'Jabatan'**
  String get clientPosition;

  /// No description provided for @clientNotes.
  ///
  /// In id, this message translates to:
  /// **'Catatan'**
  String get clientNotes;

  /// No description provided for @clientProjects.
  ///
  /// In id, this message translates to:
  /// **'Proyek klien ini'**
  String get clientProjects;

  /// No description provided for @contractsTitle.
  ///
  /// In id, this message translates to:
  /// **'Unit & kontrak'**
  String get contractsTitle;

  /// No description provided for @contractsEmpty.
  ///
  /// In id, this message translates to:
  /// **'Belum ada proyek kontrak unit.'**
  String get contractsEmpty;

  /// No description provided for @contractsToday.
  ///
  /// In id, this message translates to:
  /// **'Hari ini: {filled} dari {active} unit sudah diisi'**
  String contractsToday(int filled, int active);

  /// No description provided for @contractsMonth.
  ///
  /// In id, this message translates to:
  /// **'Bulan ini: jam kerja {work} · belum diisi {missing}'**
  String contractsMonth(String work, int missing);

  /// No description provided for @contractsGaps.
  ///
  /// In id, this message translates to:
  /// **'Selisih HM: {count}'**
  String contractsGaps(int count);

  /// No description provided for @contractsFillTimesheet.
  ///
  /// In id, this message translates to:
  /// **'Isi timesheet'**
  String get contractsFillTimesheet;

  /// No description provided for @contractsUnits.
  ///
  /// In id, this message translates to:
  /// **'Unit alat berat'**
  String get contractsUnits;

  /// No description provided for @onbTitle.
  ///
  /// In id, this message translates to:
  /// **'Pengguna'**
  String get onbTitle;

  /// No description provided for @onbNewTitle.
  ///
  /// In id, this message translates to:
  /// **'Pengguna baru'**
  String get onbNewTitle;

  /// No description provided for @onbLead.
  ///
  /// In id, this message translates to:
  /// **'Akun login, akses per PT, data karyawan dan rekening — disimpan sekaligus.'**
  String get onbLead;

  /// No description provided for @onbAccount.
  ///
  /// In id, this message translates to:
  /// **'Akun'**
  String get onbAccount;

  /// No description provided for @onbAccess.
  ///
  /// In id, this message translates to:
  /// **'Akses per PT'**
  String get onbAccess;

  /// No description provided for @onbEmailInvalid.
  ///
  /// In id, this message translates to:
  /// **'Email tidak valid.'**
  String get onbEmailInvalid;

  /// No description provided for @onbPickPt.
  ///
  /// In id, this message translates to:
  /// **'Pilih minimal satu PT dan peran.'**
  String get onbPickPt;

  /// No description provided for @onbIdentityReadOnly.
  ///
  /// In id, this message translates to:
  /// **'Akun ini juga milik PT yang tidak Anda kelola — nama, email dan No. HP hanya dapat diubah oleh Admin PT tersebut.'**
  String get onbIdentityReadOnly;

  /// No description provided for @onbActiveHint.
  ///
  /// In id, this message translates to:
  /// **'Nonaktif = login diblokir, sesi dan perangkat dicabut (alasan wajib).'**
  String get onbActiveHint;

  /// No description provided for @onbReasonHint.
  ///
  /// In id, this message translates to:
  /// **'Wajib bila menonaktifkan akun / karyawan / rekening, mengubah rekening, atau peran / tanggal akhir penugasan.'**
  String get onbReasonHint;

  /// No description provided for @onbMembershipInactive.
  ///
  /// In id, this message translates to:
  /// **'Tanpa peran: akses PT ini dinonaktifkan (riwayat tetap).'**
  String get onbMembershipInactive;

  /// No description provided for @onbNoEmployee.
  ///
  /// In id, this message translates to:
  /// **'Belum terhubung ke karyawan.'**
  String get onbNoEmployee;

  /// No description provided for @onbEmployee.
  ///
  /// In id, this message translates to:
  /// **'Karyawan'**
  String get onbEmployee;

  /// No description provided for @onbEmployeeExisting.
  ///
  /// In id, this message translates to:
  /// **'Karyawan yang ada'**
  String get onbEmployeeExisting;

  /// No description provided for @onbEmployeeNew.
  ///
  /// In id, this message translates to:
  /// **'— karyawan baru —'**
  String get onbEmployeeNew;

  /// No description provided for @onbEmployeeCode.
  ///
  /// In id, this message translates to:
  /// **'Kode karyawan'**
  String get onbEmployeeCode;

  /// No description provided for @onbEmployeeRequired.
  ///
  /// In id, this message translates to:
  /// **'Kode dan nama karyawan baru wajib diisi.'**
  String get onbEmployeeRequired;

  /// No description provided for @onbOnsite.
  ///
  /// In id, this message translates to:
  /// **'Onsite'**
  String get onbOnsite;

  /// No description provided for @onbNonOnsite.
  ///
  /// In id, this message translates to:
  /// **'Non-onsite'**
  String get onbNonOnsite;

  /// No description provided for @onbBankAccounts.
  ///
  /// In id, this message translates to:
  /// **'Rekening'**
  String get onbBankAccounts;

  /// No description provided for @onbAddBank.
  ///
  /// In id, this message translates to:
  /// **'Tambah rekening'**
  String get onbAddBank;

  /// No description provided for @onbBank.
  ///
  /// In id, this message translates to:
  /// **'Bank'**
  String get onbBank;

  /// No description provided for @onbAccountNo.
  ///
  /// In id, this message translates to:
  /// **'Nomor rekening'**
  String get onbAccountNo;

  /// No description provided for @onbAccountHolder.
  ///
  /// In id, this message translates to:
  /// **'Atas nama'**
  String get onbAccountHolder;

  /// No description provided for @onbBankInvalid.
  ///
  /// In id, this message translates to:
  /// **'Bank, nomor rekening (5–34 digit) dan atas nama wajib diisi.'**
  String get onbBankInvalid;

  /// No description provided for @onbDefault.
  ///
  /// In id, this message translates to:
  /// **'Utama'**
  String get onbDefault;

  /// No description provided for @onbVerified.
  ///
  /// In id, this message translates to:
  /// **'Terverifikasi'**
  String get onbVerified;

  /// No description provided for @onbAssignments.
  ///
  /// In id, this message translates to:
  /// **'Penugasan tim'**
  String get onbAssignments;

  /// No description provided for @onbAddAssignment.
  ///
  /// In id, this message translates to:
  /// **'Tambah penugasan'**
  String get onbAddAssignment;

  /// No description provided for @onbSite.
  ///
  /// In id, this message translates to:
  /// **'Site'**
  String get onbSite;

  /// No description provided for @onbLocation.
  ///
  /// In id, this message translates to:
  /// **'Lokasi'**
  String get onbLocation;

  /// No description provided for @onbLocationRequired.
  ///
  /// In id, this message translates to:
  /// **'Lokasi wajib dipilih.'**
  String get onbLocationRequired;

  /// No description provided for @onbTempPasswordTitle.
  ///
  /// In id, this message translates to:
  /// **'Kata sandi sementara'**
  String get onbTempPasswordTitle;

  /// No description provided for @onbTempPasswordBody.
  ///
  /// In id, this message translates to:
  /// **'Berikan kepada pengguna. Kata sandi ini hanya ditampilkan sekali; saat login pertama pengguna wajib menggantinya.'**
  String get onbTempPasswordBody;

  /// No description provided for @onbCopy.
  ///
  /// In id, this message translates to:
  /// **'Salin'**
  String get onbCopy;

  /// No description provided for @onbDone.
  ///
  /// In id, this message translates to:
  /// **'Selesai'**
  String get onbDone;

  /// No description provided for @onbLinked.
  ///
  /// In id, this message translates to:
  /// **'Akun login dengan email ini sudah ada dan dihubungkan (kata sandinya tidak berubah).'**
  String get onbLinked;

  /// No description provided for @recordRevokeDevice.
  ///
  /// In id, this message translates to:
  /// **'Cabut perangkat'**
  String get recordRevokeDevice;

  /// No description provided for @recordRevokeBody.
  ///
  /// In id, this message translates to:
  /// **'Perangkat ini keluar dari akun dan harus login ulang; antrian yang belum terkirim di HP tersebut tidak dapat dikirim lagi. Alasan wajib dan tercatat di audit log.'**
  String get recordRevokeBody;

  /// No description provided for @recordRevoke.
  ///
  /// In id, this message translates to:
  /// **'Cabut'**
  String get recordRevoke;

  /// No description provided for @recordRevoked.
  ///
  /// In id, this message translates to:
  /// **'Perangkat dicabut.'**
  String get recordRevoked;

  /// No description provided for @scheduleTitle.
  ///
  /// In id, this message translates to:
  /// **'Jadwal & hari libur'**
  String get scheduleTitle;

  /// No description provided for @scheduleLeadWrite.
  ///
  /// In id, this message translates to:
  /// **'Jadwal kerja, hari libur, lokasi absen (geofence) dan jadwal per karyawan. Ketuk untuk mengubah.'**
  String get scheduleLeadWrite;

  /// No description provided for @scheduleLeadRead.
  ///
  /// In id, this message translates to:
  /// **'Tampilan baca. Perubahan oleh Admin atau Direktur.'**
  String get scheduleLeadRead;

  /// No description provided for @scheduleWork.
  ///
  /// In id, this message translates to:
  /// **'Jadwal kerja'**
  String get scheduleWork;

  /// No description provided for @scheduleDefault.
  ///
  /// In id, this message translates to:
  /// **'default PT'**
  String get scheduleDefault;

  /// No description provided for @scheduleMakeDefault.
  ///
  /// In id, this message translates to:
  /// **'Jadikan default'**
  String get scheduleMakeDefault;

  /// No description provided for @scheduleDefaultSet.
  ///
  /// In id, this message translates to:
  /// **'Jadwal default PT diperbarui.'**
  String get scheduleDefaultSet;

  /// No description provided for @scheduleTolerance.
  ///
  /// In id, this message translates to:
  /// **'toleransi {min} mnt'**
  String scheduleTolerance(int min);

  /// No description provided for @scheduleUsed.
  ///
  /// In id, this message translates to:
  /// **'{count} karyawan'**
  String scheduleUsed(int count);

  /// No description provided for @scheduleNone.
  ///
  /// In id, this message translates to:
  /// **'—'**
  String get scheduleNone;

  /// No description provided for @scheduleHolidays.
  ///
  /// In id, this message translates to:
  /// **'Hari libur {year}'**
  String scheduleHolidays(int year);

  /// No description provided for @scheduleNoHolidays.
  ///
  /// In id, this message translates to:
  /// **'Belum ada hari libur tahun ini.'**
  String get scheduleNoHolidays;

  /// No description provided for @scheduleGeofence.
  ///
  /// In id, this message translates to:
  /// **'Lokasi absen (geofence)'**
  String get scheduleGeofence;

  /// No description provided for @scheduleGeofenceHint.
  ///
  /// In id, this message translates to:
  /// **'Titik dan radius per pusat biaya; tanpa radius dipakai default {m} m.'**
  String scheduleGeofenceHint(int m);

  /// No description provided for @scheduleNoLocation.
  ///
  /// In id, this message translates to:
  /// **'Lokasi belum diatur'**
  String get scheduleNoLocation;

  /// No description provided for @scheduleRadius.
  ///
  /// In id, this message translates to:
  /// **'radius {m} m'**
  String scheduleRadius(int m);

  /// No description provided for @scheduleOpenMap.
  ///
  /// In id, this message translates to:
  /// **'Buka di peta'**
  String get scheduleOpenMap;

  /// No description provided for @scheduleEmployees.
  ///
  /// In id, this message translates to:
  /// **'Jadwal per karyawan'**
  String get scheduleEmployees;

  /// No description provided for @scheduleUseDefault.
  ///
  /// In id, this message translates to:
  /// **'Pakai jadwal default PT'**
  String get scheduleUseDefault;

  /// No description provided for @scheduleAssigned.
  ///
  /// In id, this message translates to:
  /// **'Jadwal karyawan diperbarui.'**
  String get scheduleAssigned;

  /// No description provided for @matrixTitle.
  ///
  /// In id, this message translates to:
  /// **'Akses PT (matriks)'**
  String get matrixTitle;

  /// No description provided for @matrixShowInactive.
  ///
  /// In id, this message translates to:
  /// **'Tampilkan akun nonaktif'**
  String get matrixShowInactive;

  /// No description provided for @matrixNoEmployee.
  ///
  /// In id, this message translates to:
  /// **'— tanpa karyawan —'**
  String get matrixNoEmployee;

  /// No description provided for @matrixDuplicateEmployee.
  ///
  /// In id, this message translates to:
  /// **'Satu karyawan terhubung ke dua akun di PT yang sama. Pilih karyawan lain.'**
  String get matrixDuplicateEmployee;

  /// No description provided for @matrixSaveN.
  ///
  /// In id, this message translates to:
  /// **'Simpan ({count})'**
  String matrixSaveN(int count);

  /// No description provided for @matrixSaveTitle.
  ///
  /// In id, this message translates to:
  /// **'Simpan {count} perubahan akses?'**
  String matrixSaveTitle(int count);

  /// No description provided for @matrixSaveBody.
  ///
  /// In id, this message translates to:
  /// **'Semua perubahan disimpan sekaligus (gagal satu = tidak ada yang tersimpan). Alasan tercatat di audit log.'**
  String get matrixSaveBody;

  /// No description provided for @matrixSaved.
  ///
  /// In id, this message translates to:
  /// **'{count} perubahan akses tersimpan.'**
  String matrixSaved(int count);

  /// No description provided for @vendorNewTitle.
  ///
  /// In id, this message translates to:
  /// **'Vendor baru'**
  String get vendorNewTitle;

  /// No description provided for @vendorReasonHint.
  ///
  /// In id, this message translates to:
  /// **'Wajib bila menonaktifkan vendor atau rekening, atau mengubah rekening.'**
  String get vendorReasonHint;

  /// No description provided for @recordFile.
  ///
  /// In id, this message translates to:
  /// **'Buka file'**
  String get recordFile;

  /// No description provided for @settingsAppTitle.
  ///
  /// In id, this message translates to:
  /// **'Setting aplikasi'**
  String get settingsAppTitle;

  /// No description provided for @reportsAuditLog.
  ///
  /// In id, this message translates to:
  /// **'Audit Log'**
  String get reportsAuditLog;

  /// No description provided for @directPaymentNoProjectHint.
  ///
  /// In id, this message translates to:
  /// **'Tanpa project: tanpa pusat biaya — Finance memilih akun pembayar saat transfer.'**
  String get directPaymentNoProjectHint;

  /// No description provided for @costCenterLegacyLabel.
  ///
  /// In id, this message translates to:
  /// **'Pusat biaya lama'**
  String get costCenterLegacyLabel;

  /// No description provided for @costCenterLegacyValue.
  ///
  /// In id, this message translates to:
  /// **'Pusat biaya lama: {name}'**
  String costCenterLegacyValue(String name);

  /// No description provided for @pusatBiayaUnmapped.
  ///
  /// In id, this message translates to:
  /// **'Project belum dipetakan ke pusat biaya (akun kas)'**
  String get pusatBiayaUnmapped;

  /// No description provided for @pusatBiayaQueueMissing.
  ///
  /// In id, this message translates to:
  /// **'project belum dipetakan'**
  String get pusatBiayaQueueMissing;

  /// No description provided for @paidFromAccountLabel.
  ///
  /// In id, this message translates to:
  /// **'Dibayar dari akun'**
  String get paidFromAccountLabel;

  /// No description provided for @paidFromAccountLoan.
  ///
  /// In id, this message translates to:
  /// **'{account} (pinjaman {loan})'**
  String paidFromAccountLoan(String account, String loan);

  /// No description provided for @transferPaidFrom.
  ///
  /// In id, this message translates to:
  /// **'Dibayar dari {account}'**
  String transferPaidFrom(String account);

  /// No description provided for @transferProjectLoan.
  ///
  /// In id, this message translates to:
  /// **'Pinjaman antar project {no}'**
  String transferProjectLoan(String no);

  /// No description provided for @transferPusatBiayaSuffix.
  ///
  /// In id, this message translates to:
  /// **' (pusat biaya project)'**
  String get transferPusatBiayaSuffix;

  /// No description provided for @transferPusatBiayaHelp.
  ///
  /// In id, this message translates to:
  /// **'Pusat biaya project: {name}.'**
  String transferPusatBiayaHelp(String name);

  /// No description provided for @transferPusatBiayaMissingHelp.
  ///
  /// In id, this message translates to:
  /// **'Project belum punya pusat biaya (akun kas) — transfer ditolak sampai dipetakan di data project.'**
  String get transferPusatBiayaMissingHelp;

  /// No description provided for @transferLoanReasonLabel.
  ///
  /// In id, this message translates to:
  /// **'Alasan membayar dari akun lain'**
  String get transferLoanReasonLabel;

  /// No description provided for @transferLoanReasonHint.
  ///
  /// In id, this message translates to:
  /// **'mis. saldo pusat biaya project belum cukup'**
  String get transferLoanReasonHint;

  /// No description provided for @transferLoanNote.
  ///
  /// In id, this message translates to:
  /// **'Akun ini bukan pusat biaya project ({pusatBiaya}). Akan tercatat otomatis pinjaman antar project: kas keluar dari akun pembayar dan kas masuk ke pusat biaya project.'**
  String transferLoanNote(String pusatBiaya);

  /// No description provided for @transferLoanDueLabel.
  ///
  /// In id, this message translates to:
  /// **'Jatuh tempo pinjaman'**
  String get transferLoanDueLabel;

  /// No description provided for @transferLoanDueHelp.
  ///
  /// In id, this message translates to:
  /// **'Kosong = 30 hari setelah tanggal transfer.'**
  String get transferLoanDueHelp;

  /// No description provided for @transferLoanDueDefault.
  ///
  /// In id, this message translates to:
  /// **'30 hari setelah tanggal transfer'**
  String get transferLoanDueDefault;

  /// No description provided for @transferRecordedLoan.
  ///
  /// In id, this message translates to:
  /// **'Transfer {trf} tercatat. Dibayar dari akun lain: pinjaman antar project {loan} tercatat otomatis.'**
  String transferRecordedLoan(String trf, String loan);

  /// No description provided for @loanDisburse.
  ///
  /// In id, this message translates to:
  /// **'Cairkan'**
  String get loanDisburse;

  /// No description provided for @loanDisburseTitle.
  ///
  /// In id, this message translates to:
  /// **'Cairkan {title}?'**
  String loanDisburseTitle(String title);

  /// No description provided for @loanDisburseBody.
  ///
  /// In id, this message translates to:
  /// **'Dicatat hari ini: kas keluar {amount} dari {lender} dan kas masuk ke {borrower}. Pastikan dana sudah dipindahkan di bank.'**
  String loanDisburseBody(String amount, String lender, String borrower);

  /// No description provided for @loanDisbursed.
  ///
  /// In id, this message translates to:
  /// **'{title} dicairkan: kas keluar {kk}, kas masuk {km}.'**
  String loanDisbursed(String title, String kk, String km);

  /// No description provided for @loanDisbursedShort.
  ///
  /// In id, this message translates to:
  /// **'{title} dicairkan.'**
  String loanDisbursedShort(String title);

  /// No description provided for @loanLenderAccount.
  ///
  /// In id, this message translates to:
  /// **'Akun pemberi pinjaman'**
  String get loanLenderAccount;

  /// No description provided for @loanLenderPusatBiaya.
  ///
  /// In id, this message translates to:
  /// **'Pusat biaya pemberi'**
  String get loanLenderPusatBiaya;

  /// No description provided for @loanBorrowerPusatBiaya.
  ///
  /// In id, this message translates to:
  /// **'Pusat biaya peminjam'**
  String get loanBorrowerPusatBiaya;

  /// No description provided for @loanOrigin.
  ///
  /// In id, this message translates to:
  /// **'Asal'**
  String get loanOrigin;

  /// No description provided for @loanOriginTransfer.
  ///
  /// In id, this message translates to:
  /// **'{origin} · transfer {no}'**
  String loanOriginTransfer(String origin, String no);

  /// No description provided for @loanCash.
  ///
  /// In id, this message translates to:
  /// **'Kas'**
  String get loanCash;

  /// No description provided for @loanCashDisbursed.
  ///
  /// In id, this message translates to:
  /// **'Dicairkan {when} · KK {kk} · KM {km}'**
  String loanCashDisbursed(String when, String kk, String km);

  /// No description provided for @loanCashWaiting.
  ///
  /// In id, this message translates to:
  /// **'Menunggu transfer Finance (Antrian Transfer)'**
  String get loanCashWaiting;

  /// No description provided for @loanCashCancelled.
  ///
  /// In id, this message translates to:
  /// **'Dibatalkan (jurnal balik)'**
  String get loanCashCancelled;

  /// No description provided for @loanCashTbd.
  ///
  /// In id, this message translates to:
  /// **'Ditentukan saat diajukan (dana → ditransfer Finance lewat Antrian Transfer)'**
  String get loanCashTbd;

  /// No description provided for @loanCashNone.
  ///
  /// In id, this message translates to:
  /// **'Tanpa transaksi kas (barang, atau pinjaman lama dengan pusat biaya sama)'**
  String get loanCashNone;

  /// No description provided for @loanAwaitingDisbursement.
  ///
  /// In id, this message translates to:
  /// **'Menunggu Finance mentransfer dana dari {lender} ke {borrower} lewat Antrian Transfer.'**
  String loanAwaitingDisbursement(String lender, String borrower);

  /// No description provided for @loanStepDisburse.
  ///
  /// In id, this message translates to:
  /// **'Transfer Finance'**
  String get loanStepDisburse;

  /// No description provided for @loanStepDisbursed.
  ///
  /// In id, this message translates to:
  /// **'Dicairkan'**
  String get loanStepDisbursed;

  /// No description provided for @loanStepAutomatic.
  ///
  /// In id, this message translates to:
  /// **'Otomatis dari transfer {no}'**
  String loanStepAutomatic(String no);

  /// No description provided for @loanStepRecorded.
  ///
  /// In id, this message translates to:
  /// **'Dicatat & dicairkan'**
  String get loanStepRecorded;

  /// No description provided for @loanStepCancelled.
  ///
  /// In id, this message translates to:
  /// **'Dibatalkan'**
  String get loanStepCancelled;

  /// No description provided for @loanRepaymentCash.
  ///
  /// In id, this message translates to:
  /// **'KK {kk} · KM {km}'**
  String loanRepaymentCash(String kk, String km);

  /// No description provided for @kpiAdminPusatBiaya.
  ///
  /// In id, this message translates to:
  /// **'Project tanpa pusat biaya'**
  String get kpiAdminPusatBiaya;

  /// No description provided for @kpiCostCentersTeamEmpty.
  ///
  /// In id, this message translates to:
  /// **'Project Anda belum dipetakan ke pusat biaya (akun kas).'**
  String get kpiCostCentersTeamEmpty;

  /// No description provided for @sectionAttachments.
  ///
  /// In id, this message translates to:
  /// **'Lampiran'**
  String get sectionAttachments;

  /// No description provided for @attachmentsOptional.
  ///
  /// In id, this message translates to:
  /// **'Lampiran (opsional)'**
  String get attachmentsOptional;

  /// No description provided for @attachmentsRequired.
  ///
  /// In id, this message translates to:
  /// **'Lampiran (wajib untuk Reimburse)'**
  String get attachmentsRequired;

  /// No description provided for @attachmentsHint.
  ///
  /// In id, this message translates to:
  /// **'Foto atau file JPG / PNG / PDF (PDF maks. 5 MB), maks. 20 lampiran.'**
  String get attachmentsHint;

  /// No description provided for @attachmentFile.
  ///
  /// In id, this message translates to:
  /// **'File'**
  String get attachmentFile;

  /// No description provided for @attachmentLocal.
  ///
  /// In id, this message translates to:
  /// **'Di HP — terkirim saat sinkron / Ajukan'**
  String get attachmentLocal;

  /// No description provided for @attachmentOnServer.
  ///
  /// In id, this message translates to:
  /// **'Tersimpan di server'**
  String get attachmentOnServer;

  /// No description provided for @attachmentRemove.
  ///
  /// In id, this message translates to:
  /// **'Hapus lampiran'**
  String get attachmentRemove;

  /// No description provided for @attachmentsLimit.
  ///
  /// In id, this message translates to:
  /// **'Maksimal {count} lampiran.'**
  String attachmentsLimit(int count);

  /// No description provided for @attachmentTypeInvalid.
  ///
  /// In id, this message translates to:
  /// **'Pilih file JPG, PNG atau PDF.'**
  String get attachmentTypeInvalid;

  /// No description provided for @attachmentPdfTooLarge.
  ///
  /// In id, this message translates to:
  /// **'File PDF lebih dari 5 MB. Perkecil file-nya atau lampirkan sebagai foto.'**
  String get attachmentPdfTooLarge;

  /// No description provided for @attachmentPdfInvalid.
  ///
  /// In id, this message translates to:
  /// **'File PDF tidak valid.'**
  String get attachmentPdfInvalid;

  /// No description provided for @attachmentTooLarge.
  ///
  /// In id, this message translates to:
  /// **'File terlalu besar (maks. 15 MB).'**
  String get attachmentTooLarge;

  /// No description provided for @loanStepOwner.
  ///
  /// In id, this message translates to:
  /// **'Persetujuan Owner'**
  String get loanStepOwner;

  /// No description provided for @loanStepSubmittedFinance.
  ///
  /// In id, this message translates to:
  /// **'Diajukan Finance'**
  String get loanStepSubmittedFinance;

  /// No description provided for @loanOpenTransferQueue.
  ///
  /// In id, this message translates to:
  /// **'Buka Antrian Transfer'**
  String get loanOpenTransferQueue;

  /// No description provided for @loanRepayRequest.
  ///
  /// In id, this message translates to:
  /// **'Ajukan pengembalian'**
  String get loanRepayRequest;

  /// No description provided for @loanRepayRequestTitle.
  ///
  /// In id, this message translates to:
  /// **'Ajukan pengembalian {title}'**
  String loanRepayRequestTitle(String title);

  /// No description provided for @loanRepayRequestHint.
  ///
  /// In id, this message translates to:
  /// **'Tanpa persetujuan: langsung masuk Antrian Transfer Finance (kas keluar dari pusat biaya peminjam, kas masuk ke pusat biaya pemberi).'**
  String get loanRepayRequestHint;

  /// No description provided for @loanRepayable.
  ///
  /// In id, this message translates to:
  /// **'Dapat diajukan {amount}'**
  String loanRepayable(String amount);

  /// No description provided for @loanRepayPlannedDate.
  ///
  /// In id, this message translates to:
  /// **'Rencana tanggal pengembalian'**
  String get loanRepayPlannedDate;

  /// No description provided for @loanRepayRequested.
  ///
  /// In id, this message translates to:
  /// **'Pengembalian {amount} diajukan. Menunggu transfer Finance.'**
  String loanRepayRequested(String amount);

  /// No description provided for @loanRepayPlannedOn.
  ///
  /// In id, this message translates to:
  /// **'rencana {date}'**
  String loanRepayPlannedOn(String date);

  /// No description provided for @loanSubmittedBy.
  ///
  /// In id, this message translates to:
  /// **'diajukan {name}'**
  String loanSubmittedBy(String name);

  /// No description provided for @loanRepaymentExecutedBy.
  ///
  /// In id, this message translates to:
  /// **'ditransfer {name}'**
  String loanRepaymentExecutedBy(String name);

  /// No description provided for @loanRepaymentRejected.
  ///
  /// In id, this message translates to:
  /// **'Ditolak: {reason}'**
  String loanRepaymentRejected(String reason);

  /// No description provided for @loanRepaymentCancelled.
  ///
  /// In id, this message translates to:
  /// **'Dibatalkan: {reason}'**
  String loanRepaymentCancelled(String reason);

  /// No description provided for @loanRepaymentApproveTitle.
  ///
  /// In id, this message translates to:
  /// **'Setujui pengembalian {amount}?'**
  String loanRepaymentApproveTitle(String amount);

  /// No description provided for @loanRepaymentApproveBody.
  ///
  /// In id, this message translates to:
  /// **'Setelah persetujuan Owner, Finance mentransfer dari pusat biaya peminjam ke pusat biaya pemberi lewat Antrian Transfer.'**
  String get loanRepaymentApproveBody;

  /// No description provided for @loanRepaymentRejectTitle.
  ///
  /// In id, this message translates to:
  /// **'Tolak pengembalian {amount}?'**
  String loanRepaymentRejectTitle(String amount);

  /// No description provided for @loanRepaymentCancelTitle.
  ///
  /// In id, this message translates to:
  /// **'Batalkan pengembalian {amount}?'**
  String loanRepaymentCancelTitle(String amount);

  /// No description provided for @loanRepaymentCancelBody.
  ///
  /// In id, this message translates to:
  /// **'Pengajuan pengembalian dibatalkan (tidak dihapus). Alasan wajib.'**
  String get loanRepaymentCancelBody;

  /// No description provided for @loanRepaymentInboxTitle.
  ///
  /// In id, this message translates to:
  /// **'Pengembalian pinjaman {no}'**
  String loanRepaymentInboxTitle(String no);

  /// No description provided for @loanTransferOrdersTitle.
  ///
  /// In id, this message translates to:
  /// **'Transfer pinjaman antar project ({count})'**
  String loanTransferOrdersTitle(int count);

  /// No description provided for @loanTransferOrderSelf.
  ///
  /// In id, this message translates to:
  /// **'Anda yang mengajukan; boleh dieksekusi sendiri (tercatat di audit).'**
  String get loanTransferOrderSelf;

  /// No description provided for @loanTransferOrderExecute.
  ///
  /// In id, this message translates to:
  /// **'Catat transfer'**
  String get loanTransferOrderExecute;

  /// No description provided for @loanTransferOrderExecuteTitle.
  ///
  /// In id, this message translates to:
  /// **'Catat transfer {no}'**
  String loanTransferOrderExecuteTitle(String no);

  /// No description provided for @loanTransferOrderExecuteBody.
  ///
  /// In id, this message translates to:
  /// **'Kas keluar {amount} dari {from} dan kas masuk ke {to}, masing-masing ditandai project-nya. Bukti transfer dapat dilampirkan di web.'**
  String loanTransferOrderExecuteBody(String amount, String from, String to);

  /// No description provided for @loanTransferOrderDate.
  ///
  /// In id, this message translates to:
  /// **'Tanggal transfer'**
  String get loanTransferOrderDate;

  /// No description provided for @loanTransferOrderDone.
  ///
  /// In id, this message translates to:
  /// **'Transfer {no} tercatat.'**
  String loanTransferOrderDone(String no);

  /// No description provided for @confirmActionTitle.
  ///
  /// In id, this message translates to:
  /// **'Yakin ingin {action}?'**
  String confirmActionTitle(String action);

  /// No description provided for @confirmActionYes.
  ///
  /// In id, this message translates to:
  /// **'Ya, {action}'**
  String confirmActionYes(String action);

  /// No description provided for @resultOk.
  ///
  /// In id, this message translates to:
  /// **'OK'**
  String get resultOk;

  /// No description provided for @resultSuccessTitle.
  ///
  /// In id, this message translates to:
  /// **'Berhasil'**
  String get resultSuccessTitle;

  /// No description provided for @resultSuccessAction.
  ///
  /// In id, this message translates to:
  /// **'Berhasil: {action}'**
  String resultSuccessAction(String action);

  /// No description provided for @resultFailedTitle.
  ///
  /// In id, this message translates to:
  /// **'Gagal'**
  String get resultFailedTitle;

  /// No description provided for @resultFailedAction.
  ///
  /// In id, this message translates to:
  /// **'Gagal: {action}'**
  String resultFailedAction(String action);

  /// No description provided for @resultQueuedTitle.
  ///
  /// In id, this message translates to:
  /// **'Tersimpan di antrian'**
  String get resultQueuedTitle;

  /// No description provided for @resultQueuedBody.
  ///
  /// In id, this message translates to:
  /// **'Tersimpan di antrian, akan dikirim saat online.'**
  String get resultQueuedBody;

  /// No description provided for @actionReceiptsCompleteVerb.
  ///
  /// In id, this message translates to:
  /// **'Tandai nota lengkap'**
  String get actionReceiptsCompleteVerb;

  /// No description provided for @receiptSaveAction.
  ///
  /// In id, this message translates to:
  /// **'Simpan nota'**
  String get receiptSaveAction;

  /// No description provided for @correctionSaveAction.
  ///
  /// In id, this message translates to:
  /// **'Simpan koreksi'**
  String get correctionSaveAction;

  /// No description provided for @scheduleAssignAction.
  ///
  /// In id, this message translates to:
  /// **'Ubah jadwal karyawan'**
  String get scheduleAssignAction;

  /// No description provided for @fieldDiscardAction.
  ///
  /// In id, this message translates to:
  /// **'Hapus draft'**
  String get fieldDiscardAction;

  /// No description provided for @progressDiscardAction.
  ///
  /// In id, this message translates to:
  /// **'Hapus laporan'**
  String get progressDiscardAction;

  /// No description provided for @progressResendAction.
  ///
  /// In id, this message translates to:
  /// **'Kirim versi HP'**
  String get progressResendAction;

  /// No description provided for @accountSignatureSaveAction.
  ///
  /// In id, this message translates to:
  /// **'Simpan tanda tangan'**
  String get accountSignatureSaveAction;

  /// No description provided for @accountSignatureRemoveAction.
  ///
  /// In id, this message translates to:
  /// **'Hapus tanda tangan'**
  String get accountSignatureRemoveAction;

  /// No description provided for @actionDeleteDraft.
  ///
  /// In id, this message translates to:
  /// **'Hapus draft'**
  String get actionDeleteDraft;

  /// No description provided for @deleteDraftServerConfirm.
  ///
  /// In id, this message translates to:
  /// **'Draft dihapus dari daftar dan tidak dapat dikirim lagi; nomor yang sudah terbit tidak dipakai ulang.'**
  String get deleteDraftServerConfirm;

  /// No description provided for @deleteDraftDone.
  ///
  /// In id, this message translates to:
  /// **'Draft dihapus.'**
  String get deleteDraftDone;

  /// No description provided for @homeAccountsTitle.
  ///
  /// In id, this message translates to:
  /// **'Kas & bank'**
  String get homeAccountsTitle;

  /// No description provided for @homeAccountsCount.
  ///
  /// In id, this message translates to:
  /// **'{count} rekening'**
  String homeAccountsCount(int count);

  /// No description provided for @homeTransferWaiting.
  ///
  /// In id, this message translates to:
  /// **'{count} menunggu transfer'**
  String homeTransferWaiting(int count);

  /// No description provided for @akunGroupAccount.
  ///
  /// In id, this message translates to:
  /// **'Akun'**
  String get akunGroupAccount;

  /// No description provided for @akunGroupApp.
  ///
  /// In id, this message translates to:
  /// **'Aplikasi'**
  String get akunGroupApp;

  /// No description provided for @lpjActionRevision.
  ///
  /// In id, this message translates to:
  /// **'Minta revisi'**
  String get lpjActionRevision;

  /// No description provided for @lpjVerifyNote.
  ///
  /// In id, this message translates to:
  /// **'Total terverifikasi = jumlah nota valid. Nota yang masih menunggu harus diputuskan dulu (valid / tolak).'**
  String get lpjVerifyNote;

  /// No description provided for @lpjRevisionNoteLabel.
  ///
  /// In id, this message translates to:
  /// **'Catatan revisi untuk pemohon'**
  String get lpjRevisionNoteLabel;

  /// No description provided for @lpjRevisionNoteHint.
  ///
  /// In id, this message translates to:
  /// **'Wajib, minimal 3 karakter.'**
  String get lpjRevisionNoteHint;

  /// No description provided for @lpjVerifiedDone.
  ///
  /// In id, this message translates to:
  /// **'LPJ terverifikasi.'**
  String get lpjVerifiedDone;

  /// No description provided for @lpjRevisionDone.
  ///
  /// In id, this message translates to:
  /// **'LPJ dikembalikan ke pemohon untuk direvisi.'**
  String get lpjRevisionDone;

  /// No description provided for @lpjPendingReceipts.
  ///
  /// In id, this message translates to:
  /// **'{count} nota belum diputuskan (valid / tolak).'**
  String lpjPendingReceipts(int count);

  /// No description provided for @receiptActionVerify.
  ///
  /// In id, this message translates to:
  /// **'Validasi nota'**
  String get receiptActionVerify;

  /// No description provided for @receiptActionReject.
  ///
  /// In id, this message translates to:
  /// **'Tolak nota'**
  String get receiptActionReject;

  /// No description provided for @receiptValidButton.
  ///
  /// In id, this message translates to:
  /// **'Valid'**
  String get receiptValidButton;

  /// No description provided for @receiptRejectReasonLabel.
  ///
  /// In id, this message translates to:
  /// **'Alasan nota ditolak'**
  String get receiptRejectReasonLabel;

  /// No description provided for @receiptVerifiedDone.
  ///
  /// In id, this message translates to:
  /// **'Nota ditandai valid.'**
  String get receiptVerifiedDone;

  /// No description provided for @receiptRejectedDone.
  ///
  /// In id, this message translates to:
  /// **'Nota ditolak.'**
  String get receiptRejectedDone;

  /// No description provided for @flagReviewAction.
  ///
  /// In id, this message translates to:
  /// **'Tandai flag diperiksa'**
  String get flagReviewAction;

  /// No description provided for @flagReviewNoteLabel.
  ///
  /// In id, this message translates to:
  /// **'Catatan pemeriksaan (opsional)'**
  String get flagReviewNoteLabel;

  /// No description provided for @flagReviewedDone.
  ///
  /// In id, this message translates to:
  /// **'Flag ditandai sudah diperiksa.'**
  String get flagReviewedDone;

  /// No description provided for @flagReviewedLabel.
  ///
  /// In id, this message translates to:
  /// **'Sudah diperiksa'**
  String get flagReviewedLabel;

  /// No description provided for @mediaOpenPhoto.
  ///
  /// In id, this message translates to:
  /// **'Buka foto'**
  String get mediaOpenPhoto;

  /// No description provided for @mediaOpenFile.
  ///
  /// In id, this message translates to:
  /// **'Buka file'**
  String get mediaOpenFile;

  /// No description provided for @mediaNotImage.
  ///
  /// In id, this message translates to:
  /// **'File ini bukan gambar (mis. PDF). Ketuk thumbnail-nya untuk membuka sebagai file.'**
  String get mediaNotImage;

  /// DRMS 26/10 #1: button of the final decider while the project cash account is short.
  ///
  /// In id, this message translates to:
  /// **'Instruksi pinjam antar proyek'**
  String get pliAction;

  /// No description provided for @pliTitle.
  ///
  /// In id, this message translates to:
  /// **'Instruksi pinjam antar proyek — {doc}'**
  String pliTitle(String doc);

  /// No description provided for @pliBorrowerAccount.
  ///
  /// In id, this message translates to:
  /// **'Akun kas pengajuan'**
  String get pliBorrowerAccount;

  /// No description provided for @pliLenders.
  ///
  /// In id, this message translates to:
  /// **'Project pemberi (PT yang sama)'**
  String get pliLenders;

  /// No description provided for @pliNoLenders.
  ///
  /// In id, this message translates to:
  /// **'Tidak ada project lain yang aktif di PT ini.'**
  String get pliNoLenders;

  /// No description provided for @pliAccount.
  ///
  /// In id, this message translates to:
  /// **'Akun kas: {name}'**
  String pliAccount(String name);

  /// No description provided for @pliAmount.
  ///
  /// In id, this message translates to:
  /// **'Nilai pinjaman'**
  String get pliAmount;

  /// No description provided for @pliAmountHelp.
  ///
  /// In id, this message translates to:
  /// **'Minimal {min} (kekurangan), maksimal {max} (dana bebas pemberi).'**
  String pliAmountHelp(String min, String max);

  /// No description provided for @pliDueDate.
  ///
  /// In id, this message translates to:
  /// **'Jatuh tempo'**
  String get pliDueDate;

  /// No description provided for @pliReason.
  ///
  /// In id, this message translates to:
  /// **'Alasan / catatan'**
  String get pliReason;

  /// No description provided for @pliReasonHint.
  ///
  /// In id, this message translates to:
  /// **'Wajib, minimal 3 karakter. Tercatat di pinjaman dan audit log.'**
  String get pliReasonHint;

  /// No description provided for @pliReasonDefault.
  ///
  /// In id, this message translates to:
  /// **'Menutup kekurangan dana akun kas {account} untuk pengajuan {doc}'**
  String pliReasonDefault(String account, String doc);

  /// No description provided for @pliChooseLender.
  ///
  /// In id, this message translates to:
  /// **'Pilih project pemberi pinjaman.'**
  String get pliChooseLender;

  /// No description provided for @pliContinue.
  ///
  /// In id, this message translates to:
  /// **'Lanjut'**
  String get pliContinue;

  /// No description provided for @pliConfirmNote.
  ///
  /// In id, this message translates to:
  /// **'Pinjaman langsung disetujui dan masuk Antrian Transfer Finance. Pengajuan tetap menunggu persetujuan akhir, setelah Finance mentransfer pinjaman.'**
  String get pliConfirmNote;

  /// No description provided for @pliConfirmFrom.
  ///
  /// In id, this message translates to:
  /// **'Pemberi: {project} — akun kas {account}'**
  String pliConfirmFrom(String project, String account);

  /// No description provided for @pliConfirmTo.
  ///
  /// In id, this message translates to:
  /// **'Penerima: {project} — akun kas {account}'**
  String pliConfirmTo(String project, String account);

  /// No description provided for @pliConfirmAmount.
  ///
  /// In id, this message translates to:
  /// **'Nilai pinjaman: {amount}'**
  String pliConfirmAmount(String amount);

  /// No description provided for @pliConfirmDue.
  ///
  /// In id, this message translates to:
  /// **'Jatuh tempo: {date}'**
  String pliConfirmDue(String date);

  /// No description provided for @pliDone.
  ///
  /// In id, this message translates to:
  /// **'Pinjaman {amount} dari {project} masuk Antrian Transfer Finance. Pengajuan dapat disetujui setelah transfer dieksekusi.'**
  String pliDone(String amount, String project);

  /// No description provided for @pliPending.
  ///
  /// In id, this message translates to:
  /// **'Pinjaman {doc} ({amount}): {status}.'**
  String pliPending(String doc, String amount, String status);

  /// No description provided for @pliInboxBlocked.
  ///
  /// In id, this message translates to:
  /// **'Dana bebas akun kas project kurang — instruksikan pinjaman antar proyek atau tolak.'**
  String get pliInboxBlocked;

  /// No description provided for @pliInboxPending.
  ///
  /// In id, this message translates to:
  /// **'Pinjaman {doc} menunggu transfer Finance — setujui setelah transfer dieksekusi.'**
  String pliInboxPending(String doc);

  /// DRMS 26/10 #1: first step of an Owner-instructed inter-project loan.
  ///
  /// In id, this message translates to:
  /// **'Instruksi Owner'**
  String get loanStepInstructedOwner;

  /// No description provided for @onbPassword.
  ///
  /// In id, this message translates to:
  /// **'Kata sandi'**
  String get onbPassword;

  /// No description provided for @onbResetPassword.
  ///
  /// In id, this message translates to:
  /// **'Reset password'**
  String get onbResetPassword;

  /// No description provided for @onbResetPasswordAction.
  ///
  /// In id, this message translates to:
  /// **'Reset kata sandi'**
  String get onbResetPasswordAction;

  /// No description provided for @onbResetPasswordHint.
  ///
  /// In id, this message translates to:
  /// **'Untuk pengguna yang lupa kata sandi: membuat kata sandi sementara baru yang wajib diganti saat login berikutnya.'**
  String get onbResetPasswordHint;

  /// No description provided for @onbResetPasswordNote.
  ///
  /// In id, this message translates to:
  /// **'Kata sandi lama tidak berlaku lagi. Pengguna login dengan kata sandi sementara yang ditampilkan, lalu wajib membuat kata sandi baru.'**
  String get onbResetPasswordNote;

  /// No description provided for @onbResetPasswordBody.
  ///
  /// In id, this message translates to:
  /// **'Berikan langsung kepada pengguna. Kata sandi ini hanya ditampilkan sekali; saat login berikutnya pengguna wajib menggantinya.'**
  String get onbResetPasswordBody;

  /// No description provided for @receiptQueueTitle.
  ///
  /// In id, this message translates to:
  /// **'Verifikasi Nota'**
  String get receiptQueueTitle;

  /// No description provided for @receiptQueueSectionTitle.
  ///
  /// In id, this message translates to:
  /// **'Nota reimburse menunggu verifikasi'**
  String get receiptQueueSectionTitle;

  /// No description provided for @receiptQueueCount.
  ///
  /// In id, this message translates to:
  /// **'{count} reimburse'**
  String receiptQueueCount(int count);

  /// No description provided for @receiptQueueEmpty.
  ///
  /// In id, this message translates to:
  /// **'Tidak ada nota reimburse yang menunggu verifikasi.'**
  String get receiptQueueEmpty;

  /// No description provided for @receiptQueueHint.
  ///
  /// In id, this message translates to:
  /// **'Buka pengajuan, validasi tiap nota, lalu tekan Verifikasi nota. Setelah itu pengajuan masuk Antrian Transfer.'**
  String get receiptQueueHint;

  /// No description provided for @receiptQueueRevision.
  ///
  /// In id, this message translates to:
  /// **'Revisi nota, menunggu pemohon'**
  String get receiptQueueRevision;

  /// No description provided for @receiptVerifyAll.
  ///
  /// In id, this message translates to:
  /// **'Verifikasi nota'**
  String get receiptVerifyAll;

  /// No description provided for @receiptVerifyAllNote.
  ///
  /// In id, this message translates to:
  /// **'Semua nota harus valid dan flag peringatan sudah ditandai diperiksa. Setelah ini pengajuan masuk Antrian Transfer.'**
  String get receiptVerifyAllNote;

  /// No description provided for @receiptVerifyAllDone.
  ///
  /// In id, this message translates to:
  /// **'Nota terverifikasi, pengajuan masuk Antrian Transfer.'**
  String get receiptVerifyAllDone;

  /// No description provided for @receiptNotValidCount.
  ///
  /// In id, this message translates to:
  /// **'{count} nota belum valid.'**
  String receiptNotValidCount(int count);

  /// No description provided for @receiptOpenWarningCount.
  ///
  /// In id, this message translates to:
  /// **'{count} flag peringatan belum ditandai diperiksa.'**
  String receiptOpenWarningCount(int count);
}

class _AppLocalizationsDelegate extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>['id'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'id':
      return AppLocalizationsId();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
