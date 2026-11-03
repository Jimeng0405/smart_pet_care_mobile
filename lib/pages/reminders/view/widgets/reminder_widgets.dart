import 'package:flutter/material.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:smart_pet_care/common/models/entities.dart';
import 'package:smart_pet_care/common/utils/app_colors.dart';
import 'package:smart_pet_care/common/utils/date_format.dart';
import 'package:smart_pet_care/common/utils/reminder_format.dart';
import 'package:smart_pet_care/common/widgets/app_shadow.dart';
import 'package:smart_pet_care/common/widgets/text_widgets.dart';

// ----------------------------------------------------------------------------
// shared pieces : section boxes , chips , status badges
// ----------------------------------------------------------------------------

// white box used for empty / error / loading
Widget reminderMessageBox({required Widget child}) {
  return Container(
    margin: EdgeInsets.symmetric(horizontal: 20.w),
    padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 24.h),
    width: double.infinity,
    decoration: appBoxShadow(color: AppColors.primaryBackground),
    child: Center(child: child),
  );
}

Widget reminderLoader() {
  return reminderMessageBox(
    child: SizedBox(
      width: 24.w,
      height: 24.w,
      child: const CircularProgressIndicator(
        strokeWidth: 2,
        color: AppColors.primaryElement,
      ),
    ),
  );
}

Widget reminderError(String msg, void Function() onRetry) {
  return reminderMessageBox(
    child: Column(
      children: [
        text14Normal(text: msg),
        textUnderline(text: "Try again", func: onRetry),
      ],
    ),
  );
}

// round light icon of the reminder type
Widget reminderTypeAvatar(String? type, {Color? color, double size = 40}) {
  Color iconColor = color ?? AppColors.primaryElement;
  return Container(
    width: size.w,
    height: size.w,
    decoration: BoxDecoration(
      shape: BoxShape.circle,
      color: iconColor.withValues(alpha: 0.1),
    ),
    child: Icon(
      reminderTypeIcon(type),
      size: (size * 0.5).sp,
      color: iconColor,
    ),
  );
}

// small rounded label , exp : Overdue , Skipped , Rescheduled
Widget statusBadge(String text, Color color) {
  return Container(
    padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 3.h),
    decoration: BoxDecoration(
      color: color.withValues(alpha: 0.1),
      borderRadius: BorderRadius.circular(10.r),
    ),
    child: Text(
      text,
      style: TextStyle(
        fontSize: 11.sp,
        fontWeight: FontWeight.w600,
        color: color,
      ),
    ),
  );
}

// rounded chip that is filled when selected
Widget selectChip({
  required String label,
  required bool selected,
  required void Function() onTap,
  IconData? icon,
}) {
  Color color = selected
      ? AppColors.primaryElementText
      : AppColors.primarySecondaryElementText;
  return GestureDetector(
    onTap: onTap,
    child: AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 8.h),
      decoration: BoxDecoration(
        color: selected
            ? AppColors.primaryElement
            : AppColors.primaryBackground,
        borderRadius: BorderRadius.circular(20.r),
        border: Border.all(
          color: selected
              ? AppColors.primaryElement
              : AppColors.primaryFourthElementText,
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[
            Icon(icon, size: 16.sp, color: color),
            SizedBox(width: 6.w),
          ],
          Text(
            label,
            style: TextStyle(
              fontSize: 13.sp,
              fontWeight: selected ? FontWeight.w600 : FontWeight.normal,
              color: color,
            ),
          ),
        ],
      ),
    ),
  );
}

// "All pets" + one chip per pet , scrolls sideways
Widget petFilterBar({
  required List<PetItem> pets,
  required int selectedPetId,
  required int allPetsId,
  required void Function(int petId) onSelect,
}) {
  return SizedBox(
    height: 40.h,
    child: ListView(
      scrollDirection: Axis.horizontal,
      padding: EdgeInsets.symmetric(horizontal: 20.w),
      children: [
        selectChip(
          label: "All pets",
          selected: selectedPetId == allPetsId,
          onTap: () => onSelect(allPetsId),
        ),
        for (var pet in pets) ...[
          SizedBox(width: 8.w),
          selectChip(
            label: pet.name ?? "",
            selected: selectedPetId == pet.id,
            onTap: () => onSelect(pet.id!),
          ),
        ],
      ],
    ),
  );
}

