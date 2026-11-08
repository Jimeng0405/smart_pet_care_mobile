import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:smart_pet_care/common/global_loader/global_loader.dart';
import 'package:smart_pet_care/common/utils/app_locale.dart';
import 'package:smart_pet_care/common/widgets/popup_messages.dart';
import 'package:smart_pet_care/main.dart';
import 'package:smart_pet_care/pages/profile/repo/profile_repo.dart';

class ChangePasswordController {
  TextEditingController currentController = TextEditingController();
  TextEditingController newController = TextEditingController();
  TextEditingController confirmController = TextEditingController();

  ChangePasswordController();

  void dispose() {
    currentController.dispose();
    newController.dispose();
    confirmController.dispose();
  }

  Future<void> handleChange(WidgetRef ref) async {
    String current = currentController.text;
    String newPassword = newController.text;
    String confirm = confirmController.text;

    if (current.isEmpty || newPassword.isEmpty || confirm.isEmpty) {
      toastInfo(msg: tr.fillMissingDetails);
      return;
    }
    // same rule as register : at least 8 characters with a letter and a number
    if (newPassword.length < 8 ||
        !newPassword.contains(RegExp(r'[A-Za-z]')) ||
        !newPassword.contains(RegExp(r'[0-9]'))) {
      toastInfo(msg: tr.passwordRule);
      return;
    }
    if (newPassword != confirm) {
      toastInfo(msg: tr.passwordMismatch);
      return;
    }
    if (newPassword == current) {
      toastInfo(msg: tr.newPasswordSame);
      return;
    }

    final loader = ref.read(appLoaderProvider.notifier);
    loader.setLoaderValue(true);
    try {
      await ProfileRepo.changePassword(
        currentPassword: current,
        newPassword: newPassword,
      );
      toastInfo(msg: tr.passwordChanged);
      loader.setLoaderValue(false);
      navKey.currentState?.pop();
    } on FirebaseAuthException catch (e) {
      if (kDebugMode) {
        print("Change password failed: ${e.code} ${e.message}");
      }
      if (e.code == "wrong-password" || e.code == "invalid-credential") {
        toastInfo(msg: tr.currentPasswordWrong);
      } else if (e.code == "weak-password") {
        toastInfo(msg: tr.passwordTooWeak);
      } else if (e.code == "too-many-requests") {
        toastInfo(msg: tr.tooManyRequests);
      } else if (e.code == "network-request-failed") {
        toastInfo(msg: tr.noInternet);
      } else {
        toastInfo(msg: tr.changePasswordFailed);
      }
    } catch (e) {
      if (kDebugMode) {
        print("$e");
      }
      toastInfo(msg: tr.changePasswordFailed);
    } finally {
      if (ref.context.mounted) loader.setLoaderValue(false);
    }
  }
}
