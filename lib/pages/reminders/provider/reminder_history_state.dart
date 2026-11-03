import 'package:smart_pet_care/common/models/entities.dart';

// tabs of the history page , value is the server's ?status=
const historyTabs = <(String, String)>[
  ("completed", "Completed"),
  ("missed", "Missed"),
  ("deleted", "Deleted"),
];

// one tab of the history page
class HistoryTabState {
  final bool isLoading;
  final bool loaded;
  final String? errorMsg;
  // completed / missed
  final List<TaskItem> occurrences;
  // deleted
  final List<ReminderItem> reminders;

  const HistoryTabState({
    this.isLoading = false,
    this.loaded = false,
    this.errorMsg,
    this.occurrences = const [],
    this.reminders = const [],
  });
}

class ReminderHistoryState {
  final Map<String, HistoryTabState> tabs;

  ReminderHistoryState({this.tabs = const {}});

  HistoryTabState tab(String status) => tabs[status] ?? const HistoryTabState();

  ReminderHistoryState withTab(String status, HistoryTabState tab) {
    return ReminderHistoryState(tabs: {...tabs, status: tab});
  }
}