// List | Calendar switch
Widget viewToggle({
  required bool showCalendar,
  required void Function(bool showCalendar) onChange,
}) {
  Widget option(String label, IconData icon, bool selected, bool value) {
    return Expanded(
      child: GestureDetector(
        onTap: () => onChange(value),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: EdgeInsets.symmetric(vertical: 8.h),
          decoration: BoxDecoration(
            color: selected ? AppColors.primaryBackground : Colors.transparent,
            borderRadius: BorderRadius.circular(10.r),
            boxShadow: selected
                ? [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.06),
                      blurRadius: 6,
                    ),
                  ]
                : null,
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                icon,
                size: 18.sp,
                color: selected
                    ? AppColors.primaryElement
                    : AppColors.primaryThirdElementText,
              ),
              SizedBox(width: 6.w),
              Text(
                label,
                style: TextStyle(
                  fontSize: 14.sp,
                  fontWeight: selected ? FontWeight.w600 : FontWeight.normal,
                  color: selected
                      ? AppColors.primaryText
                      : AppColors.primarySecondaryElementText,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  return Container(
    margin: EdgeInsets.symmetric(horizontal: 20.w),
    padding: EdgeInsets.all(4.w),
    decoration: BoxDecoration(
      color: AppColors.primaryFourthElementText.withValues(alpha: 0.35),
      borderRadius: BorderRadius.circular(12.r),
    ),
    child: Row(
      children: [
        option("List", Icons.view_list_outlined, !showCalendar, false),
        option("Calendar", Icons.calendar_month_outlined, showCalendar, true),
      ],
    ),
  );
}

// ----------------------------------------------------------------------------
// tiles
// ----------------------------------------------------------------------------

// one reminder (the schedule) : type icon , title , repeat , next due time
Widget reminderTile({
  required ReminderItem reminder,
  required void Function() onTap,
  bool showPet = true,
}) {
  DateTime? next = reminder.nextDueLocal;
  bool overdue = next != null && next.isBefore(DateTime.now());
  String? detail = reminderDetail(
    type: reminder.type,
    portion: reminder.portion,
    dose: reminder.dose,
    notes: reminder.notes,
  );

  return InkWell(
    onTap: onTap,
    child: Padding(
      padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 12.h),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          reminderTypeAvatar(reminder.type),
          SizedBox(width: 12.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  reminder.title ?? "",
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 15.sp,
                    fontWeight: FontWeight.w500,
                    color: AppColors.primaryText,
                  ),
                ),
                SizedBox(height: 2.h),
                _smallText(
                  [
                    if (showPet) reminder.pet_name,
                    repeatText(reminder),
                  ].whereType<String>().join(" · "),
                ),
                if (detail != null) ...[
                  SizedBox(height: 2.h),
                  _smallText(detail, color: AppColors.primaryThirdElementText),
                ],
                SizedBox(height: 6.h),
                next == null
                    ? statusBadge(
                        "Nothing coming up",
                        AppColors.primaryThirdElementText,
                      )
                    : statusBadge(
                        overdue
                            ? "Overdue · ${formatDayTime(next)}"
                            : "Next · ${formatDayTime(next)}",
                        overdue
                            ? AppColors.primaryElementError
                            : AppColors.primaryElement,
                      ),
              ],
            ),
          ),
          Icon(Icons.more_vert, color: AppColors.primaryThirdElementText),
        ],
      ),
    ),
  );
}

// one occurrence (one due time) : status icon , time , title , pet
// subtitle / badge replace the default ones (history shows when it was done)
Widget occurrenceTile({
  required TaskItem task,
  void Function()? onTap,
  bool showPet = true,
  String? subtitle,
  Widget? badge,
}) {
  DateTime? due = task.dueAtLocal;
  Color color = task.overdue
      ? AppColors.primaryElementError
      : task.isClosed
      ? AppColors.primaryThirdElementText
      : AppColors.primaryElement;
  String? detail = reminderDetail(
    type: task.type,
    portion: task.portion,
    dose: task.dose,
    notes: task.notes,
  );

  return InkWell(
    onTap: onTap,
    child: Padding(
      padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 12.h),
      child: Row(
        children: [
          Stack(
            clipBehavior: Clip.none,
            children: [
              reminderTypeAvatar(task.type, color: color),
              if (task.done || task.skipped)
                Positioned(
                  right: -2.w,
                  bottom: -2.w,
                  child: Container(
                    decoration: const BoxDecoration(
                      shape: BoxShape.circle,
                      color: AppColors.primaryBackground,
                    ),
                    child: Icon(
                      task.done ? Icons.check_circle : Icons.remove_circle,
                      size: 16.sp,
                      color: task.done
                          ? AppColors.primaryElementStatus
                          : AppColors.primaryThirdElementText,
                    ),
                  ),
                ),
            ],
          ),
          SizedBox(width: 12.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  task.title ?? "",
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 15.sp,
                    fontWeight: FontWeight.w500,
                    color: task.isClosed
                        ? AppColors.primaryThirdElementText
                        : AppColors.primaryText,
                    decoration: task.done ? TextDecoration.lineThrough : null,
                    decorationColor: AppColors.primaryThirdElementText,
                  ),
                ),
                SizedBox(height: 2.h),
                _smallText(
                  subtitle ??
                      [
                        if (due != null) formatTime(due),
                        if (showPet) task.pet_name,
                        detail,
                      ].whereType<String>().join(" · "),
                  color: task.overdue ? AppColors.primaryElementError : null,
                ),
              ],
            ),
          ),
          if (badge != null)
            badge
          else if (task.overdue)
            statusBadge("Overdue", AppColors.primaryElementError)
          else if (task.skipped)
            statusBadge("Skipped", AppColors.primaryThirdElementText)
          else if (task.done)
            statusBadge("Done", AppColors.primaryElementStatus)
          else if (task.rescheduled)
            statusBadge("Moved", AppColors.primaryElementBg),
        ],
      ),
    ),
  );
}

