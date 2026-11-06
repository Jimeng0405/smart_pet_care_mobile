import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:smart_pet_care/pages/reminders/controller/reminder_actions.dart';
import 'package:smart_pet_care/common/routes/app_routes_names.dart';
import 'package:smart_pet_care/common/models/entities.dart';
import 'package:smart_pet_care/common/utils/app_locale.dart';
import 'package:smart_pet_care/common/widgets/popup_messages.dart';
import 'package:smart_pet_care/main.dart';
import 'package:smart_pet_care/pages/pets/provider/pets_notifier.dart';
import 'package:smart_pet_care/pages/pets/provider/vaccination_form_notifier.dart';
import 'package:smart_pet_care/pages/pets/repo/pets_repo.dart';
import 'package:smart_pet_care/pages/profile/view/widgets/profile_widgets.dart';

// arguments of the VACCINATION_FORM route
class VaccinationFormArgs {
  final int petId;
  // edit this record , null = add a new one
  final VaccinationItem? vaccination;

  const VaccinationFormArgs({required this.petId, this.vaccination});
}

// pops true after saving / deleting so the pet page reloads
class VaccinationFormController {
  VaccinationFormController();

  Future<void> save(WidgetRef ref) async {
    final notifier = ref.read(vaccinationFormProvider.notifier);
    String? problem = notifier.validate();
    if (problem != null) {
      toastInfo(msg: problem);
      return;
    }

    final state = ref.read(vaccinationFormProvider);
    notifier.setSaving(true);
    try {
      await PetsRepo.saveVaccination(
        state.petId,
        state.editing?.id,
        notifier.body(),
      );
      toastInfo(
        msg: state.isEditing ? tr.vaccinationUpdated : tr.vaccinationAdded,
      );
      ReminderFormArgs? reminderArgs = notifier.reminderArgs();
      if (reminderArgs == null) {
        navKey.currentState?.pop(true);
        return;
      }
      // "Remind me" : the normal Add reminder page , filled in , takes this page's place
      // (true : the pet page below still reloads)
      navKey.currentState?.pushReplacementNamed(
        AppRoutesNames.ADD_REMINDER,
        arguments: reminderArgs,
        result: true,
      );
    } catch (e) {
      if (kDebugMode) {
        print("Save vaccination failed: $e");
      }
      toastInfo(msg: petsErrorMessage(e));
      if (ref.context.mounted) notifier.setSaving(false);
    }
  }

  Future<void> delete(WidgetRef ref) async {
    final context = navKey.currentContext;
    final state = ref.read(vaccinationFormProvider);
    VaccinationItem? vaccination = state.editing;
    if (context == null || vaccination == null) return;
    bool confirmed = await showConfirmDialog(
      context,
      title: tr.deleteVaccinationTitle,
      confirmText: tr.delete,
      destructive: true,
    );
    if (!confirmed || !ref.context.mounted) return;

    final notifier = ref.read(vaccinationFormProvider.notifier);
    notifier.setSaving(true);
    try {
      await PetsRepo.deleteVaccination(state.petId, vaccination.id!);
      toastInfo(msg: tr.vaccinationDeleted);
      navKey.currentState?.pop(true);
    } catch (e) {
      if (kDebugMode) {
        print("Delete vaccination failed: $e");
      }
      toastInfo(msg: petsErrorMessage(e));
      if (ref.context.mounted) notifier.setSaving(false);
    }
  }
}
