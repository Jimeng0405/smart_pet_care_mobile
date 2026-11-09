import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:smart_pet_care/common/routes/app_routes_names.dart';
import 'package:smart_pet_care/common/services/push_notifications.dart';
import 'package:smart_pet_care/common/services/reminder_notifications.dart';
import 'package:smart_pet_care/common/utils/app_colors.dart';
import 'package:smart_pet_care/common/utils/app_locale.dart';
import 'package:smart_pet_care/common/utils/constants.dart';
import 'package:smart_pet_care/common/widgets/popup_messages.dart';
import 'package:smart_pet_care/main.dart';
import 'package:smart_pet_care/pages/chatbot/provider/chatbot_notifier.dart';
import 'package:smart_pet_care/pages/global.dart';
import 'package:smart_pet_care/pages/sign_in/repo/sign_in_repo.dart';

// the signed in user on this phone
class Session {
  // log out button
  static Future<void> logout() async {
    // removing the push token goes over the network and can take a while
    _showLoggingOut();
    try {
      await clear();
    } catch (e) {
      debugPrint("Log out error: $e");
      navKey.currentState?.pop(); // the spinner
      toastInfo(msg: tr.somethingWentWrong);
      return;
    }

    // removes the spinner too
    // keep sign in page under register so register can still go back
    navKey.currentState?.pushNamedAndRemoveUntil(
      AppRoutesNames.SIGN_IN,
      (route) => false,
    );
    navKey.currentState?.pushNamed(AppRoutesNames.REGISTER);
  }

  // covers the app so nothing else can be tapped while logging out
  static void _showLoggingOut() {
    final context = navKey.currentContext;
    if (context == null) return;
    showDialog<void>(
      context: context,
      barrierDismissible: false,
      builder: (_) => PopScope(
        canPop: false,
        child: Center(
          child: Material(
            color: AppColors.primaryBackground,
            borderRadius: BorderRadius.circular(15.r),
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 32.w, vertical: 24.h),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  CircularProgressIndicator(color: AppColors.primaryElement),
                  SizedBox(height: 16.h),
                  Text(
                    tr.loggingOut,
                    style: TextStyle(
                      fontSize: 15.sp,
                      color: AppColors.primaryText,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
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
