// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Malay (`ms`).
class AppLocalizationsMs extends AppLocalizations {
  AppLocalizationsMs([String locale = 'ms']) : super(locale);

  @override
  String get appTitle => 'Smart Pet Care';

  @override
  String get tryAgain => 'Cuba lagi';

  @override
  String get maintenanceTitle => 'Dalam penyelenggaraan';

  @override
  String get maintenanceMessage =>
      'Smart Pet Care sedang diselenggara. Sila cuba lagi kemudian.';

  @override
  String get pullDownToRefresh => 'Tarik ke bawah untuk muat semula';

  @override
  String get sectionOffTitle => 'Tidak tersedia buat sementara';

  @override
  String get sectionOffMessage =>
      'Bahagian ini ditutup buat sementara. Sila cuba lagi kemudian.';

  @override
  String get ok => 'OK';

  @override
  String get cancel => 'Batal';

  @override
  String get done => 'Selesai';

  @override
  String get save => 'Simpan';

  @override
  String get edit => 'Edit';

  @override
  String get details => 'Butiran';

  @override
  String get delete => 'Padam';

  @override
  String get continueLabel => 'Teruskan';

  @override
  String get comingSoon => 'Akan datang';

  @override
  String notAvailableYet(String feature) {
    return '$feature belum tersedia lagi.';
  }

  @override
  String get somethingWentWrong => 'Sesuatu tidak kena';

  @override
  String get cannotConnect =>
      'Tidak dapat menyambung ke pelayan. Sila cuba lagi';

  @override
  String get noInternet => 'Tiada sambungan internet. Sila cuba lagi';

  @override
  String get tooManyRequests =>
      'Terlalu banyak permintaan. Sila cuba sebentar lagi';

  @override
  String get email => 'E-mel';

  @override
  String get emailHint => 'Masukkan alamat e-mel anda';

  @override
  String get emailEmpty => 'E-mel anda kosong';

  @override
  String get emailInvalid => 'Sila masukkan alamat e-mel yang sah';

  @override
  String get password => 'Kata laluan';

  @override
  String get passwordHint => 'Masukkan kata laluan anda';

  @override
  String get passwordEmpty => 'Kata laluan anda kosong';

  @override
  String get welcomeTitle1 => 'Selamat datang ke Smart Pet Care';

  @override
  String get welcomeSubtitle1 =>
      'Semua keperluan haiwan peliharaan anda di satu tempat. Mari berikan penjagaan terbaik bersama-sama';

  @override
  String get welcomeTitle2 => 'Rawatan Veterinar Dipercayai';

  @override
  String get welcomeSubtitle2 =>
      'Cari doktor haiwan berdekatan, buat temu janji dan jejak rekod kesihatan haiwan anda';

  @override
  String get welcomeTitle3 => 'Pasar Haiwan Peliharaan';

  @override
  String get welcomeSubtitle3 =>
      'Beli makanan, mainan dan bekalan haiwan anda bila-bila masa, di mana-mana';

  @override
  String get next => 'Seterusnya';

  @override
  String get getStarted => 'Mula';

  @override
  String get login => 'Log masuk';

  @override
  String get register => 'Daftar';

  @override
  String get otherSignInOptions => 'Atau pilih cara log masuk lain';

  @override
  String get forgotPasswordLink => 'Lupa kata laluan?';

  @override
  String get incorrectEmailOrPassword => 'E-mel atau kata laluan salah';

  @override
  String verificationEmailResent(String email) {
    return 'E-mel pengesahan baharu telah dihantar ke $email';
  }

  @override
  String get mustVerifyEmail =>
      'Anda perlu mengesahkan alamat e-mel anda dahulu';

  @override
  String get couldNotSendEmail =>
      'Tidak dapat menghantar e-mel. Sila cuba lagi';

  @override
  String resetLinkSent(String email) {
    return 'Jika akaun wujud untuk $email, pautan set semula telah dihantar';
  }

  @override
  String get googleLoginFailed => 'Log masuk Google gagal. Sila cuba lagi';

  @override
  String get emailUsedByOtherMethod =>
      'E-mel ini sudah didaftarkan dengan cara lain';

  @override
  String get forgotPasswordTitle => 'Lupa kata laluan?';

  @override
  String get forgotPasswordBody =>
      'Masukkan e-mel anda dan kami akan menghantar pautan set semula kata laluan.';

  @override
  String get sendResetLink => 'Hantar pautan set semula';

  @override
  String get backToLogin => 'Kembali ke log masuk';

  @override
  String get verifyEmailTitle => 'Sahkan e-mel anda';

  @override
  String get verifyEmailBody =>
      'Sila buka e-mel pengesahan yang kami hantar dan sahkan akaun anda sebelum log masuk.';

  @override
  String get resendEmail => 'Hantar semula e-mel';

  @override
  String get registerSubtitle =>
      'Masukkan butiran anda di bawah & daftar percuma';

  @override
  String get username => 'Nama pengguna';

  @override
  String get usernameHint => 'Masukkan nama pengguna anda';

  @override
  String get confirmPassword => 'Sahkan kata laluan anda';

  @override
  String get nameEmpty => 'Nama anda kosong';

  @override
  String get nameTooShort => 'Nama anda terlalu pendek';

  @override
  String get passwordRule =>
      'Kata laluan mesti sekurang-kurangnya 8 aksara dengan huruf dan nombor';

  @override
  String get passwordMismatch => 'Kata laluan anda tidak sepadan';

  @override
  String get registerEmailSent =>
      'E-mel telah dihantar untuk mengesahkan akaun anda. Sila buka e-mel itu dan sahkan identiti anda';

  @override
  String get emailAlreadyUsed => 'Alamat e-mel ini sudah didaftarkan';

  @override
  String get emailBadlyFormatted => 'Format alamat e-mel ini salah';

  @override
  String get passwordTooWeak => 'Kata laluan anda terlalu lemah';

  @override
  String get registerFailed => 'Pendaftaran gagal. Sila cuba lagi';

  @override
  String get phoneLogin => 'Log masuk telefon';

  @override
  String codeSentTo(String phone) {
    return 'Masukkan kod 6 digit yang dihantar ke $phone';
  }

  @override
  String get weWillSendCode =>
      'Kami akan menghantar kod pengesahan ke telefon anda';

  @override
  String get verificationCode => 'Kod pengesahan';

  @override
  String get codeHint => 'Masukkan kod 6 digit';

  @override
  String get phoneNumber => 'Nombor telefon';

  @override
  String get phoneHint => 'Masukkan nombor telefon bimbit anda';

  @override
  String get changeNumber => 'Tukar nombor';

  @override
  String get resendCode => 'Hantar semula kod';

  @override
  String get verify => 'Sahkan';

  @override
  String get sendCode => 'Hantar kod';

  @override
  String get mobileEmpty => 'Nombor telefon bimbit anda kosong';

  @override
  String get mobileInvalid => 'Sila masukkan nombor telefon bimbit yang sah';

  @override
  String get phoneInvalid => 'Nombor telefon ini tidak sah';

  @override
  String get tooManyAttempts =>
      'Terlalu banyak cubaan. Sila cuba sebentar lagi';

  @override
  String get sendCodeFailed => 'Gagal menghantar kod. Sila cuba lagi';

  @override
  String codeSentToast(String phone) {
    return 'Kod pengesahan telah dihantar ke $phone';
  }

  @override
  String get enterSixDigitCode => 'Sila masukkan kod 6 digit';

  @override
  String get codeIncorrect => 'Kod pengesahan salah';

  @override
  String get codeExpired => 'Kod telah tamat tempoh. Sila hantar semula kod';

  @override
  String get phoneLoginFailed => 'Log masuk telefon gagal. Sila cuba lagi';

  @override
  String get permissionsTitle => 'Kebenaran';

  @override
  String get permissionsIntro =>
      'Smart Pet Care memerlukan beberapa kebenaran untuk berfungsi dengan baik:';

  @override
  String get notifications => 'Pemberitahuan';

  @override
  String get notificationsPermissionDesc =>
      'Dapatkan peringatan untuk makan, vaksinasi dan temu janji doktor haiwan';

  @override
  String get location => 'Lokasi';

  @override
  String get locationPermissionDesc =>
      'Cari doktor haiwan, klinik dan kedai haiwan berdekatan';

  @override
  String get changeAnytime =>
      'Anda boleh menukar ini bila-bila masa dalam Tetapan.';

  @override
  String get tabHome => 'Utama';

  @override
  String get tabSearch => 'Cari';

  @override
  String get tabPlay => 'Main';

  @override
  String get tabMessage => 'Mesej';

  @override
  String get tabBookings => 'Tempahan';

  @override
  String get tabCommunity => 'Komuniti';

  @override
  String get tabPetBot => 'PetBot';

  @override
  String get tabMarket => 'Pasaran';

  @override
  String get tabProfile => 'Profil';

  @override
  String helloName(String name) {
    return 'Hai, $name';
  }

  @override
  String get hello => 'Hai';

  @override
  String get addShort => 'Tambah';

  @override
  String get noPetsYet => 'Belum ada haiwan peliharaan';

  @override
  String get addFirstPet =>
      'Tambah haiwan pertama anda untuk melihat tugasan hariannya di sini.';

  @override
  String get addPet => 'Tambah haiwan';

  @override
  String get addReminder => 'Tambah peringatan';

  @override
  String get myReminders => 'Peringatan saya';

  @override
  String get seeAll => 'Lihat semua';

  @override
  String seeAllCount(int count) {
    return 'Lihat semua ($count)';
  }

  @override
  String get noUpcomingRemindersHome =>
      'Tiada peringatan akan datang. Ketik Tambah peringatan untuk membuatnya.';

  @override
  String get nothingDueToday => 'Tiada tugasan hari ini';

  @override
  String get todaysTasks => 'Tugasan hari ini';

  @override
  String get allDone => 'Semua selesai';

  @override
  String leftCount(int count) {
    return '$count lagi';
  }

  @override
  String get overdue => 'Lewat';

  @override
  String get skipped => 'Dilangkau';

  @override
  String get moved => 'Dipindah';

  @override
  String get noUpcomingAppointments => 'Tiada temu janji akan datang';

  @override
  String get upcomingAppointments => 'Temu janji akan datang';

  @override
  String get taskUpdateFailed =>
      'Tidak dapat mengemas kini tugasan. Sila cuba lagi';

  @override
  String get chat => 'Sembang';

  @override
  String get ageUnknown => 'Umur tidak diketahui';

  @override
  String ageDays(int count) {
    return '$count hari';
  }

  @override
  String ageMonths(int count) {
    return '$count bln';
  }

  @override
  String ageYears(int count) {
    return '$count thn';
  }

  @override
  String get today => 'Hari ini';

  @override
  String get tomorrow => 'Esok';

  @override
  String get yesterday => 'Semalam';

  @override
  String get reminders => 'Peringatan';

  @override
  String get history => 'Sejarah';

  @override
  String get addPetFirst => 'Tambah haiwan dahulu untuk menetapkan peringatan.';

