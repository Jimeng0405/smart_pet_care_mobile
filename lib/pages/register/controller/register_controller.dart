import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:smart_pet_care/common/global_loader/global_loader.dart';
import 'package:smart_pet_care/common/utils/phone_format.dart';
import 'package:smart_pet_care/common/widgets/popup_messages.dart';
import 'package:smart_pet_care/pages/register/provider/register_notifier.dart';
import 'package:smart_pet_care/pages/register/repo/register_repo.dart';
import 'package:smart_pet_care/common/utils/app_locale.dart';

class RegisterController {
  late WidgetRef ref;

  RegisterController({required this.ref});

  static final RegExp _emailRegex = RegExp(r'^[\w.+-]+@[\w-]+(\.[\w-]+)+$');

  Future<void> handleSingUp() async {
    var state = ref.read(registerProvider);
    String name = state.username.trim();

    String email = state.email.trim();

    String? phone = normalizePhone(state.phone);

    String password = state.password;

    String rePassword = state.rePassword;

    if (name.isEmpty) {
      toastInfo(msg: tr.nameEmpty);
      return;
    }

    if (name.length < 2) {
      toastInfo(msg: tr.nameTooShort);
      return;
    }

    if (email.isEmpty) {
      toastInfo(msg: tr.emailEmpty);
      return;
    }

    if (!_emailRegex.hasMatch(email)) {
      toastInfo(msg: tr.emailInvalid);
      return;
    }

    if (state.phone.trim().isEmpty) {
      toastInfo(msg: tr.phoneEmpty);
      return;
    }

    if (phone == null) {
      toastInfo(msg: tr.phoneInvalidGeneric);
      return;
    }

    if (password.isEmpty || rePassword.isEmpty) {
      toastInfo(msg: tr.passwordEmpty);
      return;
    }

    // at least 8 characters with at least one letter and one number
    if (password.length < 8 ||
        !password.contains(RegExp(r'[A-Za-z]')) ||
        !password.contains(RegExp(r'[0-9]'))) {
      toastInfo(msg: tr.passwordRule);
      return;
    }

    if (password != rePassword) {
      toastInfo(msg: tr.passwordMismatch);
      return;
    }

    ref.read(appLoaderProvider.notifier).setLoaderValue(true);
    var context = Navigator.of(ref.context);

    try {
      final credential = await RegisterRepo.firebaseRegister(
        email: email,
        password: password,
      );
      if (kDebugMode) {
        print("The Register Credential: $credential");
      }
      if (credential.user != null) {
        await credential.user?.updateDisplayName(name);
        // the phone is kept on our server , if that fails remove the Firebase account so they can try again
        try {
          await RegisterRepo.saveOnServer(name: name, phone: phone);
        } catch (e) {
          if (kDebugMode) print("Save register phone failed: $e");
          await credential.user?.delete();
          toastInfo(msg: tr.registerFailed);
          return;
        }
        await credential.user?.sendEmailVerification();
        // block the app until the email is verified , user must sign in again after verifying
        await RegisterRepo.firebaseSignOut();
        toastInfo(msg: tr.registerEmailSent);
        context.pop();
      }
    }
    //on : catch only this specific type of error
    on FirebaseAuthException catch (e) {
      if (kDebugMode) {
        print("Firebase register failed: ${e.code} ${e.message}");
      }
      if (e.code == "email-already-in-use") {
        toastInfo(msg: tr.emailAlreadyUsed);
      } else if (e.code == "invalid-email") {
        toastInfo(msg: tr.emailBadlyFormatted);
      } else if (e.code == "weak-password") {
        toastInfo(msg: tr.passwordTooWeak);
      } else if (e.code == "network-request-failed") {
        toastInfo(msg: tr.noInternet);
      } else {
        toastInfo(msg: tr.registerFailed);
      }
    } catch (e) {
      if (kDebugMode) {
        print("$e");
      }
      toastInfo(msg: tr.registerFailed);
    } finally {
      ref.read(appLoaderProvider.notifier).setLoaderValue(false);
    }
  }
}
