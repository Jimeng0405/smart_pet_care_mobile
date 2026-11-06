import 'dart:io';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:smart_pet_care/common/models/user.dart';
import 'package:smart_pet_care/common/services/http_util.dart';
import 'package:smart_pet_care/common/utils/constants.dart';

class SignInRepo {
  // GoogleSignIn.initialize must only be called once
  static Future<void>? _googleInit;

  static Future<UserCredential> firebaseSignIn({
    required String email,
    required String password,
  }) async {
    final credential = await FirebaseAuth.instance.signInWithEmailAndPassword(
      email: email,
      password: password,
    );
    return credential;
  }

  // create / update this user in the server users table
  static Future<UserLoginResponseEntity> syncUser(
    LoginRequestEntity loginRequestEntity,
  ) async {
    var response = await HttpUtil().post(
      'auth/sync',
      data: loginRequestEntity.toJson(),
    );
    return UserLoginResponseEntity.fromJson(response);
  }

  // firebase emails a link , the user sets the new password on that page
  static Future<void> sendPasswordResetEmail({required String email}) async {
    await FirebaseAuth.instance.sendPasswordResetEmail(email: email);
  }

  static Future<void> firebaseSignOut() async {
    await FirebaseAuth.instance.signOut();
  }

  static Future<void> _initGoogleSignIn() {
    return _googleInit ??= GoogleSignIn.instance.initialize(
      clientId: Platform.isIOS ? AppConstants.GOOGLE_IOS_CLIENT_ID : null,
      serverClientId: AppConstants.GOOGLE_SERVER_CLIENT_ID,
    );
  }

  // show the google account picker , then sign in to firebase with its idToken
  static Future<UserCredential> firebaseGoogleSignIn() async {
    final credential = await googleCredential();
    return await FirebaseAuth.instance.signInWithCredential(credential);
  }

  // the google account picker , its idToken as a firebase credential
  // (also used to confirm it's the user before deleting the account)
  static Future<AuthCredential> googleCredential() async {
    await _initGoogleSignIn();
    final account = await GoogleSignIn.instance.authenticate();
    return GoogleAuthProvider.credential(
      idToken: account.authentication.idToken,
    );
  }

  // clear the cached google account so the picker shows again next login
  static Future<void> googleSignOut() async {
    await _initGoogleSignIn();
    await GoogleSignIn.instance.signOut();
  }
}
