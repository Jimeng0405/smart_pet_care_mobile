import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:smart_pet_care/common/models/entities.dart';
import 'package:smart_pet_care/common/widgets/popup_messages.dart';
import 'package:smart_pet_care/pages/reminders/controller/reminder_actions.dart';
import 'package:smart_pet_care/pages/reminders/provider/reminder_history_state.dart';
import 'package:smart_pet_care/pages/reminders/repo/reminders_repo.dart';
import 'package:smart_pet_care/common/utils/app_locale.dart';
part 'reminder_history_notifier.g.dart';

@riverpod
class ReminderHistoryNotifier extends _$ReminderHistoryNotifier {
  @override
  ReminderHistoryState build() {
    return ReminderHistoryState();
  }

  // a tab loads the first time it is opened , force : pull to refresh / after a change
  Future<void> load(String status, {bool force = false}) async {
    HistoryTabState old = state.tab(status);
    if (old.isLoading || (old.loaded && !force)) return;

    state = state.withTab(
      status,
      HistoryTabState(
        isLoading: true,
        loaded: old.loaded,
        occurrences: old.occurrences,
        reminders: old.reminders,
      ),
    );
    try {
      final result = await RemindersRepo.getHistory(status: status);
      if (!ref.mounted) return;
      if (result.code != 200) throw Exception(result.msg);
      state = state.withTab(
        status,
        HistoryTabState(
          loaded: true,
          occurrences: result.occurrences,
          reminders: result.reminders,
        ),
      );
    } catch (e) {
      if (!ref.mounted) return;
      if (kDebugMode) {
        print("Load history failed: $e");
      }
      state = state.withTab(
        status,
        HistoryTabState(loaded: true, errorMsg: _errorMessage(e)),
      );
    }
  }

  // the checked circle on Completed : mark as not done
  // it leaves Completed right away and is waiting again on home / the calendar
  // put it back if the server fails (ReminderActions already showed the toast)
  Future<void> markNotDone(TaskItem task) async {
    HistoryTabState old = state.tab("completed");
    state = state.withTab(
      "completed",
      HistoryTabState(
        loaded: true,
        occurrences: old.occurrences.where((t) => t.id != task.id).toList(),
      ),
    );

    bool ok = await ReminderActions.toggleDone(task);
    if (!ok && ref.mounted) state = state.withTab("completed", old);
  }

  // long press > Delete on Completed : gone from the list , still done
  Future<void> removeCompleted(TaskItem task) async {
    HistoryTabState old = state.tab("completed");
    state = state.withTab(
      "completed",
      HistoryTabState(
        loaded: true,
        occurrences: old.occurrences.where((t) => t.id != task.id).toList(),
      ),
    );
    await _remove(() => RemindersRepo.hideHistoryEntry(task), "completed", old);
  }

  // long press > Remove on Deleted : the reminder is removed for good
  Future<void> removeDeleted(ReminderItem reminder) async {
    HistoryTabState old = state.tab("deleted");
    state = state.withTab(
      "deleted",
      HistoryTabState(
        loaded: true,
        reminders: old.reminders.where((r) => r.id != reminder.id).toList(),
      ),
    );
    await _remove(
      () => RemindersRepo.deleteReminderForever(reminder.id!),
      "deleted",
      old,
    );
  }

  // the item already left the list , put it back if the server fails
  Future<void> _remove(
    Future<void> Function() request,
    String status,
    HistoryTabState old,
  ) async {
    try {
      await request();
      toastInfo(msg: tr.removedFromHistory);
    } catch (e) {
      if (kDebugMode) print("Remove from history failed: $e");
      if (ref.mounted) state = state.withTab(status, old);
      toastInfo(msg: _errorMessage(e));
    }
  }

  String _errorMessage(Object e) {
    if (e is DioException && e.response?.data is Map) {
      return e.response?.data["msg"] ?? tr.somethingWentWrong;
    }
    return tr.cannotConnect;
  }
}