Widget _smallText(String text, {Color? color}) {
  return Text(
    text,
    maxLines: 2,
    overflow: TextOverflow.ellipsis,
    style: TextStyle(
      fontSize: 12.sp,
      color: color ?? AppColors.primarySecondaryElementText,
    ),
  );
}

// history : a deleted reminder
Widget deletedReminderTile(ReminderItem reminder) {
  DateTime? deleted = reminder.deletedAtLocal;
  return Padding(
    padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 12.h),
    child: Row(
      children: [
        reminderTypeAvatar(
          reminder.type,
          color: AppColors.primaryThirdElementText,
        ),
        SizedBox(width: 12.w),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                reminder.title ?? "",
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: 15.sp,
                  fontWeight: FontWeight.w500,
                  color: AppColors.primarySecondaryElementText,
                ),
              ),
              SizedBox(height: 2.h),
              _smallText(
                [
                  reminder.pet_name,
                  repeatText(reminder),
                ].whereType<String>().join(" · "),
              ),
              if (deleted != null) ...[
                SizedBox(height: 2.h),
                _smallText(
                  "Deleted ${formatDayTime(deleted)}",
                  color: AppColors.primaryThirdElementText,
                ),
              ],
            ],
          ),
        ),
      ],
    ),
  );
}

// white card with thin dividers between the tiles
Widget tileCard(List<Widget> tiles) {
  return Container(
    margin: EdgeInsets.symmetric(horizontal: 20.w),
    decoration: appBoxShadow(color: AppColors.primaryBackground),
    clipBehavior: Clip.antiAlias,
    child: Column(
      children: [
        for (int i = 0; i < tiles.length; i++) ...[
          if (i > 0)
            Divider(
              height: 1,
              indent: 66.w,
              color: AppColors.primarySecondaryBackground,
            ),
          tiles[i],
        ],
      ],
    ),
  );
}

// ----------------------------------------------------------------------------
// calendar
// ----------------------------------------------------------------------------

const _weekdayHeaders = ["M", "T", "W", "T", "F", "S", "S"];

