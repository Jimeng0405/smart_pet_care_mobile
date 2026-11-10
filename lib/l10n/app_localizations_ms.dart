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
}
