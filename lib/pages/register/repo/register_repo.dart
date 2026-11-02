import 'package:firebase_auth/firebase_auth.dart';

class RegisterRepo {
  static Future<UserCredential> firebaseRegister({
    required String email,
    required String password,
  }) async {
    final credential = await FirebaseAuth.instance
        .createUserWithEmailAndPassword(email: email, password: password);
    return credential;
  }

  // firebase signs the new user in automatically , sign out until the email is verified
  static Future<void> firebaseSignOut() async {
    await FirebaseAuth.instance.signOut();
  }
}
