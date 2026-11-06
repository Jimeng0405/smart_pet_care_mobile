import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:smart_pet_care/common/routes/app_routes_names.dart';
import 'package:smart_pet_care/common/services/push_notifications.dart';
import 'package:smart_pet_care/common/services/reminder_notifications.dart';
import 'package:smart_pet_care/common/utils/constants.dart';
import 'package:smart_pet_care/main.dart';
import 'package:smart_pet_care/pages/chatbot/provider/chatbot_notifier.dart';
import 'package:smart_pet_care/pages/global.dart';
import 'package:smart_pet_care/pages/sign_in/repo/sign_in_repo.dart';

// the signed in user on this phone
class Session {
  // log out button
  static Future<void> logout() async {
    await clear();

    // keep sign in page under register so register can still go back
    navKey.currentState?.pushNamedAndRemoveUntil(
      AppRoutesNames.SIGN_IN,
      (route) => false,
    );
    navKey.currentState?.pushNamed(AppRoutesNames.REGISTER);
  }

  // forget this user on the phone (log out , account deleted)
  // language & dark mode stay , they belong to the phone
  static Future<void> clear() async {
    // the next user on this phone must not get these reminders
    await ReminderNotifications.cancelAll();
    // and must not reopen this user's PetBot conversation
    ChatbotSession.clear();
    // before signOut : removing the push token needs the auth token
    await PushNotifications.stop();
    await FirebaseAuth.instance.signOut();
    try {
      await SignInRepo.googleSignOut();
    } catch (e) {
      // not signed in with google , nothing to clear
      if (kDebugMode) {
        print("Google sign out skipped: $e");
      }
    }
    await Global.storageService.remove(AppConstants.STORAGE_USER_PROFILE_KEY);
    await Global.storageService.remove(AppConstants.STORAGE_USER_PROFILE_TOKEN);
  }
}
