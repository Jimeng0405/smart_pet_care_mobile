import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:smart_pet_care/common/services/reminder_notifications.dart';
import 'package:smart_pet_care/common/widgets/popup_messages.dart';
import 'package:smart_pet_care/main.dart';
import 'package:smart_pet_care/pages/reminders/controller/reminder_actions.dart';
import 'package:smart_pet_care/pages/reminders/provider/reminder_form_notifier.dart';
import 'package:smart_pet_care/pages/reminders/repo/reminders_repo.dart';

class ReminderFormController {
  ReminderFormController();

  // POST (add , one per pet) or PUT (edit) , then close the page
  Future<void> save(WidgetRef ref) async {
    final notifier = ref.read(reminderFormProvider.notifier);
    String? problem = notifier.validate();
    if (problem != null) {
      toastInfo(msg: problem);
      return;
    }

    final state = ref.read(reminderFormProvider);
    final reminder = notifier.toReminder();
    notifier.setSaving(true);
    try {
      if (state.isEditing) {
        await RemindersRepo.updateReminder(reminder);
      } else {
        final result = await RemindersRepo.createReminder(
          reminder,
          state.petIds.toList(),
        );
        if (result.code != 201) throw Exception(result.msg);
      }
      // schedule the local notifications for it
      ReminderNotifications.sync();
      int pets = state.petIds.length;
      toastInfo(
        msg: state.isEditing
            ? "Reminder updated"
            : pets > 1
            ? "Reminder added for $pets pets"
            : "Reminder added",
      );
      // true : the page below reloads
      navKey.currentState?.pop(true);
    } catch (e) {
      if (kDebugMode) {
        print("Save reminder failed: $e");
      }
      toastInfo(msg: _errorMessage(e));
      if (ref.context.mounted) notifier.setSaving(false);
    }
  }

  Future<void> delete(BuildContext context, WidgetRef ref) async {
    final reminder = ref.read(reminderFormProvider).editing;
    if (reminder == null) return;
    bool deleted = await ReminderActions.deleteReminder(
      context,
      reminder.id!,
      reminder.title ?? "this reminder",
      reminder.pet_name,
    );
    if (deleted) navKey.currentState?.pop(true);
  }

  String _errorMessage(Object e) {
    if (e is DioException && e.response?.data is Map) {
      return e.response?.data["msg"] ?? "Something went wrong";
    }
    return "Could not save the reminder. Please try again";
  }
}
