import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:smart_pet_care/common/models/entities.dart';
import 'package:smart_pet_care/common/utils/app_colors.dart';
import 'package:smart_pet_care/common/utils/date_format.dart';
import 'package:smart_pet_care/common/widgets/app_bar.dart';
import 'package:smart_pet_care/common/widgets/text_widgets.dart';
import 'package:smart_pet_care/pages/reminders/provider/reminder_history_notifier.dart';
import 'package:smart_pet_care/pages/reminders/provider/reminder_history_state.dart';
import 'package:smart_pet_care/pages/reminders/view/widgets/reminder_widgets.dart';

// completed (done + skipped) , deleted reminders , both from the last 7 days
class ReminderHistory extends ConsumerStatefulWidget {
  const ReminderHistory({super.key});

  @override
  ConsumerState<ReminderHistory> createState() => _ReminderHistoryState();
}

class _ReminderHistoryState extends ConsumerState<ReminderHistory> {
  // index in historyTabs
  int _selected = 0;

  @override
  void initState() {
    super.initState();
    // a provider cannot be changed while the widget tree is building , so wait for the first frame
    WidgetsBinding.instance.addPostFrameCallback((_) => _load());
  }

  String get _status => historyTabs[_selected].$1;

  // a tab loads the first time it is opened , force : pull to refresh / try again
  Future<void> _load({bool force = false}) {
    return ref
        .read(reminderHistoryProvider.notifier)
        .load(_status, force: force);
  }

  void _select(int index) {
    if (index == _selected) return;
    setState(() => _selected = index);
    _load();
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(reminderHistoryProvider);

    return Scaffold(
      backgroundColor: AppColors.primarySecondaryBackground,
      appBar: buildAppBar(title: "History"),
      body: SafeArea(
        child: RefreshIndicator(
          color: AppColors.primaryElement,
          onRefresh: () => _load(force: true),
          child: ListView(
            physics: const AlwaysScrollableScrollPhysics(),
            padding: EdgeInsets.only(top: 12.h, bottom: 24.h),
            children: [
              // same switch as List | Calendar on the reminders page
              segmentedToggle(
                options: const [
                  ("Completed", Icons.check_circle_outline),
                  ("Deleted", Icons.delete_outline),
                ],
                selected: _selected,
                onChange: _select,
              ),
              SizedBox(height: 16.h),
              _tabContent(state.tab(_status)),
            ],
          ),
        ),
      ),
    );
  }

  Widget _tabContent(HistoryTabState tab) {
    if (tab.isLoading && !tab.loaded) {
      return reminderLoader();
    }
    if (tab.errorMsg != null) {
      return reminderError(tab.errorMsg!, () => _load(force: true));
    }
    if (_status == "deleted") {
      // only shown , nothing to do with a deleted reminder
      return tab.reminders.isEmpty
          ? _empty("No reminders deleted in the last 7 days")
          : cardList([
              for (var r in tab.reminders) plainCard(deletedReminderTile(r)),
            ]);
    }
    if (tab.occurrences.isEmpty) {
      return _empty("Nothing completed in the last 7 days");
    }
    return cardList([
      for (var task in tab.occurrences) plainCard(_completedTile(task)),
    ]);
  }

  // exp : Done Today · 8:05 AM · Milo
  // the checked circle : mark as not done , it goes back to the reminders
  Widget _completedTile(TaskItem task) {
    DateTime? logged = task.loggedAtLocal;
    DateTime? due = task.dueAtLocal;
    String when = logged != null
        ? formatDayTime(logged)
        : due != null
        ? formatDayTime(due)
        : "";
    return occurrenceTile(
      task: task,
      onToggle: () =>
          ref.read(reminderHistoryProvider.notifier).markNotDone(task),
      subtitle: [
        "${task.skipped ? "Skipped" : "Done"} $when",
        task.pet_name,
      ].whereType<String>().join(" · "),
    );
  }

  Widget _empty(String text) {
    return reminderMessageBox(child: text14Normal(text: text));
  }
}
