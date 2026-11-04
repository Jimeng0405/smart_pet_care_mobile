import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:smart_pet_care/common/models/entities.dart';
import 'package:smart_pet_care/common/routes/app_routes_names.dart';
import 'package:smart_pet_care/common/services/reminder_notifications.dart';
import 'package:smart_pet_care/common/utils/app_colors.dart';
import 'package:smart_pet_care/common/utils/date_format.dart';
import 'package:smart_pet_care/common/widgets/app_bar.dart';
import 'package:smart_pet_care/common/widgets/text_widgets.dart';
import 'package:smart_pet_care/main.dart';
import 'package:smart_pet_care/pages/reminders/controller/reminder_actions.dart';
import 'package:smart_pet_care/pages/reminders/provider/reminders_notifier.dart';
import 'package:smart_pet_care/pages/reminders/provider/reminders_state.dart';
import 'package:smart_pet_care/pages/reminders/view/widgets/reminder_widgets.dart';

// all reminders : List (the schedules) or Calendar (what is due each day)
// route argument : a pet id to start filtered on that pet
class Reminders extends ConsumerStatefulWidget {
  const Reminders({super.key});

  @override
  ConsumerState<Reminders> createState() => _RemindersState();
}

class _RemindersState extends ConsumerState<Reminders> {
  @override
  void initState() {
    super.initState();
    // a notification button changed something
    ReminderNotifications.changes.addListener(_reload);
    // a provider cannot be changed while the widget tree is building , so wait for the first frame
    WidgetsBinding.instance.addPostFrameCallback((_) {
      var petId = ModalRoute.of(context)?.settings.arguments;
      ref
          .read(remindersProvider.notifier)
          .init(petId: petId is int ? petId : null);
    });
  }

  @override
  void dispose() {
    ReminderNotifications.changes.removeListener(_reload);
    super.dispose();
  }

  void _reload() {
    ref.read(remindersProvider.notifier).reload();
  }

  // reload when an action / the form changed something
  Future<void> _afterChange(Future<bool> change) async {
    if (await change && mounted) _reload();
  }

  void _add(RemindersState state) {
    _afterChange(ReminderActions.addReminder(petId: state.petFilter));
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(remindersProvider);
    final notifier = ref.read(remindersProvider.notifier);

    Widget body;
    if (state.isLoading) {
      body = const Center(
        child: CircularProgressIndicator(color: AppColors.primaryElement),
      );
    } else if (state.pets.isEmpty && state.errorMsg != null) {
      body = Center(
        child: reminderError(state.errorMsg!, () => notifier.init()),
      );
    } else if (state.pets.isEmpty) {
      body = Center(
        child: reminderMessageBox(
          child: text14Normal(text: "Add a pet first to set reminders for it."),
        ),
      );
    } else {
      body = RefreshIndicator(
        color: AppColors.primaryElement,
        onRefresh: notifier.reload,
        child: ListView(
          physics: const AlwaysScrollableScrollPhysics(),
          // leave room for the add button
          padding: EdgeInsets.only(top: 12.h, bottom: 96.h),
          children: [
            if (state.pets.length > 1) ...[
              petFilterBar(
                pets: state.pets,
                selectedPetId: state.petId,
                allPetsId: RemindersState.allPets,
                onSelect: notifier.selectPet,
              ),
              SizedBox(height: 12.h),
            ],
            viewToggle(
              showCalendar: state.showCalendar,
              onChange: notifier.showCalendar,
            ),
            SizedBox(height: 16.h),
            if (state.showCalendar) ..._calendar(state) else _list(state),
          ],
        ),
      );
    }

    return Scaffold(
      backgroundColor: AppColors.primarySecondaryBackground,
      appBar: buildAppBar(
        title: "Reminders",
        actions: [
          IconButton(
            tooltip: "History",
            icon: const Icon(Icons.history),
            onPressed: () async {
              await navKey.currentState?.pushNamed(
                AppRoutesNames.REMINDER_HISTORY,
              );
              // undo / late ticks in history change the list too
              if (mounted) _reload();
            },
          ),
        ],
      ),
      floatingActionButton: state.pets.isEmpty
          ? null
          : FloatingActionButton.extended(
              onPressed: () => _add(state),
              backgroundColor: AppColors.primaryElement,
              foregroundColor: AppColors.primaryElementText,
              icon: const Icon(Icons.add),
              label: const Text("Add reminder"),
            ),
      body: SafeArea(child: body),
    );
  }