  @override
  String get noUpcomingReminders => 'Tiada peringatan akan datang';

  @override
  String get tapAddReminder => 'Ketik Tambah peringatan untuk membuatnya.';

  @override
  String get nothingDueOnDay => 'Tiada tugasan pada hari ini';

  @override
  String get completed => 'Selesai';

  @override
  String get deleted => 'Dipadam';

  @override
  String get noDeleted7Days => 'Tiada peringatan dipadam dalam 7 hari lepas';

  @override
  String get remove => 'Buang';

  @override
  String get removedFromHistory => 'Dibuang daripada sejarah';

  @override
  String get noCompleted7Days => 'Tiada yang diselesaikan dalam 7 hari lepas';

  @override
  String doneAt(String when) {
    return 'Selesai $when';
  }

  @override
  String skippedAt(String when) {
    return 'Dilangkau $when';
  }

  @override
  String deletedAt(String when) {
    return 'Dipadam $when';
  }

  @override
  String get addReminderTitle => 'Tambah peringatan';

  @override
  String get type => 'Jenis';

  @override
  String get title => 'Tajuk';

  @override
  String get portion => 'Sukatan';

  @override
  String get portionHint => 'cth. 1 cawan makanan kering';

  @override
  String get dose => 'Dos';

  @override
  String get doseHint =>
      'cth. 1 biji bersama makanan, seperti arahan doktor haiwan';

  @override
  String get locationOptional => 'Lokasi (pilihan)';

  @override
  String get locationHint => 'Klinik atau alamat';

  @override
  String get notesOptional => 'Nota (pilihan)';

  @override
  String get notesHint => 'Apa-apa untuk diingat';

  @override
  String get saveChanges => 'Simpan perubahan';

  @override
  String get deleteReminder => 'Padam peringatan';

  @override
  String get allPets => 'Semua haiwan';

  @override
  String get pet => 'Haiwan';

  @override
  String get forWhichPets => 'Untuk haiwan yang mana?';

  @override
  String get when => 'Bila';

  @override
  String get startsOn => 'Bermula pada';

  @override
  String get repeat => 'Ulang';

  @override
  String get onTheseDays => 'Pada hari-hari ini';

  @override
  String get everyHowManyDays => 'Setiap berapa hari?';

  @override
  String get days => 'hari';

  @override
  String get ends => 'Tamat';

  @override
  String get never => 'Tidak pernah';

  @override
  String endsOn(String date) {
    return 'Pada $date';
  }

  @override
  String get hintBreakfast => 'cth. Sarapan';

  @override
  String get hintHeartworm => 'cth. Pil cacing jantung';

  @override
  String get hintRabies => 'cth. Dos penggalak rabies';

  @override
  String get hintDeworming => 'cth. Pil nyahcacing';

  @override
  String get hintEveningWalk => 'cth. Berjalan petang';

  @override
  String get hintCheckup => 'cth. Pemeriksaan tahunan';

  @override
  String hintGeneric(String example) {
    return 'cth. $example';
  }

  @override
  String get list => 'Senarai';

  @override
  String get calendar => 'Kalendar';

  @override
  String get time => 'Masa';

  @override
  String get nothingComingUp => 'Tiada yang akan datang';

  @override
  String nextAt(String when) {
    return 'Seterusnya · $when';
  }

  @override
  String overdueAt(String when) {
    return 'Lewat · $when';
  }

  @override
  String get typeFeeding => 'Makan';

  @override
  String get typeMedication => 'Ubat';

  @override
  String get typeGrooming => 'Dandanan';

  @override
  String get typeBath => 'Mandi';

  @override
  String get typeNail => 'Potong kuku';

  @override
  String get typeVaccination => 'Vaksinasi';

  @override
  String get typeDeworming => 'Nyahcacing';

  @override
  String get typeWalk => 'Berjalan';

  @override
  String get typeAppointment => 'Lawatan doktor haiwan';

  @override
  String get typeOther => 'Lain-lain';

  @override
  String get repeatOnce => 'Sekali';

  @override
  String get repeatDaily => 'Harian';

  @override
  String get repeatWeekly => 'Mingguan';

  @override
  String get repeatMonthly => 'Bulanan';

  @override
  String get repeatInterval => 'Setiap N hari';

  @override
  String repeatTextDaily(String time) {
    return 'Harian · $time';
  }

  @override
  String repeatTextEveryDay(String time) {
    return 'Setiap hari · $time';
  }

  @override
  String repeatTextMonthly(String day, String time) {
    return 'Bulanan pada hari ke-$day · $time';
  }

  @override
  String repeatTextInterval(int count, String time) {
    return 'Setiap $count hari · $time';
  }

  @override
  String repeatTextOnce(String date, String time) {
    return 'Sekali · $date · $time';
  }

  @override
  String repeatUntil(String date) {
    return 'hingga $date';
  }

  @override
  String get reminderDeleted => 'Peringatan dipadam';

  @override
  String get reminderUpdated => 'Peringatan dikemas kini';

  @override
  String reminderAddedForPets(int count) {
    return 'Peringatan ditambah untuk $count haiwan';
  }

  @override
  String get reminderAdded => 'Peringatan ditambah';

  @override
  String get couldNotSaveReminder =>
      'Tidak dapat menyimpan peringatan. Sila cuba lagi';

  @override
  String get chooseOnePet => 'Pilih sekurang-kurangnya satu haiwan';

  @override
  String get enterTitle => 'Masukkan tajuk';

  @override
  String get repeatRange => 'Ulang setiap 1 - 365 hari';

  @override
  String get pickFutureTime => 'Pilih masa pada masa hadapan';

  @override
  String get endBeforeStart => 'Tarikh tamat sebelum tarikh mula';

  @override
  String reminderMarkedDone(String title) {
    return '$title ditanda selesai';
  }

  @override
  String get reminderFallback => 'Peringatan';

  @override
  String get couldNotUpdateReminder =>
      'Tidak dapat mengemas kini peringatan. Sila cuba lagi';

  @override
  String get profile => 'Profil';

  @override
  String get editProfile => 'Edit profil';

  @override
  String get myPets => 'Haiwan saya';

  @override
  String get myPetsDesc => 'Profil, vaksinasi & rekod kesihatan';

  @override
  String get petQrTag => 'Tag QR haiwan';

  @override
  String get petQrTagDesc => 'Tag QR untuk kolar haiwan anda';

  @override
  String get becomeSitter => 'Jadi penjaga haiwan';

  @override
  String get becomeSitterDesc =>
      'Mohon untuk menawarkan khidmat penjagaan haiwan';

  @override
  String get expenses => 'Perbelanjaan';

  @override
  String get expensesDesc => 'Jejak perbelanjaan untuk haiwan anda';

  @override
  String get settings => 'Tetapan';

  @override
  String get logout => 'Log keluar';

  @override
  String get logoutConfirm => 'Log keluar daripada Smart Pet Care?';

  @override
  String get sectionPetCare => 'Penjagaan haiwan';

  @override
  String get sectionRole => 'Peranan';

  @override
  String get sectionAccount => 'Akaun';

  @override
  String get name => 'Nama';

  @override
  String get nameHint => 'Masukkan nama anda';

  @override
  String get phone => 'Telefon';

  @override
  String get phoneOptionalHint => 'cth. +60123456789';

  @override
  String get phoneManagedByLogin =>
      'Anda log masuk dengan nombor ini, jadi ia tidak boleh ditukar di sini';

  @override
  String get emailCannotChange =>
      'Anda log masuk dengan e-mel ini, jadi ia tidak boleh ditukar di sini';

  @override
  String get notSet => 'Belum ditetapkan';

  @override
  String get contactPreferences => 'Pilihan hubungan';

  @override
  String get contactPreferencesDesc =>
      'Pilih sekurang-kurangnya dua cara penjaga haiwan atau orang yang menemui haiwan anda boleh menghubungi anda';

  @override
  String get channelCall => 'Panggilan';

  @override
  String get channelWhatsapp => 'WhatsApp';

  @override
  String get channelEmail => 'E-mel';

  @override
  String get changePhoto => 'Tukar foto';

  @override
  String get takePhoto => 'Ambil foto';

  @override
  String get chooseFromGallery => 'Pilih dari galeri';

  @override
  String get removePhoto => 'Buang foto';

  @override
  String get profileUpdated => 'Profil dikemas kini';

  @override
  String get couldNotUpdateProfile =>
      'Tidak dapat mengemas kini profil anda. Sila cuba lagi';

  @override
  String get photoUploadFailed =>
      'Tidak dapat memuat naik foto. Sila cuba lagi';

  @override
  String get photoPermissionDenied =>
      'Sila benarkan akses kepada foto atau kamera dalam tetapan telefon';

  @override
  String get nameRule => 'Nama mesti 2 - 100 aksara';

  @override
  String get phoneEmpty => 'Sila masukkan nombor telefon anda';

  @override
  String get contactAtLeastTwo =>
      'Sila pilih sekurang-kurangnya dua cara hubungan';

  @override
  String get contactNeedsPhone =>
      'Sila tambah nombor telefon untuk menggunakan Panggilan atau WhatsApp';

  @override
  String get phoneInvalidGeneric => 'Sila masukkan nombor telefon yang sah';

  @override
  String get loadProfileFailed => 'Tidak dapat memuatkan profil anda';

  @override
  String get allowNotifications => 'Benarkan pemberitahuan';

  @override
  String get allowNotificationsDesc =>
      'Matikan untuk menyenyapkan semua pemberitahuan Smart Pet Care';

  @override
  String get notifReminders => 'Peringatan';

  @override
  String get notifRemindersDesc => 'Makan, ubat dan penjagaan lain';

  @override
  String get notifChat => 'Mesej sembang';

  @override
  String get notifChatDesc => 'Mesej baharu daripada penjaga dan pemilik';

  @override
  String get appearance => 'Paparan';

  @override
  String get darkMode => 'Mod gelap';

  @override
  String get language => 'Bahasa';

  @override
  String get changePassword => 'Tukar kata laluan';

  @override
  String get deleteAccount => 'Padam akaun';

  @override
  String get deleteAccountDesc => 'Padam akaun dan data anda secara kekal';

  @override
  String get settingSaveFailed =>
      'Tidak dapat menyimpan tetapan. Sila cuba lagi';

  @override
  String get currentPassword => 'Kata laluan semasa';

  @override
  String get currentPasswordHint => 'Masukkan kata laluan semasa anda';

  @override
  String get newPassword => 'Kata laluan baharu';

  @override
  String get newPasswordHint => 'Masukkan kata laluan baharu';

  @override
  String get confirmNewPassword => 'Sahkan kata laluan baharu';

  @override
  String get confirmNewPasswordHint =>
      'Masukkan kata laluan baharu sekali lagi';

  @override
  String get updatePassword => 'Kemas kini kata laluan';

  @override
  String get passwordChanged => 'Kata laluan anda telah ditukar';

