import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:smart_pet_care/common/services/photo_picker.dart';
import 'package:smart_pet_care/common/utils/app_locale.dart';
import 'package:smart_pet_care/common/widgets/popup_messages.dart';
import 'package:smart_pet_care/main.dart';
import 'package:smart_pet_care/pages/profile/provider/edit_profile_notifier.dart';
import 'package:smart_pet_care/pages/profile/provider/profile_notifier.dart';
import 'package:smart_pet_care/pages/profile/repo/profile_repo.dart';

class EditProfileController {
  EditProfileController();

  // tap on the photo : camera / gallery / remove
  Future<void> changePhoto(WidgetRef ref) async {
    final state = ref.read(editProfileProvider);
    bool hasPhoto =
        state.newPhoto != null ||
        (!state.removePhoto && (state.original.avatar ?? "").isNotEmpty);

    PhotoChoice? choice = await choosePhoto(canRemove: hasPhoto);
    if (choice == null || !ref.context.mounted) return;
    final notifier = ref.read(editProfileProvider.notifier);
    if (choice.isRemove) {
      notifier.onRemovePhoto();
    } else {
      notifier.onPhotoPicked(choice.file!);
    }
  }

  // upload the new photo (if any) , then PUT /me with what changed , then close the page
  Future<void> save(WidgetRef ref) async {
    final notifier = ref.read(editProfileProvider.notifier);
    String? problem = notifier.validate();
    if (problem != null) {
      toastInfo(msg: problem);
      return;
    }

    final state = ref.read(editProfileProvider);
    Map<String, dynamic> changes = notifier.changes();
    String? oldAvatar = state.original.avatar;
    notifier.setSaving(true);
    String? uploaded;
    try {
      if (state.newPhoto != null) {
        try {
          uploaded = await ProfileRepo.uploadAvatar(state.newPhoto!);
        } catch (e) {
          if (kDebugMode) {
            print("Upload photo failed: $e");
          }
          toastInfo(msg: tr.photoUploadFailed);
          if (ref.context.mounted) notifier.setSaving(false);
          return;
        }
        changes["avatar"] = uploaded;
      } else if (state.removePhoto && (oldAvatar ?? "").isNotEmpty) {
        changes["avatar"] = "";
      }

      if (changes.isNotEmpty) {
        await ref.read(profileProvider.notifier).update(changes);
        // the old photo is not used any more
        if (changes.containsKey("avatar")) {
          ProfileRepo.deleteAvatar(oldAvatar).catchError((e) {
            if (kDebugMode) print("Delete old photo failed: $e");
          });
        }
        toastInfo(msg: tr.profileUpdated);
      }
      navKey.currentState?.pop();
    } catch (e) {
      if (kDebugMode) {
        print("Save profile failed: $e");
      }
      // the new photo was uploaded but not saved , don't leave it behind
      if (uploaded != null) ProfileRepo.deleteAvatar(uploaded).ignore();
      toastInfo(msg: _errorMessage(e));
      if (ref.context.mounted) notifier.setSaving(false);
    }
  }

  String _errorMessage(Object e) {
    if (e is DioException && e.response?.data is Map) {
      return e.response?.data["msg"] ?? tr.somethingWentWrong;
    }
    return tr.couldNotUpdateProfile;
  }
}
