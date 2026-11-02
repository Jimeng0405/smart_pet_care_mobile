import 'dart:convert';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:smart_pet_care/common/models/entities.dart';
import 'package:smart_pet_care/common/global_loader/global_loader.dart';
import 'package:smart_pet_care/common/utils/constants.dart';
import 'package:smart_pet_care/common/widgets/popup_messages.dart';
import 'package:smart_pet_care/main.dart';
import 'package:smart_pet_care/pages/global.dart';
import 'package:smart_pet_care/pages/sign_in/provider/sign_in_notifier.dart';
import 'package:smart_pet_care/pages/sign_in/repo/sign_in_repo.dart';

class SignInController {
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();

  SignInController();

  Future<void> handleSignIn(WidgetRef ref) async {
    var state = ref.read(signInProvider);
    String email = state.email;
    String password = state.password;
    emailController.text = email;
    passwordController.text = password;

    if (state.email.isEmpty || email.isEmpty) {
      toastInfo(msg: "Your email is empty");
      return;
    }

    if ((state.password.isEmpty) || password.isEmpty) {
      toastInfo(msg: "Your password is empty");
      return;
    }

    ref.read(appLoaderProvider.notifier).setLoaderValue(true);
    try {
      final credential = await SignInRepo.firebaseSignIn(
        email: email,
        password: password,
      );

      if (!credential.user!.emailVerified) {
        toastInfo(msg: "You must verify your email address first");
        return;
      }

      var user = credential.user;
      if (user != null) {
        String? displayName = user.displayName;
        String? email = user.email;
        String id = user.uid;
        String? photoUrl = user.photoURL;

        LoginRequestEntity loginRequestEntity = LoginRequestEntity();
        loginRequestEntity.avatar = photoUrl;
        loginRequestEntity.name = displayName;
        loginRequestEntity.email = email;
        loginRequestEntity.open_id = id;
        loginRequestEntity.type = 1;
        asyncPostAllData(loginRequestEntity);
      }
    } on FirebaseAuthException catch (e) {
      toastInfo(msg: "Incorrect Email or Password");
    } catch (e) {
      if (kDebugMode) {
        print("$e");
      }
    } finally {
      ref.read(appLoaderProvider.notifier).setLoaderValue(false);
    }
  }

  Future<void> handleGoogleSignIn(WidgetRef ref) async {
    ref.read(appLoaderProvider.notifier).setLoaderValue(true);
    try {
      final credential = await SignInRepo.firebaseGoogleSignIn();

      var user = credential.user;
      if (user != null) {
        LoginRequestEntity loginRequestEntity = LoginRequestEntity();
        loginRequestEntity.avatar = user.photoURL;
        loginRequestEntity.name = user.displayName;
        loginRequestEntity.email = user.email;
        loginRequestEntity.open_id = user.uid;
        loginRequestEntity.type = 3;
        asyncPostAllData(loginRequestEntity);
      }
    } on GoogleSignInException catch (e) {
      // user closed the account picker , no need to show an error
      if (e.code == GoogleSignInExceptionCode.canceled ||
          e.code == GoogleSignInExceptionCode.interrupted) {
        return;
      }
      if (kDebugMode) {
        print("Google sign in failed: ${e.code} ${e.description}");
      }
      toastInfo(msg: "Google login failed. Please try again");
    } on FirebaseAuthException catch (e) {
      if (kDebugMode) {
        print("Firebase google sign in failed: ${e.code} ${e.message}");
      }
      if (e.code == "account-exists-with-different-credential") {
        toastInfo(msg: "This email is already registered with another method");
      } else {
        toastInfo(msg: "Google login failed. Please try again");
      }
    } catch (e) {
      if (kDebugMode) {
        print("$e");
      }
    } finally {
      ref.read(appLoaderProvider.notifier).setLoaderValue(false);
    }
  }

  void asyncPostAllData(LoginRequestEntity loginRequestEntity) {
    // we need to talk to server
    // have local storeage
    try {
      Global.storageService.setString(
        AppConstants.STORAGE_USER_PROFILE_KEY,
        jsonEncode({'name': 'User1', 'email': 'User@email.com', 'age': 34}),
      );

      Global.storageService.setString(
        AppConstants.STORAGE_USER_PROFILE_TOKEN,
        "123456",
      );

      navKey.currentState?.pushNamedAndRemoveUntil(
        '/application',
        (route) => false,
      );
    } catch (e) {
      if (kDebugMode) {
        print("$e");
      }
    }
    //redirect to new page
  }
}