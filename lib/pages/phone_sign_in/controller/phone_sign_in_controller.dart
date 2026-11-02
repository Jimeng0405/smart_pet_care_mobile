import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:smart_pet_care/common/global_loader/global_loader.dart';
import 'package:smart_pet_care/common/models/entities.dart';
import 'package:smart_pet_care/common/widgets/popup_messages.dart';
import 'package:smart_pet_care/pages/phone_sign_in/provider/phone_sign_in_notifier.dart';
import 'package:smart_pet_care/pages/phone_sign_in/repo/phone_sign_in_repo.dart';
import 'package:smart_pet_care/pages/sign_in/controller/sign_in_controller.dart';

class PhoneSignInController {
  late WidgetRef ref;
  TextEditingController phoneController = TextEditingController();
  TextEditingController codeController = TextEditingController();

  PhoneSignInController({required this.ref});

  // Step 1 : send the SMS code to the phone number
  Future<void> handleSendCode({bool isResend = false}) async {
    var state = ref.read(phoneSignInProvider);
    String phoneNumber = state.fullPhoneNumber;

    if (state.phoneNumber.trim().isEmpty) {
      toastInfo(msg: "Your mobile number is empty");
      return;
    }

    // Malaysia mobile number , exp : +60123456789 or +601123456789
    if (!RegExp(r'^\+601\d{8,9}$').hasMatch(phoneNumber)) {
      toastInfo(msg: "Please enter a valid mobile number");
      return;
    }

    ref.read(appLoaderProvider.notifier).setLoaderValue(true);
    try {
      await PhoneSignInRepo.firebaseVerifyPhoneNumber(
        phoneNumber: phoneNumber,
        resendToken: isResend ? state.resendToken : null,
        // Android only : the SMS code was read automatically
        verificationCompleted: (credential) async {
          await _signInWithCredential(
            () => PhoneSignInRepo.firebaseSignInWithCredential(credential),
          );
        },
        verificationFailed: (e) {
          ref.read(appLoaderProvider.notifier).setLoaderValue(false);
          if (kDebugMode) {
            print("Phone verification failed: ${e.code} ${e.message}");
          }
          if (e.code == "invalid-phone-number") {
            toastInfo(msg: "This phone number is invalid");
          } else if (e.code == "too-many-requests") {
            toastInfo(msg: "Too many attempts. Please try again later");
          } else {
            // show the real firebase error while debugging
            toastInfo(
              msg: kDebugMode
                  ? "${e.code}: ${e.message}"
                  : "Failed to send the code. Please try again",
            );
          }
        },
        codeSent: (verificationId, resendToken) {
          ref.read(appLoaderProvider.notifier).setLoaderValue(false);
          ref
              .read(phoneSignInProvider.notifier)
              .onCodeSent(verificationId, resendToken);
          toastInfo(msg: "A verification code has been sent to $phoneNumber");
        },
        codeAutoRetrievalTimeout: (verificationId) {},
      );
    } catch (e) {
      ref.read(appLoaderProvider.notifier).setLoaderValue(false);
      if (kDebugMode) {
        print("$e");
      }
    }
  }

  // Step 2 : verify the SMS code the user typed in
  Future<void> handleVerifyCode() async {
    var state = ref.read(phoneSignInProvider);
    String smsCode = state.smsCode.trim();

    if (smsCode.length != 6) {
      toastInfo(msg: "Please enter the 6 digit code");
      return;
    }

    await _signInWithCredential(
      () => PhoneSignInRepo.firebaseSignInWithCode(
        verificationId: state.verificationId,
        smsCode: smsCode,
      ),
    );
  }

  Future<void> _signInWithCredential(
    Future<UserCredential> Function() signIn,
  ) async {
    ref.read(appLoaderProvider.notifier).setLoaderValue(true);
    try {
      final credential = await signIn();

      var user = credential.user;
      if (user != null) {
        LoginRequestEntity loginRequestEntity = LoginRequestEntity();
        loginRequestEntity.avatar = user.photoURL;
        loginRequestEntity.name = user.displayName;
        loginRequestEntity.phone = user.phoneNumber;
        loginRequestEntity.open_id = user.uid;
        loginRequestEntity.type = 2;
        await SignInController().asyncPostAllData(loginRequestEntity);
      }
    } on FirebaseAuthException catch (e) {
      if (e.code == "invalid-verification-code") {
        toastInfo(msg: "The verification code is incorrect");
      } else if (e.code == "session-expired") {
        toastInfo(msg: "The code has expired. Please resend the code");
      } else {
        toastInfo(msg: "Phone login failed. Please try again");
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