  @override
  String get currentPasswordWrong => 'Kata laluan semasa anda salah';

  @override
  String get newPasswordSame =>
      'Kata laluan baharu mesti berbeza daripada yang semasa';

  @override
  String get changePasswordFailed =>
      'Tidak dapat menukar kata laluan. Sila cuba lagi';

  @override
  String get deleteAccountTitle => 'Padam akaun anda?';

  @override
  String get deleteAccountBody =>
      'Ini akan memadam profil, haiwan, peringatan dan semua rekod anda secara kekal. Ia tidak boleh dibuat asal.';

  @override
  String get deleteAccountConfirm => 'Padam akaun saya';

  @override
  String get confirmIdentityTitle => 'Sahkan ini anda';

  @override
  String get confirmPasswordBody =>
      'Masukkan kata laluan anda untuk meneruskan.';

  @override
  String confirmPhoneBody(String phone) {
    return 'Masukkan kod 6 digit yang kami hantar ke $phone.';
  }

  @override
  String get accountDeleted => 'Akaun anda telah dipadam';

  @override
  String get deleteAccountFailed => 'Tidak dapat memadam akaun. Sila cuba lagi';

  @override
  String get wrongGoogleAccount =>
      'Sila pilih akaun Google yang anda gunakan untuk log masuk';

  @override
  String get add => 'Tambah';

  @override
  String get addFirstPetHint =>
      'Tambah haiwan anda untuk menyimpan profil, vaksinasi dan tag QR di satu tempat.';

  @override
  String get editPet => 'Edit haiwan';

  @override
  String get deletePet => 'Padam haiwan';

  @override
  String deletePetTitle(String name) {
    return 'Padam $name?';
  }

  @override
  String get deletePetBody =>
      'Ini akan memadam haiwan bersama peringatan dan rekod vaksinasinya. Tag QR-nya akan berhenti berfungsi. Ia tidak boleh dibuat asal.';

  @override
  String get petAdded => 'Haiwan ditambah';

  @override
  String get petUpdated => 'Haiwan dikemas kini';

  @override
  String petDeleted(String name) {
    return '$name dipadam';
  }

  @override
  String get petNameEmpty => 'Sila masukkan nama haiwan anda';

  @override
  String get petNameHint => 'cth. Milo';

  @override
  String get petWeightInvalid => 'Berat mesti antara 0 dan 500 kg';

  @override
  String get petProfile => 'Profil haiwan';

  @override
  String get species => 'Spesies';

  @override
  String get speciesDog => 'Anjing';

  @override
  String get speciesCat => 'Kucing';

  @override
  String get speciesRabbit => 'Arnab';

  @override
  String get speciesHamster => 'Hamster';

  @override
  String get speciesOther => 'Lain-lain';

  @override
  String get breed => 'Baka';

  @override
  String get breedOptional => 'Baka (pilihan)';

  @override
  String get breedHint => 'cth. Kacukan';

  @override
  String get gender => 'Jantina';

  @override
  String get genderMale => 'Jantan';

  @override
  String get genderFemale => 'Betina';

  @override
  String get genderUnknown => 'Tidak diketahui';

  @override
  String get birthday => 'Tarikh lahir';

  @override
  String get age => 'Umur';

  @override
  String get weight => 'Berat';

  @override
  String get weightHint => 'cth. 4.5';

  @override
  String get lostBadge => 'Hilang';

  @override
  String get exportPdf => 'Eksport sebagai PDF';

  @override
  String get exportPdfDesc =>
      'Profil dan vaksinasi untuk dikongsi atau dicetak';

  @override
  String get pdfPreparing => 'Menyediakan PDF…';

  @override
  String get pdfFailed => 'Tidak dapat membuat PDF. Sila cuba lagi';

  @override
  String pdfGenerated(String date) {
    return 'Dijana oleh Smart Pet Care pada $date';
  }

  @override
  String get vaccinationRecords => 'Rekod vaksinasi';

  @override
  String get noVaccinations => 'Belum ada rekod vaksinasi';

  @override
  String get addVaccination => 'Tambah vaksinasi';

  @override
  String get editVaccination => 'Edit vaksinasi';

  @override
  String get deleteVaccination => 'Padam rekod';

  @override
  String get deleteVaccinationTitle => 'Padam rekod vaksinasi ini?';

  @override
  String get vaccinationAdded => 'Vaksinasi ditambah';

  @override
  String get vaccinationUpdated => 'Vaksinasi dikemas kini';

  @override
  String get vaccinationDeleted => 'Vaksinasi dipadam';

  @override
  String get vaccine => 'Vaksin';

  @override
  String get vaccineHint => 'cth. Rabies';

  @override
  String get vaccineEmpty => 'Sila masukkan vaksin';

  @override
  String get dateGiven => 'Tarikh diberi';

  @override
  String get nextDue => 'Dos seterusnya';

  @override
  String get nextDueOptional => 'Dos seterusnya (pilihan)';

  @override
  String get nextDueBeforeGiven =>
      'Tarikh dos seterusnya mesti selepas tarikh diberi';

  @override
  String get nextDuePassed =>
      'Tarikh dos seterusnya telah berlalu, jadi tiada peringatan ditetapkan.';

  @override
  String get notes => 'Nota';

  @override
  String get vaccinationNotesHint => 'cth. Klinik, nombor kelompok, reaksi';

  @override
  String givenOn(String date) {
    return 'Diberi $date';
  }

  @override
  String nextDueOn(String date) {
    return 'Seterusnya $date';
  }

  @override
  String get remindOnDueDate => 'Tambah peringatan untuk dos seterusnya';

  @override
  String get remindOnDueDateDesc =>
      'Selepas disimpan, Tambah peringatan dibuka dengan maklumat diisi untuk 7:00 PG';

  @override
  String get qrNoPets => 'Tambah haiwan dahulu untuk mendapatkan tag QR-nya.';

  @override
  String get saveImage => 'Simpan imej';

  @override
  String get share => 'Kongsi';

  @override
  String get copyLink => 'Salin pautan';

  @override
  String get linkCopied => 'Pautan disalin';

  @override
  String get qrSaved => 'Tag QR disimpan ke foto anda';

  @override
  String get qrSaveFailed => 'Tidak dapat menyimpan tag QR. Sila cuba lagi';

  @override
  String qrShareText(String name) {
    return 'Tag haiwan $name. Imbas jika $name sesat.';
  }

  @override
  String get lostMode => 'Mod hilang';

  @override
  String get markAsLost => 'Haiwan saya hilang';

  @override
  String get markAsLostDesc =>
      'Halaman QR menunjukkan sepanduk merah \"Saya sesat\"';

  @override
  String get lostModeIsOn => 'Mod hilang dihidupkan';

  @override
  String get lostModeOn =>
      'Mod hilang dihidupkan. Sesiapa yang mengimbas tag akan melihatnya';

  @override
  String get lostModeOff => 'Mod hilang dimatikan';

  @override
  String get lostMessageHint =>
      'Mesej untuk penemu, cth. Ganjaran RM100. Hilang dekat Taman Desa';

  @override
  String get petBirthdayEmpty => 'Sila pilih tarikh lahir haiwan anda';

  @override
  String get petWeightEmpty => 'Sila masukkan berat haiwan anda';

  @override
  String get editMessage => 'Edit mesej';

  @override
  String get lostMessageLabel => 'Mesej untuk penemu';

  @override
  String get saveMessage => 'Simpan mesej';

  @override
  String get lostMessageSaved => 'Mesej disimpan';

  @override
  String get fillMissingDetails => 'Sila lengkapkan butiran yang tertinggal';

  @override
  String get loggingOut => 'Sedang log keluar...';

  @override
  String get expIncome => 'Pendapatan';

  @override
  String get expSpending => 'Perbelanjaan';

  @override
  String get expNet => 'Bersih';

  @override
  String get expThisMonth => 'Bulan ini';

  @override
  String get expByCategory => 'Perbelanjaan mengikut kategori';

  @override
  String get expNoSpending => 'Tiada perbelanjaan bulan ini';

  @override
  String get expNoEntries => 'Tiada apa-apa pada hari ini';

  @override
  String get expAddEntry => 'Tambah catatan';

  @override
  String get expEditEntry => 'Sunting catatan';

  @override
  String get expNewEntry => 'Catatan baharu';

  @override
  String get expTypeExpense => 'Perbelanjaan';

  @override
  String get expAmount => 'Jumlah';

  @override
  String get expCategory => 'Kategori';

  @override
  String get expDate => 'Tarikh';

  @override
  String get expNote => 'Nota (pilihan)';

  @override
  String get expNoteHint => 'cth. Royal Canin 2kg';

  @override
  String get expAmountError => 'Masukkan jumlah lebih daripada 0';

  @override
  String get expDeleteTitle => 'Padam catatan ini?';

  @override
  String get expDeleteMsg => 'Tindakan ini tidak boleh dibatalkan.';

  @override
  String get expSaved => 'Disimpan';

  @override
  String get expDeleted => 'Dipadam';

  @override
  String get expLoadError => 'Tidak dapat memuatkan perbelanjaan anda';

  @override
  String get expCatFood => 'Makanan';

  @override
  String get expCatVet => 'Doktor haiwan';

  @override
  String get expCatGrooming => 'Dandanan';

  @override
  String get expCatToys => 'Mainan';

  @override
  String get expCatSupplies => 'Bekalan';

  @override
  String get expCatInsurance => 'Insurans';

  @override
  String get expCatSitter => 'Penjaga haiwan';

  @override
  String get expCatOther => 'Lain-lain';

  @override
  String get expCatSale => 'Jualan';

  @override
  String get expCatSitterPay => 'Bayaran penjaga';

  @override
  String get expCatGift => 'Hadiah';

  @override
  String get ageGroupBaby => 'Bawah 1 thn';

  @override
  String get ageGroupYoung => '1-3 thn';

  @override
  String get ageGroupAdult => '3-8 thn';

  @override
  String get ageGroupSenior => '8+ thn';

  @override
  String get ageUnderOneMonth => 'Bawah 1 bulan';

