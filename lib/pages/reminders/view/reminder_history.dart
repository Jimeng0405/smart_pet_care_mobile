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
import 'package:smart_pet_care/common/utils/app_locale.dart';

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
      appBar: buildAppBar(title: tr.history),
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
                options: [
                  (tr.completed, Icons.check_circle_outline),
                  (tr.deleted, Icons.delete_outline),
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
    final notifier = ref.read(reminderHistoryProvider.notifier);
    if (_status == "deleted") {
      return tab.reminders.isEmpty
          ? _empty(tr.noDeleted7Days)
          : cardList([
              for (var r in tab.reminders)
                _holdToRemove(
                  onRemove: () => notifier.removeDeleted(r),
                  child: plainCard(deletedReminderTile(r)),
                ),
            ]);
    }
    if (tab.occurrences.isEmpty) {
      return _empty(tr.noCompleted7Days);
    }
    return cardList([
      for (var task in tab.occurrences)
        _holdToRemove(
          onRemove: () => notifier.removeCompleted(task),
          child: plainCard(_completedTile(task)),
        ),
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
        task.skipped ? tr.skippedAt(when) : tr.doneAt(when),
        task.pet_name,
      ].whereType<String>().join(" · "),
    );
  }

  // press and hold : a small menu with Remove where the finger is ,
  // so it leaves History now instead of after 7 days
  Widget _holdToRemove({
    required Widget child,
    required void Function() onRemove,
  }) {
    return GestureDetector(
      onLongPressStart: (details) async {
        final overlay =
            Overlay.of(context).context.findRenderObject() as RenderBox;
        Offset at = details.globalPosition;
        String? choice = await showMenu<String>(
          context: context,
          color: AppColors.primaryBackground,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12.r),
          ),
          position: RelativeRect.fromRect(
            Rect.fromLTWH(at.dx, at.dy, 0, 0),
            Offset.zero & overlay.size,
          ),
          items: [
            PopupMenuItem(
              value: "remove",
              child: Row(
                children: [
                  Icon(
                    Icons.remove_circle_outline,
                    size: 20.sp,
                    color: AppColors.primaryElementError,
                  ),
                  SizedBox(width: 10.w),
                  Text(
                    tr.remove,
                    style: TextStyle(
                      fontSize: 15.sp,
                      color: AppColors.primaryElementError,
                    ),
                  ),
                ],
              ),
            ),
          ],
        );
        if (choice == "remove") onRemove();
      },
      child: child,
    );
  }

  Widget _empty(String text) {
    return reminderMessageBox(child: text14Normal(text: text));
  }
}
