import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_ms.dart';
import 'app_localizations_zh.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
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
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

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
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('ms'),
    Locale('zh'),
  ];

  /// No description provided for @appTitle.
  ///
  /// In en, this message translates to:
  /// **'Smart Pet Care'**
  String get appTitle;

  /// No description provided for @tryAgain.
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get tryAgain;

  /// No description provided for @maintenanceTitle.
  ///
  /// In en, this message translates to:
  /// **'Under maintenance'**
  String get maintenanceTitle;

  /// No description provided for @maintenanceMessage.
  ///
  /// In en, this message translates to:
  /// **'Smart Pet Care is under maintenance. Please try again later.'**
  String get maintenanceMessage;

  /// No description provided for @pullDownToRefresh.
  ///
  /// In en, this message translates to:
  /// **'Pull down to refresh'**
  String get pullDownToRefresh;

  /// No description provided for @sectionOffTitle.
  ///
  /// In en, this message translates to:
  /// **'Temporarily unavailable'**
  String get sectionOffTitle;

  /// No description provided for @sectionOffMessage.
  ///
  /// In en, this message translates to:
  /// **'This section is turned off for now. Please try again later.'**
  String get sectionOffMessage;

  /// No description provided for @ok.
  ///
  /// In en, this message translates to:
  /// **'OK'**
  String get ok;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @done.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get done;

  /// No description provided for @save.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get save;

  /// No description provided for @edit.
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get edit;

  /// No description provided for @details.
  ///
  /// In en, this message translates to:
  /// **'Details'**
  String get details;

  /// No description provided for @delete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get delete;

  /// No description provided for @continueLabel.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get continueLabel;

  /// No description provided for @comingSoon.
  ///
  /// In en, this message translates to:
  /// **'Coming soon'**
  String get comingSoon;

  /// No description provided for @notAvailableYet.
  ///
  /// In en, this message translates to:
  /// **'{feature} is not available yet.'**
  String notAvailableYet(String feature);

  /// No description provided for @somethingWentWrong.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong'**
  String get somethingWentWrong;

  /// No description provided for @cannotConnect.
  ///
  /// In en, this message translates to:
  /// **'Could not connect to the server. Please try again'**
  String get cannotConnect;

  /// No description provided for @noInternet.
  ///
  /// In en, this message translates to:
  /// **'No internet connection. Please try again'**
  String get noInternet;

  /// No description provided for @tooManyRequests.
  ///
  /// In en, this message translates to:
  /// **'Too many requests. Please try again later'**
  String get tooManyRequests;

  /// No description provided for @email.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get email;

  /// No description provided for @emailHint.
  ///
  /// In en, this message translates to:
  /// **'Enter your email address'**
  String get emailHint;

  /// No description provided for @emailEmpty.
  ///
  /// In en, this message translates to:
  /// **'Your email is empty'**
  String get emailEmpty;

  /// No description provided for @emailInvalid.
  ///
  /// In en, this message translates to:
  /// **'Please enter a valid email address'**
  String get emailInvalid;

  /// No description provided for @password.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get password;

  /// No description provided for @passwordHint.
  ///
  /// In en, this message translates to:
  /// **'Enter your password'**
  String get passwordHint;

  /// No description provided for @passwordEmpty.
  ///
  /// In en, this message translates to:
  /// **'Your password is empty'**
  String get passwordEmpty;

  /// No description provided for @welcomeTitle1.
  ///
  /// In en, this message translates to:
  /// **'Welcome to Smart Pet Care'**
  String get welcomeTitle1;

  /// No description provided for @welcomeSubtitle1.
  ///
  /// In en, this message translates to:
  /// **'Everything your pet needs, all in one place. Let\'s give them the best care together'**
  String get welcomeSubtitle1;

  /// No description provided for @welcomeTitle2.
  ///
  /// In en, this message translates to:
  /// **'Trusted Vet Care'**
  String get welcomeTitle2;

  /// No description provided for @welcomeSubtitle2.
  ///
  /// In en, this message translates to:
  /// **'Find nearby vets, book appointments and keep track of your pet\'s health records'**
  String get welcomeSubtitle2;

  /// No description provided for @welcomeTitle3.
  ///
  /// In en, this message translates to:
  /// **'Pet Marketplace'**
  String get welcomeTitle3;

  /// No description provided for @welcomeSubtitle3.
  ///
  /// In en, this message translates to:
  /// **'Shop food, toys and supplies for your pet anytime, anywhere'**
  String get welcomeSubtitle3;

  /// No description provided for @next.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get next;

  /// No description provided for @getStarted.
  ///
  /// In en, this message translates to:
  /// **'Get started'**
  String get getStarted;

  /// No description provided for @login.
  ///
  /// In en, this message translates to:
  /// **'Login'**
  String get login;

  /// No description provided for @register.
  ///
  /// In en, this message translates to:
  /// **'Register'**
  String get register;

  /// No description provided for @otherSignInOptions.
  ///
  /// In en, this message translates to:
  /// **'Or choose another sign-in option'**
  String get otherSignInOptions;

  /// No description provided for @forgotPasswordLink.
  ///
  /// In en, this message translates to:
  /// **'Forgot Password?'**
  String get forgotPasswordLink;

  /// No description provided for @incorrectEmailOrPassword.
  ///
  /// In en, this message translates to:
  /// **'Incorrect Email or Password'**
  String get incorrectEmailOrPassword;

  /// No description provided for @verificationEmailResent.
  ///
  /// In en, this message translates to:
  /// **'A new verification email has been sent to {email}'**
  String verificationEmailResent(String email);

  /// No description provided for @mustVerifyEmail.
  ///
  /// In en, this message translates to:
  /// **'You must verify your email address first'**
  String get mustVerifyEmail;

  /// No description provided for @couldNotSendEmail.
  ///
  /// In en, this message translates to:
  /// **'Could not send the email. Please try again'**
  String get couldNotSendEmail;

  /// No description provided for @resetLinkSent.
  ///
  /// In en, this message translates to:
  /// **'If an account exists for {email}, a reset link has been sent'**
  String resetLinkSent(String email);

  /// No description provided for @googleLoginFailed.
  ///
  /// In en, this message translates to:
  /// **'Google login failed. Please try again'**
  String get googleLoginFailed;

  /// No description provided for @emailUsedByOtherMethod.
  ///
  /// In en, this message translates to:
  /// **'This email is already registered with another method'**
  String get emailUsedByOtherMethod;

  /// No description provided for @forgotPasswordTitle.
  ///
  /// In en, this message translates to:
  /// **'Forgot password?'**
  String get forgotPasswordTitle;

  /// No description provided for @forgotPasswordBody.
  ///
  /// In en, this message translates to:
  /// **'Enter your email and we\'ll send you a reset password link.'**
  String get forgotPasswordBody;

  /// No description provided for @sendResetLink.
  ///
  /// In en, this message translates to:
  /// **'Send reset link'**
  String get sendResetLink;

  /// No description provided for @backToLogin.
  ///
  /// In en, this message translates to:
  /// **'Back to login'**
  String get backToLogin;

  /// No description provided for @verifyEmailTitle.
  ///
  /// In en, this message translates to:
  /// **'Verify your email'**
  String get verifyEmailTitle;

  /// No description provided for @verifyEmailBody.
  ///
  /// In en, this message translates to:
  /// **'Please open the verification email we sent you and confirm your account before signing in.'**
  String get verifyEmailBody;

  /// No description provided for @resendEmail.
  ///
  /// In en, this message translates to:
  /// **'Resend email'**
  String get resendEmail;

  /// No description provided for @registerSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Enter your details below & free sign up'**
  String get registerSubtitle;

  /// No description provided for @username.
  ///
  /// In en, this message translates to:
  /// **'Username'**
  String get username;

  /// No description provided for @usernameHint.
  ///
  /// In en, this message translates to:
  /// **'Enter your user name'**
  String get usernameHint;

  /// No description provided for @confirmPassword.
  ///
  /// In en, this message translates to:
  /// **'Confirm your password'**
  String get confirmPassword;

  /// No description provided for @nameEmpty.
  ///
  /// In en, this message translates to:
  /// **'Your name is empty'**
  String get nameEmpty;

  /// No description provided for @nameTooShort.
  ///
  /// In en, this message translates to:
  /// **'Your name is too short'**
  String get nameTooShort;

  /// No description provided for @passwordRule.
  ///
  /// In en, this message translates to:
  /// **'Password must be at least 8 characters with a letter and a number'**
  String get passwordRule;

  /// No description provided for @passwordMismatch.
  ///
  /// In en, this message translates to:
  /// **'Your password did not match'**
  String get passwordMismatch;

  /// No description provided for @registerEmailSent.
  ///
  /// In en, this message translates to:
  /// **'An email has been sent to verify your account. Please open that email and confirm your identity'**
  String get registerEmailSent;

  /// No description provided for @emailAlreadyUsed.
  ///
  /// In en, this message translates to:
  /// **'This email address has already been registered'**
  String get emailAlreadyUsed;

  /// No description provided for @emailBadlyFormatted.
  ///
  /// In en, this message translates to:
  /// **'This email address is badly formatted'**
  String get emailBadlyFormatted;

  /// No description provided for @passwordTooWeak.
  ///
  /// In en, this message translates to:
  /// **'Your password is too weak'**
  String get passwordTooWeak;

  /// No description provided for @registerFailed.
  ///
  /// In en, this message translates to:
  /// **'Register failed. Please try again'**
  String get registerFailed;

  /// No description provided for @phoneLogin.
  ///
  /// In en, this message translates to:
  /// **'Phone Login'**
  String get phoneLogin;

  /// No description provided for @codeSentTo.
  ///
  /// In en, this message translates to:
  /// **'Enter the 6 digit code sent to {phone}'**
  String codeSentTo(String phone);

  /// No description provided for @weWillSendCode.
  ///
  /// In en, this message translates to:
  /// **'We will send a verification code to your phone'**
  String get weWillSendCode;

  /// No description provided for @verificationCode.
  ///
  /// In en, this message translates to:
  /// **'Verification Code'**
  String get verificationCode;

  /// No description provided for @codeHint.
  ///
  /// In en, this message translates to:
  /// **'Enter the 6 digit code'**
  String get codeHint;

  /// No description provided for @phoneNumber.
  ///
  /// In en, this message translates to:
  /// **'Phone Number'**
  String get phoneNumber;

  /// No description provided for @phoneHint.
  ///
  /// In en, this message translates to:
  /// **'Enter your mobile number'**
  String get phoneHint;

  /// No description provided for @changeNumber.
  ///
  /// In en, this message translates to:
  /// **'Change number'**
  String get changeNumber;

  /// No description provided for @resendCode.
  ///
  /// In en, this message translates to:
  /// **'Resend code'**
  String get resendCode;

  /// No description provided for @verify.
  ///
  /// In en, this message translates to:
  /// **'Verify'**
  String get verify;

  /// No description provided for @sendCode.
  ///
  /// In en, this message translates to:
  /// **'Send Code'**
  String get sendCode;

  /// No description provided for @mobileEmpty.
  ///
  /// In en, this message translates to:
  /// **'Your mobile number is empty'**
  String get mobileEmpty;

  /// No description provided for @mobileInvalid.
  ///
  /// In en, this message translates to:
  /// **'Please enter a valid mobile number'**
  String get mobileInvalid;

  /// No description provided for @phoneInvalid.
  ///
  /// In en, this message translates to:
  /// **'This phone number is invalid'**
  String get phoneInvalid;

  /// No description provided for @tooManyAttempts.
  ///
  /// In en, this message translates to:
  /// **'Too many attempts. Please try again later'**
  String get tooManyAttempts;

  /// No description provided for @sendCodeFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to send the code. Please try again'**
  String get sendCodeFailed;

  /// No description provided for @codeSentToast.
  ///
  /// In en, this message translates to:
  /// **'A verification code has been sent to {phone}'**
  String codeSentToast(String phone);

  /// No description provided for @enterSixDigitCode.
  ///
  /// In en, this message translates to:
  /// **'Please enter the 6 digit code'**
  String get enterSixDigitCode;

  /// No description provided for @codeIncorrect.
  ///
  /// In en, this message translates to:
  /// **'The verification code is incorrect'**
  String get codeIncorrect;

  /// No description provided for @codeExpired.
  ///
  /// In en, this message translates to:
  /// **'The code has expired. Please resend the code'**
  String get codeExpired;

  /// No description provided for @phoneLoginFailed.
  ///
  /// In en, this message translates to:
  /// **'Phone login failed. Please try again'**
  String get phoneLoginFailed;

  /// No description provided for @permissionsTitle.
  ///
  /// In en, this message translates to:
  /// **'Permissions'**
  String get permissionsTitle;

  /// No description provided for @permissionsIntro.
  ///
  /// In en, this message translates to:
  /// **'Smart Pet Care needs a few permissions to work at its best:'**
  String get permissionsIntro;

  /// No description provided for @notifications.
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get notifications;

  /// No description provided for @notificationsPermissionDesc.
  ///
  /// In en, this message translates to:
  /// **'Get reminders for feeding, vaccinations and vet appointments'**
  String get notificationsPermissionDesc;

  /// No description provided for @location.
  ///
  /// In en, this message translates to:
  /// **'Location'**
  String get location;

  /// No description provided for @locationPermissionDesc.
  ///
  /// In en, this message translates to:
  /// **'Find nearby vets, clinics and pet shops'**
  String get locationPermissionDesc;

  /// No description provided for @changeAnytime.
  ///
  /// In en, this message translates to:
  /// **'You can change this anytime in Settings.'**
  String get changeAnytime;

  /// No description provided for @tabHome.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get tabHome;

  /// No description provided for @tabSearch.
  ///
  /// In en, this message translates to:
  /// **'Search'**
  String get tabSearch;

  /// No description provided for @tabPlay.
  ///
  /// In en, this message translates to:
  /// **'Play'**
  String get tabPlay;

  /// No description provided for @tabMessage.
  ///
  /// In en, this message translates to:
  /// **'Message'**
  String get tabMessage;

  /// No description provided for @tabBookings.
  ///
  /// In en, this message translates to:
  /// **'Bookings'**
  String get tabBookings;

  /// No description provided for @tabCommunity.
  ///
  /// In en, this message translates to:
  /// **'Community'**
  String get tabCommunity;

  /// No description provided for @tabPetBot.
  ///
  /// In en, this message translates to:
  /// **'PetBot'**
  String get tabPetBot;

  /// No description provided for @tabMarket.
  ///
  /// In en, this message translates to:
  /// **'Market'**
  String get tabMarket;

  /// No description provided for @tabProfile.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get tabProfile;

  /// No description provided for @helloName.
  ///
  /// In en, this message translates to:
  /// **'Hello, {name}'**
  String helloName(String name);

  /// No description provided for @hello.
  ///
  /// In en, this message translates to:
  /// **'Hello'**
  String get hello;

  /// No description provided for @addShort.
  ///
  /// In en, this message translates to:
  /// **'Add'**
  String get addShort;

  /// No description provided for @noPetsYet.
  ///
  /// In en, this message translates to:
  /// **'No pets yet'**
  String get noPetsYet;

  /// No description provided for @addFirstPet.
  ///
  /// In en, this message translates to:
  /// **'Add your first pet to see their daily tasks here.'**
  String get addFirstPet;

  /// No description provided for @addPet.
  ///
  /// In en, this message translates to:
  /// **'Add Pet'**
  String get addPet;

  /// No description provided for @addReminder.
  ///
  /// In en, this message translates to:
  /// **'Add reminder'**
  String get addReminder;

  /// No description provided for @myReminders.
  ///
  /// In en, this message translates to:
  /// **'My reminders'**
  String get myReminders;

  /// No description provided for @seeAll.
  ///
  /// In en, this message translates to:
  /// **'See all'**
  String get seeAll;

  /// No description provided for @seeAllCount.
  ///
  /// In en, this message translates to:
  /// **'See all ({count})'**
  String seeAllCount(int count);

  /// No description provided for @noUpcomingRemindersHome.
  ///
  /// In en, this message translates to:
  /// **'No upcoming reminders. Tap Add reminder to create one.'**
  String get noUpcomingRemindersHome;

  /// No description provided for @nothingDueToday.
  ///
  /// In en, this message translates to:
  /// **'Nothing due today'**
  String get nothingDueToday;

  /// No description provided for @todaysTasks.
  ///
  /// In en, this message translates to:
  /// **'Today\'s tasks'**
  String get todaysTasks;

  /// No description provided for @allDone.
  ///
  /// In en, this message translates to:
  /// **'All done'**
  String get allDone;

  /// No description provided for @leftCount.
  ///
  /// In en, this message translates to:
  /// **'{count} left'**
  String leftCount(int count);

  /// No description provided for @overdue.
  ///
  /// In en, this message translates to:
  /// **'Overdue'**
  String get overdue;

  /// No description provided for @skipped.
  ///
  /// In en, this message translates to:
  /// **'Skipped'**
  String get skipped;

  /// No description provided for @moved.
  ///
  /// In en, this message translates to:
  /// **'Moved'**
  String get moved;

  /// No description provided for @noUpcomingAppointments.
  ///
  /// In en, this message translates to:
  /// **'No upcoming appointments'**
  String get noUpcomingAppointments;

  /// No description provided for @upcomingAppointments.
  ///
  /// In en, this message translates to:
  /// **'Upcoming appointments'**
  String get upcomingAppointments;

  /// No description provided for @taskUpdateFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not update the task. Please try again'**
  String get taskUpdateFailed;

  /// No description provided for @chat.
  ///
  /// In en, this message translates to:
  /// **'Chat'**
  String get chat;

  /// No description provided for @ageUnknown.
  ///
  /// In en, this message translates to:
  /// **'Age unknown'**
  String get ageUnknown;

  /// No description provided for @ageDays.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 day} other{{count} days}}'**
  String ageDays(int count);

  /// No description provided for @ageMonths.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 mo} other{{count} mos}}'**
  String ageMonths(int count);

  /// No description provided for @ageYears.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 yr} other{{count} yrs}}'**
  String ageYears(int count);

  /// No description provided for @today.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get today;

  /// No description provided for @tomorrow.
  ///
  /// In en, this message translates to:
  /// **'Tomorrow'**
  String get tomorrow;

  /// No description provided for @yesterday.
  ///
  /// In en, this message translates to:
  /// **'Yesterday'**
  String get yesterday;

  /// No description provided for @reminders.
  ///
  /// In en, this message translates to:
  /// **'Reminders'**
  String get reminders;

  /// No description provided for @history.
  ///
  /// In en, this message translates to:
  /// **'History'**
  String get history;

  /// No description provided for @addPetFirst.
  ///
  /// In en, this message translates to:
  /// **'Add a pet first to set reminders for it.'**
  String get addPetFirst;

  /// No description provided for @noUpcomingReminders.
  ///
  /// In en, this message translates to:
  /// **'No upcoming reminders'**
  String get noUpcomingReminders;

  /// No description provided for @tapAddReminder.
  ///
  /// In en, this message translates to:
  /// **'Tap Add reminder to create one.'**
  String get tapAddReminder;

  /// No description provided for @nothingDueOnDay.
  ///
  /// In en, this message translates to:
  /// **'Nothing due on this day'**
  String get nothingDueOnDay;

  /// No description provided for @completed.
  ///
  /// In en, this message translates to:
  /// **'Completed'**
  String get completed;

  /// No description provided for @deleted.
  ///
  /// In en, this message translates to:
  /// **'Deleted'**
  String get deleted;

  /// No description provided for @noDeleted7Days.
  ///
  /// In en, this message translates to:
  /// **'No reminders deleted in the last 7 days'**
  String get noDeleted7Days;

  /// No description provided for @remove.
  ///
  /// In en, this message translates to:
  /// **'Remove'**
  String get remove;

  /// No description provided for @removedFromHistory.
  ///
  /// In en, this message translates to:
  /// **'Removed from history'**
  String get removedFromHistory;

  /// No description provided for @noCompleted7Days.
  ///
  /// In en, this message translates to:
  /// **'Nothing completed in the last 7 days'**
  String get noCompleted7Days;

  /// No description provided for @doneAt.
  ///
  /// In en, this message translates to:
  /// **'Done {when}'**
  String doneAt(String when);

  /// No description provided for @skippedAt.
  ///
  /// In en, this message translates to:
  /// **'Skipped {when}'**
  String skippedAt(String when);

  /// No description provided for @deletedAt.
  ///
  /// In en, this message translates to:
  /// **'Deleted {when}'**
  String deletedAt(String when);

  /// No description provided for @addReminderTitle.
  ///
  /// In en, this message translates to:
  /// **'Add Reminder'**
  String get addReminderTitle;

  /// No description provided for @type.
  ///
  /// In en, this message translates to:
  /// **'Type'**
  String get type;

  /// No description provided for @title.
  ///
  /// In en, this message translates to:
  /// **'Title'**
  String get title;

  /// No description provided for @portion.
  ///
  /// In en, this message translates to:
  /// **'Portion'**
  String get portion;

  /// No description provided for @portionHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. 1 cup dry food'**
  String get portionHint;

  /// No description provided for @dose.
  ///
  /// In en, this message translates to:
  /// **'Dose'**
  String get dose;

  /// No description provided for @doseHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. 1 tablet with food, as the vet said'**
  String get doseHint;

  /// No description provided for @locationOptional.
  ///
  /// In en, this message translates to:
  /// **'Location (optional)'**
  String get locationOptional;

  /// No description provided for @locationHint.
  ///
  /// In en, this message translates to:
  /// **'Clinic or address'**
  String get locationHint;

  /// No description provided for @notesOptional.
  ///
  /// In en, this message translates to:
  /// **'Notes (optional)'**
  String get notesOptional;

  /// No description provided for @notesHint.
  ///
  /// In en, this message translates to:
  /// **'Anything to remember'**
  String get notesHint;

  /// No description provided for @saveChanges.
  ///
  /// In en, this message translates to:
  /// **'Save changes'**
  String get saveChanges;

  /// No description provided for @deleteReminder.
  ///
  /// In en, this message translates to:
  /// **'Delete reminder'**
  String get deleteReminder;

  /// No description provided for @allPets.
  ///
  /// In en, this message translates to:
  /// **'All pets'**
  String get allPets;

  /// No description provided for @pet.
  ///
  /// In en, this message translates to:
  /// **'Pet'**
  String get pet;

  /// No description provided for @forWhichPets.
  ///
  /// In en, this message translates to:
  /// **'For which pets?'**
  String get forWhichPets;

  /// No description provided for @when.
  ///
  /// In en, this message translates to:
  /// **'When'**
  String get when;

  /// No description provided for @startsOn.
  ///
  /// In en, this message translates to:
  /// **'Starts on'**
  String get startsOn;

  /// No description provided for @repeat.
  ///
  /// In en, this message translates to:
  /// **'Repeat'**
  String get repeat;

  /// No description provided for @onTheseDays.
  ///
  /// In en, this message translates to:
  /// **'On these days'**
  String get onTheseDays;

  /// No description provided for @everyHowManyDays.
  ///
  /// In en, this message translates to:
  /// **'Every how many days?'**
  String get everyHowManyDays;

  /// No description provided for @days.
  ///
  /// In en, this message translates to:
  /// **'days'**
  String get days;

  /// No description provided for @ends.
  ///
  /// In en, this message translates to:
  /// **'Ends'**
  String get ends;

  /// No description provided for @never.
  ///
  /// In en, this message translates to:
  /// **'Never'**
  String get never;

  /// No description provided for @endsOn.
  ///
  /// In en, this message translates to:
  /// **'On {date}'**
  String endsOn(String date);

  /// No description provided for @hintBreakfast.
  ///
  /// In en, this message translates to:
  /// **'e.g. Breakfast'**
  String get hintBreakfast;

  /// No description provided for @hintHeartworm.
  ///
  /// In en, this message translates to:
  /// **'e.g. Heartworm pill'**
  String get hintHeartworm;

  /// No description provided for @hintRabies.
  ///
  /// In en, this message translates to:
  /// **'e.g. Rabies booster'**
  String get hintRabies;

  /// No description provided for @hintDeworming.
  ///
  /// In en, this message translates to:
  /// **'e.g. Deworming tablet'**
  String get hintDeworming;

  /// No description provided for @hintEveningWalk.
  ///
  /// In en, this message translates to:
  /// **'e.g. Evening walk'**
  String get hintEveningWalk;

  /// No description provided for @hintCheckup.
  ///
  /// In en, this message translates to:
  /// **'e.g. Annual checkup'**
  String get hintCheckup;

  /// No description provided for @hintGeneric.
  ///
  /// In en, this message translates to:
  /// **'e.g. {example}'**
  String hintGeneric(String example);

  /// No description provided for @list.
  ///
  /// In en, this message translates to:
  /// **'List'**
  String get list;

  /// No description provided for @calendar.
  ///
  /// In en, this message translates to:
  /// **'Calendar'**
  String get calendar;

  /// No description provided for @time.
  ///
  /// In en, this message translates to:
  /// **'Time'**
  String get time;

  /// No description provided for @nothingComingUp.
  ///
  /// In en, this message translates to:
  /// **'Nothing coming up'**
  String get nothingComingUp;

  /// No description provided for @nextAt.
  ///
  /// In en, this message translates to:
  /// **'Next · {when}'**
  String nextAt(String when);

  /// No description provided for @overdueAt.
  ///
  /// In en, this message translates to:
  /// **'Overdue · {when}'**
  String overdueAt(String when);

  /// No description provided for @typeFeeding.
  ///
  /// In en, this message translates to:
  /// **'Feeding'**
  String get typeFeeding;

  /// No description provided for @typeMedication.
  ///
  /// In en, this message translates to:
  /// **'Medication'**
  String get typeMedication;

  /// No description provided for @typeGrooming.
  ///
  /// In en, this message translates to:
  /// **'Grooming'**
  String get typeGrooming;

  /// No description provided for @typeBath.
  ///
  /// In en, this message translates to:
  /// **'Bath'**
  String get typeBath;

  /// No description provided for @typeNail.
  ///
  /// In en, this message translates to:
  /// **'Nail trim'**
  String get typeNail;

  /// No description provided for @typeVaccination.
  ///
  /// In en, this message translates to:
  /// **'Vaccination'**
  String get typeVaccination;

  /// No description provided for @typeDeworming.
  ///
  /// In en, this message translates to:
  /// **'Deworming'**
  String get typeDeworming;

  /// No description provided for @typeWalk.
  ///
  /// In en, this message translates to:
  /// **'Walk'**
  String get typeWalk;

  /// No description provided for @typeAppointment.
  ///
  /// In en, this message translates to:
  /// **'Vet visit'**
  String get typeAppointment;

  /// No description provided for @typeOther.
  ///
  /// In en, this message translates to:
  /// **'Custom'**
  String get typeOther;

  /// No description provided for @repeatOnce.
  ///
  /// In en, this message translates to:
  /// **'Once'**
  String get repeatOnce;

  /// No description provided for @repeatDaily.
  ///
  /// In en, this message translates to:
  /// **'Daily'**
  String get repeatDaily;

  /// No description provided for @repeatWeekly.
  ///
  /// In en, this message translates to:
  /// **'Weekly'**
  String get repeatWeekly;

  /// No description provided for @repeatMonthly.
  ///
  /// In en, this message translates to:
  /// **'Monthly'**
  String get repeatMonthly;

  /// No description provided for @repeatInterval.
  ///
  /// In en, this message translates to:
  /// **'Every N days'**
  String get repeatInterval;

  /// No description provided for @repeatTextDaily.
  ///
  /// In en, this message translates to:
  /// **'Daily · {time}'**
  String repeatTextDaily(String time);

  /// No description provided for @repeatTextEveryDay.
  ///
  /// In en, this message translates to:
  /// **'Every day · {time}'**
  String repeatTextEveryDay(String time);

  /// No description provided for @repeatTextMonthly.
  ///
  /// In en, this message translates to:
  /// **'Monthly on the {day} · {time}'**
  String repeatTextMonthly(String day, String time);

  /// No description provided for @repeatTextInterval.
  ///
  /// In en, this message translates to:
  /// **'Every {count} days · {time}'**
  String repeatTextInterval(int count, String time);

  /// No description provided for @repeatTextOnce.
  ///
  /// In en, this message translates to:
  /// **'Once · {date} · {time}'**
  String repeatTextOnce(String date, String time);

  /// No description provided for @repeatUntil.
  ///
  /// In en, this message translates to:
  /// **'until {date}'**
  String repeatUntil(String date);

  /// No description provided for @reminderDeleted.
  ///
  /// In en, this message translates to:
  /// **'Reminder deleted'**
  String get reminderDeleted;

  /// No description provided for @reminderUpdated.
  ///
  /// In en, this message translates to:
  /// **'Reminder updated'**
  String get reminderUpdated;

  /// No description provided for @reminderAddedForPets.
  ///
  /// In en, this message translates to:
  /// **'Reminder added for {count} pets'**
  String reminderAddedForPets(int count);

  /// No description provided for @reminderAdded.
  ///
  /// In en, this message translates to:
  /// **'Reminder added'**
  String get reminderAdded;

  /// No description provided for @couldNotSaveReminder.
  ///
  /// In en, this message translates to:
  /// **'Could not save the reminder. Please try again'**
  String get couldNotSaveReminder;

  /// No description provided for @chooseOnePet.
  ///
  /// In en, this message translates to:
  /// **'Choose at least one pet'**
  String get chooseOnePet;

  /// No description provided for @enterTitle.
  ///
  /// In en, this message translates to:
  /// **'Enter a title'**
  String get enterTitle;

  /// No description provided for @repeatRange.
  ///
  /// In en, this message translates to:
  /// **'Repeat every 1 - 365 days'**
  String get repeatRange;

  /// No description provided for @pickFutureTime.
  ///
  /// In en, this message translates to:
  /// **'Pick a time in the future'**
  String get pickFutureTime;

  /// No description provided for @endBeforeStart.
  ///
  /// In en, this message translates to:
  /// **'The end date is before the start date'**
  String get endBeforeStart;

  /// No description provided for @reminderMarkedDone.
  ///
  /// In en, this message translates to:
  /// **'{title} marked as done'**
  String reminderMarkedDone(String title);

  /// No description provided for @reminderFallback.
  ///
  /// In en, this message translates to:
  /// **'Reminder'**
  String get reminderFallback;

  /// No description provided for @couldNotUpdateReminder.
  ///
  /// In en, this message translates to:
  /// **'Could not update the reminder. Please try again'**
  String get couldNotUpdateReminder;

  /// No description provided for @profile.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get profile;

  /// No description provided for @editProfile.
  ///
  /// In en, this message translates to:
  /// **'Edit profile'**
  String get editProfile;

  /// No description provided for @myPets.
  ///
  /// In en, this message translates to:
  /// **'My pets'**
  String get myPets;

  /// No description provided for @myPetsDesc.
  ///
  /// In en, this message translates to:
  /// **'Profiles, vaccinations & health records'**
  String get myPetsDesc;

  /// No description provided for @petQrTag.
  ///
  /// In en, this message translates to:
  /// **'Pet QR tag'**
  String get petQrTag;

  /// No description provided for @petQrTagDesc.
  ///
  /// In en, this message translates to:
  /// **'A QR tag for your pet\'s collar'**
  String get petQrTagDesc;

  /// No description provided for @becomeSitter.
  ///
  /// In en, this message translates to:
  /// **'Become a pet sitter'**
  String get becomeSitter;

  /// No description provided for @becomeSitterDesc.
  ///
  /// In en, this message translates to:
  /// **'Apply to offer pet sitting'**
  String get becomeSitterDesc;

  /// No description provided for @expenses.
  ///
  /// In en, this message translates to:
  /// **'Expenses'**
  String get expenses;

  /// No description provided for @expensesDesc.
  ///
  /// In en, this message translates to:
  /// **'Track what you spend on your pets'**
  String get expensesDesc;

  /// No description provided for @settings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settings;

  /// No description provided for @logout.
  ///
  /// In en, this message translates to:
  /// **'Log out'**
  String get logout;

  /// No description provided for @logoutConfirm.
  ///
  /// In en, this message translates to:
  /// **'Log out of Smart Pet Care?'**
  String get logoutConfirm;

  /// No description provided for @sectionPetCare.
  ///
  /// In en, this message translates to:
  /// **'Pet care'**
  String get sectionPetCare;

  /// No description provided for @sectionRole.
  ///
  /// In en, this message translates to:
  /// **'Role'**
  String get sectionRole;

  /// No description provided for @sectionAccount.
  ///
  /// In en, this message translates to:
  /// **'Account'**
  String get sectionAccount;

  /// No description provided for @name.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get name;

  /// No description provided for @nameHint.
  ///
  /// In en, this message translates to:
  /// **'Enter your name'**
  String get nameHint;

  /// No description provided for @phone.
  ///
  /// In en, this message translates to:
  /// **'Phone'**
  String get phone;

  /// No description provided for @phoneOptionalHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. +60123456789'**
  String get phoneOptionalHint;

  /// No description provided for @phoneManagedByLogin.
  ///
  /// In en, this message translates to:
  /// **'You sign in with this number, so it can\'t be changed here'**
  String get phoneManagedByLogin;

  /// No description provided for @emailCannotChange.
  ///
  /// In en, this message translates to:
  /// **'You sign in with this email, so it can\'t be changed here'**
  String get emailCannotChange;

  /// No description provided for @notSet.
  ///
  /// In en, this message translates to:
  /// **'Not set'**
  String get notSet;

  /// No description provided for @contactPreferences.
  ///
  /// In en, this message translates to:
  /// **'Contact preferences'**
  String get contactPreferences;

  /// No description provided for @contactPreferencesDesc.
  ///
  /// In en, this message translates to:
  /// **'Choose at least two ways sitters or someone who finds your pet can contact you'**
  String get contactPreferencesDesc;

  /// No description provided for @channelCall.
  ///
  /// In en, this message translates to:
  /// **'Call'**
  String get channelCall;

  /// No description provided for @channelWhatsapp.
  ///
  /// In en, this message translates to:
  /// **'WhatsApp'**
  String get channelWhatsapp;

  /// No description provided for @channelEmail.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get channelEmail;

  /// No description provided for @changePhoto.
  ///
  /// In en, this message translates to:
  /// **'Change photo'**
  String get changePhoto;

  /// No description provided for @takePhoto.
  ///
  /// In en, this message translates to:
  /// **'Take photo'**
  String get takePhoto;

  /// No description provided for @chooseFromGallery.
  ///
  /// In en, this message translates to:
  /// **'Choose from gallery'**
  String get chooseFromGallery;

  /// No description provided for @removePhoto.
  ///
  /// In en, this message translates to:
  /// **'Remove photo'**
  String get removePhoto;

  /// No description provided for @profileUpdated.
  ///
  /// In en, this message translates to:
  /// **'Profile updated'**
  String get profileUpdated;

  /// No description provided for @couldNotUpdateProfile.
  ///
  /// In en, this message translates to:
  /// **'Could not update your profile. Please try again'**
  String get couldNotUpdateProfile;

  /// No description provided for @photoUploadFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not upload the photo. Please try again'**
  String get photoUploadFailed;

  /// No description provided for @photoPermissionDenied.
  ///
  /// In en, this message translates to:
  /// **'Please allow access to your photos or camera in the phone settings'**
  String get photoPermissionDenied;

  /// No description provided for @nameRule.
  ///
  /// In en, this message translates to:
  /// **'Name must be 2 - 100 characters'**
  String get nameRule;

  /// No description provided for @phoneEmpty.
  ///
  /// In en, this message translates to:
  /// **'Please enter your phone number'**
  String get phoneEmpty;

  /// No description provided for @contactAtLeastTwo.
  ///
  /// In en, this message translates to:
  /// **'Please choose at least two contact methods'**
  String get contactAtLeastTwo;

  /// No description provided for @contactNeedsPhone.
  ///
  /// In en, this message translates to:
  /// **'Please add a phone number to use Call or WhatsApp'**
  String get contactNeedsPhone;

  /// No description provided for @phoneInvalidGeneric.
  ///
  /// In en, this message translates to:
  /// **'Please enter a valid phone number'**
  String get phoneInvalidGeneric;

  /// No description provided for @loadProfileFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not load your profile'**
  String get loadProfileFailed;

  /// No description provided for @allowNotifications.
  ///
  /// In en, this message translates to:
  /// **'Allow notifications'**
  String get allowNotifications;

  /// No description provided for @allowNotificationsDesc.
  ///
  /// In en, this message translates to:
  /// **'Turn off to mute everything from Smart Pet Care'**
  String get allowNotificationsDesc;

  /// No description provided for @notifReminders.
  ///
  /// In en, this message translates to:
  /// **'Reminders'**
  String get notifReminders;

  /// No description provided for @notifRemindersDesc.
  ///
  /// In en, this message translates to:
  /// **'Feeding, medication and other care'**
  String get notifRemindersDesc;

  /// No description provided for @notifChat.
  ///
  /// In en, this message translates to:
  /// **'Chat messages'**
  String get notifChat;

  /// No description provided for @notifChatDesc.
  ///
  /// In en, this message translates to:
  /// **'New messages from sitters and owners'**
  String get notifChatDesc;

  /// No description provided for @appearance.
  ///
  /// In en, this message translates to:
  /// **'Appearance'**
  String get appearance;

  /// No description provided for @darkMode.
  ///
  /// In en, this message translates to:
  /// **'Dark mode'**
  String get darkMode;

  /// No description provided for @language.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get language;

  /// No description provided for @changePassword.
  ///
  /// In en, this message translates to:
  /// **'Change password'**
  String get changePassword;

  /// No description provided for @deleteAccount.
  ///
  /// In en, this message translates to:
  /// **'Delete account'**
  String get deleteAccount;

  /// No description provided for @deleteAccountDesc.
  ///
  /// In en, this message translates to:
  /// **'Permanently delete your account and data'**
  String get deleteAccountDesc;

  /// No description provided for @settingSaveFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not save the setting. Please try again'**
  String get settingSaveFailed;

  /// No description provided for @currentPassword.
  ///
  /// In en, this message translates to:
  /// **'Current password'**
  String get currentPassword;

  /// No description provided for @currentPasswordHint.
  ///
  /// In en, this message translates to:
  /// **'Enter your current password'**
  String get currentPasswordHint;

  /// No description provided for @newPassword.
  ///
  /// In en, this message translates to:
  /// **'New password'**
  String get newPassword;

  /// No description provided for @newPasswordHint.
  ///
  /// In en, this message translates to:
  /// **'Enter a new password'**
  String get newPasswordHint;

  /// No description provided for @confirmNewPassword.
  ///
  /// In en, this message translates to:
  /// **'Confirm new password'**
  String get confirmNewPassword;

  /// No description provided for @confirmNewPasswordHint.
  ///
  /// In en, this message translates to:
  /// **'Enter the new password again'**
  String get confirmNewPasswordHint;

  /// No description provided for @updatePassword.
  ///
  /// In en, this message translates to:
  /// **'Update password'**
  String get updatePassword;

  /// No description provided for @passwordChanged.
  ///
  /// In en, this message translates to:
  /// **'Your password has been changed'**
  String get passwordChanged;

  /// No description provided for @currentPasswordWrong.
  ///
  /// In en, this message translates to:
  /// **'Your current password is incorrect'**
  String get currentPasswordWrong;

  /// No description provided for @newPasswordSame.
  ///
  /// In en, this message translates to:
  /// **'The new password must be different from the current one'**
  String get newPasswordSame;

  /// No description provided for @changePasswordFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not change the password. Please try again'**
  String get changePasswordFailed;

  /// No description provided for @deleteAccountTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete your account?'**
  String get deleteAccountTitle;

  /// No description provided for @deleteAccountBody.
  ///
  /// In en, this message translates to:
  /// **'This permanently deletes your profile, pets, reminders and all their records. It can\'t be undone.'**
  String get deleteAccountBody;

  /// No description provided for @deleteAccountConfirm.
  ///
  /// In en, this message translates to:
  /// **'Delete my account'**
  String get deleteAccountConfirm;

  /// No description provided for @confirmIdentityTitle.
  ///
  /// In en, this message translates to:
  /// **'Confirm it\'s you'**
  String get confirmIdentityTitle;

  /// No description provided for @confirmPasswordBody.
  ///
  /// In en, this message translates to:
  /// **'Enter your password to continue.'**
  String get confirmPasswordBody;

  /// No description provided for @confirmPhoneBody.
  ///
  /// In en, this message translates to:
  /// **'Enter the 6 digit code we sent to {phone}.'**
  String confirmPhoneBody(String phone);

  /// No description provided for @accountDeleted.
  ///
  /// In en, this message translates to:
  /// **'Your account has been deleted'**
  String get accountDeleted;

  /// No description provided for @deleteAccountFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not delete the account. Please try again'**
  String get deleteAccountFailed;

  /// No description provided for @wrongGoogleAccount.
  ///
  /// In en, this message translates to:
  /// **'Please choose the Google account you signed in with'**
  String get wrongGoogleAccount;

  /// No description provided for @add.
  ///
  /// In en, this message translates to:
  /// **'Add'**
  String get add;

  /// No description provided for @addFirstPetHint.
  ///
  /// In en, this message translates to:
  /// **'Add your pet to keep their profile, vaccinations and QR tag in one place.'**
  String get addFirstPetHint;

  /// No description provided for @editPet.
  ///
  /// In en, this message translates to:
  /// **'Edit Pet'**
  String get editPet;

  /// No description provided for @deletePet.
  ///
  /// In en, this message translates to:
  /// **'Delete pet'**
  String get deletePet;

  /// No description provided for @deletePetTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete {name}?'**
  String deletePetTitle(String name);

  /// No description provided for @deletePetBody.
  ///
  /// In en, this message translates to:
  /// **'This deletes the pet with its reminders and vaccination records. Its QR tag will stop working. It can\'t be undone.'**
  String get deletePetBody;

  /// No description provided for @petAdded.
  ///
  /// In en, this message translates to:
  /// **'Pet added'**
  String get petAdded;

  /// No description provided for @petUpdated.
  ///
  /// In en, this message translates to:
  /// **'Pet updated'**
  String get petUpdated;

  /// No description provided for @petDeleted.
  ///
  /// In en, this message translates to:
  /// **'{name} deleted'**
  String petDeleted(String name);

  /// No description provided for @petNameEmpty.
  ///
  /// In en, this message translates to:
  /// **'Please enter your pet\'s name'**
  String get petNameEmpty;

  /// No description provided for @petNameHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. Milo'**
  String get petNameHint;

  /// No description provided for @petWeightInvalid.
  ///
  /// In en, this message translates to:
  /// **'Weight must be between 0 and 500 kg'**
  String get petWeightInvalid;

  /// No description provided for @petProfile.
  ///
  /// In en, this message translates to:
  /// **'Pet profile'**
  String get petProfile;

  /// No description provided for @species.
  ///
  /// In en, this message translates to:
  /// **'Species'**
  String get species;

  /// No description provided for @speciesDog.
  ///
  /// In en, this message translates to:
  /// **'Dog'**
  String get speciesDog;

  /// No description provided for @speciesCat.
  ///
  /// In en, this message translates to:
  /// **'Cat'**
  String get speciesCat;

  /// No description provided for @speciesRabbit.
  ///
  /// In en, this message translates to:
  /// **'Rabbit'**
  String get speciesRabbit;

  /// No description provided for @speciesHamster.
  ///
  /// In en, this message translates to:
  /// **'Hamster'**
  String get speciesHamster;

  /// No description provided for @speciesOther.
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get speciesOther;

  /// No description provided for @breed.
  ///
  /// In en, this message translates to:
  /// **'Breed'**
  String get breed;

  /// No description provided for @breedOptional.
  ///
  /// In en, this message translates to:
  /// **'Breed (optional)'**
  String get breedOptional;

  /// No description provided for @breedHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. Mixed breed'**
  String get breedHint;

  /// No description provided for @gender.
  ///
  /// In en, this message translates to:
  /// **'Gender'**
  String get gender;

  /// No description provided for @genderMale.
  ///
  /// In en, this message translates to:
  /// **'Male'**
  String get genderMale;

  /// No description provided for @genderFemale.
  ///
  /// In en, this message translates to:
  /// **'Female'**
  String get genderFemale;

  /// No description provided for @genderUnknown.
  ///
  /// In en, this message translates to:
  /// **'Unknown'**
  String get genderUnknown;

  /// No description provided for @birthday.
  ///
  /// In en, this message translates to:
  /// **'Birthday'**
  String get birthday;

  /// No description provided for @age.
  ///
  /// In en, this message translates to:
  /// **'Age'**
  String get age;

  /// No description provided for @weight.
  ///
  /// In en, this message translates to:
  /// **'Weight'**
  String get weight;

  /// No description provided for @weightHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. 4.5'**
  String get weightHint;

  /// No description provided for @lostBadge.
  ///
  /// In en, this message translates to:
  /// **'Lost'**
  String get lostBadge;

  /// No description provided for @exportPdf.
  ///
  /// In en, this message translates to:
  /// **'Export as PDF'**
  String get exportPdf;

  /// No description provided for @exportPdfDesc.
  ///
  /// In en, this message translates to:
  /// **'Profile and vaccinations to share or print'**
  String get exportPdfDesc;

  /// No description provided for @pdfPreparing.
  ///
  /// In en, this message translates to:
  /// **'Preparing the PDF…'**
  String get pdfPreparing;

  /// No description provided for @pdfFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not make the PDF. Please try again'**
  String get pdfFailed;

  /// No description provided for @pdfGenerated.
  ///
  /// In en, this message translates to:
  /// **'Made with Smart Pet Care on {date}'**
  String pdfGenerated(String date);

  /// No description provided for @vaccinationRecords.
  ///
  /// In en, this message translates to:
  /// **'Vaccination records'**
  String get vaccinationRecords;

  /// No description provided for @noVaccinations.
  ///
  /// In en, this message translates to:
  /// **'No vaccination records yet'**
  String get noVaccinations;

  /// No description provided for @addVaccination.
  ///
  /// In en, this message translates to:
  /// **'Add vaccination'**
  String get addVaccination;

  /// No description provided for @editVaccination.
  ///
  /// In en, this message translates to:
  /// **'Edit vaccination'**
  String get editVaccination;

  /// No description provided for @deleteVaccination.
  ///
  /// In en, this message translates to:
  /// **'Delete record'**
  String get deleteVaccination;

  /// No description provided for @deleteVaccinationTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete this vaccination record?'**
  String get deleteVaccinationTitle;

  /// No description provided for @vaccinationAdded.
  ///
  /// In en, this message translates to:
  /// **'Vaccination added'**
  String get vaccinationAdded;

  /// No description provided for @vaccinationUpdated.
  ///
  /// In en, this message translates to:
  /// **'Vaccination updated'**
  String get vaccinationUpdated;

  /// No description provided for @vaccinationDeleted.
  ///
  /// In en, this message translates to:
  /// **'Vaccination deleted'**
  String get vaccinationDeleted;

  /// No description provided for @vaccine.
  ///
  /// In en, this message translates to:
  /// **'Vaccine'**
  String get vaccine;

  /// No description provided for @vaccineHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. Rabies'**
  String get vaccineHint;

  /// No description provided for @vaccineEmpty.
  ///
  /// In en, this message translates to:
  /// **'Please enter the vaccine'**
  String get vaccineEmpty;

  /// No description provided for @dateGiven.
  ///
  /// In en, this message translates to:
  /// **'Date given'**
  String get dateGiven;

  /// No description provided for @nextDue.
  ///
  /// In en, this message translates to:
  /// **'Next due'**
  String get nextDue;

  /// No description provided for @nextDueOptional.
  ///
  /// In en, this message translates to:
  /// **'Next due (optional)'**
  String get nextDueOptional;

  /// No description provided for @nextDueBeforeGiven.
  ///
  /// In en, this message translates to:
  /// **'The next due date must be after the date given'**
  String get nextDueBeforeGiven;

  /// No description provided for @nextDuePassed.
  ///
  /// In en, this message translates to:
  /// **'The next due date has passed, so no reminder will be set.'**
  String get nextDuePassed;

  /// No description provided for @notes.
  ///
  /// In en, this message translates to:
  /// **'Notes'**
  String get notes;

  /// No description provided for @vaccinationNotesHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. Clinic, batch number, reaction'**
  String get vaccinationNotesHint;

  /// No description provided for @givenOn.
  ///
  /// In en, this message translates to:
  /// **'Given {date}'**
  String givenOn(String date);

  /// No description provided for @nextDueOn.
  ///
  /// In en, this message translates to:
  /// **'Next due {date}'**
  String nextDueOn(String date);

  /// No description provided for @remindOnDueDate.
  ///
  /// In en, this message translates to:
  /// **'Add a reminder for the next due date'**
  String get remindOnDueDate;

  /// No description provided for @remindOnDueDateDesc.
  ///
  /// In en, this message translates to:
  /// **'After saving, Add reminder opens filled in for 7:00 AM'**
  String get remindOnDueDateDesc;

  /// No description provided for @qrNoPets.
  ///
  /// In en, this message translates to:
  /// **'Add a pet first to get its QR tag.'**
  String get qrNoPets;

  /// No description provided for @saveImage.
  ///
  /// In en, this message translates to:
  /// **'Save image'**
  String get saveImage;

  /// No description provided for @share.
  ///
  /// In en, this message translates to:
  /// **'Share'**
  String get share;

  /// No description provided for @copyLink.
  ///
  /// In en, this message translates to:
  /// **'Copy link'**
  String get copyLink;

  /// No description provided for @linkCopied.
  ///
  /// In en, this message translates to:
  /// **'Link copied'**
  String get linkCopied;

  /// No description provided for @qrSaved.
  ///
  /// In en, this message translates to:
  /// **'QR tag saved to your photos'**
  String get qrSaved;

  /// No description provided for @qrSaveFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not save the QR tag. Please try again'**
  String get qrSaveFailed;

  /// No description provided for @qrShareText.
  ///
  /// In en, this message translates to:
  /// **'{name}\'s pet tag. Scan it if {name} is lost.'**
  String qrShareText(String name);

  /// No description provided for @lostMode.
  ///
  /// In en, this message translates to:
  /// **'Lost mode'**
  String get lostMode;

  /// No description provided for @markAsLost.
  ///
  /// In en, this message translates to:
  /// **'My pet is lost'**
  String get markAsLost;

  /// No description provided for @markAsLostDesc.
  ///
  /// In en, this message translates to:
  /// **'The QR page shows a red \"I\'m lost\" banner'**
  String get markAsLostDesc;

  /// No description provided for @lostModeIsOn.
  ///
  /// In en, this message translates to:
  /// **'Lost mode is on'**
  String get lostModeIsOn;

  /// No description provided for @lostModeOn.
  ///
  /// In en, this message translates to:
  /// **'Lost mode on. Anyone who scans the tag will see it'**
  String get lostModeOn;

  /// No description provided for @lostModeOff.
  ///
  /// In en, this message translates to:
  /// **'Lost mode off'**
  String get lostModeOff;

  /// No description provided for @lostMessageHint.
  ///
  /// In en, this message translates to:
  /// **'Message for the finder, e.g. Reward RM100. Lost near Taman Desa'**
  String get lostMessageHint;

  /// No description provided for @petBirthdayEmpty.
  ///
  /// In en, this message translates to:
  /// **'Please pick your pet\'s birthday'**
  String get petBirthdayEmpty;

  /// No description provided for @petWeightEmpty.
  ///
  /// In en, this message translates to:
  /// **'Please enter your pet\'s weight'**
  String get petWeightEmpty;

  /// No description provided for @editMessage.
  ///
  /// In en, this message translates to:
  /// **'Edit message'**
  String get editMessage;

  /// No description provided for @lostMessageLabel.
  ///
  /// In en, this message translates to:
  /// **'Message for the finder'**
  String get lostMessageLabel;

  /// No description provided for @saveMessage.
  ///
  /// In en, this message translates to:
  /// **'Save message'**
  String get saveMessage;

  /// No description provided for @lostMessageSaved.
  ///
  /// In en, this message translates to:
  /// **'Message saved'**
  String get lostMessageSaved;

  /// No description provided for @fillMissingDetails.
  ///
  /// In en, this message translates to:
  /// **'Please fill in the missing details'**
  String get fillMissingDetails;

  /// No description provided for @loggingOut.
  ///
  /// In en, this message translates to:
  /// **'Logging out...'**
  String get loggingOut;

  /// No description provided for @expIncome.
  ///
  /// In en, this message translates to:
  /// **'Income'**
  String get expIncome;

  /// No description provided for @expSpending.
  ///
  /// In en, this message translates to:
  /// **'Spending'**
  String get expSpending;

  /// No description provided for @expNet.
  ///
  /// In en, this message translates to:
  /// **'Net'**
  String get expNet;

  /// No description provided for @expThisMonth.
  ///
  /// In en, this message translates to:
  /// **'This month'**
  String get expThisMonth;

  /// No description provided for @expByCategory.
  ///
  /// In en, this message translates to:
  /// **'Spending by category'**
  String get expByCategory;

  /// No description provided for @expNoSpending.
  ///
  /// In en, this message translates to:
  /// **'No spending this month yet'**
  String get expNoSpending;

  /// No description provided for @expNoEntries.
  ///
  /// In en, this message translates to:
  /// **'Nothing on this day'**
  String get expNoEntries;

  /// No description provided for @expAddEntry.
  ///
  /// In en, this message translates to:
  /// **'Add entry'**
  String get expAddEntry;

  /// No description provided for @expEditEntry.
  ///
  /// In en, this message translates to:
  /// **'Edit entry'**
  String get expEditEntry;

  /// No description provided for @expNewEntry.
  ///
  /// In en, this message translates to:
  /// **'New entry'**
  String get expNewEntry;

  /// No description provided for @expTypeExpense.
  ///
  /// In en, this message translates to:
  /// **'Expense'**
  String get expTypeExpense;

  /// No description provided for @expAmount.
  ///
  /// In en, this message translates to:
  /// **'Amount'**
  String get expAmount;

  /// No description provided for @expCategory.
  ///
  /// In en, this message translates to:
  /// **'Category'**
  String get expCategory;

  /// No description provided for @expDate.
  ///
  /// In en, this message translates to:
  /// **'Date'**
  String get expDate;

  /// No description provided for @expNote.
  ///
  /// In en, this message translates to:
  /// **'Note (optional)'**
  String get expNote;

  /// No description provided for @expNoteHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. Royal Canin 2kg'**
  String get expNoteHint;

  /// No description provided for @expAmountError.
  ///
  /// In en, this message translates to:
  /// **'Enter an amount more than 0'**
  String get expAmountError;

  /// No description provided for @expDeleteTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete this entry?'**
  String get expDeleteTitle;

  /// No description provided for @expDeleteMsg.
  ///
  /// In en, this message translates to:
  /// **'This can\'t be undone.'**
  String get expDeleteMsg;

  /// No description provided for @expSaved.
  ///
  /// In en, this message translates to:
  /// **'Saved'**
  String get expSaved;

  /// No description provided for @expDeleted.
  ///
  /// In en, this message translates to:
  /// **'Deleted'**
  String get expDeleted;

  /// No description provided for @expLoadError.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load your expenses'**
  String get expLoadError;

  /// No description provided for @expCatFood.
  ///
  /// In en, this message translates to:
  /// **'Food'**
  String get expCatFood;

  /// No description provided for @expCatVet.
  ///
  /// In en, this message translates to:
  /// **'Vet'**
  String get expCatVet;

  /// No description provided for @expCatGrooming.
  ///
  /// In en, this message translates to:
  /// **'Grooming'**
  String get expCatGrooming;

  /// No description provided for @expCatToys.
  ///
  /// In en, this message translates to:
  /// **'Toys'**
  String get expCatToys;

  /// No description provided for @expCatSupplies.
  ///
  /// In en, this message translates to:
  /// **'Supplies'**
  String get expCatSupplies;

  /// No description provided for @expCatInsurance.
  ///
  /// In en, this message translates to:
  /// **'Insurance'**
  String get expCatInsurance;

  /// No description provided for @expCatSitter.
  ///
  /// In en, this message translates to:
  /// **'Pet sitter'**
  String get expCatSitter;

  /// No description provided for @expCatOther.
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get expCatOther;

  /// No description provided for @expCatSale.
  ///
  /// In en, this message translates to:
  /// **'Sale'**
  String get expCatSale;

  /// No description provided for @expCatSitterPay.
  ///
  /// In en, this message translates to:
  /// **'Sitter pay'**
  String get expCatSitterPay;

  /// No description provided for @expCatGift.
  ///
  /// In en, this message translates to:
  /// **'Gift'**
  String get expCatGift;

  /// No description provided for @ageGroupBaby.
  ///
  /// In en, this message translates to:
  /// **'Under 1 yr'**
  String get ageGroupBaby;

  /// No description provided for @ageGroupYoung.
  ///
  /// In en, this message translates to:
  /// **'1-3 yrs'**
  String get ageGroupYoung;

  /// No description provided for @ageGroupAdult.
  ///
  /// In en, this message translates to:
  /// **'3-8 yrs'**
  String get ageGroupAdult;

  /// No description provided for @ageGroupSenior.
  ///
  /// In en, this message translates to:
  /// **'8+ yrs'**
  String get ageGroupSenior;

  /// No description provided for @ageUnderOneMonth.
  ///
  /// In en, this message translates to:
  /// **'Under 1 month'**
  String get ageUnderOneMonth;

  /// No description provided for @ageAboutMonths.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{~1 month} other{~{count} months}}'**
  String ageAboutMonths(int count);

  /// No description provided for @ageAboutYearsHalf.
  ///
  /// In en, this message translates to:
  /// **'~{count}.5 years'**
  String ageAboutYearsHalf(int count);

  /// No description provided for @ageAboutYears.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{~1 year} other{~{count} years}}'**
  String ageAboutYears(int count);

  /// No description provided for @tagFriendly.
  ///
  /// In en, this message translates to:
  /// **'Friendly'**
  String get tagFriendly;

  /// No description provided for @tagPlayful.
  ///
  /// In en, this message translates to:
  /// **'Playful'**
  String get tagPlayful;

  /// No description provided for @tagAffectionate.
  ///
  /// In en, this message translates to:
  /// **'Affectionate'**
  String get tagAffectionate;

  /// No description provided for @tagCalm.
  ///
  /// In en, this message translates to:
  /// **'Calm'**
  String get tagCalm;

  /// No description provided for @tagShy.
  ///
  /// In en, this message translates to:
  /// **'Shy'**
  String get tagShy;

  /// No description provided for @tagEnergetic.
  ///
  /// In en, this message translates to:
  /// **'Energetic'**
  String get tagEnergetic;

  /// No description provided for @tagIndependent.
  ///
  /// In en, this message translates to:
  /// **'Independent'**
  String get tagIndependent;

  /// No description provided for @tagGoodWithKids.
  ///
  /// In en, this message translates to:
  /// **'Good with kids'**
  String get tagGoodWithKids;

  /// No description provided for @tagGoodWithDogs.
  ///
  /// In en, this message translates to:
  /// **'Good with dogs'**
  String get tagGoodWithDogs;

  /// No description provided for @tagGoodWithCats.
  ///
  /// In en, this message translates to:
  /// **'Good with cats'**
  String get tagGoodWithCats;

  /// No description provided for @tagHouseTrained.
  ///
  /// In en, this message translates to:
  /// **'House trained'**
  String get tagHouseTrained;

  /// No description provided for @hours24.
  ///
  /// In en, this message translates to:
  /// **'24 hours'**
  String get hours24;

  /// No description provided for @daysCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 day} other{{count} days}}'**
  String daysCount(int count);

  /// No description provided for @minutesAgo.
  ///
  /// In en, this message translates to:
  /// **'{count} min ago'**
  String minutesAgo(int count);

  /// No description provided for @hoursAgo.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 hour ago} other{{count} hours ago}}'**
  String hoursAgo(int count);

  /// No description provided for @daysAgo.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 day ago} other{{count} days ago}}'**
  String daysAgo(int count);

  /// No description provided for @yesterdayLower.
  ///
  /// In en, this message translates to:
  /// **'yesterday'**
  String get yesterdayLower;

  /// No description provided for @lastSeenAgo.
  ///
  /// In en, this message translates to:
  /// **'Last seen {ago}'**
  String lastSeenAgo(String ago);

  /// No description provided for @lastSeenOn.
  ///
  /// In en, this message translates to:
  /// **'Last seen on {date}'**
  String lastSeenOn(String date);

  /// No description provided for @postedAgo.
  ///
  /// In en, this message translates to:
  /// **'Posted {ago}'**
  String postedAgo(String ago);

  /// No description provided for @postedOn.
  ///
  /// In en, this message translates to:
  /// **'Posted on {date}'**
  String postedOn(String date);

  /// No description provided for @autoDeletesWithinDay.
  ///
  /// In en, this message translates to:
  /// **'Auto-deletes within a day'**
  String get autoDeletesWithinDay;

  /// No description provided for @autoDeletesInDays.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Auto-deletes in 1 day} other{Auto-deletes in {count} days}}'**
  String autoDeletesInDays(int count);

  /// No description provided for @bkTabUpcoming.
  ///
  /// In en, this message translates to:
  /// **'Upcoming'**
  String get bkTabUpcoming;

  /// No description provided for @bkStatusPending.
  ///
  /// In en, this message translates to:
  /// **'Pending'**
  String get bkStatusPending;

  /// No description provided for @bkStatusCancelled.
  ///
  /// In en, this message translates to:
  /// **'Cancelled'**
  String get bkStatusCancelled;

  /// No description provided for @bkStatusAccepted.
  ///
  /// In en, this message translates to:
  /// **'Accepted'**
  String get bkStatusAccepted;

  /// No description provided for @bkStatusBooked.
  ///
  /// In en, this message translates to:
  /// **'Booked'**
  String get bkStatusBooked;

  /// No description provided for @bkStatusRejected.
  ///
  /// In en, this message translates to:
  /// **'Rejected'**
  String get bkStatusRejected;

  /// No description provided for @bkStatusInProgress.
  ///
  /// In en, this message translates to:
  /// **'In progress'**
  String get bkStatusInProgress;

  /// No description provided for @bkTypeVet.
  ///
  /// In en, this message translates to:
  /// **'Vet'**
  String get bkTypeVet;

  /// No description provided for @bkTypeSitter.
  ///
  /// In en, this message translates to:
  /// **'Sitter'**
  String get bkTypeSitter;

  /// No description provided for @bkTypeHotel.
  ///
  /// In en, this message translates to:
  /// **'Hotel'**
  String get bkTypeHotel;

  /// No description provided for @bkTypeBooking.
  ///
  /// In en, this message translates to:
  /// **'Booking'**
  String get bkTypeBooking;

  /// No description provided for @svcHomeVisit.
  ///
  /// In en, this message translates to:
  /// **'Home visit'**
  String get svcHomeVisit;

  /// No description provided for @svcWalking.
  ///
  /// In en, this message translates to:
  /// **'Walking'**
  String get svcWalking;

  /// No description provided for @svcOvernight.
  ///
  /// In en, this message translates to:
  /// **'Overnight'**
  String get svcOvernight;

  /// No description provided for @svcSitterPlace.
  ///
  /// In en, this message translates to:
  /// **'Sitter\'s place'**
  String get svcSitterPlace;

  /// No description provided for @unitHour.
  ///
  /// In en, this message translates to:
  /// **'hour'**
  String get unitHour;

  /// No description provided for @unitNight.
  ///
  /// In en, this message translates to:
  /// **'night'**
  String get unitNight;

  /// No description provided for @unitVisit.
  ///
  /// In en, this message translates to:
  /// **'visit'**
  String get unitVisit;

  /// No description provided for @unitDay.
  ///
  /// In en, this message translates to:
  /// **'day'**
  String get unitDay;

  /// No description provided for @animalDogs.
  ///
  /// In en, this message translates to:
  /// **'Dogs'**
  String get animalDogs;

  /// No description provided for @animalCats.
  ///
  /// In en, this message translates to:
  /// **'Cats'**
  String get animalCats;

  /// No description provided for @animalRabbits.
  ///
  /// In en, this message translates to:
  /// **'Rabbits'**
  String get animalRabbits;

  /// No description provided for @animalBirds.
  ///
  /// In en, this message translates to:
  /// **'Birds'**
  String get animalBirds;

  /// No description provided for @animalHamsters.
  ///
  /// In en, this message translates to:
  /// **'Hamsters'**
  String get animalHamsters;

  /// No description provided for @petOwner.
  ///
  /// In en, this message translates to:
  /// **'Pet owner'**
  String get petOwner;

  /// No description provided for @hotelStay.
  ///
  /// In en, this message translates to:
  /// **'Hotel stay'**
  String get hotelStay;

  /// No description provided for @ratingNew.
  ///
  /// In en, this message translates to:
  /// **'New'**
  String get ratingNew;

  /// No description provided for @justNow.
  ///
  /// In en, this message translates to:
  /// **'Just now'**
  String get justNow;

  /// No description provided for @justListed.
  ///
  /// In en, this message translates to:
  /// **'Just listed'**
  String get justListed;

  /// No description provided for @listedAgo.
  ///
  /// In en, this message translates to:
  /// **'Listed {ago}'**
  String listedAgo(String ago);

  /// No description provided for @listedOn.
  ///
  /// In en, this message translates to:
  /// **'Listed on {date}'**
  String listedOn(String date);

  /// No description provided for @catFoodTreats.
  ///
  /// In en, this message translates to:
  /// **'Food & Treats'**
  String get catFoodTreats;

  /// No description provided for @catToys.
  ///
  /// In en, this message translates to:
  /// **'Toys'**
  String get catToys;

  /// No description provided for @catCollarsLeashes.
  ///
  /// In en, this message translates to:
  /// **'Collars & Leashes'**
  String get catCollarsLeashes;

  /// No description provided for @catBeds.
  ///
  /// In en, this message translates to:
  /// **'Beds'**
  String get catBeds;

  /// No description provided for @catFeedingEquipment.
  ///
  /// In en, this message translates to:
  /// **'Feeding Equipment'**
  String get catFeedingEquipment;

  /// No description provided for @catOthers.
  ///
  /// In en, this message translates to:
  /// **'Others'**
  String get catOthers;

  /// No description provided for @defaultUserName.
  ///
  /// In en, this message translates to:
  /// **'Pet Care User'**
  String get defaultUserName;

  /// No description provided for @lostDog.
  ///
  /// In en, this message translates to:
  /// **'Lost dog'**
  String get lostDog;

  /// No description provided for @lostCat.
  ///
  /// In en, this message translates to:
  /// **'Lost cat'**
  String get lostCat;

  /// No description provided for @lostRabbit.
  ///
  /// In en, this message translates to:
  /// **'Lost rabbit'**
  String get lostRabbit;

  /// No description provided for @lostHamster.
  ///
  /// In en, this message translates to:
  /// **'Lost hamster'**
  String get lostHamster;

  /// No description provided for @lostPet.
  ///
  /// In en, this message translates to:
  /// **'Lost pet'**
  String get lostPet;

  /// No description provided for @areaNotSpecified.
  ///
  /// In en, this message translates to:
  /// **'Area not specified'**
  String get areaNotSpecified;

  /// No description provided for @chatSoldToYouMsg.
  ///
  /// In en, this message translates to:
  /// **'Marked this item as sold to you. Thanks for buying! You can rate me if you like.'**
  String get chatSoldToYouMsg;

  /// No description provided for @chatRatedSellerMsg.
  ///
  /// In en, this message translates to:
  /// **'Rated the seller {stars}'**
  String chatRatedSellerMsg(String stars);

  /// No description provided for @chatSightingDefault.
  ///
  /// In en, this message translates to:
  /// **'I saw a pet that looks like yours here'**
  String get chatSightingDefault;

  /// No description provided for @chatReunitedMsg.
  ///
  /// In en, this message translates to:
  /// **'{name} is home! Thank you so much for your help.'**
  String chatReunitedMsg(String name);

  /// No description provided for @chatAdoptedMsg.
  ///
  /// In en, this message translates to:
  /// **'You\'ve been approved to adopt {name}!'**
  String chatAdoptedMsg(String name);

  /// No description provided for @myPet.
  ///
  /// In en, this message translates to:
  /// **'My pet'**
  String get myPet;

  /// No description provided for @thisAnimal.
  ///
  /// In en, this message translates to:
  /// **'this animal'**
  String get thisAnimal;

  /// No description provided for @bookingChannelDesc.
  ///
  /// In en, this message translates to:
  /// **'Sitter requests, booking updates and chat messages'**
  String get bookingChannelDesc;

  /// No description provided for @bookingUpdate.
  ///
  /// In en, this message translates to:
  /// **'Booking update'**
  String get bookingUpdate;

  /// No description provided for @all.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get all;

  /// No description provided for @badgeReunited.
  ///
  /// In en, this message translates to:
  /// **'REUNITED'**
  String get badgeReunited;

  /// No description provided for @badgeLost.
  ///
  /// In en, this message translates to:
  /// **'LOST'**
  String get badgeLost;

  /// No description provided for @badgeAdopted.
  ///
  /// In en, this message translates to:
  /// **'ADOPTED'**
  String get badgeAdopted;

  /// No description provided for @pinnedOnMap.
  ///
  /// In en, this message translates to:
  /// **'Pinned on the map'**
  String get pinnedOnMap;

  /// No description provided for @any.
  ///
  /// In en, this message translates to:
  /// **'Any'**
  String get any;

  /// No description provided for @reset.
  ///
  /// In en, this message translates to:
  /// **'Reset'**
  String get reset;

  /// No description provided for @showResults.
  ///
  /// In en, this message translates to:
  /// **'Show results'**
  String get showResults;

  /// No description provided for @filters.
  ///
  /// In en, this message translates to:
  /// **'Filters'**
  String get filters;

  /// No description provided for @distanceFromMe.
  ///
  /// In en, this message translates to:
  /// **'Distance from me'**
  String get distanceFromMe;

  /// No description provided for @turnOnLocationToFilter.
  ///
  /// In en, this message translates to:
  /// **'Turn on location to filter by distance'**
  String get turnOnLocationToFilter;

  /// No description provided for @lastSeenWithin.
  ///
  /// In en, this message translates to:
  /// **'Last seen within'**
  String get lastSeenWithin;

  /// No description provided for @ageEstimated.
  ///
  /// In en, this message translates to:
  /// **'Age (estimated)'**
  String get ageEstimated;

  /// No description provided for @onlyFirstPhotosAdded.
  ///
  /// In en, this message translates to:
  /// **'Only the first {count} photos were added'**
  String onlyFirstPhotosAdded(int count);

  /// No description provided for @cannotOpenPhotos.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t open photos. Please allow access in Settings.'**
  String get cannotOpenPhotos;

  /// No description provided for @cover.
  ///
  /// In en, this message translates to:
  /// **'Cover'**
  String get cover;

  /// No description provided for @back.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get back;

  /// No description provided for @mayHaveBeenRemoved.
  ///
  /// In en, this message translates to:
  /// **'It may have been removed.'**
  String get mayHaveBeenRemoved;

  /// No description provided for @cannotLoadPage.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load this page'**
  String get cannotLoadPage;

  /// No description provided for @notProvided.
  ///
  /// In en, this message translates to:
  /// **'Not provided.'**
  String get notProvided;

  /// No description provided for @chatNotSetUp.
  ///
  /// In en, this message translates to:
  /// **'Chat isn\'t set up yet (Firestore rules not published).'**
  String get chatNotSetUp;

  /// No description provided for @cannotStartChat.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t start the chat. Please try again.'**
  String get cannotStartChat;

  /// No description provided for @cannotOpenMaps.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t open Maps'**
  String get cannotOpenMaps;

  /// No description provided for @youveSeenPet.
  ///
  /// In en, this message translates to:
  /// **'You\'ve seen {name}?'**
  String youveSeenPet(String name);

  /// No description provided for @sightingThanks.
  ///
  /// In en, this message translates to:
  /// **'Thank you for helping! Show {owner} where you saw it, then chat to share any details.'**
  String sightingThanks(String owner);

  /// No description provided for @pinWhereISawIt.
  ///
  /// In en, this message translates to:
  /// **'Pin where I saw it'**
  String get pinWhereISawIt;

  /// No description provided for @chatWithName.
  ///
  /// In en, this message translates to:
  /// **'Chat with {name}'**
  String chatWithName(String name);

  /// No description provided for @whereDidYouSeeIt.
  ///
  /// In en, this message translates to:
  /// **'Where did you see it?'**
  String get whereDidYouSeeIt;

  /// No description provided for @moveMapWhereSawPet.
  ///
  /// In en, this message translates to:
  /// **'Move the map to put the pin where you saw the pet'**
  String get moveMapWhereSawPet;

  /// No description provided for @shareThisSpot.
  ///
  /// In en, this message translates to:
  /// **'Share this spot'**
  String get shareThisSpot;

  /// No description provided for @isPetHome.
  ///
  /// In en, this message translates to:
  /// **'Is {name} home?'**
  String isPetHome(String name);

  /// No description provided for @reunitedConfirmMsg.
  ///
  /// In en, this message translates to:
  /// **'The post will be marked as Reunited and removed from the feed and map.'**
  String get reunitedConfirmMsg;

  /// No description provided for @reunitedConfirmMsgChat.
  ///
  /// In en, this message translates to:
  /// **'The post will be marked as Reunited and {name} will get a thank-you message.'**
  String reunitedConfirmMsgChat(String name);

  /// No description provided for @reunited.
  ///
  /// In en, this message translates to:
  /// **'Reunited'**
  String get reunited;

  /// No description provided for @gladPetHome.
  ///
  /// In en, this message translates to:
  /// **'So glad {name} is home! 🎉'**
  String gladPetHome(String name);

  /// No description provided for @deletePostTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete post?'**
  String get deletePostTitle;

  /// No description provided for @deletePostMsg.
  ///
  /// In en, this message translates to:
  /// **'This removes the post and its photos. This can\'t be undone.'**
  String get deletePostMsg;

  /// No description provided for @postDeleted.
  ///
  /// In en, this message translates to:
  /// **'Post deleted'**
  String get postDeleted;

  /// No description provided for @applyToAdoptName.
  ///
  /// In en, this message translates to:
  /// **'Apply to adopt {name}?'**
  String applyToAdoptName(String name);

  /// No description provided for @applyToAdoptMsg.
  ///
  /// In en, this message translates to:
  /// **'{poster} will see your application and a chat will open so you can introduce yourself and arrange a visit.'**
  String applyToAdoptMsg(String poster);

  /// No description provided for @apply.
  ///
  /// In en, this message translates to:
  /// **'Apply'**
  String get apply;

  /// No description provided for @applicationSent.
  ///
  /// In en, this message translates to:
  /// **'Application sent'**
  String get applicationSent;

  /// No description provided for @approveName.
  ///
  /// In en, this message translates to:
  /// **'Approve {name}?'**
  String approveName(String name);

  /// No description provided for @approveAdopterMsg.
  ///
  /// In en, this message translates to:
  /// **'{animal} will be marked as Adopted by {name}. Other applicants will be declined.'**
  String approveAdopterMsg(String animal, String name);

  /// No description provided for @approve.
  ///
  /// In en, this message translates to:
  /// **'Approve'**
  String get approve;

  /// No description provided for @animalNewHome.
  ///
  /// In en, this message translates to:
  /// **'{name} has a new home! 🎉'**
  String animalNewHome(String name);

  /// No description provided for @whoIsAdopting.
  ///
  /// In en, this message translates to:
  /// **'Who is adopting {name}?'**
  String whoIsAdopting(String name);

  /// No description provided for @noApplicantsInApp.
  ///
  /// In en, this message translates to:
  /// **'No one has applied in the app yet.'**
  String get noApplicantsInApp;

  /// No description provided for @adopterPickHint.
  ///
  /// In en, this message translates to:
  /// **'The person you pick is approved and everyone else is declined.'**
  String get adopterPickHint;

  /// No description provided for @appliedAgo.
  ///
  /// In en, this message translates to:
  /// **'Applied {ago}'**
  String appliedAgo(String ago);

  /// No description provided for @justNowLower.
  ///
  /// In en, this message translates to:
  /// **'just now'**
  String get justNowLower;

  /// No description provided for @someoneElse.
  ///
  /// In en, this message translates to:
  /// **'Someone else'**
  String get someoneElse;

  /// No description provided for @adoptedOutsideApp.
  ///
  /// In en, this message translates to:
  /// **'Adopted outside the app'**
  String get adoptedOutsideApp;

  /// No description provided for @deleteListingTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete listing?'**
  String get deleteListingTitle;

  /// No description provided for @deleteAdoptionMsg.
  ///
  /// In en, this message translates to:
  /// **'This removes the listing, its photos and applications. This can\'t be undone.'**
  String get deleteAdoptionMsg;

  /// No description provided for @listingDeleted.
  ///
  /// In en, this message translates to:
  /// **'Listing deleted'**
  String get listingDeleted;

  /// No description provided for @badgeAvailable.
  ///
  /// In en, this message translates to:
  /// **'AVAILABLE'**
  String get badgeAvailable;

  /// No description provided for @community.
  ///
  /// In en, this message translates to:
  /// **'Community'**
  String get community;

  /// No description provided for @myPosts.
  ///
  /// In en, this message translates to:
  /// **'My posts'**
  String get myPosts;

  /// No description provided for @lostAndFound.
  ///
  /// In en, this message translates to:
  /// **'Lost & Found'**
  String get lostAndFound;

  /// No description provided for @adoption.
  ///
  /// In en, this message translates to:
  /// **'Adoption'**
  String get adoption;

  /// No description provided for @cannotGetLocation.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t get your location. Is location turned on?'**
  String get cannotGetLocation;

  /// No description provided for @reportLost.
  ///
  /// In en, this message translates to:
  /// **'Report lost'**
  String get reportLost;

  /// No description provided for @filter.
  ///
  /// In en, this message translates to:
  /// **'Filter'**
  String get filter;

  /// No description provided for @lostPetsCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{{count}{plus} lost pet} other{{count}{plus} lost pets}}'**
  String lostPetsCount(int count, String plus);

  /// No description provided for @withinDistance.
  ///
  /// In en, this message translates to:
  /// **'within {distance}'**
  String withinDistance(String distance);

  /// No description provided for @seenInPeriod.
  ///
  /// In en, this message translates to:
  /// **'seen in {period}'**
  String seenInPeriod(String period);

  /// No description provided for @map.
  ///
  /// In en, this message translates to:
  /// **'Map'**
  String get map;

  /// No description provided for @locationOffNoDistance.
  ///
  /// In en, this message translates to:
  /// **'Location is off, so distances aren\'t shown.'**
  String get locationOffNoDistance;

  /// No description provided for @turnOn.
  ///
  /// In en, this message translates to:
  /// **'Turn on'**
  String get turnOn;

  /// No description provided for @cannotLoadLostPets.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load lost pets'**
  String get cannotLoadLostPets;

  /// No description provided for @noLostPetsMatch.
  ///
  /// In en, this message translates to:
  /// **'No lost pets match your filters'**
  String get noLostPetsMatch;

  /// No description provided for @noLostPetsNow.
  ///
  /// In en, this message translates to:
  /// **'No lost pets right now'**
  String get noLostPetsNow;

  /// No description provided for @tryAnotherSpeciesDistance.
  ///
  /// In en, this message translates to:
  /// **'Try another species or a wider distance.'**
  String get tryAnotherSpeciesDistance;

  /// No description provided for @noLostPetsGoodNews.
  ///
  /// In en, this message translates to:
  /// **'Good news! If your pet is missing, report it so neighbours can help.'**
  String get noLostPetsGoodNews;

  /// No description provided for @clearFilters.
  ///
  /// In en, this message translates to:
  /// **'Clear filters'**
  String get clearFilters;

  /// No description provided for @reportLostPet.
  ///
  /// In en, this message translates to:
  /// **'Report a lost pet'**
  String get reportLostPet;

  /// No description provided for @myLocation.
  ///
  /// In en, this message translates to:
  /// **'My location'**
  String get myLocation;

  /// No description provided for @postAnimal.
  ///
  /// In en, this message translates to:
  /// **'Post animal'**
  String get postAnimal;

  /// No description provided for @cannotLoadAnimals.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load animals'**
  String get cannotLoadAnimals;

  /// No description provided for @noAnimalsMatch.
  ///
  /// In en, this message translates to:
  /// **'No animals match your filters'**
  String get noAnimalsMatch;

  /// No description provided for @noAnimalsWaiting.
  ///
  /// In en, this message translates to:
  /// **'No animals waiting for a home'**
  String get noAnimalsWaiting;

  /// No description provided for @tryAnotherAgeGender.
  ///
  /// In en, this message translates to:
  /// **'Try another age, gender or a wider distance.'**
  String get tryAnotherAgeGender;

  /// No description provided for @foundStrayPostHere.
  ///
  /// In en, this message translates to:
  /// **'Found a stray that needs a home? Post it here.'**
  String get foundStrayPostHere;

  /// No description provided for @postAnAnimal.
  ///
  /// In en, this message translates to:
  /// **'Post an animal'**
  String get postAnAnimal;

  /// No description provided for @animalsLookingForHome.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{{count}{plus} animal looking for a home} other{{count}{plus} animals looking for a home}}'**
  String animalsLookingForHome(int count, String plus);

  /// No description provided for @chooseLocation.
  ///
  /// In en, this message translates to:
  /// **'Choose location'**
  String get chooseLocation;

  /// No description provided for @moveMapPinSpot.
  ///
  /// In en, this message translates to:
  /// **'Move the map to put the pin on the spot'**
  String get moveMapPinSpot;

  /// No description provided for @useThisLocation.
  ///
  /// In en, this message translates to:
  /// **'Use this location'**
  String get useThisLocation;

  /// No description provided for @lostPets.
  ///
  /// In en, this message translates to:
  /// **'Lost pets'**
  String get lostPets;

  /// No description provided for @lostPetsTab.
  ///
  /// In en, this message translates to:
  /// **'Lost pets ({count})'**
  String lostPetsTab(int count);

  /// No description provided for @adoptionTab.
  ///
  /// In en, this message translates to:
  /// **'Adoption ({count})'**
  String adoptionTab(int count);

  /// No description provided for @cannotLoadYourPosts.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load your posts'**
  String get cannotLoadYourPosts;

  /// No description provided for @noLostPetReported.
  ///
  /// In en, this message translates to:
  /// **'You haven\'t reported a lost pet'**
  String get noLostPetReported;

  /// No description provided for @noAnimalPosted.
  ///
  /// In en, this message translates to:
  /// **'You haven\'t posted an animal'**
  String get noAnimalPosted;

  /// No description provided for @noApplicantsYet.
  ///
  /// In en, this message translates to:
  /// **'No applicants yet'**
  String get noApplicantsYet;

  /// No description provided for @applicantsCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 applicant} other{{count} applicants}}'**
  String applicantsCount(int count);

  /// No description provided for @cannotConnectCheck.
  ///
  /// In en, this message translates to:
  /// **'Could not connect to the server. Please check your connection.'**
  String get cannotConnectCheck;

  /// No description provided for @somethingWentWrongRetry.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong. Please try again.'**
  String get somethingWentWrongRetry;

  /// No description provided for @whereIsAnimal.
  ///
  /// In en, this message translates to:
  /// **'Where is the animal?'**
  String get whereIsAnimal;

  /// No description provided for @whereIsAnimalHint.
  ///
  /// In en, this message translates to:
  /// **'Put the pin near where the animal is. Others only see the area.'**
  String get whereIsAnimalHint;

  /// No description provided for @setLocation.
  ///
  /// In en, this message translates to:
  /// **'Set location'**
  String get setLocation;

  /// No description provided for @listedForAdoption.
  ///
  /// In en, this message translates to:
  /// **'{name} is now listed for adoption'**
  String listedForAdoption(String name);

  /// No description provided for @listingUpdated.
  ///
  /// In en, this message translates to:
  /// **'Listing updated'**
  String get listingUpdated;

  /// No description provided for @discardChangesTitle.
  ///
  /// In en, this message translates to:
  /// **'Discard changes?'**
  String get discardChangesTitle;

  /// No description provided for @discardChangesMsg.
  ///
  /// In en, this message translates to:
  /// **'What you entered will be lost.'**
  String get discardChangesMsg;

  /// No description provided for @discard.
  ///
  /// In en, this message translates to:
  /// **'Discard'**
  String get discard;

  /// No description provided for @editListing.
  ///
  /// In en, this message translates to:
  /// **'Edit listing'**
  String get editListing;

  /// No description provided for @postForAdoption.
  ///
  /// In en, this message translates to:
  /// **'Post for adoption'**
  String get postForAdoption;

  /// No description provided for @photos.
  ///
  /// In en, this message translates to:
  /// **'Photos'**
  String get photos;

  /// No description provided for @addAtLeastOnePhoto.
  ///
  /// In en, this message translates to:
  /// **'Please add at least 1 photo'**
  String get addAtLeastOnePhoto;

  /// No description provided for @adoptNameHint.
  ///
  /// In en, this message translates to:
  /// **'Give it a name, e.g. Biscuit'**
  String get adoptNameHint;

  /// No description provided for @enterName.
  ///
  /// In en, this message translates to:
  /// **'Please enter a name'**
  String get enterName;

  /// No description provided for @chooseSpecies.
  ///
  /// In en, this message translates to:
  /// **'Please choose the species'**
  String get chooseSpecies;

  /// No description provided for @optional.
  ///
  /// In en, this message translates to:
  /// **'Optional'**
  String get optional;

  /// No description provided for @estimatedAge.
  ///
  /// In en, this message translates to:
  /// **'Estimated age'**
  String get estimatedAge;

  /// No description provided for @ageNumberHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. 2'**
  String get ageNumberHint;

  /// No description provided for @enterAge.
  ///
  /// In en, this message translates to:
  /// **'Please enter the age'**
  String get enterAge;

  /// No description provided for @ageTooOld.
  ///
  /// In en, this message translates to:
  /// **'That\'s older than 30 years'**
  String get ageTooOld;

  /// No description provided for @months.
  ///
  /// In en, this message translates to:
  /// **'Months'**
  String get months;

  /// No description provided for @years.
  ///
  /// In en, this message translates to:
  /// **'Years'**
  String get years;

  /// No description provided for @ageGuessHint.
  ///
  /// In en, this message translates to:
  /// **'A guess is fine. Strays rarely have a known birthday.'**
  String get ageGuessHint;

  /// No description provided for @health.
  ///
  /// In en, this message translates to:
  /// **'Health'**
  String get health;

  /// No description provided for @vaccinated.
  ///
  /// In en, this message translates to:
  /// **'Vaccinated'**
  String get vaccinated;

  /// No description provided for @neutered.
  ///
  /// In en, this message translates to:
  /// **'Neutered / spayed'**
  String get neutered;

  /// No description provided for @healthNotesHint.
  ///
  /// In en, this message translates to:
  /// **'Health notes (optional), e.g. dewormed, mild skin allergy'**
  String get healthNotesHint;

  /// No description provided for @temperament.
  ///
  /// In en, this message translates to:
  /// **'Temperament'**
  String get temperament;

  /// No description provided for @pickAny.
  ///
  /// In en, this message translates to:
  /// **'Pick any'**
  String get pickAny;

  /// No description provided for @careNeeds.
  ///
  /// In en, this message translates to:
  /// **'Care needs'**
  String get careNeeds;

  /// No description provided for @careNeedsHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. Kitten food 4 times a day, needs to stay indoors'**
  String get careNeedsHint;

  /// No description provided for @pinLocationOnMap.
  ///
  /// In en, this message translates to:
  /// **'Please pin the location on the map'**
  String get pinLocationOnMap;

  /// No description provided for @areaShownHint.
  ///
  /// In en, this message translates to:
  /// **'Area shown to others (optional), e.g. Bangsar, Kuala Lumpur'**
  String get areaShownHint;

  /// No description provided for @post.
  ///
  /// In en, this message translates to:
  /// **'Post'**
  String get post;

  /// No description provided for @pinLocationOnMapAction.
  ///
  /// In en, this message translates to:
  /// **'Pin the location on the map'**
  String get pinLocationOnMapAction;

  /// No description provided for @change.
  ///
  /// In en, this message translates to:
  /// **'Change'**
  String get change;

  /// No description provided for @whereLastSeen.
  ///
  /// In en, this message translates to:
  /// **'Where was it last seen?'**
  String get whereLastSeen;

  /// No description provided for @whereLastSeenHint.
  ///
  /// In en, this message translates to:
  /// **'Move the map to put the pin where your pet was last seen'**
  String get whereLastSeenHint;

  /// No description provided for @setLastSeenSpot.
  ///
  /// In en, this message translates to:
  /// **'Set last-seen spot'**
  String get setLastSeenSpot;

  /// No description provided for @lastSeenTime.
  ///
  /// In en, this message translates to:
  /// **'Last seen time'**
  String get lastSeenTime;

  /// No description provided for @lastSeenFuture.
  ///
  /// In en, this message translates to:
  /// **'The last seen time can\'t be in the future'**
  String get lastSeenFuture;

  /// No description provided for @lostPostedHope.
  ///
  /// In en, this message translates to:
  /// **'Posted. We hope {name} comes home soon!'**
  String lostPostedHope(String name);

  /// No description provided for @postUpdated.
  ///
  /// In en, this message translates to:
  /// **'Post updated'**
  String get postUpdated;

  /// No description provided for @editPost.
  ///
  /// In en, this message translates to:
  /// **'Edit post'**
  String get editPost;

  /// No description provided for @lostPhotosHint.
  ///
  /// In en, this message translates to:
  /// **'Clear photos help people recognise your pet. Tap a photo to make it the cover.'**
  String get lostPhotosHint;

  /// No description provided for @petsName.
  ///
  /// In en, this message translates to:
  /// **'Pet\'s name'**
  String get petsName;

  /// No description provided for @lostNameHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. Mochi'**
  String get lostNameHint;

  /// No description provided for @lostBreedHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. Golden Retriever, mixed'**
  String get lostBreedHint;

  /// No description provided for @colour.
  ///
  /// In en, this message translates to:
  /// **'Colour'**
  String get colour;

  /// No description provided for @colourHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. Grey tabby with white paws'**
  String get colourHint;

  /// No description provided for @describeColour.
  ///
  /// In en, this message translates to:
  /// **'Please describe the colour'**
  String get describeColour;

  /// No description provided for @specialFeatures.
  ///
  /// In en, this message translates to:
  /// **'Special features'**
  String get specialFeatures;

  /// No description provided for @specialFeaturesHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. Red collar, scar on the left ear, very shy'**
  String get specialFeaturesHint;

  /// No description provided for @lastSeen.
  ///
  /// In en, this message translates to:
  /// **'Last seen'**
  String get lastSeen;

  /// No description provided for @pinWhereLastSeen.
  ///
  /// In en, this message translates to:
  /// **'Please pin where your pet was last seen'**
  String get pinWhereLastSeen;

  /// No description provided for @landmarkHint.
  ///
  /// In en, this message translates to:
  /// **'Landmark (optional), e.g. near the playground at Taman Tasik'**
  String get landmarkHint;

  /// No description provided for @lostAutoDeleteNote.
  ///
  /// In en, this message translates to:
  /// **'Posts that aren\'t marked as reunited are deleted automatically after 60 days.'**
  String get lostAutoDeleteNote;

  /// No description provided for @pinSpotOnMap.
  ///
  /// In en, this message translates to:
  /// **'Pin the spot on the map'**
  String get pinSpotOnMap;

  /// No description provided for @postNotFound.
  ///
  /// In en, this message translates to:
  /// **'Post not found'**
  String get postNotFound;

  /// No description provided for @markAsAdopted.
  ///
  /// In en, this message translates to:
  /// **'Mark as adopted'**
  String get markAsAdopted;

  /// No description provided for @adoptedFoundHomeThanks.
  ///
  /// In en, this message translates to:
  /// **'{name} has found a home. Thank you for helping!'**
  String adoptedFoundHomeThanks(String name);

  /// No description provided for @youreAdopting.
  ///
  /// In en, this message translates to:
  /// **'YOU\'RE ADOPTING {name}'**
  String youreAdopting(String name);

  /// No description provided for @posterApprovedYou.
  ///
  /// In en, this message translates to:
  /// **'{poster} approved you. Enjoy your new friend!'**
  String posterApprovedYou(String poster);

  /// No description provided for @thePoster.
  ///
  /// In en, this message translates to:
  /// **'The poster'**
  String get thePoster;

  /// No description provided for @thePosterLower.
  ///
  /// In en, this message translates to:
  /// **'the poster'**
  String get thePosterLower;

  /// No description provided for @adoptedBySomeoneElse.
  ///
  /// In en, this message translates to:
  /// **'ADOPTED BY SOMEONE ELSE'**
  String get adoptedBySomeoneElse;

  /// No description provided for @declinedThanks.
  ///
  /// In en, this message translates to:
  /// **'Thank you for applying. Other animals still need a home!'**
  String get declinedThanks;

  /// No description provided for @applicationSentBanner.
  ///
  /// In en, this message translates to:
  /// **'APPLICATION SENT'**
  String get applicationSentBanner;

  /// No description provided for @chatPosterToArrange.
  ///
  /// In en, this message translates to:
  /// **'Chat with {poster} to introduce yourself and arrange a visit.'**
  String chatPosterToArrange(String poster);

  /// No description provided for @alreadyFoundHome.
  ///
  /// In en, this message translates to:
  /// **'{name} has already found a home.'**
  String alreadyFoundHome(String name);

  /// No description provided for @ageIsEstimate.
  ///
  /// In en, this message translates to:
  /// **'Age is an estimate.'**
  String get ageIsEstimate;

  /// No description provided for @distanceAway.
  ///
  /// In en, this message translates to:
  /// **'{area} · {distance} away'**
  String distanceAway(String area, String distance);

  /// No description provided for @exactSpotInChat.
  ///
  /// In en, this message translates to:
  /// **'The exact spot is shared in the chat.'**
  String get exactSpotInChat;

  /// No description provided for @postedBy.
  ///
  /// In en, this message translates to:
  /// **'Posted by'**
  String get postedBy;

  /// No description provided for @yesNoLabel.
  ///
  /// In en, this message translates to:
  /// **'{label}: {answer}'**
  String yesNoLabel(String label, String answer);

  /// No description provided for @yes.
  ///
  /// In en, this message translates to:
  /// **'Yes'**
  String get yes;

  /// No description provided for @no.
  ///
  /// In en, this message translates to:
  /// **'No'**
  String get no;

  /// No description provided for @applicants.
  ///
  /// In en, this message translates to:
  /// **'Applicants'**
  String get applicants;

  /// No description provided for @applicantsWithCount.
  ///
  /// In en, this message translates to:
  /// **'Applicants ({count})'**
  String applicantsWithCount(int count);

  /// No description provided for @noOneAppliedYet.
  ///
  /// In en, this message translates to:
  /// **'No one has applied yet. People who apply will chat with you.'**
  String get noOneAppliedYet;

  /// No description provided for @approvedAdopting.
  ///
  /// In en, this message translates to:
  /// **'Approved · adopting {name}'**
  String approvedAdopting(String name);

  /// No description provided for @declined.
  ///
  /// In en, this message translates to:
  /// **'Declined'**
  String get declined;

  /// No description provided for @waitingForReply.
  ///
  /// In en, this message translates to:
  /// **'Waiting for your reply'**
  String get waitingForReply;

  /// No description provided for @deleteListing.
  ///
  /// In en, this message translates to:
  /// **'Delete listing'**
  String get deleteListing;

  /// No description provided for @adopted.
  ///
  /// In en, this message translates to:
  /// **'Adopted'**
  String get adopted;

  /// No description provided for @applyToAdopt.
  ///
  /// In en, this message translates to:
  /// **'Apply to adopt'**
  String get applyToAdopt;

  /// No description provided for @markAsReunited.
  ///
  /// In en, this message translates to:
  /// **'Mark as reunited'**
  String get markAsReunited;

  /// No description provided for @youMarkedHome.
  ///
  /// In en, this message translates to:
  /// **'You marked {name} as home. Thank you, community!'**
  String youMarkedHome(String name);

  /// No description provided for @backHomeThanks.
  ///
  /// In en, this message translates to:
  /// **'{name} is back home. Thank you for helping!'**
  String backHomeThanks(String name);

  /// No description provided for @noneGiven.
  ///
  /// In en, this message translates to:
  /// **'None given.'**
  String get noneGiven;

  /// No description provided for @tapMapDirections.
  ///
  /// In en, this message translates to:
  /// **'Tap the map for directions.'**
  String get tapMapDirections;

  /// No description provided for @seenPetLetOwnerKnow.
  ///
  /// In en, this message translates to:
  /// **'Seen this pet? Let {name} know in the chat.'**
  String seenPetLetOwnerKnow(String name);

  /// No description provided for @autoDeleteIfNotReunited.
  ///
  /// In en, this message translates to:
  /// **'{when} if it isn\'t marked as reunited.'**
  String autoDeleteIfNotReunited(String when);

  /// No description provided for @deletePost.
  ///
  /// In en, this message translates to:
  /// **'Delete post'**
  String get deletePost;

  /// No description provided for @iveSeenThisPet.
  ///
  /// In en, this message translates to:
  /// **'I\'ve seen this pet'**
  String get iveSeenThisPet;

  /// No description provided for @savedToWishlist.
  ///
  /// In en, this message translates to:
  /// **'Saved to wishlist'**
  String get savedToWishlist;

  /// No description provided for @removedFromWishlist.
  ///
  /// In en, this message translates to:
  /// **'Removed from wishlist'**
  String get removedFromWishlist;

  /// No description provided for @thanksForRating.
  ///
  /// In en, this message translates to:
  /// **'Thanks for rating!'**
  String get thanksForRating;

  /// No description provided for @listingNotFound.
  ///
  /// In en, this message translates to:
  /// **'Listing not found'**
  String get listingNotFound;

  /// No description provided for @sellerMayHaveRemoved.
  ///
  /// In en, this message translates to:
  /// **'The seller may have removed it.'**
  String get sellerMayHaveRemoved;

  /// No description provided for @cannotLoadListing.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load this listing'**
  String get cannotLoadListing;

  /// No description provided for @markAsSold.
  ///
  /// In en, this message translates to:
  /// **'Mark as sold'**
  String get markAsSold;

  /// No description provided for @conditionNew.
  ///
  /// In en, this message translates to:
  /// **'New'**
  String get conditionNew;

  /// No description provided for @conditionUsed.
  ///
  /// In en, this message translates to:
  /// **'Used'**
  String get conditionUsed;

  /// No description provided for @description.
  ///
  /// In en, this message translates to:
  /// **'Description'**
  String get description;

  /// No description provided for @noDescription.
  ///
  /// In en, this message translates to:
  /// **'No description.'**
  String get noDescription;

  /// No description provided for @meetUpArea.
  ///
  /// In en, this message translates to:
  /// **'Meet-up area'**
  String get meetUpArea;

  /// No description provided for @meetUpInChat.
  ///
  /// In en, this message translates to:
  /// **'Buyer and seller arrange the meet-up or delivery in the chat.'**
  String get meetUpInChat;

  /// No description provided for @seller.
  ///
  /// In en, this message translates to:
  /// **'Seller'**
  String get seller;

  /// No description provided for @nameYou.
  ///
  /// In en, this message translates to:
  /// **'{name} (you)'**
  String nameYou(String name);

  /// No description provided for @youMarkedSold.
  ///
  /// In en, this message translates to:
  /// **'You marked this item as sold.'**
  String get youMarkedSold;

  /// No description provided for @youBoughtItemDot.
  ///
  /// In en, this message translates to:
  /// **'You bought this item.'**
  String get youBoughtItemDot;

  /// No description provided for @itemSold.
  ///
  /// In en, this message translates to:
  /// **'This item has been sold.'**
  String get itemSold;

  /// No description provided for @badgeSold.
  ///
  /// In en, this message translates to:
  /// **'SOLD'**
  String get badgeSold;

  /// No description provided for @buyersRating.
  ///
  /// In en, this message translates to:
  /// **'Buyer\'s rating  '**
  String get buyersRating;

  /// No description provided for @removeFromWishlist.
  ///
  /// In en, this message translates to:
  /// **'Remove from wishlist'**
  String get removeFromWishlist;

  /// No description provided for @saveToWishlist.
  ///
  /// In en, this message translates to:
  /// **'Save to wishlist'**
  String get saveToWishlist;

  /// No description provided for @rateSeller.
  ///
  /// In en, this message translates to:
  /// **'Rate seller'**
  String get rateSeller;

  /// No description provided for @sold.
  ///
  /// In en, this message translates to:
  /// **'Sold'**
  String get sold;

  /// No description provided for @chatWithSeller.
  ///
  /// In en, this message translates to:
  /// **'Chat with seller'**
  String get chatWithSeller;

  /// No description provided for @onlyFirstPhotosAddedMax.
  ///
  /// In en, this message translates to:
  /// **'Only the first {count} photos were added (max {max})'**
  String onlyFirstPhotosAddedMax(int count, int max);

  /// No description provided for @listingLive.
  ///
  /// In en, this message translates to:
  /// **'Your listing is live!'**
  String get listingLive;

  /// No description provided for @discardListingMsg.
  ///
  /// In en, this message translates to:
  /// **'Your changes to this listing will be lost.'**
  String get discardListingMsg;

  /// No description provided for @sellAnItem.
  ///
  /// In en, this message translates to:
  /// **'Sell an item'**
  String get sellAnItem;

  /// No description provided for @listingPhotosHint.
  ///
  /// In en, this message translates to:
  /// **'The first photo is the cover. Tap a photo to make it the cover.'**
  String get listingPhotosHint;

  /// No description provided for @whatAreYouSelling.
  ///
  /// In en, this message translates to:
  /// **'What are you selling?'**
  String get whatAreYouSelling;

  /// No description provided for @atLeast3Chars.
  ///
  /// In en, this message translates to:
  /// **'At least 3 characters'**
  String get atLeast3Chars;

  /// No description provided for @price.
  ///
  /// In en, this message translates to:
  /// **'Price'**
  String get price;

  /// No description provided for @priceFreeHint.
  ///
  /// In en, this message translates to:
  /// **'0 = free'**
  String get priceFreeHint;

  /// No description provided for @enterPrice.
  ///
  /// In en, this message translates to:
  /// **'Please enter a price'**
  String get enterPrice;

  /// No description provided for @priceTooHigh.
  ///
  /// In en, this message translates to:
  /// **'Price is too high'**
  String get priceTooHigh;

  /// No description provided for @lowerPriceHint.
  ///
  /// In en, this message translates to:
  /// **'Lower the price and buyers will see the old price crossed out.'**
  String get lowerPriceHint;

  /// No description provided for @category.
  ///
  /// In en, this message translates to:
  /// **'Category'**
  String get category;

  /// No description provided for @chooseCategory.
  ///
  /// In en, this message translates to:
  /// **'Please choose a category'**
  String get chooseCategory;

  /// No description provided for @condition.
  ///
  /// In en, this message translates to:
  /// **'Condition'**
  String get condition;

  /// No description provided for @listingDescHint.
  ///
  /// In en, this message translates to:
  /// **'Size, brand, how long it was used, any flaws...'**
  String get listingDescHint;

  /// No description provided for @meetUpHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. Sunway Pyramid, Subang Jaya'**
  String get meetUpHint;

  /// No description provided for @enterMeetUpArea.
  ///
  /// In en, this message translates to:
  /// **'Please enter a meet-up area'**
  String get enterMeetUpArea;

  /// No description provided for @publishListing.
  ///
  /// In en, this message translates to:
  /// **'Publish listing'**
  String get publishListing;

  /// No description provided for @marketplace.
  ///
  /// In en, this message translates to:
  /// **'Marketplace'**
  String get marketplace;

  /// No description provided for @search.
  ///
  /// In en, this message translates to:
  /// **'Search'**
  String get search;

  /// No description provided for @more.
  ///
  /// In en, this message translates to:
  /// **'More'**
  String get more;

  /// No description provided for @myListings.
  ///
  /// In en, this message translates to:
  /// **'My listings'**
  String get myListings;

  /// No description provided for @wishlist.
  ///
  /// In en, this message translates to:
  /// **'Wishlist'**
  String get wishlist;

  /// No description provided for @sell.
  ///
  /// In en, this message translates to:
  /// **'Sell'**
  String get sell;

  /// No description provided for @cannotLoadMarketplace.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load the marketplace'**
  String get cannotLoadMarketplace;

  /// No description provided for @noListingsMatch.
  ///
  /// In en, this message translates to:
  /// **'No listings match your filters'**
  String get noListingsMatch;

  /// No description provided for @noListingsYet.
  ///
  /// In en, this message translates to:
  /// **'No listings yet'**
  String get noListingsYet;

  /// No description provided for @tryAnotherCategory.
  ///
  /// In en, this message translates to:
  /// **'Try another category or clear the filters.'**
  String get tryAnotherCategory;

  /// No description provided for @beFirstToSell.
  ///
  /// In en, this message translates to:
  /// **'Be the first to sell something!'**
  String get beFirstToSell;

  /// No description provided for @searchMarketplace.
  ///
  /// In en, this message translates to:
  /// **'Search Marketplace'**
  String get searchMarketplace;

  /// No description provided for @searchFailed.
  ///
  /// In en, this message translates to:
  /// **'Search failed'**
  String get searchFailed;

  /// No description provided for @findPetItems.
  ///
  /// In en, this message translates to:
  /// **'Find pet items'**
  String get findPetItems;

  /// No description provided for @searchExamples.
  ///
  /// In en, this message translates to:
  /// **'Try \"cat bed\", \"leash\" or \"dog food\".'**
  String get searchExamples;

  /// No description provided for @noResultsFor.
  ///
  /// In en, this message translates to:
  /// **'No results for \"{query}\"'**
  String noResultsFor(String query);

  /// No description provided for @tryRemovingFilters.
  ///
  /// In en, this message translates to:
  /// **'Try removing some filters.'**
  String get tryRemovingFilters;

  /// No description provided for @tryDifferentWord.
  ///
  /// In en, this message translates to:
  /// **'Try a different word.'**
  String get tryDifferentWord;

  /// No description provided for @active.
  ///
  /// In en, this message translates to:
  /// **'Active'**
  String get active;

  /// No description provided for @activeCount.
  ///
  /// In en, this message translates to:
  /// **'Active ({count})'**
  String activeCount(int count);

  /// No description provided for @soldCount.
  ///
  /// In en, this message translates to:
  /// **'Sold ({count})'**
  String soldCount(int count);

  /// No description provided for @cannotLoadListings.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load your listings'**
  String get cannotLoadListings;

  /// No description provided for @notSellingAnything.
  ///
  /// In en, this message translates to:
  /// **'You\'re not selling anything'**
  String get notSellingAnything;

  /// No description provided for @notSellingHint.
  ///
  /// In en, this message translates to:
  /// **'Pet items you don\'t need any more can help another pet owner.'**
  String get notSellingHint;

  /// No description provided for @nothingSoldYet.
  ///
  /// In en, this message translates to:
  /// **'Nothing sold yet'**
  String get nothingSoldYet;

  /// No description provided for @soldShowHere.
  ///
  /// In en, this message translates to:
  /// **'Items you mark as sold show up here.'**
  String get soldShowHere;

  /// No description provided for @cannotLoadWishlist.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load your wishlist'**
  String get cannotLoadWishlist;

  /// No description provided for @wishlistEmpty.
  ///
  /// In en, this message translates to:
  /// **'Your wishlist is empty'**
  String get wishlistEmpty;

  /// No description provided for @wishlistEmptyHint.
  ///
  /// In en, this message translates to:
  /// **'Tap the heart on a listing to save it here.'**
  String get wishlistEmptyHint;

  /// No description provided for @markedAsSold.
  ///
  /// In en, this message translates to:
  /// **'Marked as sold'**
  String get markedAsSold;

  /// No description provided for @markedAsSoldTo.
  ///
  /// In en, this message translates to:
  /// **'Marked as sold to {name}'**
  String markedAsSoldTo(String name);

  /// No description provided for @theBuyer.
  ///
  /// In en, this message translates to:
  /// **'the buyer'**
  String get theBuyer;

  /// No description provided for @whoBoughtIt.
  ///
  /// In en, this message translates to:
  /// **'Who bought it?'**
  String get whoBoughtIt;

  /// No description provided for @noOneChattedItem.
  ///
  /// In en, this message translates to:
  /// **'No one has chatted with you about this item yet.'**
  String get noOneChattedItem;

  /// No description provided for @buyerPickHint.
  ///
  /// In en, this message translates to:
  /// **'The buyer you pick can rate you. Rating is optional for them.'**
  String get buyerPickHint;

  /// No description provided for @buyer.
  ///
  /// In en, this message translates to:
  /// **'Buyer'**
  String get buyer;

  /// No description provided for @soldOutsideApp.
  ///
  /// In en, this message translates to:
  /// **'Sold outside the app'**
  String get soldOutsideApp;

  /// No description provided for @free.
  ///
  /// In en, this message translates to:
  /// **'FREE'**
  String get free;

  /// No description provided for @shareListingText.
  ///
  /// In en, this message translates to:
  /// **'{price} · {title}\nFound on Smart Pet Care Marketplace\n{url}'**
  String shareListingText(String price, String title, String url);

  /// No description provided for @deleteListingMsg.
  ///
  /// In en, this message translates to:
  /// **'This removes the listing and its photos. This can\'t be undone.'**
  String get deleteListingMsg;

  /// No description provided for @noRatingsYet.
  ///
  /// In en, this message translates to:
  /// **'No ratings yet'**
  String get noRatingsYet;

  /// No description provided for @ratingsCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{ (1 rating)} other{ ({count} ratings)}}'**
  String ratingsCount(int count);

  /// No description provided for @minMoreThanMax.
  ///
  /// In en, this message translates to:
  /// **'Min price can\'t be more than max price'**
  String get minMoreThanMax;

  /// No description provided for @priceRange.
  ///
  /// In en, this message translates to:
  /// **'Price range'**
  String get priceRange;

  /// No description provided for @min.
  ///
  /// In en, this message translates to:
  /// **'Min'**
  String get min;

  /// No description provided for @max.
  ///
  /// In en, this message translates to:
  /// **'Max'**
  String get max;

  /// No description provided for @sortBy.
  ///
  /// In en, this message translates to:
  /// **'Sort by'**
  String get sortBy;

  /// No description provided for @newest.
  ///
  /// In en, this message translates to:
  /// **'Newest'**
  String get newest;

  /// No description provided for @priceLowHigh.
  ///
  /// In en, this message translates to:
  /// **'Price: low to high'**
  String get priceLowHigh;

  /// No description provided for @priceHighLow.
  ///
  /// In en, this message translates to:
  /// **'Price: high to low'**
  String get priceHighLow;

  /// No description provided for @ratePoor.
  ///
  /// In en, this message translates to:
  /// **'Poor'**
  String get ratePoor;

  /// No description provided for @rateFair.
  ///
  /// In en, this message translates to:
  /// **'Fair'**
  String get rateFair;

  /// No description provided for @rateGood.
  ///
  /// In en, this message translates to:
  /// **'Good'**
  String get rateGood;

  /// No description provided for @rateVeryGood.
  ///
  /// In en, this message translates to:
  /// **'Very good'**
  String get rateVeryGood;

  /// No description provided for @rateExcellent.
  ///
  /// In en, this message translates to:
  /// **'Excellent'**
  String get rateExcellent;

  /// No description provided for @rateName.
  ///
  /// In en, this message translates to:
  /// **'Rate {name}'**
  String rateName(String name);

  /// No description provided for @howWasBuying.
  ///
  /// In en, this message translates to:
  /// **'How was buying from this seller?'**
  String get howWasBuying;

  /// No description provided for @addCommentOptional.
  ///
  /// In en, this message translates to:
  /// **'Add a comment (optional)'**
  String get addCommentOptional;

  /// No description provided for @submitRating.
  ///
  /// In en, this message translates to:
  /// **'Submit rating'**
  String get submitRating;

  /// No description provided for @qrListing1.
  ///
  /// In en, this message translates to:
  /// **'Hi, is this still available?'**
  String get qrListing1;

  /// No description provided for @qrListing2.
  ///
  /// In en, this message translates to:
  /// **'Is the price negotiable?'**
  String get qrListing2;

  /// No description provided for @qrListing3.
  ///
  /// In en, this message translates to:
  /// **'Where can we meet?'**
  String get qrListing3;

  /// No description provided for @qrLost1.
  ///
  /// In en, this message translates to:
  /// **'I think I saw your pet!'**
  String get qrLost1;

  /// No description provided for @qrLost2.
  ///
  /// In en, this message translates to:
  /// **'Is your pet still missing?'**
  String get qrLost2;

  /// No description provided for @qrLost3.
  ///
  /// In en, this message translates to:
  /// **'Does it come when called?'**
  String get qrLost3;

  /// No description provided for @qrAdopt1.
  ///
  /// In en, this message translates to:
  /// **'Hi! I\'d love to adopt them.'**
  String get qrAdopt1;

  /// No description provided for @qrAdopt2.
  ///
  /// In en, this message translates to:
  /// **'Can I visit to meet them?'**
  String get qrAdopt2;

  /// No description provided for @qrAdopt3.
  ///
  /// In en, this message translates to:
  /// **'Are they good with kids?'**
  String get qrAdopt3;

  /// No description provided for @shareLocation.
  ///
  /// In en, this message translates to:
  /// **'Share a location'**
  String get shareLocation;

  /// No description provided for @sendThisSpot.
  ///
  /// In en, this message translates to:
  /// **'Send this spot'**
  String get sendThisSpot;

  /// No description provided for @chatServerNotSetUp.
  ///
  /// In en, this message translates to:
  /// **'Chat isn\'t set up on the server yet (Firestore rules not published), so messages can\'t be sent.'**
  String get chatServerNotSetUp;

  /// No description provided for @chatServerUnreachable.
  ///
  /// In en, this message translates to:
  /// **'Can\'t reach the chat server. Check your internet connection.'**
  String get chatServerUnreachable;

  /// No description provided for @messagesNotSent.
  ///
  /// In en, this message translates to:
  /// **'Messages couldn\'t be sent. Please try again.'**
  String get messagesNotSent;

  /// No description provided for @markSoldToTitle.
  ///
  /// In en, this message translates to:
  /// **'Mark as sold to {name}?'**
  String markSoldToTitle(String name);

  /// No description provided for @markSoldToMsg.
  ///
  /// In en, this message translates to:
  /// **'The listing will be marked as sold and {name} can rate you.'**
  String markSoldToMsg(String name);

  /// No description provided for @chatNotFound.
  ///
  /// In en, this message translates to:
  /// **'Chat not found'**
  String get chatNotFound;

  /// No description provided for @cannotOpenChat.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t open this chat'**
  String get cannotOpenChat;

  /// No description provided for @checkConnectionRetry.
  ///
  /// In en, this message translates to:
  /// **'Please check your connection and try again.'**
  String get checkConnectionRetry;

  /// No description provided for @listingRemoved.
  ///
  /// In en, this message translates to:
  /// **'This listing was removed'**
  String get listingRemoved;

  /// No description provided for @markSold.
  ///
  /// In en, this message translates to:
  /// **'Mark sold'**
  String get markSold;

  /// No description provided for @postRemoved.
  ///
  /// In en, this message translates to:
  /// **'This post was removed'**
  String get postRemoved;

  /// No description provided for @byName.
  ///
  /// In en, this message translates to:
  /// **'by {name}'**
  String byName(String name);

  /// No description provided for @byYou.
  ///
  /// In en, this message translates to:
  /// **'by you'**
  String get byYou;

  /// No description provided for @youBoughtItem.
  ///
  /// In en, this message translates to:
  /// **'You bought this item'**
  String get youBoughtItem;

  /// No description provided for @rateNameOptional.
  ///
  /// In en, this message translates to:
  /// **'Rate {name}? It\'s optional.'**
  String rateNameOptional(String name);

  /// No description provided for @notNow.
  ///
  /// In en, this message translates to:
  /// **'Not now'**
  String get notNow;

  /// No description provided for @rate.
  ///
  /// In en, this message translates to:
  /// **'Rate'**
  String get rate;

  /// No description provided for @cannotLoadMessages.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load messages'**
  String get cannotLoadMessages;

  /// No description provided for @emptyChatListingHint.
  ///
  /// In en, this message translates to:
  /// **'Arrange the meet-up or delivery together in this chat.'**
  String get emptyChatListingHint;

  /// No description provided for @emptyChatLostHint.
  ///
  /// In en, this message translates to:
  /// **'Share where and when you saw the pet. Tap 📍 to send a spot on the map.'**
  String get emptyChatLostHint;

  /// No description provided for @emptyChatAdoptHint.
  ///
  /// In en, this message translates to:
  /// **'Introduce yourself and arrange a visit to meet {name}.'**
  String emptyChatAdoptHint(String name);

  /// No description provided for @them.
  ///
  /// In en, this message translates to:
  /// **'them'**
  String get them;

  /// No description provided for @sayHiTo.
  ///
  /// In en, this message translates to:
  /// **'Say hi to {name}'**
  String sayHiTo(String name);

  /// No description provided for @notSentTapRetry.
  ///
  /// In en, this message translates to:
  /// **'Not sent · Tap to retry'**
  String get notSentTapRetry;

  /// No description provided for @tapMapDirectionsShort.
  ///
  /// In en, this message translates to:
  /// **'Tap the map for directions'**
  String get tapMapDirectionsShort;

  /// No description provided for @sysYouSoldTo.
  ///
  /// In en, this message translates to:
  /// **'You marked this item as sold to {name}.'**
  String sysYouSoldTo(String name);

  /// No description provided for @sysSoldToYou.
  ///
  /// In en, this message translates to:
  /// **'{name} marked this item as sold to you.'**
  String sysSoldToYou(String name);

  /// No description provided for @sysYouRated.
  ///
  /// In en, this message translates to:
  /// **'You rated the seller {stars}'**
  String sysYouRated(String stars);

  /// No description provided for @sysOtherRated.
  ///
  /// In en, this message translates to:
  /// **'{name} rated the seller {stars}'**
  String sysOtherRated(String name, String stars);

  /// No description provided for @sysYouReunited.
  ///
  /// In en, this message translates to:
  /// **'You marked {name} as reunited. 🎉'**
  String sysYouReunited(String name);

  /// No description provided for @yourPet.
  ///
  /// In en, this message translates to:
  /// **'your pet'**
  String get yourPet;

  /// No description provided for @thePet.
  ///
  /// In en, this message translates to:
  /// **'The pet'**
  String get thePet;

  /// No description provided for @sysPetHomeThanks.
  ///
  /// In en, this message translates to:
  /// **'{pet} is home! {name} thanks you for your help. 🎉'**
  String sysPetHomeThanks(String pet, String name);

  /// No description provided for @sysYouApproved.
  ///
  /// In en, this message translates to:
  /// **'You approved {name} to adopt {pet}. 🎉'**
  String sysYouApproved(String name, String pet);

  /// No description provided for @sysApprovedYou.
  ///
  /// In en, this message translates to:
  /// **'{name} approved you to adopt {pet}! 🎉'**
  String sysApprovedYou(String name, String pet);

  /// No description provided for @messageHint.
  ///
  /// In en, this message translates to:
  /// **'Message'**
  String get messageHint;

  /// No description provided for @messages.
  ///
  /// In en, this message translates to:
  /// **'Messages'**
  String get messages;

  /// No description provided for @cannotLoadYourMessages.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load your messages'**
  String get cannotLoadYourMessages;

  /// No description provided for @chatNotSetUpConsole.
  ///
  /// In en, this message translates to:
  /// **'Chat isn\'t set up yet. Publish the Firestore rules in the Firebase console.'**
  String get chatNotSetUpConsole;

  /// No description provided for @noMessagesYet.
  ///
  /// In en, this message translates to:
  /// **'No messages yet'**
  String get noMessagesYet;

  /// No description provided for @noMessagesHint.
  ///
  /// In en, this message translates to:
  /// **'Chats with sellers, buyers and pet sitters show up here.'**
  String get noMessagesHint;

  /// No description provided for @deleteConversationTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete conversation?'**
  String get deleteConversationTitle;

  /// No description provided for @deleteConversationMsg.
  ///
  /// In en, this message translates to:
  /// **'It will be removed from your messages only. {name} will still have the whole conversation.'**
  String deleteConversationMsg(String name);

  /// No description provided for @youPrefix.
  ///
  /// In en, this message translates to:
  /// **'You: {text}'**
  String youPrefix(String text);

  /// No description provided for @pleaseSignIn.
  ///
  /// In en, this message translates to:
  /// **'Please sign in'**
  String get pleaseSignIn;

  /// No description provided for @cannotLoadNotifications.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load notifications'**
  String get cannotLoadNotifications;

  /// No description provided for @noNotificationsYet.
  ///
  /// In en, this message translates to:
  /// **'No notifications yet'**
  String get noNotificationsYet;

  /// No description provided for @noNotificationsHint.
  ///
  /// In en, this message translates to:
  /// **'When someone applies to adopt your animal, you\'ll see it here.'**
  String get noNotificationsHint;

  /// No description provided for @readAll.
  ///
  /// In en, this message translates to:
  /// **'Read all'**
  String get readAll;

  /// No description provided for @newChat.
  ///
  /// In en, this message translates to:
  /// **'New chat'**
  String get newChat;

  /// No description provided for @chatHistory.
  ///
  /// In en, this message translates to:
  /// **'Chat history'**
  String get chatHistory;

  /// No description provided for @conversationRenamed.
  ///
  /// In en, this message translates to:
  /// **'Conversation renamed'**
  String get conversationRenamed;

  /// No description provided for @thisConversation.
  ///
  /// In en, this message translates to:
  /// **'This conversation'**
  String get thisConversation;

  /// No description provided for @deleteBotConversationMsg.
  ///
  /// In en, this message translates to:
  /// **'\"{title}\" and all its messages will be deleted. This cannot be undone.'**
  String deleteBotConversationMsg(String title);

  /// No description provided for @conversationDeleted.
  ///
  /// In en, this message translates to:
  /// **'Conversation deleted'**
  String get conversationDeleted;

  /// No description provided for @couldNotDelete.
  ///
  /// In en, this message translates to:
  /// **'Could not delete. Please try again'**
  String get couldNotDelete;

  /// No description provided for @noConversationsYet.
  ///
  /// In en, this message translates to:
  /// **'No conversations yet.\nAsk PetBot a question to start one.'**
  String get noConversationsYet;

  /// No description provided for @renameChat.
  ///
  /// In en, this message translates to:
  /// **'Rename chat'**
  String get renameChat;

  /// No description provided for @chatName.
  ///
  /// In en, this message translates to:
  /// **'Chat name'**
  String get chatName;

  /// No description provided for @importantNotice.
  ///
  /// In en, this message translates to:
  /// **'Important Notice: '**
  String get importantNotice;

  /// No description provided for @aiDisclaimer.
  ///
  /// In en, this message translates to:
  /// **'This AI assistant provides general pet care information and recommendations. It is not a substitute for a veterinarian.'**
  String get aiDisclaimer;

  /// No description provided for @savedAnswer.
  ///
  /// In en, this message translates to:
  /// **'Saved answer'**
  String get savedAnswer;

  /// No description provided for @notSent.
  ///
  /// In en, this message translates to:
  /// **'Not sent'**
  String get notSent;

  /// No description provided for @botGreeting.
  ///
  /// In en, this message translates to:
  /// **'How can I help your pet today?'**
  String get botGreeting;

  /// No description provided for @botGreetingSub.
  ///
  /// In en, this message translates to:
  /// **'Get tips on feeding, grooming, training and everyday care.'**
  String get botGreetingSub;

  /// No description provided for @suggestedQuestions.
  ///
  /// In en, this message translates to:
  /// **'Suggested questions'**
  String get suggestedQuestions;

  /// No description provided for @askAboutPetCare.
  ///
  /// In en, this message translates to:
  /// **'Ask about pet care...'**
  String get askAboutPetCare;

  /// No description provided for @aiQuestionsLeft.
  ///
  /// In en, this message translates to:
  /// **'{remaining} of {limit} AI questions left today · suggested questions are free'**
  String aiQuestionsLeft(int remaining, int limit);

  /// No description provided for @conversation.
  ///
  /// In en, this message translates to:
  /// **'Conversation'**
  String get conversation;

  /// No description provided for @rename.
  ///
  /// In en, this message translates to:
  /// **'Rename'**
  String get rename;

  /// No description provided for @aiUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Sorry, the AI assistant is temporarily unavailable. Please try again later.'**
  String get aiUnavailable;

  /// No description provided for @cannotConnectCheckRetry.
  ///
  /// In en, this message translates to:
  /// **'Could not connect to the server. Please check your connection and try again.'**
  String get cannotConnectCheckRetry;

  /// No description provided for @couldNotRename.
  ///
  /// In en, this message translates to:
  /// **'Could not rename. Please try again'**
  String get couldNotRename;

  /// No description provided for @cancelBookingTitle.
  ///
  /// In en, this message translates to:
  /// **'Cancel this booking?'**
  String get cancelBookingTitle;

  /// No description provided for @cancelSitterMsg.
  ///
  /// In en, this message translates to:
  /// **'The sitter will be told. This can\'t be undone.'**
  String get cancelSitterMsg;

  /// No description provided for @cancelPlaceMsg.
  ///
  /// In en, this message translates to:
  /// **'Its reminder will be removed too. Remember to also call {place} to cancel.'**
  String cancelPlaceMsg(String place);

  /// No description provided for @reasonOptional.
  ///
  /// In en, this message translates to:
  /// **'Reason (optional)'**
  String get reasonOptional;

  /// No description provided for @cancelBooking.
  ///
  /// In en, this message translates to:
  /// **'Cancel booking'**
  String get cancelBooking;

  /// No description provided for @rejectRequestTitle.
  ///
  /// In en, this message translates to:
  /// **'Reject this request?'**
  String get rejectRequestTitle;

  /// No description provided for @ownerWillBeTold.
  ///
  /// In en, this message translates to:
  /// **'The owner will be told.'**
  String get ownerWillBeTold;

  /// No description provided for @reject.
  ///
  /// In en, this message translates to:
  /// **'Reject'**
  String get reject;

  /// No description provided for @markCompletedTitle.
  ///
  /// In en, this message translates to:
  /// **'Mark as completed?'**
  String get markCompletedTitle;

  /// No description provided for @ownerCanReview.
  ///
  /// In en, this message translates to:
  /// **'The owner can then rate and review you.'**
  String get ownerCanReview;

  /// No description provided for @complete.
  ///
  /// In en, this message translates to:
  /// **'Complete'**
  String get complete;

  /// No description provided for @rateSitterTitle.
  ///
  /// In en, this message translates to:
  /// **'Rate {name}'**
  String rateSitterTitle(String name);

  /// No description provided for @yourSitter.
  ///
  /// In en, this message translates to:
  /// **'your sitter'**
  String get yourSitter;

  /// No description provided for @howDidItGo.
  ///
  /// In en, this message translates to:
  /// **'How did it go? (optional)'**
  String get howDidItGo;

  /// No description provided for @submitReview.
  ///
  /// In en, this message translates to:
  /// **'Submit review'**
  String get submitReview;

  /// No description provided for @chatUnavailableBooking.
  ///
  /// In en, this message translates to:
  /// **'Chat isn\'t available for this booking'**
  String get chatUnavailableBooking;

  /// No description provided for @cannotOpenChatRetry.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t open the chat. Please try again'**
  String get cannotOpenChatRetry;

  /// No description provided for @noPhoneNumber.
  ///
  /// In en, this message translates to:
  /// **'No phone number'**
  String get noPhoneNumber;

  /// No description provided for @cannotOpenPhone.
  ///
  /// In en, this message translates to:
  /// **'Could not open the phone app'**
  String get cannotOpenPhone;

  /// No description provided for @cannotOpenMapsApp.
  ///
  /// In en, this message translates to:
  /// **'Could not open maps'**
  String get cannotOpenMapsApp;

  /// No description provided for @cannotOpenBrowser.
  ///
  /// In en, this message translates to:
  /// **'Could not open the browser'**
  String get cannotOpenBrowser;

  /// No description provided for @bookingCancelled.
  ///
  /// In en, this message translates to:
  /// **'Booking cancelled'**
  String get bookingCancelled;

  /// No description provided for @bookingAccepted.
  ///
  /// In en, this message translates to:
  /// **'Booking accepted'**
  String get bookingAccepted;

  /// No description provided for @bookingRejected.
  ///
  /// In en, this message translates to:
  /// **'Request rejected'**
  String get bookingRejected;

  /// No description provided for @bookingCompleted.
  ///
  /// In en, this message translates to:
  /// **'Marked as completed'**
  String get bookingCompleted;

  /// No description provided for @reviewSubmitted.
  ///
  /// In en, this message translates to:
  /// **'Thanks for your review!'**
  String get reviewSubmitted;

  /// No description provided for @vets.
  ///
  /// In en, this message translates to:
  /// **'Vets'**
  String get vets;

  /// No description provided for @findAClinic.
  ///
  /// In en, this message translates to:
  /// **'Find a clinic'**
  String get findAClinic;

  /// No description provided for @sitters.
  ///
  /// In en, this message translates to:
  /// **'Sitters'**
  String get sitters;

  /// No description provided for @bookASitter.
  ///
  /// In en, this message translates to:
  /// **'Book a sitter'**
  String get bookASitter;

  /// No description provided for @hotels.
  ///
  /// In en, this message translates to:
  /// **'Hotels'**
  String get hotels;

  /// No description provided for @petBoarding.
  ///
  /// In en, this message translates to:
  /// **'Pet boarding'**
  String get petBoarding;

  /// No description provided for @sitterMode.
  ///
  /// In en, this message translates to:
  /// **'Sitter mode'**
  String get sitterMode;

  /// No description provided for @yourBookingRequests.
  ///
  /// In en, this message translates to:
  /// **'Your booking requests'**
  String get yourBookingRequests;

  /// No description provided for @newRequestsWaiting.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 new request waiting} other{{count} new requests waiting}}'**
  String newRequestsWaiting(int count);

  /// No description provided for @allTypes.
  ///
  /// In en, this message translates to:
  /// **'All types'**
  String get allTypes;

  /// No description provided for @fromPrice.
  ///
  /// In en, this message translates to:
  /// **'from {price}'**
  String fromPrice(String price);

  /// No description provided for @verified.
  ///
  /// In en, this message translates to:
  /// **'✓ Verified'**
  String get verified;

  /// No description provided for @noAddress.
  ///
  /// In en, this message translates to:
  /// **'No address'**
  String get noAddress;

  /// No description provided for @myBookings.
  ///
  /// In en, this message translates to:
  /// **'My Bookings'**
  String get myBookings;

  /// No description provided for @bookings.
  ///
  /// In en, this message translates to:
  /// **'Bookings'**
  String get bookings;

  /// No description provided for @noBookingsInTab.
  ///
  /// In en, this message translates to:
  /// **'No {tab} bookings'**
  String noBookingsInTab(String tab);

  /// No description provided for @noUpcomingBookingsHint.
  ///
  /// In en, this message translates to:
  /// **'Find a vet, book a sitter or a pet hotel above.'**
  String get noUpcomingBookingsHint;

  /// No description provided for @theyWillShowHere.
  ///
  /// In en, this message translates to:
  /// **'They will show up here.'**
  String get theyWillShowHere;

  /// No description provided for @didYouBookAppointment.
  ///
  /// In en, this message translates to:
  /// **'Did you book an appointment?'**
  String get didYouBookAppointment;

  /// No description provided for @didYouBookStay.
  ///
  /// In en, this message translates to:
  /// **'Did you book a stay?'**
  String get didYouBookStay;

  /// No description provided for @saveBookingPrompt.
  ///
  /// In en, this message translates to:
  /// **'At {place}? Save the date and time here. We\'ll remind you and keep it in My Bookings.'**
  String saveBookingPrompt(String place);

  /// No description provided for @yesSaveIt.
  ///
  /// In en, this message translates to:
  /// **'Yes, save it'**
  String get yesSaveIt;

  /// No description provided for @vetClinics.
  ///
  /// In en, this message translates to:
  /// **'Vet clinics'**
  String get vetClinics;

  /// No description provided for @petHotels.
  ///
  /// In en, this message translates to:
  /// **'Pet hotels'**
  String get petHotels;

  /// No description provided for @locationOffKL.
  ///
  /// In en, this message translates to:
  /// **'Location is off, so this is around Kuala Lumpur. Drag the map and tap Search this area.'**
  String get locationOffKL;

  /// No description provided for @withinKm.
  ///
  /// In en, this message translates to:
  /// **'Within {km} km'**
  String withinKm(int km);

  /// No description provided for @searchingMap.
  ///
  /// In en, this message translates to:
  /// **'Searching the map...'**
  String get searchingMap;

  /// No description provided for @searchThisArea.
  ///
  /// In en, this message translates to:
  /// **'Search this area'**
  String get searchThisArea;

  /// No description provided for @nothingFoundHere.
  ///
  /// In en, this message translates to:
  /// **'Nothing found here. Try a bigger distance or the list.'**
  String get nothingFoundHere;

  /// No description provided for @searchingMapSlow.
  ///
  /// In en, this message translates to:
  /// **'Searching the map... the first search of an area can take up to a minute.'**
  String get searchingMapSlow;

  /// No description provided for @nothingFoundNearby.
  ///
  /// In en, this message translates to:
  /// **'Nothing found nearby'**
  String get nothingFoundNearby;

  /// No description provided for @notEveryPlaceListed.
  ///
  /// In en, this message translates to:
  /// **'Not every place may be listed. Try a bigger distance or Google Maps below.'**
  String get notEveryPlaceListed;

  /// No description provided for @notOnTheList.
  ///
  /// In en, this message translates to:
  /// **'Not on the list?'**
  String get notOnTheList;

  /// No description provided for @chooseService.
  ///
  /// In en, this message translates to:
  /// **'Choose a service'**
  String get chooseService;

  /// No description provided for @pickStartFuture.
  ///
  /// In en, this message translates to:
  /// **'Pick a start time in the future'**
  String get pickStartFuture;

  /// No description provided for @endAfterStart.
  ///
  /// In en, this message translates to:
  /// **'The end must be after the start'**
  String get endAfterStart;

  /// No description provided for @bookingMax60Days.
  ///
  /// In en, this message translates to:
  /// **'A booking can be at most 60 days'**
  String get bookingMax60Days;

  /// No description provided for @bookingRequestSent.
  ///
  /// In en, this message translates to:
  /// **'Booking request sent'**
  String get bookingRequestSent;

  /// No description provided for @bookName.
  ///
  /// In en, this message translates to:
  /// **'Book {name}'**
  String bookName(String name);

  /// No description provided for @sitterLower.
  ///
  /// In en, this message translates to:
  /// **'sitter'**
  String get sitterLower;

  /// No description provided for @service.
  ///
  /// In en, this message translates to:
  /// **'Service'**
  String get service;

  /// No description provided for @specialInstructionsOptional.
  ///
  /// In en, this message translates to:
  /// **'Special instructions (optional)'**
  String get specialInstructionsOptional;

  /// No description provided for @specialInstructionsHint.
  ///
  /// In en, this message translates to:
  /// **'Feeding amounts, habits, where the leash is...'**
  String get specialInstructionsHint;

  /// No description provided for @emergencyContactOptional.
  ///
  /// In en, this message translates to:
  /// **'Emergency contact (optional)'**
  String get emergencyContactOptional;

  /// No description provided for @emergencyContactHint.
  ///
  /// In en, this message translates to:
  /// **'Name and phone, e.g. Ali 012-345 6789'**
  String get emergencyContactHint;

  /// No description provided for @paySitterDirectly.
  ///
  /// In en, this message translates to:
  /// **'Pay the sitter directly. The sitter confirms the request first.'**
  String get paySitterDirectly;

  /// No description provided for @sendBookingRequest.
  ///
  /// In en, this message translates to:
  /// **'Send booking request'**
  String get sendBookingRequest;

  /// No description provided for @addPetFirstShort.
  ///
  /// In en, this message translates to:
  /// **'Add a pet first.'**
  String get addPetFirstShort;

  /// No description provided for @thisSitter.
  ///
  /// In en, this message translates to:
  /// **'This sitter'**
  String get thisSitter;

  /// No description provided for @sitterDoesntTakeCare.
  ///
  /// In en, this message translates to:
  /// **'{sitter} doesn\'t take care of {pets} ({species}).'**
  String sitterDoesntTakeCare(String sitter, String pets, String species);

  /// No description provided for @starts.
  ///
  /// In en, this message translates to:
  /// **'Starts'**
  String get starts;

  /// No description provided for @oneVisitADay.
  ///
  /// In en, this message translates to:
  /// **'One visit a day at the start time, until the end date.'**
  String get oneVisitADay;

  /// No description provided for @purposeCheckup.
  ///
  /// In en, this message translates to:
  /// **'Check-up'**
  String get purposeCheckup;

  /// No description provided for @purposeSurgery.
  ///
  /// In en, this message translates to:
  /// **'Surgery'**
  String get purposeSurgery;

  /// No description provided for @purposeDental.
  ///
  /// In en, this message translates to:
  /// **'Dental'**
  String get purposeDental;

  /// No description provided for @enterClinicName.
  ///
  /// In en, this message translates to:
  /// **'Enter the clinic name'**
  String get enterClinicName;

  /// No description provided for @enterHotelName.
  ///
  /// In en, this message translates to:
  /// **'Enter the hotel name'**
  String get enterHotelName;

  /// No description provided for @checkoutAfterCheckin.
  ///
  /// In en, this message translates to:
  /// **'Check-out must be after check-in'**
  String get checkoutAfterCheckin;

  /// No description provided for @enterValidPrice.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid price'**
  String get enterValidPrice;

  /// No description provided for @bookingSaved.
  ///
  /// In en, this message translates to:
  /// **'Booking saved'**
  String get bookingSaved;

  /// No description provided for @saveAppointment.
  ///
  /// In en, this message translates to:
  /// **'Save appointment'**
  String get saveAppointment;

  /// No description provided for @saveHotelStay.
  ///
  /// In en, this message translates to:
  /// **'Save hotel stay'**
  String get saveHotelStay;

  /// No description provided for @clinic.
  ///
  /// In en, this message translates to:
  /// **'Clinic'**
  String get clinic;

  /// No description provided for @clinicName.
  ///
  /// In en, this message translates to:
  /// **'Clinic name'**
  String get clinicName;

  /// No description provided for @hotelName.
  ///
  /// In en, this message translates to:
  /// **'Hotel name'**
  String get hotelName;

  /// No description provided for @addressOptional.
  ///
  /// In en, this message translates to:
  /// **'Address (optional)'**
  String get addressOptional;

  /// No description provided for @whatIsItFor.
  ///
  /// In en, this message translates to:
  /// **'What is it for?'**
  String get whatIsItFor;

  /// No description provided for @purposeOtherHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. Skin allergy follow-up'**
  String get purposeOtherHint;

  /// No description provided for @priceOptional.
  ///
  /// In en, this message translates to:
  /// **'Price (optional)'**
  String get priceOptional;

  /// No description provided for @priceQuotedOptional.
  ///
  /// In en, this message translates to:
  /// **'Price quoted (optional)'**
  String get priceQuotedOptional;

  /// No description provided for @priceHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. 80'**
  String get priceHint;

  /// No description provided for @diet.
  ///
  /// In en, this message translates to:
  /// **'Diet'**
  String get diet;

  /// No description provided for @dietHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. 1 cup dry food twice a day'**
  String get dietHint;

  /// No description provided for @medicationHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. Heartworm pill on Sunday'**
  String get medicationHint;

  /// No description provided for @careInstructionsOptional.
  ///
  /// In en, this message translates to:
  /// **'Care instructions (optional)'**
  String get careInstructionsOptional;

  /// No description provided for @hotelNotesHint.
  ///
  /// In en, this message translates to:
  /// **'Vaccination proof, habits, toys...'**
  String get hotelNotesHint;

  /// No description provided for @remindAppointment.
  ///
  /// In en, this message translates to:
  /// **'Remind me of the appointment'**
  String get remindAppointment;

  /// No description provided for @remindCheckin.
  ///
  /// In en, this message translates to:
  /// **'Remind me of check-in'**
  String get remindCheckin;

  /// No description provided for @saveBooking.
  ///
  /// In en, this message translates to:
  /// **'Save booking'**
  String get saveBooking;

  /// No description provided for @appointment.
  ///
  /// In en, this message translates to:
  /// **'Appointment'**
  String get appointment;

  /// No description provided for @checkIn.
  ///
  /// In en, this message translates to:
  /// **'Check-in'**
  String get checkIn;

  /// No description provided for @checkOut.
  ///
  /// In en, this message translates to:
  /// **'Check-out'**
  String get checkOut;

  /// No description provided for @nightsCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 night} other{{count} nights}}'**
  String nightsCount(int count);

  /// No description provided for @review.
  ///
  /// In en, this message translates to:
  /// **'Review'**
  String get review;

  /// No description provided for @status.
  ///
  /// In en, this message translates to:
  /// **'Status'**
  String get status;

  /// No description provided for @typeBooking.
  ///
  /// In en, this message translates to:
  /// **'{type} booking'**
  String typeBooking(String type);

  /// No description provided for @bookedBy.
  ///
  /// In en, this message translates to:
  /// **'Booked by {name}'**
  String bookedBy(String name);

  /// No description provided for @reasonText.
  ///
  /// In en, this message translates to:
  /// **'Reason: {reason}'**
  String reasonText(String reason);

  /// No description provided for @checkInOut.
  ///
  /// In en, this message translates to:
  /// **'Check-in → check-out'**
  String get checkInOut;

  /// No description provided for @pets.
  ///
  /// In en, this message translates to:
  /// **'Pets'**
  String get pets;

  /// No description provided for @priceYouEntered.
  ///
  /// In en, this message translates to:
  /// **'Price (you entered)'**
  String get priceYouEntered;

  /// No description provided for @specialInstructions.
  ///
  /// In en, this message translates to:
  /// **'Special instructions'**
  String get specialInstructions;

  /// No description provided for @emergencyContact.
  ///
  /// In en, this message translates to:
  /// **'Emergency contact'**
  String get emergencyContact;

  /// No description provided for @owner.
  ///
  /// In en, this message translates to:
  /// **'Owner'**
  String get owner;

  /// No description provided for @place.
  ///
  /// In en, this message translates to:
  /// **'Place'**
  String get place;

  /// No description provided for @address.
  ///
  /// In en, this message translates to:
  /// **'Address'**
  String get address;

  /// No description provided for @contact.
  ///
  /// In en, this message translates to:
  /// **'Contact'**
  String get contact;

  /// No description provided for @directions.
  ///
  /// In en, this message translates to:
  /// **'Directions'**
  String get directions;

  /// No description provided for @accept.
  ///
  /// In en, this message translates to:
  /// **'Accept'**
  String get accept;

  /// No description provided for @markAsCompleted.
  ///
  /// In en, this message translates to:
  /// **'Mark as completed'**
  String get markAsCompleted;

  /// No description provided for @rateAndReview.
  ///
  /// In en, this message translates to:
  /// **'Rate & review'**
  String get rateAndReview;

  /// No description provided for @cannotCancelUnder24h.
  ///
  /// In en, this message translates to:
  /// **'Less than 24 hours to go, so it can no longer be cancelled in the app. Chat or call the sitter.'**
  String get cannotCancelUnder24h;

  /// No description provided for @waitingSitterAccept.
  ///
  /// In en, this message translates to:
  /// **'Waiting for the sitter to accept. You\'ll get a notification.'**
  String get waitingSitterAccept;

  /// No description provided for @canCompleteOnceStarts.
  ///
  /// In en, this message translates to:
  /// **'You can mark it as completed once the booking starts.'**
  String get canCompleteOnceStarts;

  /// No description provided for @sitterNotFound.
  ///
  /// In en, this message translates to:
  /// **'Sitter not found'**
  String get sitterNotFound;

  /// No description provided for @about.
  ///
  /// In en, this message translates to:
  /// **'About'**
  String get about;

  /// No description provided for @services.
  ///
  /// In en, this message translates to:
  /// **'Services'**
  String get services;

  /// No description provided for @reviewsCount.
  ///
  /// In en, this message translates to:
  /// **'Reviews ({count})'**
  String reviewsCount(int count);

  /// No description provided for @noReviewsYet.
  ///
  /// In en, this message translates to:
  /// **'No reviews yet'**
  String get noReviewsYet;

  /// No description provided for @serviceArea.
  ///
  /// In en, this message translates to:
  /// **'Service area'**
  String get serviceArea;

  /// No description provided for @distanceAwayShort.
  ///
  /// In en, this message translates to:
  /// **'{distance} away'**
  String distanceAwayShort(String distance);

  /// No description provided for @experience.
  ///
  /// In en, this message translates to:
  /// **'Experience'**
  String get experience;

  /// No description provided for @yearsCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 year} other{{count} years}}'**
  String yearsCount(int count);

  /// No description provided for @takesCareOf.
  ///
  /// In en, this message translates to:
  /// **'Takes care of'**
  String get takesCareOf;

  /// No description provided for @thisIsYourProfile.
  ///
  /// In en, this message translates to:
  /// **'This is your profile'**
  String get thisIsYourProfile;

  /// No description provided for @noSittersFound.
  ///
  /// In en, this message translates to:
  /// **'No sitters found'**
  String get noSittersFound;

  /// No description provided for @tryAnotherArea.
  ///
  /// In en, this message translates to:
  /// **'Try another area or fewer filters.'**
  String get tryAnotherArea;

  /// No description provided for @petSitters.
  ///
  /// In en, this message translates to:
  /// **'Pet sitters'**
  String get petSitters;

  /// No description provided for @sitterSearchHint.
  ///
  /// In en, this message translates to:
  /// **'Area or name, e.g. Bangsar'**
  String get sitterSearchHint;

  /// No description provided for @clear.
  ///
  /// In en, this message translates to:
  /// **'Clear'**
  String get clear;

  /// No description provided for @animal.
  ///
  /// In en, this message translates to:
  /// **'Animal'**
  String get animal;

  /// No description provided for @priceAnyService.
  ///
  /// In en, this message translates to:
  /// **'Price (any service)'**
  String get priceAnyService;

  /// No description provided for @priceForService.
  ///
  /// In en, this message translates to:
  /// **'Price ({service})'**
  String priceForService(String service);

  /// No description provided for @upToPrice.
  ///
  /// In en, this message translates to:
  /// **'Up to {price}'**
  String upToPrice(String price);

  /// No description provided for @rating.
  ///
  /// In en, this message translates to:
  /// **'Rating'**
  String get rating;

  /// No description provided for @showSitters.
  ///
  /// In en, this message translates to:
  /// **'Show sitters'**
  String get showSitters;

  /// No description provided for @requests.
  ///
  /// In en, this message translates to:
  /// **'Requests'**
  String get requests;

  /// No description provided for @past.
  ///
  /// In en, this message translates to:
  /// **'Past'**
  String get past;

  /// No description provided for @tabWithCount.
  ///
  /// In en, this message translates to:
  /// **'{label} ({count})'**
  String tabWithCount(String label, int count);

  /// No description provided for @noNewRequests.
  ///
  /// In en, this message translates to:
  /// **'No new requests'**
  String get noNewRequests;

  /// No description provided for @noPastBookings.
  ///
  /// In en, this message translates to:
  /// **'No past bookings'**
  String get noPastBookings;

  /// No description provided for @ownerRequestsShowHere.
  ///
  /// In en, this message translates to:
  /// **'Owners\' booking requests show up here.'**
  String get ownerRequestsShowHere;

  /// No description provided for @acceptedShowHere.
  ///
  /// In en, this message translates to:
  /// **'Accepted bookings show up here.'**
  String get acceptedShowHere;

  /// No description provided for @sitterModeTitle.
  ///
  /// In en, this message translates to:
  /// **'Sitter Mode'**
  String get sitterModeTitle;

  /// No description provided for @planPrice.
  ///
  /// In en, this message translates to:
  /// **'RM19.90 / month'**
  String get planPrice;

  /// No description provided for @bioRequired.
  ///
  /// In en, this message translates to:
  /// **'Tell owners a little about yourself'**
  String get bioRequired;

  /// No description provided for @enterYearsExperience.
  ///
  /// In en, this message translates to:
  /// **'Enter your years of experience'**
  String get enterYearsExperience;

  /// No description provided for @max60Years.
  ///
  /// In en, this message translates to:
  /// **'Must be 60 years or less'**
  String get max60Years;

  /// No description provided for @enterAreaCover.
  ///
  /// In en, this message translates to:
  /// **'Enter the area you cover'**
  String get enterAreaCover;

  /// No description provided for @chooseOneAnimal.
  ///
  /// In en, this message translates to:
  /// **'Choose at least one animal'**
  String get chooseOneAnimal;

  /// No description provided for @pinYourLocationMap.
  ///
  /// In en, this message translates to:
  /// **'Pin your location on the map'**
  String get pinYourLocationMap;

  /// No description provided for @chooseOneService.
  ///
  /// In en, this message translates to:
  /// **'Choose at least one service'**
  String get chooseOneService;

  /// No description provided for @enterAPrice.
  ///
  /// In en, this message translates to:
  /// **'Enter a price'**
  String get enterAPrice;

  /// No description provided for @whereBased.
  ///
  /// In en, this message translates to:
  /// **'Where are you based?'**
  String get whereBased;

  /// No description provided for @ownersNearbyFirst.
  ///
  /// In en, this message translates to:
  /// **'Owners nearby see you first'**
  String get ownersNearbyFirst;

  /// No description provided for @profileSaved.
  ///
  /// In en, this message translates to:
  /// **'Profile saved'**
  String get profileSaved;

  /// No description provided for @cannotOpenPayment.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t open the payment page'**
  String get cannotOpenPayment;

  /// No description provided for @nowPetSitter.
  ///
  /// In en, this message translates to:
  /// **'You\'re now a pet sitter!'**
  String get nowPetSitter;

  /// No description provided for @cancelSubscriptionTitle.
  ///
  /// In en, this message translates to:
  /// **'Cancel subscription?'**
  String get cancelSubscriptionTitle;

  /// No description provided for @stayListedPeriod.
  ///
  /// In en, this message translates to:
  /// **'You will stay listed until the end of the period you paid for.'**
  String get stayListedPeriod;

  /// No description provided for @stayListedUntil.
  ///
  /// In en, this message translates to:
  /// **'You will stay listed until {date}. After that owners can\'t find or book you, but you can finish accepted bookings.'**
  String stayListedUntil(String date);

  /// No description provided for @cancelSubscription.
  ///
  /// In en, this message translates to:
  /// **'Cancel subscription'**
  String get cancelSubscription;

  /// No description provided for @subscriptionCancelled.
  ///
  /// In en, this message translates to:
  /// **'Subscription cancelled'**
  String get subscriptionCancelled;

  /// No description provided for @continueToPayment.
  ///
  /// In en, this message translates to:
  /// **'Continue to payment · {price}'**
  String continueToPayment(String price);

  /// No description provided for @sitterSubscription.
  ///
  /// In en, this message translates to:
  /// **'Sitter subscription'**
  String get sitterSubscription;

  /// No description provided for @subCancelledMsg.
  ///
  /// In en, this message translates to:
  /// **'You stay listed until {date}. After that owners can\'t find or book you.'**
  String subCancelledMsg(String date);

  /// No description provided for @subActive.
  ///
  /// In en, this message translates to:
  /// **'Active · {price}'**
  String subActive(String price);

  /// No description provided for @subActiveMsg.
  ///
  /// In en, this message translates to:
  /// **'Owners can find and book you. Renews on {date}.'**
  String subActiveMsg(String date);

  /// No description provided for @paymentFailed.
  ///
  /// In en, this message translates to:
  /// **'Payment failed'**
  String get paymentFailed;

  /// No description provided for @paymentFailedMsg.
  ///
  /// In en, this message translates to:
  /// **'You are hidden from owners. Pay again to get new bookings. You can still finish accepted bookings.'**
  String get paymentFailedMsg;

  /// No description provided for @subscriptionEnded.
  ///
  /// In en, this message translates to:
  /// **'Subscription ended'**
  String get subscriptionEnded;

  /// No description provided for @subscriptionEndedMsg.
  ///
  /// In en, this message translates to:
  /// **'You are hidden from owners. Subscribe again to get new bookings. You can still finish accepted bookings.'**
  String get subscriptionEndedMsg;

  /// No description provided for @subscribeIntro.
  ///
  /// In en, this message translates to:
  /// **'Fill in your profile, then pay to start getting bookings straight away. Cancel anytime.'**
  String get subscribeIntro;

  /// No description provided for @aboutYou.
  ///
  /// In en, this message translates to:
  /// **'About you'**
  String get aboutYou;

  /// No description provided for @aboutYouHint.
  ///
  /// In en, this message translates to:
  /// **'Your experience with pets, your home, how you care for them'**
  String get aboutYouHint;

  /// No description provided for @yearsOfExperience.
  ///
  /// In en, this message translates to:
  /// **'Years of experience'**
  String get yearsOfExperience;

  /// No description provided for @yearsHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. 3'**
  String get yearsHint;

  /// No description provided for @animalsYouLookAfter.
  ///
  /// In en, this message translates to:
  /// **'Animals you look after'**
  String get animalsYouLookAfter;

  /// No description provided for @areaYouCover.
  ///
  /// In en, this message translates to:
  /// **'Area you cover'**
  String get areaYouCover;

  /// No description provided for @areaCoverHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. Petaling Jaya, Subang'**
  String get areaCoverHint;

  /// No description provided for @pinYourLocation.
  ///
  /// In en, this message translates to:
  /// **'Pin your location'**
  String get pinYourLocation;

  /// No description provided for @locationPinned.
  ///
  /// In en, this message translates to:
  /// **'Location pinned'**
  String get locationPinned;

  /// No description provided for @servicesYouOffer.
  ///
  /// In en, this message translates to:
  /// **'Services you offer'**
  String get servicesYouOffer;

  /// No description provided for @servicePriceLabel.
  ///
  /// In en, this message translates to:
  /// **'{service} price (RM per {unit})'**
  String servicePriceLabel(String service, String unit);

  /// No description provided for @servicePriceHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. 30'**
  String get servicePriceHint;

  /// No description provided for @subscriptionWillRenew.
  ///
  /// In en, this message translates to:
  /// **'Your subscription will keep renewing'**
  String get subscriptionWillRenew;

  /// No description provided for @keepSubscription.
  ///
  /// In en, this message translates to:
  /// **'Keep my subscription'**
  String get keepSubscription;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'ms', 'zh'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'ms':
      return AppLocalizationsMs();
    case 'zh':
      return AppLocalizationsZh();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