  Widget _list(RemindersState state) {
    if (state.errorMsg != null) {
      return reminderError(state.errorMsg!, _reload);
    }
    if (state.reminders.isEmpty) {
      return reminderMessageBox(
        child: Column(
          children: [
            Icon(Icons.alarm_add, size: 40.sp, color: AppColors.primaryElement),
            SizedBox(height: 8.h),
            text16Normal(
              text: "No upcoming reminders",
              color: AppColors.primaryText,
            ),
            SizedBox(height: 4.h),
            text14Normal(text: "Tap Add reminder to create one."),
          ],
        ),
      );
    }
    return cardList([
      for (var reminder in state.reminders)
        swipeCard(
          key: ValueKey("reminder-${reminder.id}"),
          onEdit: () => _afterChange(ReminderActions.editReminder(reminder)),
          onDelete: () =>
              _afterChange(ReminderActions.deleteReminder(reminder.id!)),
          child: reminderTile(
            reminder: reminder,
            // the filter already shows one pet
            showPet: state.petId == RemindersState.allPets,
          ),
        ),
    ]);
  }

  // due on a day after today
  bool _isUpcoming(TaskItem task) {
    DateTime? due = task.dueAtLocal;
    return due != null && dateOnly(due).isAfter(dateOnly(DateTime.now()));
  }

  List<Widget> _calendar(RemindersState state) {
    final notifier = ref.read(remindersProvider.notifier);
    List<TaskItem> dayTasks = state.occurrencesOn(state.selectedDay);

    Widget dayContent;
    if (state.calendarError != null) {
      dayContent = reminderError(state.calendarError!, notifier.loadMonth);
    } else if (state.isCalendarLoading && state.occurrences.isEmpty) {
      dayContent = reminderLoader();
    } else if (dayTasks.isEmpty) {
      dayContent = reminderMessageBox(
        child: text14Normal(text: "Nothing due on this day"),
      );
    } else {
      dayContent = cardList([
        for (var task in dayTasks)
          swipeCard(
            key: ValueKey("task-${task.id}"),
            onEdit: () => _afterChange(ReminderActions.editTask(task)),
            onDelete: () => _afterChange(ReminderActions.deleteTask(task)),
            child: occurrenceTile(
              task: task,
              showPet: state.petId == RemindersState.allPets,
              // tick : line through now , gone from the list after a refresh
              // a day after today is not due yet , so no circle (can't be marked done)
              onToggle: _isUpcoming(task)
                  ? null
                  : () => notifier.toggleOccurrence(task),
            ),
          ),
      ]);
    }

    return [
      monthCalendar(
        month: state.month,
        gridStart: state.gridStart,
        selectedDay: state.selectedDay,
        occurrences: state.occurrences,
        isLoading: state.isCalendarLoading,
        onSelectDay: notifier.selectDay,
        onChangeMonth: notifier.changeMonth,
      ),
      Padding(
        padding: EdgeInsets.fromLTRB(20.w, 20.h, 20.w, 10.h),
        child: Text(
          formatDayLabel(state.selectedDay) ==
                  formatShortDate(state.selectedDay)
              ? formatFullDate(state.selectedDay)
              : "${formatDayLabel(state.selectedDay)} · ${formatShortDate(state.selectedDay)}",
          style: TextStyle(
            fontSize: 16.sp,
            fontWeight: FontWeight.w600,
            color: AppColors.primaryText,
          ),
        ),
      ),
      dayContent,
    ];
  }
}
