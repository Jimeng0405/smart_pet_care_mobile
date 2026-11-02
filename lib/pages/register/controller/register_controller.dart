import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:smart_pet_care/common/global_loader/global_loader.dart';
import 'package:smart_pet_care/common/widgets/popup_messages.dart';
import 'package:smart_pet_care/pages/register/provider/register_notifier.dart';
import 'package:smart_pet_care/pages/register/repo/register_repo.dart';

class RegisterController {
  late WidgetRef ref;

  RegisterController({required this.ref});

  static final RegExp _emailRegex = RegExp(r'^[\w.+-]+@[\w-]+(\.[\w-]+)+$');

  Future<void> handleSingUp() async {
    var state = ref.read(registerProvider);
    String name = state.username.trim();

    String email = state.email.trim();

    String password = state.password;

    String rePassword = state.rePassword;

    if (name.isEmpty) {
      toastInfo(msg: "Your name is empty");
      return;
    }

    if (name.length < 2) {
      toastInfo(msg: "Your name is too short");
      return;
    }

    if (email.isEmpty) {
      toastInfo(msg: "Your email is empty");
      return;
    }

    if (!_emailRegex.hasMatch(email)) {
      toastInfo(msg: "Please enter a valid email address");
      return;
    }

    if (password.isEmpty || rePassword.isEmpty) {
      toastInfo(msg: "Your password is empty");
      return;
    }

    // at least 8 characters with at least one letter and one number
    if (password.length < 8 ||
        !password.contains(RegExp(r'[A-Za-z]')) ||
        !password.contains(RegExp(r'[0-9]'))) {
      toastInfo(
        msg:
            "Password must be at least 8 characters with a letter and a number",
      );
      return;
    }

    if (password != rePassword) {
      toastInfo(msg: "Your password did not match");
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
        await credential.user?.sendEmailVerification();
        // block the app until the email is verified , user must sign in again after verifying
        await RegisterRepo.firebaseSignOut();
        toastInfo(
          msg: "An email has been send to verify your account. Please open that email and confirm your identity",
        );
        context.pop();
      }
    }
    //on : catch only this specific type of error
    on FirebaseAuthException catch (e) {
      if (kDebugMode) {
        print("Firebase register failed: ${e.code} ${e.message}");
      }
      if (e.code == "email-already-in-use") {
        toastInfo(msg: "This email address has already been registered");
      } else if (e.code == "invalid-email") {
        toastInfo(msg: "This email address is badly formatted");
      } else if (e.code == "weak-password") {
        toastInfo(msg: "Your password is too weak");
      } else if (e.code == "network-request-failed") {
        toastInfo(msg: "No internet connection. Please try again");
      } else {
        toastInfo(msg: "Register failed. Please try again");
      }
    } catch (e) {
      if (kDebugMode) {
        print("$e");
      }
      toastInfo(msg: "Register failed. Please try again");
    } finally {
      ref.read(appLoaderProvider.notifier).setLoaderValue(false);
    }
  }
}