  @override
  String ageAboutMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '~$count bulan',
    );
    return '$_temp0';
  }

  @override
  String ageAboutYearsHalf(int count) {
    return '~$count.5 tahun';
  }

  @override
  String ageAboutYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '~$count tahun',
    );
    return '$_temp0';
  }

  @override
  String get tagFriendly => 'Mesra';

  @override
  String get tagPlayful => 'Suka bermain';

  @override
  String get tagAffectionate => 'Penyayang';

  @override
  String get tagCalm => 'Tenang';

  @override
  String get tagShy => 'Pemalu';

  @override
  String get tagEnergetic => 'Aktif';

  @override
  String get tagIndependent => 'Berdikari';

  @override
  String get tagGoodWithKids => 'Mesra kanak-kanak';

  @override
  String get tagGoodWithDogs => 'Mesra anjing';

  @override
  String get tagGoodWithCats => 'Mesra kucing';

  @override
  String get tagHouseTrained => 'Terlatih di rumah';

  @override
  String get hours24 => '24 jam';

  @override
  String daysCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count hari',
    );
    return '$_temp0';
  }

  @override
  String minutesAgo(int count) {
    return '$count minit lalu';
  }

  @override
  String hoursAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count jam lalu',
    );
    return '$_temp0';
  }

  @override
  String daysAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count hari lalu',
    );
    return '$_temp0';
  }

  @override
  String get yesterdayLower => 'semalam';

  @override
  String lastSeenAgo(String ago) {
    return 'Kali terakhir dilihat $ago';
  }

  @override
  String lastSeenOn(String date) {
    return 'Kali terakhir dilihat pada $date';
  }

  @override
  String postedAgo(String ago) {
    return 'Disiarkan $ago';
  }

  @override
  String postedOn(String date) {
    return 'Disiarkan pada $date';
  }

  @override
  String get autoDeletesWithinDay => 'Dipadam automatik dalam masa sehari';

  @override
  String autoDeletesInDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Dipadam automatik dalam $count hari',
    );
    return '$_temp0';
  }

  @override
  String get bkTabUpcoming => 'Akan datang';

  @override
  String get bkStatusPending => 'Menunggu';

  @override
  String get bkStatusCancelled => 'Dibatalkan';

  @override
  String get bkStatusAccepted => 'Diterima';

  @override
  String get bkStatusBooked => 'Ditempah';

  @override
  String get bkStatusRejected => 'Ditolak';

  @override
  String get bkStatusInProgress => 'Sedang berjalan';

  @override
  String get bkTypeVet => 'Doktor haiwan';

  @override
  String get bkTypeSitter => 'Penjaga';

  @override
  String get bkTypeHotel => 'Hotel';

  @override
  String get bkTypeBooking => 'Tempahan';

  @override
  String get svcHomeVisit => 'Lawatan ke rumah';

  @override
  String get svcWalking => 'Bawa berjalan';

  @override
  String get svcOvernight => 'Bermalam';

  @override
  String get svcSitterPlace => 'Di rumah penjaga';

  @override
  String get unitHour => 'jam';

  @override
  String get unitNight => 'malam';

  @override
  String get unitVisit => 'lawatan';

  @override
  String get unitDay => 'hari';

  @override
  String get animalDogs => 'Anjing';

  @override
  String get animalCats => 'Kucing';

  @override
  String get animalRabbits => 'Arnab';

  @override
  String get animalBirds => 'Burung';

  @override
  String get animalHamsters => 'Hamster';

  @override
  String get petOwner => 'Pemilik haiwan';

  @override
  String get hotelStay => 'Penginapan hotel';

  @override
  String get ratingNew => 'Baharu';

  @override
  String get justNow => 'Sebentar tadi';

  @override
  String get justListed => 'Baru disenaraikan';

  @override
  String listedAgo(String ago) {
    return 'Disenaraikan $ago';
  }

  @override
  String listedOn(String date) {
    return 'Disenaraikan pada $date';
  }

  @override
  String get catFoodTreats => 'Makanan & Snek';

  @override
  String get catToys => 'Mainan';

  @override
  String get catCollarsLeashes => 'Kolar & Tali';

  @override
  String get catBeds => 'Katil';

  @override
  String get catFeedingEquipment => 'Peralatan Makan';

  @override
  String get catOthers => 'Lain-lain';

  @override
  String get defaultUserName => 'Pengguna Pet Care';

  @override
  String get lostDog => 'Anjing hilang';

  @override
  String get lostCat => 'Kucing hilang';

  @override
  String get lostRabbit => 'Arnab hilang';

  @override
  String get lostHamster => 'Hamster hilang';

  @override
  String get lostPet => 'Haiwan hilang';

  @override
  String get areaNotSpecified => 'Kawasan tidak dinyatakan';

  @override
  String get chatSoldToYouMsg =>
      'Menandakan barang ini sebagai dijual kepada anda. Terima kasih kerana membeli! Anda boleh menilai saya jika mahu.';

  @override
  String chatRatedSellerMsg(String stars) {
    return 'Menilai penjual $stars';
  }

  @override
  String get chatSightingDefault =>
      'Saya nampak haiwan yang seperti milik anda di sini';

  @override
  String chatReunitedMsg(String name) {
    return '$name sudah pulang! Terima kasih banyak atas bantuan anda.';
  }

  @override
  String chatAdoptedMsg(String name) {
    return 'Anda telah diluluskan untuk mengambil $name sebagai anak angkat!';
  }

  @override
  String get myPet => 'Haiwan saya';

  @override
  String get thisAnimal => 'haiwan ini';

  @override
  String get bookingChannelDesc =>
      'Permintaan penjaga, kemas kini tempahan dan mesej sembang';

  @override
  String get bookingUpdate => 'Kemas kini tempahan';

  @override
  String get all => 'Semua';

  @override
  String get badgeReunited => 'BERSATU SEMULA';

  @override
  String get badgeLost => 'HILANG';

  @override
  String get badgeAdopted => 'DIAMBIL';

  @override
  String get pinnedOnMap => 'Ditanda pada peta';

  @override
  String get any => 'Mana-mana';

  @override
  String get reset => 'Set semula';

  @override
  String get showResults => 'Tunjuk hasil';

  @override
  String get filters => 'Penapis';

  @override
  String get distanceFromMe => 'Jarak dari saya';

  @override
  String get turnOnLocationToFilter =>
      'Hidupkan lokasi untuk menapis mengikut jarak';

  @override
  String get lastSeenWithin => 'Kali terakhir dilihat dalam';

  @override
  String get ageEstimated => 'Umur (anggaran)';

  @override
  String onlyFirstPhotosAdded(int count) {
    return 'Hanya $count foto pertama ditambah';
  }

  @override
  String get cannotOpenPhotos =>
      'Tidak dapat membuka foto. Sila benarkan akses dalam Tetapan.';

  @override
  String get cover => 'Muka depan';

  @override
  String get back => 'Kembali';

  @override
  String get mayHaveBeenRemoved => 'Ia mungkin telah dipadam.';

  @override
  String get cannotLoadPage => 'Tidak dapat memuatkan halaman ini';

  @override
  String get notProvided => 'Tidak diberikan.';

  @override
  String get chatNotSetUp =>
      'Sembang belum disediakan (peraturan Firestore belum diterbitkan).';

  @override
  String get cannotStartChat =>
      'Tidak dapat memulakan sembang. Sila cuba lagi.';

  @override
  String get cannotOpenMaps => 'Tidak dapat membuka Peta';

  @override
  String youveSeenPet(String name) {
    return 'Anda nampak $name?';
  }

  @override
  String sightingThanks(String owner) {
    return 'Terima kasih kerana membantu! Tunjukkan kepada $owner di mana anda melihatnya, kemudian sembang untuk berkongsi butiran.';
  }

  @override
  String get pinWhereISawIt => 'Tanda tempat saya nampak';

  @override
  String chatWithName(String name) {
    return 'Sembang dengan $name';
  }

  @override
  String get whereDidYouSeeIt => 'Di mana anda nampak ia?';

  @override
  String get moveMapWhereSawPet =>
      'Gerakkan peta untuk meletakkan pin di tempat anda nampak haiwan itu';

  @override
  String get shareThisSpot => 'Kongsi tempat ini';

  @override
  String isPetHome(String name) {
    return 'Adakah $name sudah pulang?';
  }

  @override
  String get reunitedConfirmMsg =>
      'Siaran akan ditanda sebagai Bersatu Semula dan dibuang daripada suapan dan peta.';

  @override
  String reunitedConfirmMsgChat(String name) {
    return 'Siaran akan ditanda sebagai Bersatu Semula dan $name akan menerima mesej terima kasih.';
  }

  @override
  String get reunited => 'Bersatu semula';

  @override
  String gladPetHome(String name) {
    return 'Gembira $name sudah pulang! 🎉';
  }

  @override
  String get deletePostTitle => 'Padam siaran?';

  @override
  String get deletePostMsg =>
      'Ini akan membuang siaran dan fotonya. Tindakan ini tidak boleh dibuat asal.';

  @override
  String get postDeleted => 'Siaran dipadam';

  @override
  String applyToAdoptName(String name) {
    return 'Mohon untuk mengambil $name?';
  }

  @override
  String applyToAdoptMsg(String poster) {
    return '$poster akan melihat permohonan anda dan sembang akan dibuka supaya anda boleh memperkenalkan diri dan mengatur lawatan.';
  }

  @override
  String get apply => 'Mohon';

  @override
  String get applicationSent => 'Permohonan dihantar';

  @override
  String approveName(String name) {
    return 'Luluskan $name?';
  }

  @override
  String approveAdopterMsg(String animal, String name) {
    return '$animal akan ditanda sebagai Diambil oleh $name. Pemohon lain akan ditolak.';
  }

  @override
  String get approve => 'Luluskan';

  @override
  String animalNewHome(String name) {
    return '$name ada rumah baharu! 🎉';
  }

  @override
  String whoIsAdopting(String name) {
    return 'Siapa yang mengambil $name?';
  }

  @override
  String get noApplicantsInApp => 'Belum ada sesiapa memohon dalam aplikasi.';

  @override
  String get adopterPickHint =>
      'Orang yang anda pilih akan diluluskan dan yang lain akan ditolak.';

  @override
  String appliedAgo(String ago) {
    return 'Memohon $ago';
  }

  @override
  String get justNowLower => 'sebentar tadi';

  @override
  String get someoneElse => 'Orang lain';

  @override
  String get adoptedOutsideApp => 'Diambil di luar aplikasi';

  @override
  String get deleteListingTitle => 'Padam senarai?';

  @override
  String get deleteAdoptionMsg =>
      'Ini akan membuang senarai, foto dan permohonannya. Tindakan ini tidak boleh dibuat asal.';

  @override
  String get listingDeleted => 'Senarai dipadam';

  @override
  String get badgeAvailable => 'TERSEDIA';

  @override
  String get community => 'Komuniti';

  @override
  String get myPosts => 'Siaran saya';

  @override
  String get lostAndFound => 'Hilang & Dijumpai';

  @override
  String get adoption => 'Anak angkat';

  @override
  String get cannotGetLocation =>
      'Tidak dapat mendapatkan lokasi anda. Adakah lokasi dihidupkan?';

  @override
  String get reportLost => 'Lapor hilang';

  @override
  String get filter => 'Tapis';

  @override
  String lostPetsCount(int count, String plus) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count$plus haiwan hilang',
    );
    return '$_temp0';
  }

  @override
  String withinDistance(String distance) {
    return 'dalam lingkungan $distance';
  }

  @override
  String seenInPeriod(String period) {
    return 'dilihat dalam $period';
  }

  @override
  String get map => 'Peta';

  @override
  String get locationOffNoDistance =>
      'Lokasi dimatikan, jadi jarak tidak ditunjukkan.';

  @override
  String get turnOn => 'Hidupkan';

  @override
  String get cannotLoadLostPets => 'Tidak dapat memuatkan haiwan hilang';

  @override
  String get noLostPetsMatch =>
      'Tiada haiwan hilang yang sepadan dengan penapis anda';

  @override
  String get noLostPetsNow => 'Tiada haiwan hilang buat masa ini';

  @override
  String get tryAnotherSpeciesDistance =>
      'Cuba spesies lain atau jarak yang lebih jauh.';

  @override
  String get noLostPetsGoodNews =>
      'Berita baik! Jika haiwan anda hilang, laporkan supaya jiran boleh membantu.';

  @override
  String get clearFilters => 'Kosongkan penapis';

  @override
  String get reportLostPet => 'Lapor haiwan hilang';

  @override
  String get myLocation => 'Lokasi saya';

  @override
  String get postAnimal => 'Siar haiwan';

  @override
  String get cannotLoadAnimals => 'Tidak dapat memuatkan haiwan';

  @override
  String get noAnimalsMatch => 'Tiada haiwan yang sepadan dengan penapis anda';

  @override
  String get noAnimalsWaiting => 'Tiada haiwan yang menunggu rumah';

  @override
  String get tryAnotherAgeGender =>
      'Cuba umur, jantina lain atau jarak yang lebih jauh.';

  @override
  String get foundStrayPostHere =>
      'Jumpa haiwan terbiar yang perlukan rumah? Siarkan di sini.';

  @override
  String get postAnAnimal => 'Siarkan haiwan';

  @override
  String animalsLookingForHome(int count, String plus) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count$plus haiwan mencari rumah',
    );
    return '$_temp0';
  }

  @override
  String get chooseLocation => 'Pilih lokasi';

  @override
  String get moveMapPinSpot =>
      'Gerakkan peta untuk meletakkan pin di tempat itu';

  @override
  String get useThisLocation => 'Guna lokasi ini';

  @override
  String get lostPets => 'Haiwan hilang';

  @override
  String lostPetsTab(int count) {
    return 'Haiwan hilang ($count)';
  }

  @override
  String adoptionTab(int count) {
    return 'Anak angkat ($count)';
  }

  @override
  String get cannotLoadYourPosts => 'Tidak dapat memuatkan siaran anda';

  @override
  String get noLostPetReported => 'Anda belum melaporkan haiwan hilang';

  @override
  String get noAnimalPosted => 'Anda belum menyiarkan haiwan';

  @override
  String get noApplicantsYet => 'Belum ada pemohon';

  @override
  String applicantsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pemohon',
    );
    return '$_temp0';
  }

  @override
  String get cannotConnectCheck =>
      'Tidak dapat menyambung ke pelayan. Sila semak sambungan anda.';

  @override
  String get somethingWentWrongRetry => 'Sesuatu tidak kena. Sila cuba lagi.';

  @override
  String get whereIsAnimal => 'Di mana haiwan itu?';

  @override
  String get whereIsAnimalHint =>
      'Letakkan pin berhampiran lokasi haiwan. Orang lain hanya melihat kawasannya.';

  @override
  String get setLocation => 'Tetapkan lokasi';

  @override
  String listedForAdoption(String name) {
    return '$name kini disenaraikan untuk anak angkat';
  }

  @override
  String get listingUpdated => 'Senarai dikemas kini';

  @override
  String get discardChangesTitle => 'Buang perubahan?';

  @override
  String get discardChangesMsg => 'Apa yang anda masukkan akan hilang.';

  @override
  String get discard => 'Buang';

  @override
  String get editListing => 'Sunting senarai';

  @override
  String get postForAdoption => 'Siar untuk anak angkat';

  @override
  String get photos => 'Foto';

  @override
  String get addAtLeastOnePhoto => 'Sila tambah sekurang-kurangnya 1 foto';

  @override
  String get adoptNameHint => 'Beri nama, cth. Biskut';

  @override
  String get enterName => 'Sila masukkan nama';

  @override
  String get chooseSpecies => 'Sila pilih spesies';

  @override
  String get optional => 'Pilihan';

  @override
  String get estimatedAge => 'Anggaran umur';

  @override
  String get ageNumberHint => 'cth. 2';

  @override
  String get enterAge => 'Sila masukkan umur';

  @override
  String get ageTooOld => 'Itu lebih daripada 30 tahun';

  @override
  String get months => 'Bulan';

  @override
  String get years => 'Tahun';

  @override
  String get ageGuessHint =>
      'Anggaran pun tidak mengapa. Haiwan terbiar jarang ada tarikh lahir yang diketahui.';

  @override
  String get health => 'Kesihatan';

  @override
  String get vaccinated => 'Sudah divaksin';

  @override
  String get neutered => 'Sudah dimandulkan';

  @override
  String get healthNotesHint =>
      'Nota kesihatan (pilihan), cth. sudah dinyahcacing, alahan kulit ringan';

  @override
  String get temperament => 'Perangai';

  @override
  String get pickAny => 'Pilih mana-mana';

  @override
  String get careNeeds => 'Keperluan penjagaan';

  @override
  String get careNeedsHint =>
      'cth. Makanan anak kucing 4 kali sehari, perlu duduk di dalam rumah';

  @override
  String get pinLocationOnMap => 'Sila tanda lokasi pada peta';

  @override
  String get areaShownHint =>
      'Kawasan yang ditunjukkan kepada orang lain (pilihan), cth. Bangsar, Kuala Lumpur';

  @override
  String get post => 'Siar';

  @override
  String get pinLocationOnMapAction => 'Tanda lokasi pada peta';

  @override
  String get change => 'Tukar';

  @override
  String get whereLastSeen => 'Di mana ia kali terakhir dilihat?';

  @override
  String get whereLastSeenHint =>
      'Gerakkan peta untuk meletakkan pin di tempat haiwan anda kali terakhir dilihat';

  @override
  String get setLastSeenSpot => 'Tetapkan tempat terakhir dilihat';

  @override
  String get lastSeenTime => 'Masa terakhir dilihat';

  @override
  String get lastSeenFuture =>
      'Masa terakhir dilihat tidak boleh pada masa hadapan';

  @override
  String lostPostedHope(String name) {
    return 'Disiarkan. Semoga $name cepat pulang!';
  }

  @override
  String get postUpdated => 'Siaran dikemas kini';

  @override
  String get editPost => 'Sunting siaran';

  @override
  String get lostPhotosHint =>
      'Foto yang jelas membantu orang mengenali haiwan anda. Ketik foto untuk menjadikannya muka depan.';

  @override
  String get petsName => 'Nama haiwan';

  @override
  String get lostNameHint => 'cth. Mochi';

  @override
  String get lostBreedHint => 'cth. Golden Retriever, kacukan';

  @override
  String get colour => 'Warna';

  @override
  String get colourHint => 'cth. Belang kelabu dengan kaki putih';

  @override
  String get describeColour => 'Sila terangkan warnanya';

  @override
  String get specialFeatures => 'Ciri-ciri istimewa';

  @override
  String get specialFeaturesHint =>
      'cth. Kolar merah, parut di telinga kiri, sangat pemalu';

  @override
  String get lastSeen => 'Kali terakhir dilihat';

  @override
  String get pinWhereLastSeen =>
      'Sila tanda tempat haiwan anda kali terakhir dilihat';

  @override
  String get landmarkHint =>
      'Mercu tanda (pilihan), cth. berhampiran taman permainan di Taman Tasik';

  @override
  String get lostAutoDeleteNote =>
      'Siaran yang tidak ditanda sebagai bersatu semula akan dipadam secara automatik selepas 60 hari.';

  @override
  String get pinSpotOnMap => 'Tanda tempat pada peta';

  @override
  String get postNotFound => 'Siaran tidak dijumpai';

  @override
  String get markAsAdopted => 'Tanda sebagai diambil';

  @override
  String adoptedFoundHomeThanks(String name) {
    return '$name telah menemui rumah. Terima kasih kerana membantu!';
  }

  @override
  String youreAdopting(String name) {
    return 'ANDA MENGAMBIL $name';
  }

  @override
  String posterApprovedYou(String poster) {
    return '$poster meluluskan anda. Selamat bersama kawan baharu anda!';
  }

  @override
  String get thePoster => 'Penyiar';

  @override
  String get thePosterLower => 'penyiar';

  @override
  String get adoptedBySomeoneElse => 'DIAMBIL OLEH ORANG LAIN';

  @override
  String get declinedThanks =>
      'Terima kasih kerana memohon. Haiwan lain masih memerlukan rumah!';

  @override
  String get applicationSentBanner => 'PERMOHONAN DIHANTAR';

  @override
  String chatPosterToArrange(String poster) {
    return 'Sembang dengan $poster untuk memperkenalkan diri dan mengatur lawatan.';
  }

  @override
  String alreadyFoundHome(String name) {
    return '$name sudah menemui rumah.';
  }

  @override
  String get ageIsEstimate => 'Umur ialah anggaran.';

  @override
  String distanceAway(String area, String distance) {
    return '$area · $distance jauhnya';
  }

  @override
  String get exactSpotInChat => 'Lokasi tepat dikongsi dalam sembang.';

  @override
  String get postedBy => 'Disiarkan oleh';

  @override
  String yesNoLabel(String label, String answer) {
    return '$label: $answer';
  }

  @override
  String get yes => 'Ya';

  @override
  String get no => 'Tidak';

  @override
  String get applicants => 'Pemohon';

  @override
  String applicantsWithCount(int count) {
    return 'Pemohon ($count)';
  }

  @override
  String get noOneAppliedYet =>
      'Belum ada sesiapa memohon. Mereka yang memohon akan bersembang dengan anda.';

  @override
  String approvedAdopting(String name) {
    return 'Diluluskan · mengambil $name';
  }

  @override
  String get declined => 'Ditolak';

  @override
  String get waitingForReply => 'Menunggu balasan anda';

  @override
  String get deleteListing => 'Padam senarai';

  @override
  String get adopted => 'Diambil';

  @override
  String get applyToAdopt => 'Mohon untuk mengambil';

  @override
  String get markAsReunited => 'Tanda sebagai bersatu semula';

  @override
  String youMarkedHome(String name) {
    return 'Anda menandakan $name sudah pulang. Terima kasih, komuniti!';
  }

  @override
  String backHomeThanks(String name) {
    return '$name sudah kembali ke rumah. Terima kasih kerana membantu!';
  }

  @override
  String get noneGiven => 'Tiada diberikan.';

  @override
  String get tapMapDirections => 'Ketik peta untuk arah.';

  @override
  String seenPetLetOwnerKnow(String name) {
    return 'Nampak haiwan ini? Beritahu $name dalam sembang.';
  }

  @override
  String autoDeleteIfNotReunited(String when) {
    return '$when jika tidak ditanda sebagai bersatu semula.';
  }

  @override
  String get deletePost => 'Padam siaran';

  @override
  String get iveSeenThisPet => 'Saya pernah nampak haiwan ini';

  @override
  String get savedToWishlist => 'Disimpan ke senarai hajat';

  @override
  String get removedFromWishlist => 'Dibuang daripada senarai hajat';

  @override
  String get thanksForRating => 'Terima kasih kerana menilai!';

  @override
  String get listingNotFound => 'Senarai tidak dijumpai';

  @override
  String get sellerMayHaveRemoved => 'Penjual mungkin telah membuangnya.';

  @override
  String get cannotLoadListing => 'Tidak dapat memuatkan senarai ini';

  @override
  String get markAsSold => 'Tanda sebagai dijual';

  @override
  String get conditionNew => 'Baharu';

  @override
  String get conditionUsed => 'Terpakai';

  @override
  String get description => 'Penerangan';

  @override
  String get noDescription => 'Tiada penerangan.';

  @override
  String get meetUpArea => 'Kawasan berjumpa';

  @override
  String get meetUpInChat =>
      'Pembeli dan penjual mengatur pertemuan atau penghantaran dalam sembang.';

  @override
  String get seller => 'Penjual';

  @override
  String nameYou(String name) {
    return '$name (anda)';
  }

  @override
  String get youMarkedSold =>
      'Anda telah menandakan barang ini sebagai dijual.';

  @override
  String get youBoughtItemDot => 'Anda telah membeli barang ini.';

  @override
  String get itemSold => 'Barang ini telah dijual.';

  @override
  String get badgeSold => 'DIJUAL';

  @override
  String get buyersRating => 'Penilaian pembeli  ';

  @override
  String get removeFromWishlist => 'Buang daripada senarai hajat';

  @override
  String get saveToWishlist => 'Simpan ke senarai hajat';

  @override
  String get rateSeller => 'Nilai penjual';

  @override
  String get sold => 'Dijual';

  @override
  String get chatWithSeller => 'Sembang dengan penjual';

  @override
  String onlyFirstPhotosAddedMax(int count, int max) {
    return 'Hanya $count foto pertama ditambah (maks $max)';
  }

  @override
  String get listingLive => 'Senarai anda kini aktif!';

  @override
  String get discardListingMsg =>
      'Perubahan anda pada senarai ini akan hilang.';

  @override
  String get sellAnItem => 'Jual barang';

  @override
  String get listingPhotosHint =>
      'Foto pertama ialah muka depan. Ketik foto untuk menjadikannya muka depan.';

  @override
  String get whatAreYouSelling => 'Apa yang anda jual?';

  @override
  String get atLeast3Chars => 'Sekurang-kurangnya 3 aksara';

  @override
  String get price => 'Harga';

  @override
  String get priceFreeHint => '0 = percuma';

  @override
  String get enterPrice => 'Sila masukkan harga';

  @override
  String get priceTooHigh => 'Harga terlalu tinggi';

  @override
  String get lowerPriceHint =>
      'Turunkan harga dan pembeli akan melihat harga lama dipangkah.';

  @override
  String get category => 'Kategori';

  @override
  String get chooseCategory => 'Sila pilih kategori';

  @override
  String get condition => 'Keadaan';

  @override
  String get listingDescHint =>
      'Saiz, jenama, berapa lama digunakan, sebarang kecacatan...';

  @override
  String get meetUpHint => 'cth. Sunway Pyramid, Subang Jaya';

  @override
  String get enterMeetUpArea => 'Sila masukkan kawasan berjumpa';

  @override
  String get publishListing => 'Terbitkan senarai';

  @override
  String get marketplace => 'Pasaran';

  @override
  String get search => 'Cari';

  @override
  String get more => 'Lagi';

  @override
  String get myListings => 'Senarai saya';

  @override
  String get wishlist => 'Senarai hajat';

  @override
  String get sell => 'Jual';

  @override
  String get cannotLoadMarketplace => 'Tidak dapat memuatkan pasaran';

  @override
  String get noListingsMatch =>
      'Tiada senarai yang sepadan dengan penapis anda';

  @override
  String get noListingsYet => 'Belum ada senarai';

  @override
  String get tryAnotherCategory => 'Cuba kategori lain atau kosongkan penapis.';

  @override
  String get beFirstToSell => 'Jadilah yang pertama menjual sesuatu!';

  @override
  String get searchMarketplace => 'Cari di Pasaran';

  @override
  String get searchFailed => 'Carian gagal';

  @override
  String get findPetItems => 'Cari barangan haiwan';

  @override
  String get searchExamples =>
      'Cuba \"katil kucing\", \"tali\" atau \"makanan anjing\".';

  @override
  String noResultsFor(String query) {
    return 'Tiada hasil untuk \"$query\"';
  }

  @override
  String get tryRemovingFilters => 'Cuba buang beberapa penapis.';

  @override
  String get tryDifferentWord => 'Cuba perkataan lain.';

  @override
  String get active => 'Aktif';

  @override
  String activeCount(int count) {
    return 'Aktif ($count)';
  }

  @override
  String soldCount(int count) {
    return 'Dijual ($count)';
  }

  @override
  String get cannotLoadListings => 'Tidak dapat memuatkan senarai anda';

  @override
  String get notSellingAnything => 'Anda tidak menjual apa-apa';

  @override
  String get notSellingHint =>
      'Barangan haiwan yang anda tidak perlukan lagi boleh membantu pemilik haiwan lain.';

  @override
  String get nothingSoldYet => 'Belum ada yang dijual';

  @override
  String get soldShowHere =>
      'Barang yang anda tanda sebagai dijual akan dipaparkan di sini.';

  @override
  String get cannotLoadWishlist => 'Tidak dapat memuatkan senarai hajat anda';

  @override
  String get wishlistEmpty => 'Senarai hajat anda kosong';

  @override
  String get wishlistEmptyHint =>
      'Ketik ikon hati pada senarai untuk menyimpannya di sini.';

  @override
  String get markedAsSold => 'Ditanda sebagai dijual';

  @override
  String markedAsSoldTo(String name) {
    return 'Ditanda sebagai dijual kepada $name';
  }

  @override
  String get theBuyer => 'pembeli';

  @override
  String get whoBoughtIt => 'Siapa yang membelinya?';

  @override
  String get noOneChattedItem =>
      'Belum ada sesiapa bersembang dengan anda tentang barang ini.';

  @override
  String get buyerPickHint =>
      'Pembeli yang anda pilih boleh menilai anda. Penilaian adalah pilihan bagi mereka.';

  @override
  String get buyer => 'Pembeli';

  @override
  String get soldOutsideApp => 'Dijual di luar aplikasi';

  @override
  String get free => 'PERCUMA';

  @override
  String shareListingText(String price, String title, String url) {
    return '$price · $title\nDitemui di Pasaran Smart Pet Care\n$url';
  }

  @override
  String get deleteListingMsg =>
      'Ini akan membuang senarai dan fotonya. Tindakan ini tidak boleh dibuat asal.';

  @override
  String get noRatingsYet => 'Belum ada penilaian';

  @override
  String ratingsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: ' ($count penilaian)',
    );
    return '$_temp0';
  }

  @override
  String get minMoreThanMax =>
      'Harga minimum tidak boleh melebihi harga maksimum';

  @override
  String get priceRange => 'Julat harga';

  @override
  String get min => 'Min';

  @override
  String get max => 'Maks';

  @override
  String get sortBy => 'Susun mengikut';

  @override
  String get newest => 'Terbaru';

  @override
  String get priceLowHigh => 'Harga: rendah ke tinggi';

  @override
  String get priceHighLow => 'Harga: tinggi ke rendah';

  @override
  String get ratePoor => 'Teruk';

  @override
  String get rateFair => 'Sederhana';

  @override
  String get rateGood => 'Baik';

  @override
  String get rateVeryGood => 'Sangat baik';

  @override
  String get rateExcellent => 'Cemerlang';

  @override
  String rateName(String name) {
    return 'Nilai $name';
  }

  @override
  String get howWasBuying =>
      'Bagaimana pengalaman membeli daripada penjual ini?';

  @override
  String get addCommentOptional => 'Tambah komen (pilihan)';

  @override
  String get submitRating => 'Hantar penilaian';

  @override
  String get qrListing1 => 'Hai, barang ini masih ada?';

  @override
  String get qrListing2 => 'Boleh runding harga?';

  @override
  String get qrListing3 => 'Di mana kita boleh berjumpa?';

  @override
  String get qrLost1 => 'Saya rasa saya nampak haiwan anda!';

  @override
  String get qrLost2 => 'Adakah haiwan anda masih hilang?';

  @override
  String get qrLost3 => 'Adakah ia datang bila dipanggil?';

  @override
  String get qrAdopt1 => 'Hai! Saya ingin mengambilnya sebagai anak angkat.';

  @override
  String get qrAdopt2 => 'Bolehkah saya melawat untuk berjumpa dengannya?';

  @override
  String get qrAdopt3 => 'Adakah ia mesra dengan kanak-kanak?';

  @override
  String get shareLocation => 'Kongsi lokasi';

  @override
  String get sendThisSpot => 'Hantar tempat ini';

  @override
  String get chatServerNotSetUp =>
      'Sembang belum disediakan pada pelayan (peraturan Firestore belum diterbitkan), jadi mesej tidak boleh dihantar.';

  @override
  String get chatServerUnreachable =>
      'Tidak dapat mencapai pelayan sembang. Semak sambungan internet anda.';

  @override
  String get messagesNotSent => 'Mesej tidak dapat dihantar. Sila cuba lagi.';

  @override
  String markSoldToTitle(String name) {
    return 'Tanda sebagai dijual kepada $name?';
  }

  @override
  String markSoldToMsg(String name) {
    return 'Senarai akan ditanda sebagai dijual dan $name boleh menilai anda.';
  }

  @override
  String get chatNotFound => 'Sembang tidak dijumpai';

  @override
  String get cannotOpenChat => 'Tidak dapat membuka sembang ini';

  @override
  String get checkConnectionRetry => 'Sila semak sambungan anda dan cuba lagi.';

  @override
  String get listingRemoved => 'Senarai ini telah dibuang';

  @override
  String get markSold => 'Tanda dijual';

  @override
  String get postRemoved => 'Siaran ini telah dibuang';

  @override
  String byName(String name) {
    return 'oleh $name';
  }

  @override
  String get byYou => 'oleh anda';

  @override
  String get youBoughtItem => 'Anda telah membeli barang ini';

  @override
  String rateNameOptional(String name) {
    return 'Nilai $name? Ini pilihan.';
  }

  @override
  String get notNow => 'Bukan sekarang';

  @override
  String get rate => 'Nilai';

  @override
  String get cannotLoadMessages => 'Tidak dapat memuatkan mesej';

  @override
  String get emptyChatListingHint =>
      'Aturkan pertemuan atau penghantaran bersama dalam sembang ini.';

  @override
  String get emptyChatLostHint =>
      'Kongsi di mana dan bila anda nampak haiwan itu. Ketik 📍 untuk menghantar tempat pada peta.';

  @override
  String emptyChatAdoptHint(String name) {
    return 'Perkenalkan diri dan aturkan lawatan untuk berjumpa $name.';
  }

  @override
  String get them => 'ia';

  @override
  String sayHiTo(String name) {
    return 'Sapa $name';
  }

  @override
  String get notSentTapRetry => 'Tidak dihantar · Ketik untuk cuba lagi';

  @override
  String get tapMapDirectionsShort => 'Ketik peta untuk arah';

  @override
  String sysYouSoldTo(String name) {
    return 'Anda menandakan barang ini sebagai dijual kepada $name.';
  }

  @override
  String sysSoldToYou(String name) {
    return '$name menandakan barang ini sebagai dijual kepada anda.';
  }

  @override
  String sysYouRated(String stars) {
    return 'Anda menilai penjual $stars';
  }

  @override
  String sysOtherRated(String name, String stars) {
    return '$name menilai penjual $stars';
  }

  @override
  String sysYouReunited(String name) {
    return 'Anda menandakan $name sebagai bersatu semula. 🎉';
  }

  @override
  String get yourPet => 'haiwan anda';

  @override
  String get thePet => 'Haiwan itu';

  @override
  String sysPetHomeThanks(String pet, String name) {
    return '$pet sudah pulang! $name berterima kasih atas bantuan anda. 🎉';
  }

  @override
  String sysYouApproved(String name, String pet) {
    return 'Anda meluluskan $name untuk mengambil $pet. 🎉';
  }

  @override
  String sysApprovedYou(String name, String pet) {
    return '$name meluluskan anda untuk mengambil $pet! 🎉';
  }

  @override
  String get messageHint => 'Mesej';

  @override
  String get messages => 'Mesej';

  @override
  String get cannotLoadYourMessages => 'Tidak dapat memuatkan mesej anda';

  @override
  String get chatNotSetUpConsole =>
      'Sembang belum disediakan. Terbitkan peraturan Firestore dalam konsol Firebase.';

  @override
  String get noMessagesYet => 'Belum ada mesej';

  @override
  String get noMessagesHint =>
      'Sembang dengan penjual, pembeli dan penjaga haiwan akan dipaparkan di sini.';

  @override
  String get deleteConversationTitle => 'Padam perbualan?';

  @override
  String deleteConversationMsg(String name) {
    return 'Ia hanya akan dibuang daripada mesej anda. $name masih mempunyai keseluruhan perbualan.';
  }

  @override
  String youPrefix(String text) {
    return 'Anda: $text';
  }

  @override
  String get pleaseSignIn => 'Sila log masuk';

  @override
  String get cannotLoadNotifications => 'Tidak dapat memuatkan pemberitahuan';

  @override
  String get noNotificationsYet => 'Belum ada pemberitahuan';

  @override
  String get noNotificationsHint =>
      'Apabila seseorang memohon untuk mengambil haiwan anda, anda akan melihatnya di sini.';

  @override
  String get readAll => 'Baca semua';

  @override
  String get newChat => 'Sembang baharu';

  @override
  String get chatHistory => 'Sejarah sembang';

  @override
  String get conversationRenamed => 'Perbualan dinamakan semula';

  @override
  String get thisConversation => 'Perbualan ini';

  @override
  String deleteBotConversationMsg(String title) {
    return '\"$title\" dan semua mesejnya akan dipadam. Tindakan ini tidak boleh dibuat asal.';
  }

  @override
  String get conversationDeleted => 'Perbualan dipadam';

  @override
  String get couldNotDelete => 'Tidak dapat memadam. Sila cuba lagi';

  @override
  String get noConversationsYet =>
      'Belum ada perbualan.\nTanya PetBot soalan untuk memulakannya.';

  @override
  String get renameChat => 'Namakan semula sembang';

  @override
  String get chatName => 'Nama sembang';

  @override
  String get importantNotice => 'Notis Penting: ';

  @override
  String get aiDisclaimer =>
      'Pembantu AI ini memberikan maklumat dan cadangan penjagaan haiwan secara umum. Ia bukan pengganti doktor haiwan.';

  @override
  String get savedAnswer => 'Jawapan tersimpan';

  @override
  String get notSent => 'Tidak dihantar';

  @override
  String get botGreeting =>
      'Bagaimana saya boleh membantu haiwan anda hari ini?';

  @override
  String get botGreetingSub =>
      'Dapatkan tip tentang pemakanan, dandanan, latihan dan penjagaan harian.';

  @override
  String get suggestedQuestions => 'Soalan dicadangkan';

  @override
  String get askAboutPetCare => 'Tanya tentang penjagaan haiwan...';

  @override
  String aiQuestionsLeft(int remaining, int limit) {
    return '$remaining daripada $limit soalan AI tinggal hari ini · soalan dicadangkan adalah percuma';
  }

  @override
  String get conversation => 'Perbualan';

  @override
  String get rename => 'Namakan semula';

  @override
  String get aiUnavailable =>
      'Maaf, pembantu AI tidak tersedia buat sementara waktu. Sila cuba lagi nanti.';

  @override
  String get cannotConnectCheckRetry =>
      'Tidak dapat menyambung ke pelayan. Sila semak sambungan anda dan cuba lagi.';

  @override
  String get couldNotRename => 'Tidak dapat menamakan semula. Sila cuba lagi';

  @override
  String get cancelBookingTitle => 'Batalkan tempahan ini?';

  @override
  String get cancelSitterMsg =>
      'Penjaga akan dimaklumkan. Tindakan ini tidak boleh dibuat asal.';

  @override
  String cancelPlaceMsg(String place) {
    return 'Peringatannya juga akan dibuang. Ingat untuk menelefon $place untuk membatalkan.';
  }

  @override
  String get reasonOptional => 'Sebab (pilihan)';

  @override
  String get cancelBooking => 'Batalkan tempahan';

  @override
  String get rejectRequestTitle => 'Tolak permintaan ini?';

  @override
  String get ownerWillBeTold => 'Pemilik akan dimaklumkan.';

  @override
  String get reject => 'Tolak';

  @override
  String get markCompletedTitle => 'Tanda sebagai selesai?';

  @override
  String get ownerCanReview =>
      'Pemilik kemudian boleh menilai dan mengulas anda.';

  @override
  String get complete => 'Selesai';

  @override
  String rateSitterTitle(String name) {
    return 'Nilai $name';
  }

  @override
  String get yourSitter => 'penjaga anda';

  @override
  String get howDidItGo => 'Bagaimana pengalaman anda? (pilihan)';

  @override
  String get submitReview => 'Hantar ulasan';

  @override
  String get chatUnavailableBooking =>
      'Sembang tidak tersedia untuk tempahan ini';

  @override
  String get cannotOpenChatRetry =>
      'Tidak dapat membuka sembang. Sila cuba lagi';

  @override
  String get noPhoneNumber => 'Tiada nombor telefon';

  @override
  String get cannotOpenPhone => 'Tidak dapat membuka aplikasi telefon';

  @override
  String get cannotOpenMapsApp => 'Tidak dapat membuka peta';

  @override
  String get cannotOpenBrowser => 'Tidak dapat membuka pelayar';

  @override
  String get bookingCancelled => 'Tempahan dibatalkan';

  @override
  String get bookingAccepted => 'Tempahan diterima';

  @override
  String get bookingRejected => 'Permintaan ditolak';

  @override
  String get bookingCompleted => 'Ditanda sebagai selesai';

  @override
  String get reviewSubmitted => 'Terima kasih atas ulasan anda!';

  @override
  String get vets => 'Doktor haiwan';

  @override
  String get findAClinic => 'Cari klinik';

  @override
  String get sitters => 'Penjaga';

  @override
  String get bookASitter => 'Tempah penjaga';

  @override
  String get hotels => 'Hotel';

  @override
  String get petBoarding => 'Penginapan haiwan';

  @override
  String get sitterMode => 'Mod penjaga';

  @override
  String get yourBookingRequests => 'Permintaan tempahan anda';

  @override
  String newRequestsWaiting(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count permintaan baharu menunggu',
    );
    return '$_temp0';
  }

  @override
  String get allTypes => 'Semua jenis';

  @override
  String fromPrice(String price) {
    return 'dari $price';
  }

  @override
  String get verified => '✓ Disahkan';

  @override
  String get noAddress => 'Tiada alamat';

  @override
  String get myBookings => 'Tempahan Saya';

  @override
  String get bookings => 'Tempahan';

  @override
  String noBookingsInTab(String tab) {
    return 'Tiada tempahan $tab';
  }

  @override
  String get noUpcomingBookingsHint =>
      'Cari doktor haiwan, tempah penjaga atau hotel haiwan di atas.';

  @override
  String get theyWillShowHere => 'Ia akan dipaparkan di sini.';

  @override
  String get didYouBookAppointment => 'Adakah anda membuat temujanji?';

  @override
  String get didYouBookStay => 'Adakah anda menempah penginapan?';

  @override
  String saveBookingPrompt(String place) {
    return 'Di $place? Simpan tarikh dan masa di sini. Kami akan mengingatkan anda dan menyimpannya dalam Tempahan Saya.';
  }

  @override
  String get yesSaveIt => 'Ya, simpan';

  @override
  String get vetClinics => 'Klinik haiwan';

  @override
  String get petHotels => 'Hotel haiwan';

  @override
  String get locationOffKL =>
      'Lokasi dimatikan, jadi ini sekitar Kuala Lumpur. Seret peta dan ketik Cari kawasan ini.';

  @override
  String withinKm(int km) {
    return 'Dalam $km km';
  }

  @override
  String get searchingMap => 'Mencari di peta...';

  @override
  String get searchThisArea => 'Cari kawasan ini';

  @override
  String get nothingFoundHere =>
      'Tiada apa-apa dijumpai di sini. Cuba jarak yang lebih jauh atau senarai.';

  @override
  String get searchingMapSlow =>
      'Mencari di peta... carian pertama bagi sesuatu kawasan boleh mengambil masa sehingga seminit.';

  @override
  String get nothingFoundNearby => 'Tiada apa-apa dijumpai berdekatan';

  @override
  String get notEveryPlaceListed =>
      'Tidak semua tempat mungkin disenaraikan. Cuba jarak yang lebih jauh atau Google Maps di bawah.';

  @override
  String get notOnTheList => 'Tiada dalam senarai?';

  @override
  String get chooseService => 'Pilih perkhidmatan';

  @override
  String get pickStartFuture => 'Pilih masa mula pada masa hadapan';

  @override
  String get endAfterStart => 'Masa tamat mesti selepas masa mula';

  @override
  String get bookingMax60Days => 'Tempahan boleh paling lama 60 hari';

  @override
  String get bookingRequestSent => 'Permintaan tempahan dihantar';

  @override
  String bookName(String name) {
    return 'Tempah $name';
  }

  @override
  String get sitterLower => 'penjaga';

  @override
  String get service => 'Perkhidmatan';

  @override
  String get specialInstructionsOptional => 'Arahan khas (pilihan)';

  @override
  String get specialInstructionsHint =>
      'Jumlah makanan, tabiat, di mana tali diletakkan...';

  @override
  String get emergencyContactOptional => 'Hubungan kecemasan (pilihan)';

  @override
  String get emergencyContactHint => 'Nama dan telefon, cth. Ali 012-345 6789';

  @override
  String get paySitterDirectly =>
      'Bayar terus kepada penjaga. Penjaga akan mengesahkan permintaan terlebih dahulu.';

  @override
  String get sendBookingRequest => 'Hantar permintaan tempahan';

  @override
  String get addPetFirstShort => 'Tambah haiwan dahulu.';

  @override
  String get thisSitter => 'Penjaga ini';

  @override
  String sitterDoesntTakeCare(String sitter, String pets, String species) {
    return '$sitter tidak menjaga $pets ($species).';
  }

  @override
  String get starts => 'Mula';

  @override
  String get oneVisitADay =>
      'Satu lawatan sehari pada masa mula, sehingga tarikh tamat.';

  @override
  String get purposeCheckup => 'Pemeriksaan';

  @override
  String get purposeSurgery => 'Pembedahan';

  @override
  String get purposeDental => 'Pergigian';

  @override
  String get enterClinicName => 'Masukkan nama klinik';

  @override
  String get enterHotelName => 'Masukkan nama hotel';

  @override
  String get checkoutAfterCheckin => 'Daftar keluar mesti selepas daftar masuk';

  @override
  String get enterValidPrice => 'Masukkan harga yang sah';

  @override
  String get bookingSaved => 'Tempahan disimpan';

  @override
  String get saveAppointment => 'Simpan temujanji';

  @override
  String get saveHotelStay => 'Simpan penginapan hotel';

  @override
  String get clinic => 'Klinik';

  @override
  String get clinicName => 'Nama klinik';

  @override
  String get hotelName => 'Nama hotel';

  @override
  String get addressOptional => 'Alamat (pilihan)';

  @override
  String get whatIsItFor => 'Untuk apa?';

  @override
  String get purposeOtherHint => 'cth. Susulan alahan kulit';

  @override
  String get priceOptional => 'Harga (pilihan)';

  @override
  String get priceQuotedOptional => 'Harga sebut harga (pilihan)';

  @override
  String get priceHint => 'cth. 80';

  @override
  String get diet => 'Diet';

  @override
  String get dietHint => 'cth. 1 cawan makanan kering dua kali sehari';

  @override
  String get medicationHint => 'cth. Pil cacing jantung pada hari Ahad';

  @override
  String get careInstructionsOptional => 'Arahan penjagaan (pilihan)';

  @override
  String get hotelNotesHint => 'Bukti vaksinasi, tabiat, mainan...';

  @override
  String get remindAppointment => 'Ingatkan saya tentang temujanji';

  @override
  String get remindCheckin => 'Ingatkan saya tentang daftar masuk';

  @override
  String get saveBooking => 'Simpan tempahan';

  @override
  String get appointment => 'Temujanji';

  @override
  String get checkIn => 'Daftar masuk';

  @override
  String get checkOut => 'Daftar keluar';

  @override
  String nightsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count malam',
    );
    return '$_temp0';
  }

  @override
  String get review => 'Ulasan';

  @override
  String get status => 'Status';

  @override
  String typeBooking(String type) {
    return 'Tempahan $type';
  }

  @override
  String bookedBy(String name) {
    return 'Ditempah oleh $name';
  }

  @override
  String reasonText(String reason) {
    return 'Sebab: $reason';
  }

  @override
  String get checkInOut => 'Daftar masuk → daftar keluar';

  @override
  String get pets => 'Haiwan';

  @override
  String get priceYouEntered => 'Harga (yang anda masukkan)';

  @override
  String get specialInstructions => 'Arahan khas';

  @override
  String get emergencyContact => 'Hubungan kecemasan';

  @override
  String get owner => 'Pemilik';

  @override
  String get place => 'Tempat';

  @override
  String get address => 'Alamat';

  @override
  String get contact => 'Hubungi';

  @override
  String get directions => 'Arah';

  @override
  String get accept => 'Terima';

  @override
  String get markAsCompleted => 'Tanda sebagai selesai';

  @override
  String get rateAndReview => 'Nilai & ulas';

  @override
  String get cannotCancelUnder24h =>
      'Kurang daripada 24 jam lagi, jadi ia tidak boleh dibatalkan dalam aplikasi. Sembang atau telefon penjaga.';

  @override
  String get waitingSitterAccept =>
      'Menunggu penjaga menerima. Anda akan menerima pemberitahuan.';

  @override
  String get canCompleteOnceStarts =>
      'Anda boleh menandakannya sebagai selesai sebaik sahaja tempahan bermula.';

  @override
  String get sitterNotFound => 'Penjaga tidak dijumpai';

  @override
  String get about => 'Tentang';

  @override
  String get services => 'Perkhidmatan';

  @override
  String reviewsCount(int count) {
    return 'Ulasan ($count)';
  }

  @override
  String get noReviewsYet => 'Belum ada ulasan';

  @override
  String get serviceArea => 'Kawasan perkhidmatan';

  @override
  String distanceAwayShort(String distance) {
    return '$distance jauhnya';
  }

  @override
  String get experience => 'Pengalaman';

  @override
  String yearsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tahun',
    );
    return '$_temp0';
  }

  @override
  String get takesCareOf => 'Menjaga';

  @override
  String get thisIsYourProfile => 'Ini profil anda';

  @override
  String get noSittersFound => 'Tiada penjaga dijumpai';

  @override
  String get tryAnotherArea => 'Cuba kawasan lain atau kurangkan penapis.';

  @override
  String get petSitters => 'Penjaga haiwan';

  @override
  String get sitterSearchHint => 'Kawasan atau nama, cth. Bangsar';

  @override
  String get clear => 'Kosongkan';

  @override
  String get animal => 'Haiwan';

  @override
  String get priceAnyService => 'Harga (sebarang perkhidmatan)';

  @override
  String priceForService(String service) {
    return 'Harga ($service)';
  }

  @override
  String upToPrice(String price) {
    return 'Sehingga $price';
  }

  @override
  String get rating => 'Penilaian';

  @override
  String get showSitters => 'Tunjuk penjaga';

  @override
  String get requests => 'Permintaan';

  @override
  String get past => 'Lepas';

  @override
  String tabWithCount(String label, int count) {
    return '$label ($count)';
  }

  @override
  String get noNewRequests => 'Tiada permintaan baharu';

  @override
  String get noPastBookings => 'Tiada tempahan lepas';

  @override
  String get ownerRequestsShowHere =>
      'Permintaan tempahan pemilik akan dipaparkan di sini.';

  @override
  String get acceptedShowHere =>
      'Tempahan yang diterima akan dipaparkan di sini.';

  @override
  String get sitterModeTitle => 'Mod Penjaga';

  @override
  String get planPrice => 'RM19.90 / bulan';

  @override
  String get bioRequired =>
      'Ceritakan sedikit tentang diri anda kepada pemilik';

  @override
  String get enterYearsExperience => 'Masukkan tahun pengalaman anda';

  @override
  String get max60Years => 'Mesti 60 tahun atau kurang';

  @override
  String get enterAreaCover => 'Masukkan kawasan yang anda liputi';

  @override
  String get chooseOneAnimal => 'Pilih sekurang-kurangnya satu haiwan';

  @override
  String get pinYourLocationMap => 'Tanda lokasi anda pada peta';

  @override
  String get chooseOneService => 'Pilih sekurang-kurangnya satu perkhidmatan';

  @override
  String get enterAPrice => 'Masukkan harga';

  @override
  String get whereBased => 'Di mana anda berpangkalan?';

  @override
  String get ownersNearbyFirst => 'Pemilik berdekatan akan melihat anda dahulu';

  @override
  String get profileSaved => 'Profil disimpan';

  @override
  String get cannotOpenPayment => 'Tidak dapat membuka halaman pembayaran';

  @override
  String get nowPetSitter => 'Anda kini penjaga haiwan!';

  @override
  String get cancelSubscriptionTitle => 'Batalkan langganan?';

  @override
  String get stayListedPeriod =>
      'Anda akan kekal disenaraikan sehingga akhir tempoh yang anda bayar.';

  @override
  String stayListedUntil(String date) {
    return 'Anda akan kekal disenaraikan sehingga $date. Selepas itu pemilik tidak dapat mencari atau menempah anda, tetapi anda boleh menyelesaikan tempahan yang diterima.';
  }

  @override
  String get cancelSubscription => 'Batalkan langganan';

  @override
  String get subscriptionCancelled => 'Langganan dibatalkan';

  @override
  String continueToPayment(String price) {
    return 'Teruskan ke pembayaran · $price';
  }

  @override
  String get sitterSubscription => 'Langganan penjaga';

  @override
  String subCancelledMsg(String date) {
    return 'Anda kekal disenaraikan sehingga $date. Selepas itu pemilik tidak dapat mencari atau menempah anda.';
  }

  @override
  String subActive(String price) {
    return 'Aktif · $price';
  }

  @override
  String subActiveMsg(String date) {
    return 'Pemilik boleh mencari dan menempah anda. Diperbaharui pada $date.';
  }

  @override
  String get paymentFailed => 'Pembayaran gagal';

  @override
  String get paymentFailedMsg =>
      'Anda tersembunyi daripada pemilik. Bayar semula untuk mendapat tempahan baharu. Anda masih boleh menyelesaikan tempahan yang diterima.';

  @override
  String get subscriptionEnded => 'Langganan tamat';

  @override
  String get subscriptionEndedMsg =>
      'Anda tersembunyi daripada pemilik. Langgan semula untuk mendapat tempahan baharu. Anda masih boleh menyelesaikan tempahan yang diterima.';

  @override
  String get subscribeIntro =>
      'Isi profil anda, kemudian bayar untuk mula menerima tempahan serta-merta. Batal bila-bila masa.';

  @override
  String get aboutYou => 'Tentang anda';

  @override
  String get aboutYouHint =>
      'Pengalaman anda dengan haiwan, rumah anda, cara anda menjaga mereka';

  @override
  String get yearsOfExperience => 'Tahun pengalaman';

  @override
  String get yearsHint => 'cth. 3';

  @override
  String get animalsYouLookAfter => 'Haiwan yang anda jaga';

  @override
  String get areaYouCover => 'Kawasan yang anda liputi';

  @override
  String get areaCoverHint => 'cth. Petaling Jaya, Subang';

  @override
  String get pinYourLocation => 'Tanda lokasi anda';

  @override
  String get locationPinned => 'Lokasi ditanda';

  @override
  String get servicesYouOffer => 'Perkhidmatan yang anda tawarkan';

  @override
  String servicePriceLabel(String service, String unit) {
    return 'Harga $service (RM setiap $unit)';
  }

  @override
  String get servicePriceHint => 'cth. 30';

  @override
  String get subscriptionWillRenew => 'Langganan anda akan terus diperbaharui';

  @override
  String get keepSubscription => 'Kekalkan langganan saya';
}
