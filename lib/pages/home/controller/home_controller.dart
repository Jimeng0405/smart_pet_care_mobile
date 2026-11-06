import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:smart_pet_care/common/models/entities.dart';
import 'package:smart_pet_care/common/routes/app_routes_names.dart';
import 'package:smart_pet_care/common/services/push_notifications.dart';
import 'package:smart_pet_care/common/services/reminder_notifications.dart';
import 'package:smart_pet_care/common/widgets/popup_messages.dart';
import 'package:smart_pet_care/main.dart';
import 'package:smart_pet_care/pages/home/provider/home_notifier.dart';
import 'package:smart_pet_care/pages/reminders/controller/reminder_actions.dart';
import 'package:smart_pet_care/common/utils/app_locale.dart';

class HomeController {
  HomeController();

  Future<void> init(WidgetRef ref) async {
    // the app was opened by tapping a reminder notification
    ReminderNotifications.handleLaunch();
    await ref.read(homeProvider.notifier).loadAll();
    // first page after signing in : schedule this user's reminders on the phone
    ReminderNotifications.sync();
    // and get booking pushes on this phone
    PushNotifications.start();
  }

  // pull to refresh
  Future<void> refresh(WidgetRef ref) async {
    await ref.read(homeProvider.notifier).loadAll();
    ReminderNotifications.sync();
  }

  // after a reminder changed : today's tasks + my reminders
  Future<void> _reloadTasks(WidgetRef ref, bool changed) async {
    if (changed && ref.context.mounted) {
      await ref.read(homeProvider.notifier).loadTasks();
    }
  }

  void selectPet(WidgetRef ref, int petId) {
    ref.read(homeProvider.notifier).selectPet(petId);
  }

  Future<void> toggleTask(WidgetRef ref, TaskItem task) async {
    bool ok = await ref.read(homeProvider.notifier).toggleTask(task);
    if (!ok) {
      toastInfo(msg: tr.taskUpdateFailed);
      return;
    }
    // a ticked task must not ring any more
    ReminderNotifications.sync();
  }

  // slide left on a task or reminder : Edit or Delete
  Future<void> editTask(WidgetRef ref, TaskItem task) async {
    await _reloadTasks(ref, await ReminderActions.editTask(task));
  }

  Future<void> deleteTask(WidgetRef ref, TaskItem task) async {
    await _reloadTasks(ref, await ReminderActions.deleteTask(task));
  }

  Future<void> editReminder(WidgetRef ref, ReminderItem reminder) async {
    await _reloadTasks(ref, await ReminderActions.editReminder(reminder));
  }

  Future<void> deleteReminder(WidgetRef ref, ReminderItem reminder) async {
    await _reloadTasks(ref, await ReminderActions.deleteReminder(reminder.id!));
  }

  Future<void> goToAddReminder(WidgetRef ref) async {
    int? petId = ref.read(homeProvider).selectedPetId;
    await _reloadTasks(ref, await ReminderActions.addReminder(petId: petId));
  }

  // "See all" : list + calendar , filtered on the selected pet
  Future<void> goToReminders(WidgetRef ref) async {
    await navKey.currentState?.pushNamed(
      AppRoutesNames.REMINDERS,
      arguments: ref.read(homeProvider).selectedPetId,
    );
    // anything may have changed there
    await _reloadTasks(ref, true);
  }

  // the new pet shows on home after it was added
  Future<void> goToAddPet(WidgetRef ref) async {
    var result = await navKey.currentState?.pushNamed(AppRoutesNames.ADD_PET);
    if (result != null && ref.context.mounted) {
      await ref.read(homeProvider.notifier).loadAll();
    }
  }

  // the pet page : edits , delete , vaccinations , QR tag
  Future<void> goToPet(WidgetRef ref, int petId) async {
    await navKey.currentState?.pushNamed(
      AppRoutesNames.PET_DETAIL,
      arguments: petId,
    );
    // anything may have changed there (also deleted)
    if (ref.context.mounted) await ref.read(homeProvider.notifier).loadAll();
  }

  // Messages : every chat (buyers , sellers , pet sitters ...)
  void goToChat() {
    navKey.currentState?.pushNamed(AppRoutesNames.CHAT);
  }

  void goToNotifications() {
    navKey.currentState?.pushNamed(AppRoutesNames.NOTIFICATIONS);
  }
}
