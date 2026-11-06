import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:smart_pet_care/common/models/entities.dart';
import 'package:smart_pet_care/common/services/photo_picker.dart';
import 'package:smart_pet_care/common/services/reminder_notifications.dart';
import 'package:smart_pet_care/common/utils/app_locale.dart';
import 'package:smart_pet_care/common/widgets/popup_messages.dart';
import 'package:smart_pet_care/main.dart';
import 'package:smart_pet_care/pages/pets/provider/pet_form_notifier.dart';
import 'package:smart_pet_care/pages/pets/provider/pets_notifier.dart';
import 'package:smart_pet_care/pages/pets/repo/pets_repo.dart';
import 'package:smart_pet_care/pages/profile/view/widgets/profile_widgets.dart';

// what the pet form pops with
class PetFormResult {
  static const String saved = "saved";
  static const String deleted = "deleted";
}

class PetFormController {
  PetFormController();

  Future<void> changePhoto(WidgetRef ref) async {
    final state = ref.read(petFormProvider);
    bool hasPhoto = state.newPhoto != null || (state.photoUrl ?? "").isNotEmpty;
    PhotoChoice? choice = await choosePhoto(canRemove: hasPhoto);
    if (choice == null || !ref.context.mounted) return;
    final notifier = ref.read(petFormProvider.notifier);
    if (choice.isRemove) {
      notifier.onRemovePhoto();
    } else {
      notifier.onPhotoPicked(choice.file!);
    }
  }

  // upload the new photo (if any) , POST or PUT /pets , then close the page
  Future<void> save(WidgetRef ref) async {
    final notifier = ref.read(petFormProvider.notifier);
    String? problem = notifier.validate();
    if (problem != null) {
      toastInfo(msg: problem);
      return;
    }

    final state = ref.read(petFormProvider);
    Map<String, dynamic> body = notifier.body();
    String? oldPhoto = state.editing?.photo_url;
    notifier.setSaving(true);
    String? uploaded;
    try {
      if (state.newPhoto != null) {
        try {
          uploaded = await PetsRepo.uploadPhoto(state.newPhoto!);
        } catch (e) {
          if (kDebugMode) {
            print("Upload pet photo failed: $e");
          }
          toastInfo(msg: tr.photoUploadFailed);
          if (ref.context.mounted) notifier.setSaving(false);
          return;
        }
        body["photo_url"] = uploaded;
      } else if (state.removePhoto) {
        body["photo_url"] = null;
      }

      final result = state.isEditing
          ? await PetsRepo.updatePet(state.editing!.id!, body)
          : await PetsRepo.createPet(body);
      if (result.data == null) throw Exception(result.msg);
      // the old photo is not used any more
      if (body.containsKey("photo_url")) {
        PetsRepo.deletePhoto(oldPhoto).catchError((e) {
          if (kDebugMode) print("Delete old pet photo failed: $e");
        });
      }
      toastInfo(msg: state.isEditing ? tr.petUpdated : tr.petAdded);
      navKey.currentState?.pop(PetFormResult.saved);
    } catch (e) {
      if (kDebugMode) {
        print("Save pet failed: $e");
      }
      // the new photo was uploaded but not saved , don't leave it behind
      if (uploaded != null) PetsRepo.deletePhoto(uploaded).ignore();
      toastInfo(msg: petsErrorMessage(e));
      if (ref.context.mounted) notifier.setSaving(false);
    }
  }

  // the pet , its reminders , vaccinations and photo
  Future<void> delete(WidgetRef ref) async {
    final context = navKey.currentContext;
    PetItem? pet = ref.read(petFormProvider).editing;
    if (context == null || pet == null) return;
    bool confirmed = await showConfirmDialog(
      context,
      title: tr.deletePetTitle(pet.name ?? ""),
      message: tr.deletePetBody,
      confirmText: tr.delete,
      destructive: true,
    );
    if (!confirmed || !ref.context.mounted) return;

    final notifier = ref.read(petFormProvider.notifier);
    notifier.setSaving(true);
    try {
      await PetsRepo.deletePet(pet.id!);
      PetsRepo.deletePhoto(pet.photo_url).catchError((e) {
        if (kDebugMode) print("Delete pet photo failed: $e");
      });
      // its reminders are gone , they must not ring
      ReminderNotifications.sync();
      toastInfo(msg: tr.petDeleted(pet.name ?? ""));
      navKey.currentState?.pop(PetFormResult.deleted);
    } catch (e) {
      if (kDebugMode) {
        print("Delete pet failed: $e");
      }
      toastInfo(msg: petsErrorMessage(e));
      if (ref.context.mounted) notifier.setSaving(false);
    }
  }
}
