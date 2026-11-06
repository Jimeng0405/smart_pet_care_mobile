import 'package:dio/dio.dart';
import 'package:smart_pet_care/common/models/entities.dart';
import 'package:smart_pet_care/common/routes/app_routes_names.dart';
import 'package:smart_pet_care/common/services/reminder_notifications.dart';
import 'package:smart_pet_care/common/widgets/popup_messages.dart';
import 'package:smart_pet_care/main.dart';
import 'package:smart_pet_care/pages/reminders/repo/reminders_repo.dart';
import 'package:smart_pet_care/common/utils/app_locale.dart';

// arguments of the ADD_REMINDER route
class ReminderFormArgs {
  // edit this reminder , null = add a new one
  final ReminderItem? reminder;
  // add : preselect this pet
  final int? petId;
  // add : start with these filled in (exp : from a vaccination's next due date)
  final String? type;
  final String? title;
  final DateTime? startAt;

  const ReminderFormArgs({
    this.reminder,
    this.petId,
    this.type,
    this.title,
    this.startAt,
  });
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

  // swipe "Edit" on a task : a task only has part of the reminder , load all of it first
  static Future<bool> editTask(TaskItem task) async {
    ReminderItem? full = await _loadReminder(task.reminder_id!);
    return full != null && await editReminder(full);
  }

  // swipe "Delete" on a task : deletes the whole reminder , not only this time
  static Future<bool> deleteTask(TaskItem task) {
    return deleteReminder(task.reminder_id!);
  }

  // the done circle : done <-> not done , no toast (the circle already shows it)
  // isClosed : an old skipped one (skip was removed) is undone too
  static Future<bool> toggleDone(TaskItem task) {
    return _log(task, task.isClosed ? "undo" : "done", null);
  }

  // done , undo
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

  // no confirm , deletes right away , the reminder moves to history > deleted
  static Future<bool> deleteReminder(int reminderId) async {
    try {
      await RemindersRepo.deleteReminder(reminderId);
      ReminderNotifications.sync();
      toastInfo(msg: tr.reminderDeleted);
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
      return e.response?.data["msg"] ?? tr.somethingWentWrong;
    }
    return tr.cannotConnect;
  }
}
