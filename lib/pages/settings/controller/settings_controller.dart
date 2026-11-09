import 'dart:async';

import 'package:dio/dio.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:smart_pet_care/common/app_settings/app_settings_notifier.dart';
import 'package:smart_pet_care/common/global_loader/global_loader.dart';
import 'package:smart_pet_care/common/models/entities.dart';
import 'package:smart_pet_care/common/routes/app_routes_names.dart';
import 'package:smart_pet_care/common/services/photo_storage.dart';
import 'package:smart_pet_care/common/services/reminder_notifications.dart';
import 'package:smart_pet_care/common/services/session.dart';
import 'package:smart_pet_care/common/utils/app_locale.dart';
import 'package:smart_pet_care/common/widgets/popup_messages.dart';
import 'package:smart_pet_care/main.dart';
import 'package:smart_pet_care/pages/pets/repo/pets_repo.dart';
import 'package:smart_pet_care/pages/phone_sign_in/repo/phone_sign_in_repo.dart';
import 'package:smart_pet_care/pages/profile/provider/profile_notifier.dart';
import 'package:smart_pet_care/pages/profile/repo/profile_repo.dart';
import 'package:smart_pet_care/pages/profile/view/widgets/profile_widgets.dart';
import 'package:smart_pet_care/pages/settings/view/widgets/settings_widgets.dart';
import 'package:smart_pet_care/pages/sign_in/repo/sign_in_repo.dart';

class SettingsController {
  SettingsController();

  // key : enabled (master switch) , reminders , chat
  Future<void> setNotification(WidgetRef ref, String key, bool value) async {
    bool ok = await ref
        .read(profileProvider.notifier)
        .setNotification(key, value);
    if (!ok) {
      toastInfo(msg: tr.settingSaveFailed);
      return;
    }
    // reminders are local notifications , schedule / cancel them on the phone now
    if (key == "enabled" || key == "reminders") ReminderNotifications.sync();
  }

  void setDarkMode(WidgetRef ref, bool value) {
    ref.read(appSettingsProvider.notifier).setDarkMode(value);
  }

  Future<void> chooseLanguage(WidgetRef ref) async {
    final context = navKey.currentContext;
    if (context == null) return;
    String? code = await showLanguageSheet(
      context,
      selected: ref.read(appSettingsProvider).language,
    );
    if (code == null || !ref.context.mounted) return;
    await ref.read(appSettingsProvider.notifier).setLanguage(code);
    // the server keeps it too (for push messages later) , the phone already changed so no toast
    if (!ref.context.mounted) return;
    ref.read(profileProvider.notifier).update({"language": code}).catchError((
      e,
    ) {
      if (kDebugMode) print("Save language failed: $e");
    });
  }

  void goToChangePassword() {
    navKey.currentState?.pushNamed(AppRoutesNames.CHANGE_PASSWORD);
  }

  // confirm -> sign in again -> delete the photo -> DELETE /me -> back to sign in
  Future<void> deleteAccount(WidgetRef ref) async {
    final context = navKey.currentContext;
    if (context == null) return;
    bool confirmed = await showConfirmDialog(
      context,
      title: tr.deleteAccountTitle,
      message: tr.deleteAccountBody,
      confirmText: tr.deleteAccountConfirm,
      destructive: true,
    );
    if (!confirmed || !ref.context.mounted) return;

    final user = ref.read(profileProvider).user;
    final loader = ref.read(appLoaderProvider.notifier);
    try {
      AuthCredential? credential = await _confirmIdentity(ref, user);
      if (credential == null) return;
      loader.setLoaderValue(true);
      await ProfileRepo.reauthenticate(credential);
      // our photos in Firebase Storage (profile + pets) , the server can't remove them
      await _deletePhotos(user);
      await ProfileRepo.deleteMe();
      await Session.clear();
      // the sign in page shares this loader , it must not open with the spinner
      // (the account is gone by now , a closed page must not stop the move to sign in)
      if (ref.context.mounted) loader.setLoaderValue(false);
      toastInfo(msg: tr.accountDeleted);
      navKey.currentState?.pushNamedAndRemoveUntil(
        AppRoutesNames.SIGN_IN,
        (route) => false,
      );
    } on GoogleSignInException catch (e) {
      // closed the account picker
      if (e.code != GoogleSignInExceptionCode.canceled &&
          e.code != GoogleSignInExceptionCode.interrupted) {
        toastInfo(msg: tr.deleteAccountFailed);
      }
    } on FirebaseAuthException catch (e) {
      if (kDebugMode) {
        print("Re-authenticate failed: ${e.code} ${e.message}");
      }
      toastInfo(msg: _authErrorMessage(e));
    } catch (e) {
      if (kDebugMode) {
        print("Delete account failed: $e");
      }
      String? serverMsg;
      if (e is DioException && e.response?.data is Map) {
        serverMsg = e.response?.data["msg"];
      }
      toastInfo(msg: serverMsg ?? tr.deleteAccountFailed);
    } finally {
      if (ref.context.mounted) loader.setLoaderValue(false);
    }
  }

