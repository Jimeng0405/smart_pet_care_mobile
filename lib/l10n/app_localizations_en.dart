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
}
