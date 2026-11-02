import 'package:firebase_auth/firebase_auth.dart';

class PhoneSignInRepo {
  // Firebase sends the SMS code and reports the result through the callbacks
  static Future<void> firebaseVerifyPhoneNumber({
    required String phoneNumber,
    int? resendToken,
    required void Function(PhoneAuthCredential credential)
    verificationCompleted,
    required void Function(FirebaseAuthException e) verificationFailed,
    required void Function(String verificationId, int? resendToken) codeSent,
    required void Function(String verificationId) codeAutoRetrievalTimeout,
  }) async {
    await FirebaseAuth.instance.verifyPhoneNumber(
      phoneNumber: phoneNumber,
      forceResendingToken: resendToken,
      timeout: const Duration(seconds: 60),
      verificationCompleted: verificationCompleted,
      verificationFailed: verificationFailed,
      codeSent: codeSent,
      codeAutoRetrievalTimeout: codeAutoRetrievalTimeout,
    );
  }

  static Future<UserCredential> firebaseSignInWithCode({
    required String verificationId,
    required String smsCode,
  }) async {
    final credential = PhoneAuthProvider.credential(
      verificationId: verificationId,
      smsCode: smsCode,
    );
    return firebaseSignInWithCredential(credential);
  }

  static Future<UserCredential> firebaseSignInWithCredential(
    PhoneAuthCredential credential,
  ) async {
    return await FirebaseAuth.instance.signInWithCredential(credential);
  }
}
