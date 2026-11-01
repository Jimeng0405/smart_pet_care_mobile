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

  Future<void> handleSingUp() async {
    var state = ref.read(registerProvider);
    String name = state.username;

    String email = state.email;

    String password = state.password;

    String rePassword = state.rePassword;

    if (state.username.isEmpty || name.isEmpty) {
      toastInfo(msg: "Your name is empty");
      return;
    }

    if (state.username.length < 6 || name.length < 6) {
      toastInfo(msg: "Your name is too short");
      return;
    }

    if (state.email.isEmpty || email.isEmpty) {
      toastInfo(msg: "Your email is empty");
      return;
    }

    if ((state.password.isEmpty || state.rePassword.isEmpty) ||
        password.isEmpty ||
        rePassword.isEmpty) {
      toastInfo(msg: "Your password is empty");
      return;
    }

    if (state.password != state.rePassword || password != rePassword) {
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
        await credential.user?.sendEmailVerification();
        await credential.user?.updateDisplayName(name);
        toastInfo(
          msg:
              "An email has been send to verify your account. Please open that email and confirm your identity",
        );
        context.pop();
      }
    }
    //on : catch only this specific type of error
    on FirebaseAuthException catch (e) {
      if (e.code == "email-already-in-use") {
        toastInfo(msg: "This email address has already been registered");
        ref.read(registerProvider.notifier).clearState();
      } else if (e.code == "invalid-email") {
        toastInfo(msg: "This email address is badly formatted");
        ref.read(registerProvider.notifier).clearState();
      }
    } catch (e) {
      if (kDebugMode) {
        print("$e");
      }
    } finally {
      ref.read(appLoaderProvider.notifier).setLoaderValue(false);
    }
  }
}
