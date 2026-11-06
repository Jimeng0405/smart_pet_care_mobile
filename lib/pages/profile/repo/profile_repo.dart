import 'dart:io';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:smart_pet_care/common/models/entities.dart';
import 'package:smart_pet_care/common/services/http_util.dart';
import 'package:smart_pet_care/common/services/photo_storage.dart';

class ProfileRepo {
  // GET /me -> users table
  static Future<UserLoginResponseEntity> getMe() async {
    var response = await HttpUtil().get('me');
    return UserLoginResponseEntity.fromJson(response);
  }

  // PUT /me , only the keys in changes are updated
  // exp : {"name": "Ali"} , {"notification_settings": {"chat": false}}
  static Future<UserLoginResponseEntity> updateMe(
    Map<String, dynamic> changes,
  ) async {
    var response = await HttpUtil().put('me', data: changes);
    return UserLoginResponseEntity.fromJson(response);
  }

  // DELETE /me -> the users row (pets , reminders ... go with it) + the Firebase account
  // the server only accepts a sign in from the last few minutes , so call reauthenticate() first
  static Future<void> deleteMe() async {
    // a fresh token carries the new sign in time (auth_time)
    await FirebaseAuth.instance.currentUser?.getIdToken(true);
    await HttpUtil().delete('me');
  }

  // Firebase Storage , returns the download url for PUT /me
  static Future<String> uploadAvatar(File file) {
    return PhotoStorage.upload(file, prefix: 'avatar');
  }

  static Future<void> deleteAvatar(String? url) => PhotoStorage.delete(url);

  // email & password accounts only (the settings page hides it for the others)
  static Future<void> changePassword({
    required String currentPassword,
    required String newPassword,
  }) async {
    User user = FirebaseAuth.instance.currentUser!;
    await reauthenticate(
      EmailAuthProvider.credential(
        email: user.email!,
        password: currentPassword,
      ),
    );
    await user.updatePassword(newPassword);
  }

  // sign in again with the same account , Firebase needs it before a password change / delete
  static Future<void> reauthenticate(AuthCredential credential) async {
    await FirebaseAuth.instance.currentUser!.reauthenticateWithCredential(
      credential,
    );
  }
}