// month grid , Monday first , a dot under days that have something due
Widget monthCalendar({
  required DateTime month,
  required DateTime gridStart,
  required DateTime selectedDay,
  required List<TaskItem> occurrences,
  required bool isLoading,
  required void Function(DateTime day) onSelectDay,
  required void Function(int delta) onChangeMonth,
}) {
  DateTime today = dateOnly(DateTime.now());

  // what each day has : any waiting , any overdue
  Map<DateTime, ({bool pending, bool overdue})> marks = {};
  for (var task in occurrences) {
    DateTime? due = task.dueAtLocal;
    if (due == null) continue;
    DateTime day = dateOnly(due);
    var old = marks[day] ?? (pending: false, overdue: false);
    marks[day] = (
      pending: old.pending || !task.isClosed,
      overdue: old.overdue || task.overdue,
    );
  }

  DateTime lastDay = DateTime(month.year, month.month + 1, 0);
  int weeks =
      ((lastDay.difference(gridStart).inHours / 24).round() + 1 + 6) ~/ 7;

  Widget dayCell(DateTime day) {
    bool inMonth = day.month == month.month;
    bool selected = isSameDay(day, selectedDay);
    bool isToday = isSameDay(day, today);
    var mark = marks[dateOnly(day)];
    Color dotColor = mark == null
        ? Colors.transparent
        : mark.overdue
        ? AppColors.primaryElementError
        : mark.pending
        ? AppColors.primaryElement
        : AppColors.primaryElementStatus;

    return Expanded(
      child: GestureDetector(
        onTap: () => onSelectDay(day),
        behavior: HitTestBehavior.opaque,
        child: Column(
          children: [
            Container(
              width: 34.w,
              height: 34.w,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: selected ? AppColors.primaryElement : Colors.transparent,
                border: isToday && !selected
                    ? Border.all(color: AppColors.primaryElement)
                    : null,
              ),
              child: Text(
                "${day.day}",
                style: TextStyle(
                  fontSize: 14.sp,
                  fontWeight: selected || isToday
                      ? FontWeight.w600
                      : FontWeight.normal,
                  color: selected
                      ? AppColors.primaryElementText
                      : inMonth
                      ? AppColors.primaryText
                      : AppColors.primaryFourthElementText,
                ),
              ),
            ),
            SizedBox(height: 3.h),
            Container(
              width: 5.w,
              height: 5.w,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: dotColor,
              ),
            ),
            SizedBox(height: 4.h),
          ],
        ),
      ),
    );
  }

  return Container(
    margin: EdgeInsets.symmetric(horizontal: 20.w),
    padding: EdgeInsets.fromLTRB(8.w, 4.h, 8.w, 8.h),
    decoration: appBoxShadow(color: AppColors.primaryBackground),
    child: Column(
      children: [
        Row(
          children: [
            IconButton(
              onPressed: () => onChangeMonth(-1),
              icon: const Icon(Icons.chevron_left),
            ),
            Expanded(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    formatMonthYear(month),
                    style: TextStyle(
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w600,
                      color: AppColors.primaryText,
                    ),
                  ),
                  if (isLoading) ...[
                    SizedBox(width: 8.w),
                    SizedBox(
                      width: 12.w,
                      height: 12.w,
                      child: const CircularProgressIndicator(
                        strokeWidth: 1.5,
                        color: AppColors.primaryElement,
                      ),
                    ),
                  ],
                ],
              ),
            ),
            IconButton(
              onPressed: () => onChangeMonth(1),
              icon: const Icon(Icons.chevron_right),
            ),
          ],
        ),
        Row(
          children: [
            for (var name in _weekdayHeaders)
              Expanded(
                child: Center(
                  child: Text(
                    name,
                    style: TextStyle(
                      fontSize: 12.sp,
                      color: AppColors.primaryThirdElementText,
                    ),
                  ),
                ),
              ),
          ],
        ),
        SizedBox(height: 6.h),
        for (int week = 0; week < weeks; week++)
          Row(
            children: [
              for (int d = 0; d < 7; d++)
                dayCell(
                  DateTime(
                    gridStart.year,
                    gridStart.month,
                    gridStart.day + week * 7 + d,
                  ),
                ),
            ],
          ),
      ],
    ),
  );
}

// ----------------------------------------------------------------------------
// action sheet
// ----------------------------------------------------------------------------

// everything the user can do from the sheet
enum ReminderAction {
  done,
  undo,
  skip,
  snooze10,
  snooze30,
  reschedule,
  edit,
  delete,
}