  // a photo that fails to delete must not stop the account delete
  Future<void> _deletePhotos(UserProfile user) async {
    List<String?> urls = [user.avatar];
    try {
      final pets = await PetsRepo.getPets();
      urls.addAll((pets.data ?? []).map((pet) => pet.photo_url));
    } catch (e) {
      if (kDebugMode) print("Load pets for delete failed: $e");
    }
    for (var url in urls) {
      try {
        await PhotoStorage.delete(url);
      } catch (e) {
        if (kDebugMode) print("Delete photo failed: $e");
      }
    }
  }

  // Firebase only deletes / changes a password right after a sign in ,
  // so the user signs in again the same way they signed in at first
  // null : cancelled
  Future<AuthCredential?> _confirmIdentity(
    WidgetRef ref,
    UserProfile user,
  ) async {
    final context = navKey.currentContext;
    if (context == null) return null;

    switch (user.type) {
      case UserProfile.typeGoogle:
        return await SignInRepo.googleCredential();
      case UserProfile.typePhone:
        return await _phoneCredential(ref, user.phone ?? "");
      default:
        String? password = await showInputDialog(
          context,
          title: tr.confirmIdentityTitle,
          message: tr.confirmPasswordBody,
          hintText: tr.passwordHint,
          confirmText: tr.continueLabel,
          obscureText: true,
        );
        if (password == null) return null;
        return EmailAuthProvider.credential(
          email: user.email ?? FirebaseAuth.instance.currentUser!.email!,
          password: password,
        );
    }
  }

  // send an SMS code to the same number and ask for it
  Future<AuthCredential?> _phoneCredential(WidgetRef ref, String phone) async {
    final completer = Completer<AuthCredential?>();
    final loader = ref.read(appLoaderProvider.notifier);
    bool dialogOpen = false;

    loader.setLoaderValue(true);
    await PhoneSignInRepo.firebaseVerifyPhoneNumber(
      phoneNumber: phone,
      // Android only : the SMS code was read automatically
      verificationCompleted: (credential) {
        if (completer.isCompleted) return;
        if (dialogOpen) navKey.currentState?.pop();
        completer.complete(credential);
      },
      verificationFailed: (e) {
        if (!completer.isCompleted) completer.completeError(e);
      },
      codeSent: (verificationId, resendToken) async {
        loader.setLoaderValue(false);
        final context = navKey.currentContext;
        if (context == null || completer.isCompleted) return;
        dialogOpen = true;
        String? code = await showInputDialog(
          context,
          title: tr.confirmIdentityTitle,
          message: tr.confirmPhoneBody(phone),
          hintText: tr.codeHint,
          confirmText: tr.continueLabel,
          digitsOnly: true,
        );
        dialogOpen = false;
        if (completer.isCompleted) return;
        completer.complete(
          code == null
              ? null
              : PhoneAuthProvider.credential(
                  verificationId: verificationId,
                  smsCode: code,
                ),
        );
      },
      codeAutoRetrievalTimeout: (verificationId) {},
    );
    try {
      return await completer.future;
    } finally {
      loader.setLoaderValue(false);
    }
  }

  String _authErrorMessage(FirebaseAuthException e) {
    switch (e.code) {
      case "wrong-password":
      case "invalid-credential":
        return tr.currentPasswordWrong;
      case "user-mismatch":
        return tr.wrongGoogleAccount;
      case "invalid-verification-code":
        return tr.codeIncorrect;
      case "session-expired":
        return tr.codeExpired;
      case "too-many-requests":
        return tr.tooManyRequests;
      case "network-request-failed":
        return tr.noInternet;
      default:
        return tr.deleteAccountFailed;
    }
  }
}
