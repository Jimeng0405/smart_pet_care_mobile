import 'package:firebase_auth/firebase_auth.dart';
import 'package:smart_pet_care/common/services/http_util.dart';

class RegisterRepo {
  static Future<UserCredential> firebaseRegister({
    required String email,
    required String password,
  }) async {
    final credential = await FirebaseAuth.instance
        .createUserWithEmailAndPassword(email: email, password: password);
    return credential;
  }

  // POST /auth/register : keep the name + phone in the server users table
  // (Firebase can't keep a phone number for an email account)
  static Future<void> saveOnServer({
    required String name,
    required String phone,
  }) async {
    await HttpUtil().post(
      'auth/register',
      data: {"name": name, "phone": phone},
    );
  }

  // firebase signs the new user in automatically , sign out until the email is verified
  static Future<void> firebaseSignOut() async {
    await FirebaseAuth.instance.signOut();
  }
}
