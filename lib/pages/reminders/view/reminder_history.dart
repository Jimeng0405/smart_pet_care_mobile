import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:smart_pet_care/common/models/entities.dart';
import 'package:smart_pet_care/common/utils/app_colors.dart';
import 'package:smart_pet_care/common/utils/date_format.dart';
import 'package:smart_pet_care/common/widgets/app_bar.dart';
import 'package:smart_pet_care/common/widgets/text_widgets.dart';
import 'package:smart_pet_care/pages/reminders/controller/reminder_actions.dart';
import 'package:smart_pet_care/pages/reminders/provider/reminder_history_notifier.dart';
import 'package:smart_pet_care/pages/reminders/provider/reminder_history_state.dart';
import 'package:smart_pet_care/pages/reminders/view/widgets/reminder_widgets.dart';

// completed (done + skipped) , missed (last 30 days) , deleted reminders
class ReminderHistory extends ConsumerStatefulWidget {
  const ReminderHistory({super.key});

  @override
  ConsumerState<ReminderHistory> createState() => _ReminderHistoryState();
}

class _ReminderHistoryState extends ConsumerState<ReminderHistory>
    with SingleTickerProviderStateMixin {
  late TabController _tabs;

  @override
  void initState() {
    super.initState();
    _tabs = TabController(length: historyTabs.length, vsync: this);
    // a tab loads the first time it is opened
    _tabs.addListener(() {
      if (!_tabs.indexIsChanging) _load(_tabs.index);
    });
    // a provider cannot be changed while the widget tree is building , so wait for the first frame
    WidgetsBinding.instance.addPostFrameCallback((_) => _load(0));
  }

  @override
  void dispose() {
    _tabs.dispose();
    super.dispose();
  }

  void _load(int index, {bool force = false}) {
    ref
        .read(reminderHistoryProvider.notifier)
        .load(historyTabs[index].$1, force: force);
  }

  // ticking a missed one / undoing a completed one moves it between tabs
  Future<void> _open(TaskItem task) async {
    bool changed = await ReminderActions.openOccurrence(
      context,
      task,
      // the reminder may be deleted already
      canEdit: false,
    );
    if (changed && mounted) {
      ref.read(reminderHistoryProvider.notifier).reloadLoaded();
    }
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(reminderHistoryProvider);

    return Scaffold(
      backgroundColor: AppColors.primarySecondaryBackground,
      appBar: buildAppBar(title: "History"),
      body: SafeArea(
        child: Column(
          children: [
            TabBar(
              controller: _tabs,
              labelColor: AppColors.primaryElement,
              unselectedLabelColor: AppColors.primarySecondaryElementText,
              indicatorColor: AppColors.primaryElement,
              tabs: [for (var tab in historyTabs) Tab(text: tab.$2)],
            ),
            Expanded(
              child: TabBarView(
                controller: _tabs,
                children: [
                  for (int i = 0; i < historyTabs.length; i++)
                    _tabContent(i, state.tab(historyTabs[i].$1)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _tabContent(int index, HistoryTabState tab) {
    String status = historyTabs[index].$1;

    Widget content;
    if (tab.isLoading && !tab.loaded) {
      content = reminderLoader();
    } else if (tab.errorMsg != null) {
      content = reminderError(tab.errorMsg!, () => _load(index, force: true));
    } else if (status == "deleted") {
      content = tab.reminders.isEmpty
          ? _empty("No deleted reminders")
          : tileCard([for (var r in tab.reminders) deletedReminderTile(r)]);
    } else if (tab.occurrences.isEmpty) {
      content = _empty(
        status == "missed"
            ? "Nothing missed in the last 30 days"
            : "Nothing completed yet",
      );
    } else {
      content = tileCard([
        for (var task in tab.occurrences)
          status == "missed" ? _missedTile(task) : _completedTile(task),
      ]);
    }

    return RefreshIndicator(
      color: AppColors.primaryElement,
      onRefresh: () =>
          ref.read(reminderHistoryProvider.notifier).load(status, force: true),
      child: ListView(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: EdgeInsets.symmetric(vertical: 16.h),
        children: [
          if (status == "missed")
            Padding(
              padding: EdgeInsets.fromLTRB(20.w, 0, 20.w, 10.h),
              child: text14Normal(
                text: "Tap one to mark it done late or skip it.",
              ),
            ),
          content,
        ],
      ),
    );
  }

  // exp : Done Today · 8:05 AM · Milo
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
      onTap: () => _open(task),
      subtitle: [
        "${task.skipped ? "Skipped" : "Done"} $when",
        task.pet_name,
      ].whereType<String>().join(" · "),
    );
  }

  // exp : Was due Mon, 2 Nov · 8:00 AM · Milo
  Widget _missedTile(TaskItem task) {
    DateTime? due = task.dueAtLocal;
    return occurrenceTile(
      task: task,
      onTap: () => _open(task),
      subtitle: [
        if (due != null) "Was due ${formatDayTime(due)}",
        task.pet_name,
      ].whereType<String>().join(" · "),
      badge: statusBadge("Missed", AppColors.primaryElementError),
    );
  }

  Widget _empty(String text) {
    return reminderMessageBox(child: text14Normal(text: text));
  }
}
