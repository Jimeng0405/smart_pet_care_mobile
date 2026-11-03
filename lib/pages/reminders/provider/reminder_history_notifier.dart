import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:smart_pet_care/pages/reminders/provider/reminder_history_state.dart';
import 'package:smart_pet_care/pages/reminders/repo/reminders_repo.dart';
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

  // something changed , reload the open tabs
  Future<void> reloadLoaded() async {
    await Future.wait([
      for (var entry in state.tabs.entries)
        if (entry.value.loaded) load(entry.key, force: true),
    ]);
  }

  String _errorMessage(Object e) {
    if (e is DioException && e.response?.data is Map) {
      return e.response?.data["msg"] ?? "Something went wrong";
    }
    return "Could not connect to the server. Please try again";
  }
}
