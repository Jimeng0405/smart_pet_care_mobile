import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:smart_pet_care/common/models/entities.dart';
import 'package:smart_pet_care/common/routes/app_routes_names.dart';
import 'package:smart_pet_care/common/services/reminder_notifications.dart';
import 'package:smart_pet_care/common/utils/app_colors.dart';
import 'package:smart_pet_care/common/utils/date_format.dart';
import 'package:smart_pet_care/common/utils/reminder_format.dart';
import 'package:smart_pet_care/common/widgets/popup_messages.dart';
import 'package:smart_pet_care/main.dart';
import 'package:smart_pet_care/pages/reminders/repo/reminders_repo.dart';
import 'package:smart_pet_care/pages/reminders/view/widgets/reminder_widgets.dart';

// arguments of the ADD_REMINDER route
class ReminderFormArgs {
  // edit this reminder , null = add a new one
  final ReminderItem? reminder;
  // add : preselect this pet
  final int? petId;

  const ReminderFormArgs({this.reminder, this.petId});
}

// What the user can do with a reminder or one of its occurrences.
// Shared by home , the reminder list , the calendar and the history.
// Every method returns true when something changed , so the page reloads.
class ReminderActions {
  static Future<bool> addReminder({int? petId}) async {
    var result = await navKey.currentState?.pushNamed(
      AppRoutesNames.ADD_REMINDER,
      arguments: ReminderFormArgs(petId: petId),
    );
    return result == true;
  }

  static Future<bool> editReminder(ReminderItem reminder) async {
    var result = await navKey.currentState?.pushNamed(
      AppRoutesNames.ADD_REMINDER,
      arguments: ReminderFormArgs(reminder: reminder),
    );
    return result == true;
  }

  // sheet for one occurrence (calendar day , today's tasks , history)
  static Future<bool> openOccurrence(
    BuildContext context,
    TaskItem task, {
    bool canEdit = true,
  }) async {
    DateTime? due = task.dueAtLocal;
    ReminderAction? action = await showReminderActionSheet(
      context,
      title: task.title ?? "",
      subtitle: [
        if (due != null) formatDayTime(due),
        task.pet_name,
      ].whereType<String>().join(" · "),
      type: task.type,
      task: task,
      canEdit: canEdit,
    );
    if (action == null || !context.mounted) return false;
    return _run(context, action, task: task, reminderId: task.reminder_id!);
  }

  // sheet for a reminder of the list , the actions apply to its next occurrence
  static Future<bool> openReminder(
    BuildContext context,
    ReminderItem reminder,
  ) async {
    ReminderAction? action = await showReminderActionSheet(
      context,
      title: reminder.title ?? "",
      subtitle: [
        reminder.pet_name,
        repeatText(reminder),
      ].whereType<String>().join(" · "),
      type: reminder.type,
      task: reminder.nextTask,
    );
    if (action == null || !context.mounted) return false;
    return _run(
      context,
      action,
      task: reminder.nextTask,
      reminder: reminder,
      reminderId: reminder.id!,
    );
  }

  static Future<bool> _run(
    BuildContext context,
    ReminderAction action, {
    TaskItem? task,
    ReminderItem? reminder,
    required int reminderId,
  }) async {
    switch (action) {
      case ReminderAction.done:
        return _log(task!, "done", "Marked as done");
      case ReminderAction.undo:
        return _log(task!, "undo", null);
      case ReminderAction.skip:
        return _log(task!, "skipped", "Skipped this time");
      case ReminderAction.snooze10:
        await snooze(task!, 10);
        return false;
      case ReminderAction.snooze30:
        await snooze(task!, 30);
        return false;
      case ReminderAction.reschedule:
        return _reschedule(context, task!);
      case ReminderAction.edit:
        ReminderItem? full = reminder ?? await _loadReminder(reminderId);
        return full != null && await editReminder(full);
      case ReminderAction.delete:
        String title = reminder?.title ?? task?.title ?? "this reminder";
        String? petName = reminder?.pet_name ?? task?.pet_name;
        return deleteReminder(context, reminderId, title, petName);
    }
  }

  // done , skipped , undo
  static Future<bool> _log(
    TaskItem task,
    String status,
    String? message,
  ) async {
    try {
      await RemindersRepo.logOccurrence(task, status);
      ReminderNotifications.sync();
      if (message != null) toastInfo(msg: message);
      return true;
    } catch (e) {
      toastInfo(msg: _errorMessage(e));
      return false;
    }
  }

  static Future<void> snooze(TaskItem task, int minutes) async {
    bool ok = await ReminderNotifications.snooze(task, minutes);
    toastInfo(
      msg: ok
          ? "We'll remind you again in $minutes min"
          : "Notifications are not available on this device",
    );
  }

  // move only this occurrence , the rest of the schedule stays the same
  static Future<bool> _reschedule(BuildContext context, TaskItem task) async {
    DateTime now = DateTime.now();
    DateTime current = task.dueAtLocal ?? now;
    DateTime initial = current.isBefore(now) ? now : current;

    DateTime? date = await showDatePicker(
      context: context,
      initialDate: initial,
      firstDate: dateOnly(now),
      lastDate: DateTime(now.year + 1, now.month, now.day),
      helpText: "Move to which day?",
    );
    if (date == null || !context.mounted) return false;
    TimeOfDay? time = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.fromDateTime(initial),
      helpText: "Move to what time?",
    );
    if (time == null) return false;

    DateTime newTime = DateTime(
      date.year,
      date.month,
      date.day,
      time.hour,
      time.minute,
    );
    if (newTime.isBefore(DateTime.now())) {
      toastInfo(msg: "Pick a time in the future");
      return false;
    }

    try {
      await RemindersRepo.logOccurrence(
        task,
        "rescheduled",
        rescheduledTo: newTime,
      );
      ReminderNotifications.sync();
      toastInfo(msg: "Moved to ${formatDayTime(newTime)}");
      return true;
    } catch (e) {
      toastInfo(msg: _errorMessage(e));
      return false;
    }
  }

  // asks first , the reminder moves to history > deleted
  static Future<bool> deleteReminder(
    BuildContext context,
    int reminderId,
    String title,
    String? petName,
  ) async {
    bool? confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        backgroundColor: AppColors.primaryBackground,
        title: const Text("Delete reminder?"),
        content: Text(
          "\"$title\"${petName == null ? "" : " for $petName"} will stop "
          "reminding you. You can still see it in History.",
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: const Text("Cancel"),
          ),
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: const Text(
              "Delete",
              style: TextStyle(color: AppColors.primaryElementError),
            ),
          ),
        ],
      ),
    );
    if (confirmed != true) return false;

    try {
      await RemindersRepo.deleteReminder(reminderId);
      ReminderNotifications.sync();
      toastInfo(msg: "Reminder deleted");
      return true;
    } catch (e) {
      toastInfo(msg: _errorMessage(e));
      return false;
    }
  }

  static Future<ReminderItem?> _loadReminder(int id) async {
    try {
      return await RemindersRepo.getReminder(id);
    } catch (e) {
      toastInfo(msg: _errorMessage(e));
      return null;
    }
  }

  static String _errorMessage(Object e) {
    if (e is DioException && e.response?.data is Map) {
      return e.response?.data["msg"] ?? "Something went wrong";
    }
    return "Could not connect to the server. Please try again";
  }
}
