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
