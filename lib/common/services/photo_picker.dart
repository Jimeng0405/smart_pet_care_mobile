import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:image_picker/image_picker.dart';
import 'package:smart_pet_care/common/utils/app_locale.dart';
import 'package:smart_pet_care/common/widgets/popup_messages.dart';
import 'package:smart_pet_care/main.dart';
import 'package:smart_pet_care/pages/profile/view/widgets/profile_widgets.dart';

// what the user picked in the photo sheet
class PhotoChoice {
  // the new photo , null when "Remove photo" was tapped
  final File? file;

  const PhotoChoice(this.file);

  bool get isRemove => file == null;
}

// camera / gallery / remove sheet , then the picker
// returns null when cancelled
Future<PhotoChoice?> choosePhoto({required bool canRemove}) async {
  final context = navKey.currentContext;
  if (context == null) return null;
  String? choice = await showPhotoSourceSheet(context, canRemove: canRemove);
  if (choice == null) return null;
  if (choice == "remove") return const PhotoChoice(null);

  try {
    // a small jpeg is enough for a round photo , and uploads fast
    XFile? picked = await ImagePicker().pickImage(
      source: choice == "camera" ? ImageSource.camera : ImageSource.gallery,
      maxWidth: 600,
      maxHeight: 600,
      imageQuality: 85,
    );
    return picked == null ? null : PhotoChoice(File(picked.path));
  } on PlatformException catch (e) {
    if (kDebugMode) {
      print("Pick photo failed: ${e.code} ${e.message}");
    }
    toastInfo(msg: tr.photoPermissionDenied);
    return null;
  }
}
