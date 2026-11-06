import 'dart:io';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_storage/firebase_storage.dart';

// photos in Firebase Storage : users/{uid}/{prefix}_{time}.jpg (profile photo , pet photos)
// one flat folder per user , so the storage rule users/{uid}/{file} covers all of them
class PhotoStorage {
  // returns the download url to save on the server
  // a new name every time , so Image.network does not show the cached old photo
  static Future<String> upload(File file, {required String prefix}) async {
    String uid = FirebaseAuth.instance.currentUser!.uid;
    int time = DateTime.now().millisecondsSinceEpoch;
    final ref = FirebaseStorage.instance.ref('users/$uid/${prefix}_$time.jpg');
    await ref.putFile(file, SettableMetadata(contentType: 'image/jpeg'));
    return await ref.getDownloadURL();
  }

  // remove a photo we uploaded before , a Google photo (not in our storage) is left alone
  static Future<void> delete(String? url) async {
    if (url == null || !url.contains('firebasestorage.googleapis.com')) return;
    try {
      await FirebaseStorage.instance.refFromURL(url).delete();
    } on FirebaseException catch (e) {
      // already gone is fine
      if (e.code != 'object-not-found') rethrow;
    }
  }
}