// bottom sheet for one occurrence and / or its reminder
// task : the occurrence (null = the reminder has nothing coming up)
Future<ReminderAction?> showReminderActionSheet(
  BuildContext context, {
  required String title,
  required String? subtitle,
  required String? type,
  TaskItem? task,
  bool canEdit = true,
}) {
  Widget item(
    BuildContext sheetContext,
    IconData icon,
    String label,
    ReminderAction action, {
    Color color = AppColors.primaryText,
  }) {
    return ListTile(
      leading: Icon(icon, color: color),
      title: Text(
        label,
        style: TextStyle(fontSize: 15.sp, color: color),
      ),
      dense: true,
      onTap: () => Navigator.of(sheetContext).pop(action),
    );
  }

  return showModalBottomSheet<ReminderAction>(
    context: context,
    backgroundColor: AppColors.primaryBackground,
    isScrollControlled: true,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(20.r)),
    ),
    builder: (sheetContext) {
      bool waiting = task != null && !task.isClosed;
      return SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.symmetric(vertical: 12.h),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // drag handle
                Container(
                  width: 36.w,
                  height: 4.h,
                  decoration: BoxDecoration(
                    color: AppColors.primaryFourthElementText,
                    borderRadius: BorderRadius.circular(2.r),
                  ),
                ),
                ListTile(
                  leading: reminderTypeAvatar(type),
                  title: Text(
                    title,
                    style: TextStyle(
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w600,
                      color: AppColors.primaryText,
                    ),
                  ),
                  subtitle: subtitle == null ? null : Text(subtitle),
                ),
                const Divider(height: 1),
                if (waiting) ...[
                  item(
                    sheetContext,
                    Icons.check_circle_outline,
                    "Mark as done",
                    ReminderAction.done,
                    color: AppColors.primaryElementStatus,
                  ),
                  item(
                    sheetContext,
                    Icons.skip_next_outlined,
                    "Skip this time",
                    ReminderAction.skip,
                  ),
                  if (_canSnooze(task)) ...[
                    item(
                      sheetContext,
                      Icons.snooze,
                      "Snooze 10 min",
                      ReminderAction.snooze10,
                    ),
                    item(
                      sheetContext,
                      Icons.snooze,
                      "Snooze 30 min",
                      ReminderAction.snooze30,
                    ),
                  ],
                  item(
                    sheetContext,
                    Icons.schedule,
                    "Reschedule this time",
                    ReminderAction.reschedule,
                  ),
                ],
                if (task != null && task.isClosed)
                  item(
                    sheetContext,
                    Icons.undo,
                    task.done ? "Mark as not done" : "Undo skip",
                    ReminderAction.undo,
                  ),
                if (canEdit) ...[
                  item(
                    sheetContext,
                    Icons.edit_outlined,
                    "Edit reminder",
                    ReminderAction.edit,
                  ),
                  item(
                    sheetContext,
                    Icons.delete_outline,
                    "Delete reminder",
                    ReminderAction.delete,
                    color: AppColors.primaryElementError,
                  ),
                ],
              ],
            ),
          ),
        ),
      );
    },
  );
}

// snoozing something due tomorrow or missed last week makes no sense
// only offer it from an hour before until a day after it was due
bool _canSnooze(TaskItem task) {
  DateTime? due = task.dueAtLocal;
  if (due == null) return false;
  Duration untilDue = due.difference(DateTime.now());
  return untilDue.inMinutes <= 60 && untilDue.inHours > -24;
}

// ----------------------------------------------------------------------------
// form pieces
// ----------------------------------------------------------------------------

Widget formLabel(String text) {
  return Padding(
    padding: EdgeInsets.fromLTRB(20.w, 20.h, 20.w, 8.h),
    child: Text(
      text,
      style: TextStyle(
        fontSize: 14.sp,
        fontWeight: FontWeight.w600,
        color: AppColors.primaryText,
      ),
    ),
  );
}

// wrap of chips with the screen padding
Widget chipWrap(List<Widget> chips) {
  return Padding(
    padding: EdgeInsets.symmetric(horizontal: 20.w),
    child: Wrap(spacing: 8.w, runSpacing: 8.h, children: chips),
  );
}

// white rounded text field
Widget formTextField({
  required TextEditingController controller,
  required String hintText,
  required void Function(String value) onChanged,
  IconData? icon,
  int maxLines = 1,
  int? maxLength,
  TextInputType? keyboardType,
}) {
  return Container(
    margin: EdgeInsets.symmetric(horizontal: 20.w),
    decoration: appBoxDecorationTextField(),
    child: TextField(
      controller: controller,
      onChanged: onChanged,
      maxLines: maxLines,
      minLines: 1,
      maxLength: maxLength,
      keyboardType: keyboardType,
      textCapitalization: TextCapitalization.sentences,
      decoration: InputDecoration(
        hintText: hintText,
        counterText: "",
        prefixIcon: icon == null ? null : Icon(icon, size: 20.sp),
        contentPadding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 14.h),
        border: InputBorder.none,
      ),
    ),
  );
}

// looks like a field , opens a picker on tap , exp : the date / time pickers
Widget pickerField({
  required IconData icon,
  required String text,
  required void Function() onTap,
  void Function()? onClear,
}) {
  return GestureDetector(
    onTap: onTap,
    child: Container(
      padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 14.h),
      decoration: appBoxDecorationTextField(),
      child: Row(
        children: [
          Icon(icon, size: 20.sp, color: AppColors.primarySecondaryElementText),
          SizedBox(width: 10.w),
          Expanded(
            child: Text(
              text,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(fontSize: 15.sp, color: AppColors.primaryText),
            ),
          ),
          if (onClear != null)
            GestureDetector(
              onTap: onClear,
              child: Icon(
                Icons.close,
                size: 18.sp,
                color: AppColors.primaryThirdElementText,
              ),
            ),
        ],
      ),
    ),
  );
}
