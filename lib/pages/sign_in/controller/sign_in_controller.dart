import 'dart:convert';

import 'package:dio/dio.dart';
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
import 'package:smart_pet_care/pages/profile/repo/profile_repo.dart';
import 'package:smart_pet_care/pages/sign_in/provider/sign_in_notifier.dart';
import 'package:smart_pet_care/pages/sign_in/repo/sign_in_repo.dart';
import 'package:smart_pet_care/pages/sign_in/view/widgets/sigin_in_widgets.dart';
import 'package:smart_pet_care/common/utils/app_locale.dart';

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
      toastInfo(msg: tr.emailEmpty);
      return;
    }

    if ((state.password.isEmpty) || password.isEmpty) {
      toastInfo(msg: tr.passwordEmpty);
      return;
    }

    ref.read(appLoaderProvider.notifier).setLoaderValue(true);
    try {
      final credential = await SignInRepo.firebaseSignIn(
        email: email,
        password: password,
      );

      if (!credential.user!.emailVerified) {
        ref.read(appLoaderProvider.notifier).setLoaderValue(false);
        await _handleUnverifiedEmail(credential.user!);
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
        await asyncPostAllData(loginRequestEntity);
      }
    } on FirebaseAuthException catch (e) {
      toastInfo(msg: tr.incorrectEmailOrPassword);
    } catch (e) {
      if (kDebugMode) {
        print("$e");
      }
    } finally {
      ref.read(appLoaderProvider.notifier).setLoaderValue(false);
    }
  }

  // block unverified users , let them resend the email then sign them out
  Future<void> _handleUnverifiedEmail(User user) async {
    final context = navKey.currentContext;
    bool resend = false;
    if (context != null) {
      resend = await showVerifyEmailDialog(context);
    }
    try {
      if (resend) {
        await user.sendEmailVerification();
        toastInfo(msg: tr.verificationEmailResent(user.email ?? ""));
      } else {
        toastInfo(msg: tr.mustVerifyEmail);
      }
    } on FirebaseAuthException catch (e) {
      if (e.code == "too-many-requests") {
        toastInfo(msg: tr.tooManyRequests);
      } else {
        toastInfo(msg: tr.couldNotSendEmail);
      }
    } finally {
      await SignInRepo.firebaseSignOut();
    }
  }

  Future<void> handleForgotPassword(WidgetRef ref) async {
    final context = navKey.currentContext;
    if (context == null) return;

    // pre-fill with what the user already typed on the sign in page
    String? email = await showForgotPasswordDialog(
      context,
      initialEmail: ref.read(signInProvider).email.trim(),
    );
    if (email == null) return;

    if (email.isEmpty) {
      toastInfo(msg: tr.emailEmpty);
      return;
    }

    ref.read(appLoaderProvider.notifier).setLoaderValue(true);
    try {
      await SignInRepo.sendPasswordResetEmail(email: email);
      // same message whether the account exists or not , so emails cannot be guessed
      toastInfo(msg: tr.resetLinkSent(email));
    } on FirebaseAuthException catch (e) {
      if (kDebugMode) {
        print("Password reset failed: ${e.code} ${e.message}");
      }
      if (e.code == "user-not-found") {
        toastInfo(msg: tr.resetLinkSent(email));
      } else if (e.code == "invalid-email") {
        toastInfo(msg: tr.emailInvalid);
      } else if (e.code == "too-many-requests") {
        toastInfo(msg: tr.tooManyRequests);
      } else if (e.code == "network-request-failed") {
        toastInfo(msg: tr.noInternet);
      } else {
        toastInfo(msg: tr.couldNotSendEmail);
      }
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
        await asyncPostAllData(loginRequestEntity);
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
      toastInfo(msg: tr.googleLoginFailed);
    } on FirebaseAuthException catch (e) {
      if (kDebugMode) {
        print("Firebase google sign in failed: ${e.code} ${e.message}");
      }
      if (e.code == "account-exists-with-different-credential") {
        toastInfo(msg: tr.emailUsedByOtherMethod);
      } else {
        toastInfo(msg: tr.googleLoginFailed);
      }
    } catch (e) {
      if (kDebugMode) {
        print("$e");
      }
    } finally {
      ref.read(appLoaderProvider.notifier).setLoaderValue(false);
    }
  }

  Future<void> asyncPostAllData(LoginRequestEntity loginRequestEntity) async {
    try {
      // POST /auth/sync -> users table
      final result = await SignInRepo.syncUser(loginRequestEntity);
      if (result.code != 200 || result.data == null) {
        throw Exception(result.msg);
      }

      await Global.storageService.setString(
        AppConstants.STORAGE_USER_PROFILE_KEY,
        jsonEncode(result.data!.toJson()),
      );
      // the language picked on this phone (before signing in) wins , tell the server
      if (result.data!.language != AppLocale.code) {
        ProfileRepo.updateMe({"language": AppLocale.code}).catchError((e) {
          if (kDebugMode) print("Save language failed: $e");
          return UserLoginResponseEntity();
        });
      }

      navKey.currentState?.pushNamedAndRemoveUntil(
        '/application',
        (route) => false,
      );
    } catch (e) {
      if (kDebugMode) {
        print("Sync user failed: $e");
        // shows which server address the app tried , exp : http://127.0.0.1:8000/auth/sync
        if (e is DioException) print("Sync user url: ${e.requestOptions.uri}");
      }
      // the server reply msg , exp : "Please verify your email address first"
      String? serverMsg;
      if (e is DioException && e.response?.data is Map) {
        serverMsg = e.response?.data["msg"];
      }
      toastInfo(msg: serverMsg ?? tr.cannotConnect);

      // do not let the user in when the server does not know them
      await SignInRepo.firebaseSignOut();
      if (loginRequestEntity.type == 3) {
        await SignInRepo.googleSignOut();
      }
    }
  }
}
