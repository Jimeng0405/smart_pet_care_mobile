// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Smart Pet Care';

  @override
  String get tryAgain => 'Try again';

  @override
  String get maintenanceTitle => 'Under maintenance';

  @override
  String get maintenanceMessage =>
      'Smart Pet Care is under maintenance. Please try again later.';

  @override
  String get pullDownToRefresh => 'Pull down to refresh';

  @override
  String get sectionOffTitle => 'Temporarily unavailable';

  @override
  String get sectionOffMessage =>
      'This section is turned off for now. Please try again later.';

  @override
  String get ok => 'OK';

  @override
  String get cancel => 'Cancel';

  @override
  String get done => 'Done';

  @override
  String get save => 'Save';

  @override
  String get edit => 'Edit';

  @override
  String get details => 'Details';

  @override
  String get delete => 'Delete';

  @override
  String get continueLabel => 'Continue';

  @override
  String get comingSoon => 'Coming soon';

  @override
  String notAvailableYet(String feature) {
    return '$feature is not available yet.';
  }

  @override
  String get somethingWentWrong => 'Something went wrong';

  @override
  String get cannotConnect =>
      'Could not connect to the server. Please try again';

  @override
  String get noInternet => 'No internet connection. Please try again';

  @override
  String get tooManyRequests => 'Too many requests. Please try again later';

  @override
  String get email => 'Email';

  @override
  String get emailHint => 'Enter your email address';

  @override
  String get emailEmpty => 'Your email is empty';

  @override
  String get emailInvalid => 'Please enter a valid email address';

  @override
  String get password => 'Password';

  @override
  String get passwordHint => 'Enter your password';

  @override
  String get passwordEmpty => 'Your password is empty';

  @override
  String get welcomeTitle1 => 'Welcome to Smart Pet Care';

  @override
  String get welcomeSubtitle1 =>
      'Everything your pet needs, all in one place. Let\'s give them the best care together';

  @override
  String get welcomeTitle2 => 'Trusted Vet Care';

  @override
  String get welcomeSubtitle2 =>
      'Find nearby vets, book appointments and keep track of your pet\'s health records';

  @override
  String get welcomeTitle3 => 'Pet Marketplace';

  @override
  String get welcomeSubtitle3 =>
      'Shop food, toys and supplies for your pet anytime, anywhere';

  @override
  String get next => 'Next';

  @override
  String get getStarted => 'Get started';

  @override
  String get login => 'Login';

  @override
  String get register => 'Register';

  @override
  String get otherSignInOptions => 'Or choose another sign-in option';

  @override
  String get forgotPasswordLink => 'Forgot Password?';

  @override
  String get incorrectEmailOrPassword => 'Incorrect Email or Password';

  @override
  String verificationEmailResent(String email) {
    return 'A new verification email has been sent to $email';
  }

  @override
  String get mustVerifyEmail => 'You must verify your email address first';

  @override
  String get couldNotSendEmail => 'Could not send the email. Please try again';

  @override
  String resetLinkSent(String email) {
    return 'If an account exists for $email, a reset link has been sent';
  }

  @override
  String get googleLoginFailed => 'Google login failed. Please try again';

  @override
  String get emailUsedByOtherMethod =>
      'This email is already registered with another method';

  @override
  String get forgotPasswordTitle => 'Forgot password?';

  @override
  String get forgotPasswordBody =>
      'Enter your email and we\'ll send you a reset password link.';

  @override
  String get sendResetLink => 'Send reset link';

  @override
  String get backToLogin => 'Back to login';

  @override
  String get verifyEmailTitle => 'Verify your email';

  @override
  String get verifyEmailBody =>
      'Please open the verification email we sent you and confirm your account before signing in.';

  @override
  String get resendEmail => 'Resend email';

  @override
  String get registerSubtitle => 'Enter your details below & free sign up';

  @override
  String get username => 'Username';

  @override
  String get usernameHint => 'Enter your user name';

  @override
  String get confirmPassword => 'Confirm your password';

  @override
  String get nameEmpty => 'Your name is empty';

  @override
  String get nameTooShort => 'Your name is too short';

  @override
  String get passwordRule =>
      'Password must be at least 8 characters with a letter and a number';

  @override
  String get passwordMismatch => 'Your password did not match';

  @override
  String get registerEmailSent =>
      'An email has been sent to verify your account. Please open that email and confirm your identity';

  @override
  String get emailAlreadyUsed =>
      'This email address has already been registered';

  @override
  String get emailBadlyFormatted => 'This email address is badly formatted';

  @override
  String get passwordTooWeak => 'Your password is too weak';

  @override
  String get registerFailed => 'Register failed. Please try again';

  @override
  String get phoneLogin => 'Phone Login';

  @override
  String codeSentTo(String phone) {
    return 'Enter the 6 digit code sent to $phone';
  }

  @override
  String get weWillSendCode => 'We will send a verification code to your phone';

  @override
  String get verificationCode => 'Verification Code';

  @override
  String get codeHint => 'Enter the 6 digit code';

  @override
  String get phoneNumber => 'Phone Number';

  @override
  String get phoneHint => 'Enter your mobile number';

  @override
  String get changeNumber => 'Change number';

  @override
  String get resendCode => 'Resend code';

  @override
  String get verify => 'Verify';

  @override
  String get sendCode => 'Send Code';

  @override
  String get mobileEmpty => 'Your mobile number is empty';

  @override
  String get mobileInvalid => 'Please enter a valid mobile number';

  @override
  String get phoneInvalid => 'This phone number is invalid';

  @override
  String get tooManyAttempts => 'Too many attempts. Please try again later';

  @override
  String get sendCodeFailed => 'Failed to send the code. Please try again';

  @override
  String codeSentToast(String phone) {
    return 'A verification code has been sent to $phone';
  }

  @override
  String get enterSixDigitCode => 'Please enter the 6 digit code';

  @override
  String get codeIncorrect => 'The verification code is incorrect';

  @override
  String get codeExpired => 'The code has expired. Please resend the code';

  @override
  String get phoneLoginFailed => 'Phone login failed. Please try again';

  @override
  String get permissionsTitle => 'Permissions';

  @override
  String get permissionsIntro =>
      'Smart Pet Care needs a few permissions to work at its best:';

  @override
  String get notifications => 'Notifications';

  @override
  String get notificationsPermissionDesc =>
      'Get reminders for feeding, vaccinations and vet appointments';

  @override
  String get location => 'Location';

  @override
  String get locationPermissionDesc =>
      'Find nearby vets, clinics and pet shops';

  @override
  String get changeAnytime => 'You can change this anytime in Settings.';

  @override
  String get tabHome => 'Home';

  @override
  String get tabSearch => 'Search';

  @override
  String get tabPlay => 'Play';

  @override
  String get tabMessage => 'Message';

  @override
  String get tabBookings => 'Bookings';

  @override
  String get tabCommunity => 'Community';

  @override
  String get tabPetBot => 'PetBot';

  @override
  String get tabMarket => 'Market';

  @override
  String get tabProfile => 'Profile';

  @override
  String helloName(String name) {
    return 'Hello, $name';
  }

  @override
  String get hello => 'Hello';

  @override
  String get addShort => 'Add';

  @override
  String get noPetsYet => 'No pets yet';

  @override
  String get addFirstPet => 'Add your first pet to see their daily tasks here.';

  @override
  String get addPet => 'Add Pet';

  @override
  String get addReminder => 'Add reminder';

  @override
  String get myReminders => 'My reminders';

  @override
  String get seeAll => 'See all';

  @override
  String seeAllCount(int count) {
    return 'See all ($count)';
  }

  @override
  String get noUpcomingRemindersHome =>
      'No upcoming reminders. Tap Add reminder to create one.';

  @override
  String get nothingDueToday => 'Nothing due today';

  @override
  String get todaysTasks => 'Today\'s tasks';

  @override
  String get allDone => 'All done';

  @override
  String leftCount(int count) {
    return '$count left';
  }

  @override
  String get overdue => 'Overdue';

  @override
  String get skipped => 'Skipped';

  @override
  String get moved => 'Moved';

  @override
  String get noUpcomingAppointments => 'No upcoming appointments';

  @override
  String get upcomingAppointments => 'Upcoming appointments';

  @override
  String get taskUpdateFailed => 'Could not update the task. Please try again';

  @override
  String get chat => 'Chat';

  @override
  String get ageUnknown => 'Age unknown';

  @override
  String ageDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count days',
      one: '1 day',
    );
    return '$_temp0';
  }

  @override
  String ageMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count mos',
      one: '1 mo',
    );
    return '$_temp0';
  }

  @override
  String ageYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count yrs',
      one: '1 yr',
    );
    return '$_temp0';
  }

  @override
  String get today => 'Today';

  @override
  String get tomorrow => 'Tomorrow';

  @override
  String get yesterday => 'Yesterday';

  @override
  String get reminders => 'Reminders';

  @override
  String get history => 'History';

  @override
  String get addPetFirst => 'Add a pet first to set reminders for it.';

  @override
  String get noUpcomingReminders => 'No upcoming reminders';

  @override
  String get tapAddReminder => 'Tap Add reminder to create one.';

  @override
  String get nothingDueOnDay => 'Nothing due on this day';

  @override
  String get completed => 'Completed';

  @override
  String get deleted => 'Deleted';

  @override
  String get noDeleted7Days => 'No reminders deleted in the last 7 days';

  @override
  String get remove => 'Remove';

  @override
  String get removedFromHistory => 'Removed from history';

  @override
  String get noCompleted7Days => 'Nothing completed in the last 7 days';

  @override
  String doneAt(String when) {
    return 'Done $when';
  }

  @override
  String skippedAt(String when) {
    return 'Skipped $when';
  }

  @override
  String deletedAt(String when) {
    return 'Deleted $when';
  }

  @override
  String get addReminderTitle => 'Add Reminder';

  @override
  String get type => 'Type';

  @override
  String get title => 'Title';

  @override
  String get portion => 'Portion';

  @override
  String get portionHint => 'e.g. 1 cup dry food';

  @override
  String get dose => 'Dose';

  @override
  String get doseHint => 'e.g. 1 tablet with food, as the vet said';

  @override
  String get locationOptional => 'Location (optional)';

  @override
  String get locationHint => 'Clinic or address';

  @override
  String get notesOptional => 'Notes (optional)';

  @override
  String get notesHint => 'Anything to remember';

  @override
  String get saveChanges => 'Save changes';

  @override
  String get deleteReminder => 'Delete reminder';

  @override
  String get allPets => 'All pets';

  @override
  String get pet => 'Pet';

  @override
  String get forWhichPets => 'For which pets?';

  @override
  String get when => 'When';

  @override
  String get startsOn => 'Starts on';

  @override
  String get repeat => 'Repeat';

  @override
  String get onTheseDays => 'On these days';

  @override
  String get everyHowManyDays => 'Every how many days?';

  @override
  String get days => 'days';

  @override
  String get ends => 'Ends';

  @override
  String get never => 'Never';

  @override
  String endsOn(String date) {
    return 'On $date';
  }

  @override
  String get hintBreakfast => 'e.g. Breakfast';

  @override
  String get hintHeartworm => 'e.g. Heartworm pill';

  @override
  String get hintRabies => 'e.g. Rabies booster';

  @override
  String get hintDeworming => 'e.g. Deworming tablet';

  @override
  String get hintEveningWalk => 'e.g. Evening walk';

  @override
  String get hintCheckup => 'e.g. Annual checkup';

  @override
  String hintGeneric(String example) {
    return 'e.g. $example';
  }

  @override
  String get list => 'List';

  @override
  String get calendar => 'Calendar';

  @override
  String get time => 'Time';

  @override
  String get nothingComingUp => 'Nothing coming up';

  @override
  String nextAt(String when) {
    return 'Next · $when';
  }

  @override
  String overdueAt(String when) {
    return 'Overdue · $when';
  }

  @override
  String get typeFeeding => 'Feeding';

  @override
  String get typeMedication => 'Medication';

  @override
  String get typeGrooming => 'Grooming';

  @override
  String get typeBath => 'Bath';

  @override
  String get typeNail => 'Nail trim';

  @override
  String get typeVaccination => 'Vaccination';

  @override
  String get typeDeworming => 'Deworming';

  @override
  String get typeWalk => 'Walk';

  @override
  String get typeAppointment => 'Vet visit';

  @override
  String get typeOther => 'Custom';

  @override
  String get repeatOnce => 'Once';

  @override
  String get repeatDaily => 'Daily';

  @override
  String get repeatWeekly => 'Weekly';

  @override
  String get repeatMonthly => 'Monthly';

  @override
  String get repeatInterval => 'Every N days';

  @override
  String repeatTextDaily(String time) {
    return 'Daily · $time';
  }

  @override
  String repeatTextEveryDay(String time) {
    return 'Every day · $time';
  }

  @override
  String repeatTextMonthly(String day, String time) {
    return 'Monthly on the $day · $time';
  }

  @override
  String repeatTextInterval(int count, String time) {
    return 'Every $count days · $time';
  }

  @override
  String repeatTextOnce(String date, String time) {
    return 'Once · $date · $time';
  }

  @override
  String repeatUntil(String date) {
    return 'until $date';
  }

  @override
  String get reminderDeleted => 'Reminder deleted';

  @override
  String get reminderUpdated => 'Reminder updated';

  @override
  String reminderAddedForPets(int count) {
    return 'Reminder added for $count pets';
  }

  @override
  String get reminderAdded => 'Reminder added';

  @override
  String get couldNotSaveReminder =>
      'Could not save the reminder. Please try again';

  @override
  String get chooseOnePet => 'Choose at least one pet';

  @override
  String get enterTitle => 'Enter a title';

  @override
  String get repeatRange => 'Repeat every 1 - 365 days';

  @override
  String get pickFutureTime => 'Pick a time in the future';

  @override
  String get endBeforeStart => 'The end date is before the start date';

  @override
  String reminderMarkedDone(String title) {
    return '$title marked as done';
  }

  @override
  String get reminderFallback => 'Reminder';

  @override
  String get couldNotUpdateReminder =>
      'Could not update the reminder. Please try again';

  @override
  String get profile => 'Profile';

  @override
  String get editProfile => 'Edit profile';

  @override
  String get myPets => 'My pets';

  @override
  String get myPetsDesc => 'Profiles, vaccinations & health records';

  @override
  String get petQrTag => 'Pet QR tag';

  @override
  String get petQrTagDesc => 'A QR tag for your pet\'s collar';

  @override
  String get becomeSitter => 'Become a pet sitter';

  @override
  String get becomeSitterDesc => 'Apply to offer pet sitting';

  @override
  String get expenses => 'Expenses';

  @override
  String get expensesDesc => 'Track what you spend on your pets';

  @override
  String get settings => 'Settings';

  @override
  String get logout => 'Log out';

  @override
  String get logoutConfirm => 'Log out of Smart Pet Care?';

  @override
  String get sectionPetCare => 'Pet care';

  @override
  String get sectionRole => 'Role';

  @override
  String get sectionAccount => 'Account';

  @override
  String get name => 'Name';

  @override
  String get nameHint => 'Enter your name';

  @override
  String get phone => 'Phone';

  @override
  String get phoneOptionalHint => 'e.g. +60123456789';

  @override
  String get phoneManagedByLogin =>
      'You sign in with this number, so it can\'t be changed here';

  @override
  String get emailCannotChange =>
      'You sign in with this email, so it can\'t be changed here';

  @override
  String get notSet => 'Not set';

  @override
  String get contactPreferences => 'Contact preferences';

  @override
  String get contactPreferencesDesc =>
      'Choose at least two ways sitters or someone who finds your pet can contact you';

  @override
  String get channelCall => 'Call';

  @override
  String get channelWhatsapp => 'WhatsApp';

  @override
  String get channelEmail => 'Email';

  @override
  String get changePhoto => 'Change photo';

  @override
  String get takePhoto => 'Take photo';

  @override
  String get chooseFromGallery => 'Choose from gallery';

  @override
  String get removePhoto => 'Remove photo';

  @override
  String get profileUpdated => 'Profile updated';

  @override
  String get couldNotUpdateProfile =>
      'Could not update your profile. Please try again';

  @override
  String get photoUploadFailed =>
      'Could not upload the photo. Please try again';

  @override
  String get photoPermissionDenied =>
      'Please allow access to your photos or camera in the phone settings';

  @override
  String get nameRule => 'Name must be 2 - 100 characters';

  @override
  String get phoneEmpty => 'Please enter your phone number';

  @override
  String get contactAtLeastTwo => 'Please choose at least two contact methods';

  @override
  String get contactNeedsPhone =>
      'Please add a phone number to use Call or WhatsApp';

  @override
  String get phoneInvalidGeneric => 'Please enter a valid phone number';

  @override
  String get loadProfileFailed => 'Could not load your profile';

  @override
  String get allowNotifications => 'Allow notifications';

  @override
  String get allowNotificationsDesc =>
      'Turn off to mute everything from Smart Pet Care';

  @override
  String get notifReminders => 'Reminders';

  @override
  String get notifRemindersDesc => 'Feeding, medication and other care';

  @override
  String get notifChat => 'Chat messages';

  @override
  String get notifChatDesc => 'New messages from sitters and owners';

  @override
  String get appearance => 'Appearance';

  @override
  String get darkMode => 'Dark mode';

  @override
  String get language => 'Language';

  @override
  String get changePassword => 'Change password';

  @override
  String get deleteAccount => 'Delete account';

  @override
  String get deleteAccountDesc => 'Permanently delete your account and data';

  @override
  String get settingSaveFailed =>
      'Could not save the setting. Please try again';

  @override
  String get currentPassword => 'Current password';

  @override
  String get currentPasswordHint => 'Enter your current password';

  @override
  String get newPassword => 'New password';

  @override
  String get newPasswordHint => 'Enter a new password';

  @override
  String get confirmNewPassword => 'Confirm new password';

  @override
  String get confirmNewPasswordHint => 'Enter the new password again';

  @override
  String get updatePassword => 'Update password';

  @override
  String get passwordChanged => 'Your password has been changed';

  @override
  String get currentPasswordWrong => 'Your current password is incorrect';

  @override
  String get newPasswordSame =>
      'The new password must be different from the current one';

  @override
  String get changePasswordFailed =>
      'Could not change the password. Please try again';

  @override
  String get deleteAccountTitle => 'Delete your account?';

  @override
  String get deleteAccountBody =>
      'This permanently deletes your profile, pets, reminders and all their records. It can\'t be undone.';

  @override
  String get deleteAccountConfirm => 'Delete my account';

  @override
  String get confirmIdentityTitle => 'Confirm it\'s you';

  @override
  String get confirmPasswordBody => 'Enter your password to continue.';

  @override
  String confirmPhoneBody(String phone) {
    return 'Enter the 6 digit code we sent to $phone.';
  }

  @override
  String get accountDeleted => 'Your account has been deleted';

  @override
  String get deleteAccountFailed =>
      'Could not delete the account. Please try again';

  @override
  String get wrongGoogleAccount =>
      'Please choose the Google account you signed in with';

  @override
  String get add => 'Add';

  @override
  String get addFirstPetHint =>
      'Add your pet to keep their profile, vaccinations and QR tag in one place.';

  @override
  String get editPet => 'Edit Pet';

  @override
  String get deletePet => 'Delete pet';

  @override
  String deletePetTitle(String name) {
    return 'Delete $name?';
  }

  @override
  String get deletePetBody =>
      'This deletes the pet with its reminders and vaccination records. Its QR tag will stop working. It can\'t be undone.';

  @override
  String get petAdded => 'Pet added';

  @override
  String get petUpdated => 'Pet updated';

  @override
  String petDeleted(String name) {
    return '$name deleted';
  }

  @override
  String get petNameEmpty => 'Please enter your pet\'s name';

  @override
  String get petNameHint => 'e.g. Milo';

  @override
  String get petWeightInvalid => 'Weight must be between 0 and 500 kg';

  @override
  String get petProfile => 'Pet profile';

  @override
  String get species => 'Species';

  @override
  String get speciesDog => 'Dog';

  @override
  String get speciesCat => 'Cat';

  @override
  String get speciesRabbit => 'Rabbit';

  @override
  String get speciesHamster => 'Hamster';

  @override
  String get speciesOther => 'Other';

  @override
  String get breed => 'Breed';

  @override
  String get breedOptional => 'Breed (optional)';

  @override
  String get breedHint => 'e.g. Mixed breed';

  @override
  String get gender => 'Gender';

  @override
  String get genderMale => 'Male';

  @override
  String get genderFemale => 'Female';

  @override
  String get genderUnknown => 'Unknown';

  @override
  String get birthday => 'Birthday';

  @override
  String get age => 'Age';

  @override
  String get weight => 'Weight';

  @override
  String get weightHint => 'e.g. 4.5';

  @override
  String get lostBadge => 'Lost';

  @override
  String get exportPdf => 'Export as PDF';

  @override
  String get exportPdfDesc => 'Profile and vaccinations to share or print';

  @override
  String get pdfPreparing => 'Preparing the PDF…';

  @override
  String get pdfFailed => 'Could not make the PDF. Please try again';

  @override
  String pdfGenerated(String date) {
    return 'Made with Smart Pet Care on $date';
  }

  @override
  String get vaccinationRecords => 'Vaccination records';

  @override
  String get noVaccinations => 'No vaccination records yet';

  @override
  String get addVaccination => 'Add vaccination';

  @override
  String get editVaccination => 'Edit vaccination';

  @override
  String get deleteVaccination => 'Delete record';

  @override
  String get deleteVaccinationTitle => 'Delete this vaccination record?';

  @override
  String get vaccinationAdded => 'Vaccination added';

  @override
  String get vaccinationUpdated => 'Vaccination updated';

  @override
  String get vaccinationDeleted => 'Vaccination deleted';

  @override
  String get vaccine => 'Vaccine';

  @override
  String get vaccineHint => 'e.g. Rabies';

  @override
  String get vaccineEmpty => 'Please enter the vaccine';

  @override
  String get dateGiven => 'Date given';

  @override
  String get nextDue => 'Next due';

  @override
  String get nextDueOptional => 'Next due (optional)';

  @override
  String get nextDueBeforeGiven =>
      'The next due date must be after the date given';

  @override
  String get nextDuePassed =>
      'The next due date has passed, so no reminder will be set.';

  @override
  String get notes => 'Notes';

  @override
  String get vaccinationNotesHint => 'e.g. Clinic, batch number, reaction';

  @override
  String givenOn(String date) {
    return 'Given $date';
  }

  @override
  String nextDueOn(String date) {
    return 'Next due $date';
  }

  @override
  String get remindOnDueDate => 'Add a reminder for the next due date';

  @override
  String get remindOnDueDateDesc =>
      'After saving, Add reminder opens filled in for 7:00 AM';

  @override
  String get qrNoPets => 'Add a pet first to get its QR tag.';

  @override
  String get saveImage => 'Save image';

  @override
  String get share => 'Share';

  @override
  String get copyLink => 'Copy link';

  @override
  String get linkCopied => 'Link copied';

  @override
  String get qrSaved => 'QR tag saved to your photos';

  @override
  String get qrSaveFailed => 'Could not save the QR tag. Please try again';

  @override
  String qrShareText(String name) {
    return '$name\'s pet tag. Scan it if $name is lost.';
  }

  @override
  String get lostMode => 'Lost mode';

  @override
  String get markAsLost => 'My pet is lost';

  @override
  String get markAsLostDesc => 'The QR page shows a red \"I\'m lost\" banner';

  @override
  String get lostModeIsOn => 'Lost mode is on';

  @override
  String get lostModeOn => 'Lost mode on. Anyone who scans the tag will see it';

  @override
  String get lostModeOff => 'Lost mode off';

  @override
  String get lostMessageHint =>
      'Message for the finder, e.g. Reward RM100. Lost near Taman Desa';

  @override
  String get petBirthdayEmpty => 'Please pick your pet\'s birthday';

  @override
  String get petWeightEmpty => 'Please enter your pet\'s weight';

  @override
  String get editMessage => 'Edit message';

  @override
  String get lostMessageLabel => 'Message for the finder';

  @override
  String get saveMessage => 'Save message';

  @override
  String get lostMessageSaved => 'Message saved';

  @override
  String get fillMissingDetails => 'Please fill in the missing details';

  @override
  String get loggingOut => 'Logging out...';

  @override
  String get expIncome => 'Income';

  @override
  String get expSpending => 'Spending';

  @override
  String get expNet => 'Net';

  @override
  String get expThisMonth => 'This month';

  @override
  String get expByCategory => 'Spending by category';

  @override
  String get expNoSpending => 'No spending this month yet';

  @override
  String get expNoEntries => 'Nothing on this day';

  @override
  String get expAddEntry => 'Add entry';

  @override
  String get expEditEntry => 'Edit entry';

  @override
  String get expNewEntry => 'New entry';

  @override
  String get expTypeExpense => 'Expense';

  @override
  String get expAmount => 'Amount';

  @override
  String get expCategory => 'Category';

  @override
  String get expDate => 'Date';

  @override
  String get expNote => 'Note (optional)';

  @override
  String get expNoteHint => 'e.g. Royal Canin 2kg';

  @override
  String get expAmountError => 'Enter an amount more than 0';

  @override
  String get expDeleteTitle => 'Delete this entry?';

  @override
  String get expDeleteMsg => 'This can\'t be undone.';

  @override
  String get expSaved => 'Saved';

  @override
  String get expDeleted => 'Deleted';

  @override
  String get expLoadError => 'Couldn\'t load your expenses';

  @override
  String get expCatFood => 'Food';

  @override
  String get expCatVet => 'Vet';

  @override
  String get expCatGrooming => 'Grooming';

  @override
  String get expCatToys => 'Toys';

  @override
  String get expCatSupplies => 'Supplies';

  @override
  String get expCatInsurance => 'Insurance';

  @override
  String get expCatSitter => 'Pet sitter';

  @override
  String get expCatOther => 'Other';

  @override
  String get expCatSale => 'Sale';

  @override
  String get expCatSitterPay => 'Sitter pay';

  @override
  String get expCatGift => 'Gift';

  @override
  String get ageGroupBaby => 'Under 1 yr';

  @override
  String get ageGroupYoung => '1-3 yrs';

  @override
  String get ageGroupAdult => '3-8 yrs';

  @override
  String get ageGroupSenior => '8+ yrs';

  @override
  String get ageUnderOneMonth => 'Under 1 month';

  @override
  String ageAboutMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '~$count months',
      one: '~1 month',
    );
    return '$_temp0';
  }

  @override
  String ageAboutYearsHalf(int count) {
    return '~$count.5 years';
  }

  @override
  String ageAboutYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '~$count years',
      one: '~1 year',
    );
    return '$_temp0';
  }

  @override
  String get tagFriendly => 'Friendly';

  @override
  String get tagPlayful => 'Playful';

  @override
  String get tagAffectionate => 'Affectionate';

  @override
  String get tagCalm => 'Calm';

  @override
  String get tagShy => 'Shy';

  @override
  String get tagEnergetic => 'Energetic';

  @override
  String get tagIndependent => 'Independent';

  @override
  String get tagGoodWithKids => 'Good with kids';

  @override
  String get tagGoodWithDogs => 'Good with dogs';

  @override
  String get tagGoodWithCats => 'Good with cats';

  @override
  String get tagHouseTrained => 'House trained';

  @override
  String get hours24 => '24 hours';

  @override
  String daysCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count days',
      one: '1 day',
    );
    return '$_temp0';
  }

  @override
  String minutesAgo(int count) {
    return '$count min ago';
  }

  @override
  String hoursAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count hours ago',
      one: '1 hour ago',
    );
    return '$_temp0';
  }

  @override
  String daysAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count days ago',
      one: '1 day ago',
    );
    return '$_temp0';
  }

  @override
  String get yesterdayLower => 'yesterday';

  @override
  String lastSeenAgo(String ago) {
    return 'Last seen $ago';
  }

  @override
  String lastSeenOn(String date) {
    return 'Last seen on $date';
  }

  @override
  String postedAgo(String ago) {
    return 'Posted $ago';
  }

  @override
  String postedOn(String date) {
    return 'Posted on $date';
  }

  @override
  String get autoDeletesWithinDay => 'Auto-deletes within a day';

  @override
  String autoDeletesInDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Auto-deletes in $count days',
      one: 'Auto-deletes in 1 day',
    );
    return '$_temp0';
  }

  @override
  String get bkTabUpcoming => 'Upcoming';

  @override
  String get bkStatusPending => 'Pending';

  @override
  String get bkStatusCancelled => 'Cancelled';

  @override
  String get bkStatusAccepted => 'Accepted';

  @override
  String get bkStatusBooked => 'Booked';

  @override
  String get bkStatusRejected => 'Rejected';

  @override
  String get bkStatusInProgress => 'In progress';

  @override
  String get bkTypeVet => 'Vet';

  @override
  String get bkTypeSitter => 'Sitter';

  @override
  String get bkTypeHotel => 'Hotel';

  @override
  String get bkTypeBooking => 'Booking';

  @override
  String get svcHomeVisit => 'Home visit';

  @override
  String get svcWalking => 'Walking';

  @override
  String get svcOvernight => 'Overnight';

  @override
  String get svcSitterPlace => 'Sitter\'s place';

  @override
  String get unitHour => 'hour';

  @override
  String get unitNight => 'night';

  @override
  String get unitVisit => 'visit';

  @override
  String get unitDay => 'day';

  @override
  String get animalDogs => 'Dogs';

  @override
  String get animalCats => 'Cats';

  @override
  String get animalRabbits => 'Rabbits';

  @override
  String get animalBirds => 'Birds';

  @override
  String get animalHamsters => 'Hamsters';

  @override
  String get petOwner => 'Pet owner';

  @override
  String get hotelStay => 'Hotel stay';

  @override
  String get ratingNew => 'New';

  @override
  String get justNow => 'Just now';

  @override
  String get justListed => 'Just listed';

  @override
  String listedAgo(String ago) {
    return 'Listed $ago';
  }

  @override
  String listedOn(String date) {
    return 'Listed on $date';
  }

  @override
  String get catFoodTreats => 'Food & Treats';

  @override
  String get catToys => 'Toys';

  @override
  String get catCollarsLeashes => 'Collars & Leashes';

  @override
  String get catBeds => 'Beds';

  @override
  String get catFeedingEquipment => 'Feeding Equipment';

  @override
  String get catOthers => 'Others';

  @override
  String get defaultUserName => 'Pet Care User';

  @override
  String get lostDog => 'Lost dog';

  @override
  String get lostCat => 'Lost cat';

  @override
  String get lostRabbit => 'Lost rabbit';

  @override
  String get lostHamster => 'Lost hamster';

  @override
  String get lostPet => 'Lost pet';

  @override
  String get areaNotSpecified => 'Area not specified';

  @override
  String get chatSoldToYouMsg =>
      'Marked this item as sold to you. Thanks for buying! You can rate me if you like.';

  @override
  String chatRatedSellerMsg(String stars) {
    return 'Rated the seller $stars';
  }

  @override
  String get chatSightingDefault => 'I saw a pet that looks like yours here';

  @override
  String chatReunitedMsg(String name) {
    return '$name is home! Thank you so much for your help.';
  }

  @override
  String chatAdoptedMsg(String name) {
    return 'You\'ve been approved to adopt $name!';
  }

  @override
  String get myPet => 'My pet';

  @override
  String get thisAnimal => 'this animal';

  @override
  String get bookingChannelDesc =>
      'Sitter requests, booking updates and chat messages';

  @override
  String get bookingUpdate => 'Booking update';

  @override
  String get all => 'All';

  @override
  String get badgeReunited => 'REUNITED';

  @override
  String get badgeLost => 'LOST';

  @override
  String get badgeAdopted => 'ADOPTED';

  @override
  String get pinnedOnMap => 'Pinned on the map';

  @override
  String get any => 'Any';

  @override
  String get reset => 'Reset';

  @override
  String get showResults => 'Show results';

  @override
  String get filters => 'Filters';

  @override
  String get distanceFromMe => 'Distance from me';

  @override
  String get turnOnLocationToFilter => 'Turn on location to filter by distance';

  @override
  String get lastSeenWithin => 'Last seen within';

  @override
  String get ageEstimated => 'Age (estimated)';

  @override
  String onlyFirstPhotosAdded(int count) {
    return 'Only the first $count photos were added';
  }

  @override
  String get cannotOpenPhotos =>
      'Couldn\'t open photos. Please allow access in Settings.';

  @override
  String get cover => 'Cover';

  @override
  String get back => 'Back';

  @override
  String get mayHaveBeenRemoved => 'It may have been removed.';

  @override
  String get cannotLoadPage => 'Couldn\'t load this page';

  @override
  String get notProvided => 'Not provided.';

  @override
  String get chatNotSetUp =>
      'Chat isn\'t set up yet (Firestore rules not published).';

  @override
  String get cannotStartChat => 'Couldn\'t start the chat. Please try again.';

  @override
  String get cannotOpenMaps => 'Couldn\'t open Maps';

  @override
  String youveSeenPet(String name) {
    return 'You\'ve seen $name?';
  }

  @override
  String sightingThanks(String owner) {
    return 'Thank you for helping! Show $owner where you saw it, then chat to share any details.';
  }

  @override
  String get pinWhereISawIt => 'Pin where I saw it';

  @override
  String chatWithName(String name) {
    return 'Chat with $name';
  }

  @override
  String get whereDidYouSeeIt => 'Where did you see it?';

  @override
  String get moveMapWhereSawPet =>
      'Move the map to put the pin where you saw the pet';

  @override
  String get shareThisSpot => 'Share this spot';

  @override
  String isPetHome(String name) {
    return 'Is $name home?';
  }

  @override
  String get reunitedConfirmMsg =>
      'The post will be marked as Reunited and removed from the feed and map.';

  @override
  String reunitedConfirmMsgChat(String name) {
    return 'The post will be marked as Reunited and $name will get a thank-you message.';
  }

  @override
  String get reunited => 'Reunited';

  @override
  String gladPetHome(String name) {
    return 'So glad $name is home! 🎉';
  }

  @override
  String get deletePostTitle => 'Delete post?';

  @override
  String get deletePostMsg =>
      'This removes the post and its photos. This can\'t be undone.';

  @override
  String get postDeleted => 'Post deleted';

  @override
  String applyToAdoptName(String name) {
    return 'Apply to adopt $name?';
  }

  @override
  String applyToAdoptMsg(String poster) {
    return '$poster will see your application and a chat will open so you can introduce yourself and arrange a visit.';
  }

  @override
  String get apply => 'Apply';

  @override
  String get applicationSent => 'Application sent';

  @override
  String approveName(String name) {
    return 'Approve $name?';
  }

  @override
  String approveAdopterMsg(String animal, String name) {
    return '$animal will be marked as Adopted by $name. Other applicants will be declined.';
  }

  @override
  String get approve => 'Approve';

  @override
  String animalNewHome(String name) {
    return '$name has a new home! 🎉';
  }

  @override
  String whoIsAdopting(String name) {
    return 'Who is adopting $name?';
  }

  @override
  String get noApplicantsInApp => 'No one has applied in the app yet.';

  @override
  String get adopterPickHint =>
      'The person you pick is approved and everyone else is declined.';

  @override
  String appliedAgo(String ago) {
    return 'Applied $ago';
  }

  @override
  String get justNowLower => 'just now';

  @override
  String get someoneElse => 'Someone else';

  @override
  String get adoptedOutsideApp => 'Adopted outside the app';

  @override
  String get deleteListingTitle => 'Delete listing?';

  @override
  String get deleteAdoptionMsg =>
      'This removes the listing, its photos and applications. This can\'t be undone.';

  @override
  String get listingDeleted => 'Listing deleted';

  @override
  String get badgeAvailable => 'AVAILABLE';

  @override
  String get community => 'Community';

  @override
  String get myPosts => 'My posts';

  @override
  String get lostAndFound => 'Lost & Found';

  @override
  String get adoption => 'Adoption';

  @override
  String get cannotGetLocation =>
      'Couldn\'t get your location. Is location turned on?';

  @override
  String get reportLost => 'Report lost';

  @override
  String get filter => 'Filter';

  @override
  String lostPetsCount(int count, String plus) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count$plus lost pets',
      one: '$count$plus lost pet',
    );
    return '$_temp0';
  }

  @override
  String withinDistance(String distance) {
    return 'within $distance';
  }

  @override
  String seenInPeriod(String period) {
    return 'seen in $period';
  }

  @override
  String get map => 'Map';

  @override
  String get locationOffNoDistance =>
      'Location is off, so distances aren\'t shown.';

  @override
  String get turnOn => 'Turn on';

  @override
  String get cannotLoadLostPets => 'Couldn\'t load lost pets';

  @override
  String get noLostPetsMatch => 'No lost pets match your filters';

  @override
  String get noLostPetsNow => 'No lost pets right now';

  @override
  String get tryAnotherSpeciesDistance =>
      'Try another species or a wider distance.';

  @override
  String get noLostPetsGoodNews =>
      'Good news! If your pet is missing, report it so neighbours can help.';

  @override
  String get clearFilters => 'Clear filters';

  @override
  String get reportLostPet => 'Report a lost pet';

  @override
  String get myLocation => 'My location';

  @override
  String get postAnimal => 'Post animal';

  @override
  String get cannotLoadAnimals => 'Couldn\'t load animals';

  @override
  String get noAnimalsMatch => 'No animals match your filters';

  @override
  String get noAnimalsWaiting => 'No animals waiting for a home';

  @override
  String get tryAnotherAgeGender =>
      'Try another age, gender or a wider distance.';

  @override
  String get foundStrayPostHere =>
      'Found a stray that needs a home? Post it here.';

  @override
  String get postAnAnimal => 'Post an animal';

  @override
  String animalsLookingForHome(int count, String plus) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count$plus animals looking for a home',
      one: '$count$plus animal looking for a home',
    );
    return '$_temp0';
  }

  @override
  String get chooseLocation => 'Choose location';

  @override
  String get moveMapPinSpot => 'Move the map to put the pin on the spot';

  @override
  String get useThisLocation => 'Use this location';

  @override
  String get lostPets => 'Lost pets';

  @override
  String lostPetsTab(int count) {
    return 'Lost pets ($count)';
  }

  @override
  String adoptionTab(int count) {
    return 'Adoption ($count)';
  }

  @override
  String get cannotLoadYourPosts => 'Couldn\'t load your posts';

  @override
  String get noLostPetReported => 'You haven\'t reported a lost pet';

  @override
  String get noAnimalPosted => 'You haven\'t posted an animal';

  @override
  String get noApplicantsYet => 'No applicants yet';

  @override
  String applicantsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count applicants',
      one: '1 applicant',
    );
    return '$_temp0';
  }

  @override
  String get cannotConnectCheck =>
      'Could not connect to the server. Please check your connection.';

  @override
  String get somethingWentWrongRetry =>
      'Something went wrong. Please try again.';

  @override
  String get whereIsAnimal => 'Where is the animal?';

  @override
  String get whereIsAnimalHint =>
      'Put the pin near where the animal is. Others only see the area.';

  @override
  String get setLocation => 'Set location';

  @override
  String listedForAdoption(String name) {
    return '$name is now listed for adoption';
  }

  @override
  String get listingUpdated => 'Listing updated';

  @override
  String get discardChangesTitle => 'Discard changes?';

  @override
  String get discardChangesMsg => 'What you entered will be lost.';

  @override
  String get discard => 'Discard';

  @override
  String get editListing => 'Edit listing';

  @override
  String get postForAdoption => 'Post for adoption';

  @override
  String get photos => 'Photos';

  @override
  String get addAtLeastOnePhoto => 'Please add at least 1 photo';

  @override
  String get adoptNameHint => 'Give it a name, e.g. Biscuit';

  @override
  String get enterName => 'Please enter a name';

  @override
  String get chooseSpecies => 'Please choose the species';

  @override
  String get optional => 'Optional';

  @override
  String get estimatedAge => 'Estimated age';

  @override
  String get ageNumberHint => 'e.g. 2';

  @override
  String get enterAge => 'Please enter the age';

  @override
  String get ageTooOld => 'That\'s older than 30 years';

  @override
  String get months => 'Months';

  @override
  String get years => 'Years';

  @override
  String get ageGuessHint =>
      'A guess is fine. Strays rarely have a known birthday.';

  @override
  String get health => 'Health';

  @override
  String get vaccinated => 'Vaccinated';

  @override
  String get neutered => 'Neutered / spayed';

  @override
  String get healthNotesHint =>
      'Health notes (optional), e.g. dewormed, mild skin allergy';

  @override
  String get temperament => 'Temperament';

  @override
  String get pickAny => 'Pick any';

  @override
  String get careNeeds => 'Care needs';

  @override
  String get careNeedsHint =>
      'e.g. Kitten food 4 times a day, needs to stay indoors';

  @override
  String get pinLocationOnMap => 'Please pin the location on the map';

  @override
  String get areaShownHint =>
      'Area shown to others (optional), e.g. Bangsar, Kuala Lumpur';

  @override
  String get post => 'Post';

  @override
  String get pinLocationOnMapAction => 'Pin the location on the map';

  @override
  String get change => 'Change';

  @override
  String get whereLastSeen => 'Where was it last seen?';

  @override
  String get whereLastSeenHint =>
      'Move the map to put the pin where your pet was last seen';

  @override
  String get setLastSeenSpot => 'Set last-seen spot';

  @override
  String get lastSeenTime => 'Last seen time';

  @override
  String get lastSeenFuture => 'The last seen time can\'t be in the future';

  @override
  String lostPostedHope(String name) {
    return 'Posted. We hope $name comes home soon!';
  }

  @override
  String get postUpdated => 'Post updated';

  @override
  String get editPost => 'Edit post';

  @override
  String get lostPhotosHint =>
      'Clear photos help people recognise your pet. Tap a photo to make it the cover.';

  @override
  String get petsName => 'Pet\'s name';

  @override
  String get lostNameHint => 'e.g. Mochi';

  @override
  String get lostBreedHint => 'e.g. Golden Retriever, mixed';

  @override
  String get colour => 'Colour';

  @override
  String get colourHint => 'e.g. Grey tabby with white paws';

  @override
  String get describeColour => 'Please describe the colour';

  @override
  String get specialFeatures => 'Special features';

  @override
  String get specialFeaturesHint =>
      'e.g. Red collar, scar on the left ear, very shy';

  @override
  String get lastSeen => 'Last seen';

  @override
  String get pinWhereLastSeen => 'Please pin where your pet was last seen';

  @override
  String get landmarkHint =>
      'Landmark (optional), e.g. near the playground at Taman Tasik';

  @override
  String get lostAutoDeleteNote =>
      'Posts that aren\'t marked as reunited are deleted automatically after 60 days.';

  @override
  String get pinSpotOnMap => 'Pin the spot on the map';

  @override
  String get postNotFound => 'Post not found';

  @override
  String get markAsAdopted => 'Mark as adopted';

  @override
  String adoptedFoundHomeThanks(String name) {
    return '$name has found a home. Thank you for helping!';
  }

  @override
  String youreAdopting(String name) {
    return 'YOU\'RE ADOPTING $name';
  }

  @override
  String posterApprovedYou(String poster) {
    return '$poster approved you. Enjoy your new friend!';
  }

  @override
  String get thePoster => 'The poster';

  @override
  String get thePosterLower => 'the poster';

  @override
  String get adoptedBySomeoneElse => 'ADOPTED BY SOMEONE ELSE';

  @override
  String get declinedThanks =>
      'Thank you for applying. Other animals still need a home!';

  @override
  String get applicationSentBanner => 'APPLICATION SENT';

  @override
  String chatPosterToArrange(String poster) {
    return 'Chat with $poster to introduce yourself and arrange a visit.';
  }

  @override
  String alreadyFoundHome(String name) {
    return '$name has already found a home.';
  }

  @override
  String get ageIsEstimate => 'Age is an estimate.';

  @override
  String distanceAway(String area, String distance) {
    return '$area · $distance away';
  }

  @override
  String get exactSpotInChat => 'The exact spot is shared in the chat.';

  @override
  String get postedBy => 'Posted by';

  @override
  String yesNoLabel(String label, String answer) {
    return '$label: $answer';
  }

  @override
  String get yes => 'Yes';

  @override
  String get no => 'No';

  @override
  String get applicants => 'Applicants';

  @override
  String applicantsWithCount(int count) {
    return 'Applicants ($count)';
  }

  @override
  String get noOneAppliedYet =>
      'No one has applied yet. People who apply will chat with you.';

  @override
  String approvedAdopting(String name) {
    return 'Approved · adopting $name';
  }

  @override
  String get declined => 'Declined';

  @override
  String get waitingForReply => 'Waiting for your reply';

  @override
  String get deleteListing => 'Delete listing';

  @override
  String get adopted => 'Adopted';

  @override
  String get applyToAdopt => 'Apply to adopt';

  @override
  String get markAsReunited => 'Mark as reunited';

  @override
  String youMarkedHome(String name) {
    return 'You marked $name as home. Thank you, community!';
  }

  @override
  String backHomeThanks(String name) {
    return '$name is back home. Thank you for helping!';
  }

  @override
  String get noneGiven => 'None given.';

  @override
  String get tapMapDirections => 'Tap the map for directions.';

  @override
  String seenPetLetOwnerKnow(String name) {
    return 'Seen this pet? Let $name know in the chat.';
  }

  @override
  String autoDeleteIfNotReunited(String when) {
    return '$when if it isn\'t marked as reunited.';
  }

  @override
  String get deletePost => 'Delete post';

  @override
  String get iveSeenThisPet => 'I\'ve seen this pet';

  @override
  String get savedToWishlist => 'Saved to wishlist';

  @override
  String get removedFromWishlist => 'Removed from wishlist';

  @override
  String get thanksForRating => 'Thanks for rating!';

  @override
  String get listingNotFound => 'Listing not found';

  @override
  String get sellerMayHaveRemoved => 'The seller may have removed it.';

  @override
  String get cannotLoadListing => 'Couldn\'t load this listing';

  @override
  String get markAsSold => 'Mark as sold';

  @override
  String get conditionNew => 'New';

  @override
  String get conditionUsed => 'Used';

  @override
  String get description => 'Description';

  @override
  String get noDescription => 'No description.';

  @override
  String get meetUpArea => 'Meet-up area';

  @override
  String get meetUpInChat =>
      'Buyer and seller arrange the meet-up or delivery in the chat.';

  @override
  String get seller => 'Seller';

  @override
  String nameYou(String name) {
    return '$name (you)';
  }

  @override
  String get youMarkedSold => 'You marked this item as sold.';

  @override
  String get youBoughtItemDot => 'You bought this item.';

  @override
  String get itemSold => 'This item has been sold.';

  @override
  String get badgeSold => 'SOLD';

  @override
  String get buyersRating => 'Buyer\'s rating  ';

  @override
  String get removeFromWishlist => 'Remove from wishlist';

  @override
  String get saveToWishlist => 'Save to wishlist';

  @override
  String get rateSeller => 'Rate seller';

  @override
  String get sold => 'Sold';

  @override
  String get chatWithSeller => 'Chat with seller';

  @override
  String onlyFirstPhotosAddedMax(int count, int max) {
    return 'Only the first $count photos were added (max $max)';
  }

  @override
  String get listingLive => 'Your listing is live!';

  @override
  String get discardListingMsg => 'Your changes to this listing will be lost.';

  @override
  String get sellAnItem => 'Sell an item';

  @override
  String get listingPhotosHint =>
      'The first photo is the cover. Tap a photo to make it the cover.';

  @override
  String get whatAreYouSelling => 'What are you selling?';

  @override
  String get atLeast3Chars => 'At least 3 characters';

  @override
  String get price => 'Price';

  @override
  String get priceFreeHint => '0 = free';

  @override
  String get enterPrice => 'Please enter a price';

  @override
  String get priceTooHigh => 'Price is too high';

  @override
  String get lowerPriceHint =>
      'Lower the price and buyers will see the old price crossed out.';

  @override
  String get category => 'Category';

  @override
  String get chooseCategory => 'Please choose a category';

  @override
  String get condition => 'Condition';

  @override
  String get listingDescHint =>
      'Size, brand, how long it was used, any flaws...';

  @override
  String get meetUpHint => 'e.g. Sunway Pyramid, Subang Jaya';

  @override
  String get enterMeetUpArea => 'Please enter a meet-up area';

  @override
  String get publishListing => 'Publish listing';

  @override
  String get marketplace => 'Marketplace';

  @override
  String get search => 'Search';

  @override
  String get more => 'More';

  @override
  String get myListings => 'My listings';

  @override
  String get wishlist => 'Wishlist';

  @override
  String get sell => 'Sell';

  @override
  String get cannotLoadMarketplace => 'Couldn\'t load the marketplace';

  @override
  String get noListingsMatch => 'No listings match your filters';

  @override
  String get noListingsYet => 'No listings yet';

  @override
  String get tryAnotherCategory => 'Try another category or clear the filters.';

  @override
  String get beFirstToSell => 'Be the first to sell something!';

  @override
  String get searchMarketplace => 'Search Marketplace';

  @override
  String get searchFailed => 'Search failed';

  @override
  String get findPetItems => 'Find pet items';

  @override
  String get searchExamples => 'Try \"cat bed\", \"leash\" or \"dog food\".';

  @override
  String noResultsFor(String query) {
    return 'No results for \"$query\"';
  }

  @override
  String get tryRemovingFilters => 'Try removing some filters.';

  @override
  String get tryDifferentWord => 'Try a different word.';

  @override
  String get active => 'Active';

  @override
  String activeCount(int count) {
    return 'Active ($count)';
  }

  @override
  String soldCount(int count) {
    return 'Sold ($count)';
  }

  @override
  String get cannotLoadListings => 'Couldn\'t load your listings';

  @override
  String get notSellingAnything => 'You\'re not selling anything';

  @override
  String get notSellingHint =>
      'Pet items you don\'t need any more can help another pet owner.';

  @override
  String get nothingSoldYet => 'Nothing sold yet';

  @override
  String get soldShowHere => 'Items you mark as sold show up here.';

  @override
  String get cannotLoadWishlist => 'Couldn\'t load your wishlist';

  @override
  String get wishlistEmpty => 'Your wishlist is empty';

  @override
  String get wishlistEmptyHint => 'Tap the heart on a listing to save it here.';

  @override
  String get markedAsSold => 'Marked as sold';

  @override
  String markedAsSoldTo(String name) {
    return 'Marked as sold to $name';
  }

  @override
  String get theBuyer => 'the buyer';

  @override
  String get whoBoughtIt => 'Who bought it?';

  @override
  String get noOneChattedItem =>
      'No one has chatted with you about this item yet.';

  @override
  String get buyerPickHint =>
      'The buyer you pick can rate you. Rating is optional for them.';

  @override
  String get buyer => 'Buyer';

  @override
  String get soldOutsideApp => 'Sold outside the app';

  @override
  String get free => 'FREE';

  @override
  String shareListingText(String price, String title, String url) {
    return '$price · $title\nFound on Smart Pet Care Marketplace\n$url';
  }

  @override
  String get deleteListingMsg =>
      'This removes the listing and its photos. This can\'t be undone.';

  @override
  String get noRatingsYet => 'No ratings yet';

  @override
  String ratingsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: ' ($count ratings)',
      one: ' (1 rating)',
    );
    return '$_temp0';
  }

  @override
  String get minMoreThanMax => 'Min price can\'t be more than max price';

  @override
  String get priceRange => 'Price range';

  @override
  String get min => 'Min';

  @override
  String get max => 'Max';

  @override
  String get sortBy => 'Sort by';

  @override
  String get newest => 'Newest';

  @override
  String get priceLowHigh => 'Price: low to high';

  @override
  String get priceHighLow => 'Price: high to low';

  @override
  String get ratePoor => 'Poor';

  @override
  String get rateFair => 'Fair';

  @override
  String get rateGood => 'Good';

  @override
  String get rateVeryGood => 'Very good';

  @override
  String get rateExcellent => 'Excellent';

  @override
  String rateName(String name) {
    return 'Rate $name';
  }

  @override
  String get howWasBuying => 'How was buying from this seller?';

  @override
  String get addCommentOptional => 'Add a comment (optional)';

  @override
  String get submitRating => 'Submit rating';

  @override
  String get qrListing1 => 'Hi, is this still available?';

  @override
  String get qrListing2 => 'Is the price negotiable?';

  @override
  String get qrListing3 => 'Where can we meet?';

  @override
  String get qrLost1 => 'I think I saw your pet!';

  @override
  String get qrLost2 => 'Is your pet still missing?';

  @override
  String get qrLost3 => 'Does it come when called?';

  @override
  String get qrAdopt1 => 'Hi! I\'d love to adopt them.';

  @override
  String get qrAdopt2 => 'Can I visit to meet them?';

  @override
  String get qrAdopt3 => 'Are they good with kids?';

  @override
  String get shareLocation => 'Share a location';

  @override
  String get sendThisSpot => 'Send this spot';

  @override
  String get chatServerNotSetUp =>
      'Chat isn\'t set up on the server yet (Firestore rules not published), so messages can\'t be sent.';

  @override
  String get chatServerUnreachable =>
      'Can\'t reach the chat server. Check your internet connection.';

  @override
  String get messagesNotSent => 'Messages couldn\'t be sent. Please try again.';

  @override
  String markSoldToTitle(String name) {
    return 'Mark as sold to $name?';
  }

  @override
  String markSoldToMsg(String name) {
    return 'The listing will be marked as sold and $name can rate you.';
  }

  @override
  String get chatNotFound => 'Chat not found';

  @override
  String get cannotOpenChat => 'Couldn\'t open this chat';

  @override
  String get checkConnectionRetry =>
      'Please check your connection and try again.';

  @override
  String get listingRemoved => 'This listing was removed';

  @override
  String get markSold => 'Mark sold';

  @override
  String get postRemoved => 'This post was removed';

  @override
  String byName(String name) {
    return 'by $name';
  }

  @override
  String get byYou => 'by you';

  @override
  String get youBoughtItem => 'You bought this item';

  @override
  String rateNameOptional(String name) {
    return 'Rate $name? It\'s optional.';
  }

  @override
  String get notNow => 'Not now';

  @override
  String get rate => 'Rate';

  @override
  String get cannotLoadMessages => 'Couldn\'t load messages';

  @override
  String get emptyChatListingHint =>
      'Arrange the meet-up or delivery together in this chat.';

  @override
  String get emptyChatLostHint =>
      'Share where and when you saw the pet. Tap 📍 to send a spot on the map.';

  @override
  String emptyChatAdoptHint(String name) {
    return 'Introduce yourself and arrange a visit to meet $name.';
  }

  @override
  String get them => 'them';

  @override
  String sayHiTo(String name) {
    return 'Say hi to $name';
  }

  @override
  String get notSentTapRetry => 'Not sent · Tap to retry';

  @override
  String get tapMapDirectionsShort => 'Tap the map for directions';

  @override
  String sysYouSoldTo(String name) {
    return 'You marked this item as sold to $name.';
  }

  @override
  String sysSoldToYou(String name) {
    return '$name marked this item as sold to you.';
  }

  @override
  String sysYouRated(String stars) {
    return 'You rated the seller $stars';
  }

  @override
  String sysOtherRated(String name, String stars) {
    return '$name rated the seller $stars';
  }

  @override
  String sysYouReunited(String name) {
    return 'You marked $name as reunited. 🎉';
  }

  @override
  String get yourPet => 'your pet';

  @override
  String get thePet => 'The pet';

  @override
  String sysPetHomeThanks(String pet, String name) {
    return '$pet is home! $name thanks you for your help. 🎉';
  }

  @override
  String sysYouApproved(String name, String pet) {
    return 'You approved $name to adopt $pet. 🎉';
  }

  @override
  String sysApprovedYou(String name, String pet) {
    return '$name approved you to adopt $pet! 🎉';
  }

  @override
  String get messageHint => 'Message';

  @override
  String get messages => 'Messages';

  @override
  String get cannotLoadYourMessages => 'Couldn\'t load your messages';

  @override
  String get chatNotSetUpConsole =>
      'Chat isn\'t set up yet. Publish the Firestore rules in the Firebase console.';

  @override
  String get noMessagesYet => 'No messages yet';

  @override
  String get noMessagesHint =>
      'Chats with sellers, buyers and pet sitters show up here.';

  @override
  String get deleteConversationTitle => 'Delete conversation?';

  @override
  String deleteConversationMsg(String name) {
    return 'It will be removed from your messages only. $name will still have the whole conversation.';
  }

  @override
  String youPrefix(String text) {
    return 'You: $text';
  }

  @override
  String get pleaseSignIn => 'Please sign in';

  @override
  String get cannotLoadNotifications => 'Couldn\'t load notifications';

  @override
  String get noNotificationsYet => 'No notifications yet';

  @override
  String get noNotificationsHint =>
      'When someone applies to adopt your animal, you\'ll see it here.';

  @override
  String get readAll => 'Read all';

  @override
  String get newChat => 'New chat';

  @override
  String get chatHistory => 'Chat history';

  @override
  String get conversationRenamed => 'Conversation renamed';

  @override
  String get thisConversation => 'This conversation';

  @override
  String deleteBotConversationMsg(String title) {
    return '\"$title\" and all its messages will be deleted. This cannot be undone.';
  }

  @override
  String get conversationDeleted => 'Conversation deleted';

  @override
  String get couldNotDelete => 'Could not delete. Please try again';

  @override
  String get noConversationsYet =>
      'No conversations yet.\nAsk PetBot a question to start one.';

  @override
  String get renameChat => 'Rename chat';

  @override
  String get chatName => 'Chat name';

  @override
  String get importantNotice => 'Important Notice: ';

  @override
  String get aiDisclaimer =>
      'This AI assistant provides general pet care information and recommendations. It is not a substitute for a veterinarian.';

  @override
  String get savedAnswer => 'Saved answer';

  @override
  String get notSent => 'Not sent';

  @override
  String get botGreeting => 'How can I help your pet today?';

  @override
  String get botGreetingSub =>
      'Get tips on feeding, grooming, training and everyday care.';

  @override
  String get suggestedQuestions => 'Suggested questions';

  @override
  String get askAboutPetCare => 'Ask about pet care...';

  @override
  String aiQuestionsLeft(int remaining, int limit) {
    return '$remaining of $limit AI questions left today · suggested questions are free';
  }

  @override
  String get conversation => 'Conversation';

  @override
  String get rename => 'Rename';

  @override
  String get aiUnavailable =>
      'Sorry, the AI assistant is temporarily unavailable. Please try again later.';

  @override
  String get cannotConnectCheckRetry =>
      'Could not connect to the server. Please check your connection and try again.';

  @override
  String get couldNotRename => 'Could not rename. Please try again';

  @override
  String get cancelBookingTitle => 'Cancel this booking?';

  @override
  String get cancelSitterMsg =>
      'The sitter will be told. This can\'t be undone.';

  @override
  String cancelPlaceMsg(String place) {
    return 'Its reminder will be removed too. Remember to also call $place to cancel.';
  }

  @override
  String get reasonOptional => 'Reason (optional)';

  @override
  String get cancelBooking => 'Cancel booking';

  @override
  String get rejectRequestTitle => 'Reject this request?';

  @override
  String get ownerWillBeTold => 'The owner will be told.';

  @override
  String get reject => 'Reject';

  @override
  String get markCompletedTitle => 'Mark as completed?';

  @override
  String get ownerCanReview => 'The owner can then rate and review you.';

  @override
  String get complete => 'Complete';

  @override
  String rateSitterTitle(String name) {
    return 'Rate $name';
  }

  @override
  String get yourSitter => 'your sitter';

  @override
  String get howDidItGo => 'How did it go? (optional)';

  @override
  String get submitReview => 'Submit review';

  @override
  String get chatUnavailableBooking => 'Chat isn\'t available for this booking';

  @override
  String get cannotOpenChatRetry => 'Couldn\'t open the chat. Please try again';

  @override
  String get noPhoneNumber => 'No phone number';

  @override
  String get cannotOpenPhone => 'Could not open the phone app';

  @override
  String get cannotOpenMapsApp => 'Could not open maps';

  @override
  String get cannotOpenBrowser => 'Could not open the browser';

  @override
  String get bookingCancelled => 'Booking cancelled';

  @override
  String get bookingAccepted => 'Booking accepted';

  @override
  String get bookingRejected => 'Request rejected';

  @override
  String get bookingCompleted => 'Marked as completed';

  @override
  String get reviewSubmitted => 'Thanks for your review!';

  @override
  String get vets => 'Vets';

  @override
  String get findAClinic => 'Find a clinic';

  @override
  String get sitters => 'Sitters';

  @override
  String get bookASitter => 'Book a sitter';

  @override
  String get hotels => 'Hotels';

  @override
  String get petBoarding => 'Pet boarding';

  @override
  String get sitterMode => 'Sitter mode';

  @override
  String get yourBookingRequests => 'Your booking requests';

  @override
  String newRequestsWaiting(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count new requests waiting',
      one: '1 new request waiting',
    );
    return '$_temp0';
  }

  @override
  String get allTypes => 'All types';

  @override
  String fromPrice(String price) {
    return 'from $price';
  }

  @override
  String get verified => '✓ Verified';

  @override
  String get noAddress => 'No address';

  @override
  String get myBookings => 'My Bookings';

  @override
  String get bookings => 'Bookings';

  @override
  String noBookingsInTab(String tab) {
    return 'No $tab bookings';
  }

  @override
  String get noUpcomingBookingsHint =>
      'Find a vet, book a sitter or a pet hotel above.';

  @override
  String get theyWillShowHere => 'They will show up here.';

  @override
  String get didYouBookAppointment => 'Did you book an appointment?';

  @override
  String get didYouBookStay => 'Did you book a stay?';

  @override
  String saveBookingPrompt(String place) {
    return 'At $place? Save the date and time here. We\'ll remind you and keep it in My Bookings.';
  }

  @override
  String get yesSaveIt => 'Yes, save it';

  @override
  String get vetClinics => 'Vet clinics';

  @override
  String get petHotels => 'Pet hotels';

  @override
  String get locationOffKL =>
      'Location is off, so this is around Kuala Lumpur. Drag the map and tap Search this area.';

  @override
  String withinKm(int km) {
    return 'Within $km km';
  }

  @override
  String get searchingMap => 'Searching the map...';

  @override
  String get searchThisArea => 'Search this area';

  @override
  String get nothingFoundHere =>
      'Nothing found here. Try a bigger distance or the list.';

  @override
  String get searchingMapSlow =>
      'Searching the map... the first search of an area can take up to a minute.';

  @override
  String get nothingFoundNearby => 'Nothing found nearby';

  @override
  String get notEveryPlaceListed =>
      'Not every place may be listed. Try a bigger distance or Google Maps below.';

  @override
  String get notOnTheList => 'Not on the list?';

  @override
  String get chooseService => 'Choose a service';

  @override
  String get pickStartFuture => 'Pick a start time in the future';

  @override
  String get endAfterStart => 'The end must be after the start';

  @override
  String get bookingMax60Days => 'A booking can be at most 60 days';

  @override
  String get bookingRequestSent => 'Booking request sent';

  @override
  String bookName(String name) {
    return 'Book $name';
  }

  @override
  String get sitterLower => 'sitter';

  @override
  String get service => 'Service';

  @override
  String get specialInstructionsOptional => 'Special instructions (optional)';

  @override
  String get specialInstructionsHint =>
      'Feeding amounts, habits, where the leash is...';

  @override
  String get emergencyContactOptional => 'Emergency contact (optional)';

  @override
  String get emergencyContactHint => 'Name and phone, e.g. Ali 012-345 6789';

  @override
  String get paySitterDirectly =>
      'Pay the sitter directly. The sitter confirms the request first.';

  @override
  String get sendBookingRequest => 'Send booking request';

  @override
  String get addPetFirstShort => 'Add a pet first.';

  @override
  String get thisSitter => 'This sitter';

  @override
  String sitterDoesntTakeCare(String sitter, String pets, String species) {
    return '$sitter doesn\'t take care of $pets ($species).';
  }

  @override
  String get starts => 'Starts';

  @override
  String get oneVisitADay =>
      'One visit a day at the start time, until the end date.';

  @override
  String get purposeCheckup => 'Check-up';

  @override
  String get purposeSurgery => 'Surgery';

  @override
  String get purposeDental => 'Dental';

  @override
  String get enterClinicName => 'Enter the clinic name';

  @override
  String get enterHotelName => 'Enter the hotel name';

  @override
  String get checkoutAfterCheckin => 'Check-out must be after check-in';

  @override
  String get enterValidPrice => 'Enter a valid price';

  @override
  String get bookingSaved => 'Booking saved';

  @override
  String get saveAppointment => 'Save appointment';

  @override
  String get saveHotelStay => 'Save hotel stay';

  @override
  String get clinic => 'Clinic';

  @override
  String get clinicName => 'Clinic name';

  @override
  String get hotelName => 'Hotel name';

  @override
  String get addressOptional => 'Address (optional)';

  @override
  String get whatIsItFor => 'What is it for?';

  @override
  String get purposeOtherHint => 'e.g. Skin allergy follow-up';

  @override
  String get priceOptional => 'Price (optional)';

  @override
  String get priceQuotedOptional => 'Price quoted (optional)';

  @override
  String get priceHint => 'e.g. 80';

  @override
  String get diet => 'Diet';

  @override
  String get dietHint => 'e.g. 1 cup dry food twice a day';

  @override
  String get medicationHint => 'e.g. Heartworm pill on Sunday';

  @override
  String get careInstructionsOptional => 'Care instructions (optional)';

  @override
  String get hotelNotesHint => 'Vaccination proof, habits, toys...';

  @override
  String get remindAppointment => 'Remind me of the appointment';

  @override
  String get remindCheckin => 'Remind me of check-in';

  @override
  String get saveBooking => 'Save booking';

  @override
  String get appointment => 'Appointment';

  @override
  String get checkIn => 'Check-in';

  @override
  String get checkOut => 'Check-out';

  @override
  String nightsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count nights',
      one: '1 night',
    );
    return '$_temp0';
  }

  @override
  String get review => 'Review';

  @override
  String get status => 'Status';

  @override
  String typeBooking(String type) {
    return '$type booking';
  }

  @override
  String bookedBy(String name) {
    return 'Booked by $name';
  }

  @override
  String reasonText(String reason) {
    return 'Reason: $reason';
  }

  @override
  String get checkInOut => 'Check-in → check-out';

  @override
  String get pets => 'Pets';

  @override
  String get priceYouEntered => 'Price (you entered)';

  @override
  String get specialInstructions => 'Special instructions';

  @override
  String get emergencyContact => 'Emergency contact';

  @override
  String get owner => 'Owner';

  @override
  String get place => 'Place';

  @override
  String get address => 'Address';

  @override
  String get contact => 'Contact';

  @override
  String get directions => 'Directions';

  @override
  String get accept => 'Accept';

  @override
  String get markAsCompleted => 'Mark as completed';

  @override
  String get rateAndReview => 'Rate & review';

  @override
  String get cannotCancelUnder24h =>
      'Less than 24 hours to go, so it can no longer be cancelled in the app. Chat or call the sitter.';

  @override
  String get waitingSitterAccept =>
      'Waiting for the sitter to accept. You\'ll get a notification.';

  @override
  String get canCompleteOnceStarts =>
      'You can mark it as completed once the booking starts.';

  @override
  String get sitterNotFound => 'Sitter not found';

  @override
  String get about => 'About';

  @override
  String get services => 'Services';

  @override
  String reviewsCount(int count) {
    return 'Reviews ($count)';
  }

  @override
  String get noReviewsYet => 'No reviews yet';

  @override
  String get serviceArea => 'Service area';

  @override
  String distanceAwayShort(String distance) {
    return '$distance away';
  }

  @override
  String get experience => 'Experience';

  @override
  String yearsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count years',
      one: '1 year',
    );
    return '$_temp0';
  }

  @override
  String get takesCareOf => 'Takes care of';

  @override
  String get thisIsYourProfile => 'This is your profile';

  @override
  String get noSittersFound => 'No sitters found';

  @override
  String get tryAnotherArea => 'Try another area or fewer filters.';

  @override
  String get petSitters => 'Pet sitters';

  @override
  String get sitterSearchHint => 'Area or name, e.g. Bangsar';

  @override
  String get clear => 'Clear';

  @override
  String get animal => 'Animal';

  @override
  String get priceAnyService => 'Price (any service)';

  @override
  String priceForService(String service) {
    return 'Price ($service)';
  }

  @override
  String upToPrice(String price) {
    return 'Up to $price';
  }

  @override
  String get rating => 'Rating';

  @override
  String get showSitters => 'Show sitters';

  @override
  String get requests => 'Requests';

  @override
  String get past => 'Past';

  @override
  String tabWithCount(String label, int count) {
    return '$label ($count)';
  }

  @override
  String get noNewRequests => 'No new requests';

  @override
  String get noPastBookings => 'No past bookings';

  @override
  String get ownerRequestsShowHere => 'Owners\' booking requests show up here.';

  @override
  String get acceptedShowHere => 'Accepted bookings show up here.';

  @override
  String get sitterModeTitle => 'Sitter Mode';

  @override
  String get planPrice => 'RM19.90 / month';

  @override
  String get bioRequired => 'Tell owners a little about yourself';

  @override
  String get enterYearsExperience => 'Enter your years of experience';

  @override
  String get max60Years => 'Must be 60 years or less';

  @override
  String get enterAreaCover => 'Enter the area you cover';

  @override
  String get chooseOneAnimal => 'Choose at least one animal';

  @override
  String get pinYourLocationMap => 'Pin your location on the map';

  @override
  String get chooseOneService => 'Choose at least one service';

  @override
  String get enterAPrice => 'Enter a price';

  @override
  String get whereBased => 'Where are you based?';

  @override
  String get ownersNearbyFirst => 'Owners nearby see you first';

  @override
  String get profileSaved => 'Profile saved';

  @override
  String get cannotOpenPayment => 'Couldn\'t open the payment page';

  @override
  String get nowPetSitter => 'You\'re now a pet sitter!';

  @override
  String get cancelSubscriptionTitle => 'Cancel subscription?';

  @override
  String get stayListedPeriod =>
      'You will stay listed until the end of the period you paid for.';

  @override
  String stayListedUntil(String date) {
    return 'You will stay listed until $date. After that owners can\'t find or book you, but you can finish accepted bookings.';
  }

  @override
  String get cancelSubscription => 'Cancel subscription';

  @override
  String get subscriptionCancelled => 'Subscription cancelled';

  @override
  String continueToPayment(String price) {
    return 'Continue to payment · $price';
  }

  @override
  String get sitterSubscription => 'Sitter subscription';

  @override
  String subCancelledMsg(String date) {
    return 'You stay listed until $date. After that owners can\'t find or book you.';
  }

  @override
  String subActive(String price) {
    return 'Active · $price';
  }

  @override
  String subActiveMsg(String date) {
    return 'Owners can find and book you. Renews on $date.';
  }

  @override
  String get paymentFailed => 'Payment failed';

  @override
  String get paymentFailedMsg =>
      'You are hidden from owners. Pay again to get new bookings. You can still finish accepted bookings.';

  @override
  String get subscriptionEnded => 'Subscription ended';

  @override
  String get subscriptionEndedMsg =>
      'You are hidden from owners. Subscribe again to get new bookings. You can still finish accepted bookings.';

  @override
  String get subscribeIntro =>
      'Fill in your profile, then pay to start getting bookings straight away. Cancel anytime.';

  @override
  String get aboutYou => 'About you';

  @override
  String get aboutYouHint =>
      'Your experience with pets, your home, how you care for them';

  @override
  String get yearsOfExperience => 'Years of experience';

  @override
  String get yearsHint => 'e.g. 3';

  @override
  String get animalsYouLookAfter => 'Animals you look after';

  @override
  String get areaYouCover => 'Area you cover';

  @override
  String get areaCoverHint => 'e.g. Petaling Jaya, Subang';

  @override
  String get pinYourLocation => 'Pin your location';

  @override
  String get locationPinned => 'Location pinned';

  @override
  String get servicesYouOffer => 'Services you offer';

  @override
  String servicePriceLabel(String service, String unit) {
    return '$service price (RM per $unit)';
  }

  @override
  String get servicePriceHint => 'e.g. 30';

  @override
  String get subscriptionWillRenew => 'Your subscription will keep renewing';

  @override
  String get keepSubscription => 'Keep my subscription';
}
