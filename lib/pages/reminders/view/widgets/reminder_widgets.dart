import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:smart_pet_care/common/models/entities.dart';
import 'package:smart_pet_care/common/utils/app_colors.dart';
import 'package:smart_pet_care/common/utils/date_format.dart';
import 'package:smart_pet_care/common/utils/reminder_format.dart';
import 'package:smart_pet_care/common/widgets/app_shadow.dart';
import 'package:smart_pet_care/common/widgets/app_textfields.dart';
import 'package:smart_pet_care/common/widgets/text_widgets.dart';
import 'package:smart_pet_care/common/utils/app_locale.dart';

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
      child: CircularProgressIndicator(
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
        textUnderline(text: tr.tryAgain, func: onRetry),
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

// round tick on the left of a task , like the iOS Reminders app
// done : filled ring with a dot , not done : empty ring
Widget doneCircle({
  required bool done,
  required void Function() onTap,
  bool overdue = false,
}) {
  Color color = done
      ? AppColors.primaryElement
      : overdue
      ? AppColors.primaryElementError
      : AppColors.primaryThirdElementText;
  return GestureDetector(
    onTap: onTap,
    // the whole 40 x 40 area is tappable , not only the ring
    behavior: HitTestBehavior.opaque,
    child: SizedBox(
      width: 40.w,
      height: 40.w,
      child: Center(
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 150),
          width: 22.w,
          height: 22.w,
          padding: EdgeInsets.all(3.w),
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(color: color, width: 1.5),
          ),
          child: done
              ? Container(
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: color,
                  ),
                )
              : null,
        ),
      ),
    ),
  );
}

// cards stacked with a gap , each one slides on its own (see swipeCard)
Widget cardList(List<Widget> cards) {
  return Padding(
    padding: EdgeInsets.symmetric(horizontal: 20.w),
    child: Column(
      children: [
        for (int i = 0; i < cards.length; i++) ...[
          if (i > 0) SizedBox(height: 10.h),
          cards[i],
        ],
      ],
    ),
  );
}

// one rounded card , slide left : the whole card moves and shows
// Edit + Delete (red) as their own rounded buttons beside it
Widget swipeCard({
  required Key key,
  required Widget child,
  required void Function() onEdit,
  required void Function() onDelete,
}) {
  return Slidable(
    key: key,
    endActionPane: ActionPane(
      // the buttons come in with the card instead of being uncovered
      motion: const ScrollMotion(),
      extentRatio: 0.42,
      children: [
        _swipeButton(
          icon: Icons.info_outline,
          label: tr.details,
          color: AppColors.primaryThirdElementText,
          onTap: onEdit,
        ),
        _swipeButton(
          icon: Icons.delete_outline,
          label: tr.delete,
          color: AppColors.primaryElementError,
          onTap: onDelete,
        ),
      ],
    ),
    // a tap anywhere on the card (except the done circle) opens Edit reminder
    child: GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onEdit,
      child: plainCard(child),
    ),
  );
}

// one white rounded card , for a list made with cardList
Widget plainCard(Widget child) {
  return Container(
    width: double.infinity,
    decoration: appBoxShadow(color: AppColors.primaryBackground),
    clipBehavior: Clip.antiAlias,
    child: child,
  );
}

// the left gap keeps each button apart from the card and from each other
Widget _swipeButton({
  required IconData icon,
  required String label,
  required Color color,
  required void Function() onTap,
}) {
  return Expanded(
    child: Padding(
      padding: EdgeInsets.only(left: 8.w),
      // Builder : a context under the Slidable , to close it
      child: Builder(
        builder: (context) => Material(
          color: color,
          borderRadius: BorderRadius.circular(15.r),
          clipBehavior: Clip.antiAlias,
          child: InkWell(
            onTap: () {
              Slidable.of(context)?.close();
              onTap();
            },
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(icon, color: AppColors.primaryElementText, size: 20.sp),
                SizedBox(height: 4.h),
                Text(
                  label,
                  style: TextStyle(
                    fontSize: 12.sp,
                    fontWeight: FontWeight.w600,
                    color: AppColors.primaryElementText,
                  ),
                ),
              ],
            ),
          ),
        ),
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
          label: tr.allPets,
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
  return segmentedToggle(
    options: [
      (tr.list, Icons.view_list_outlined),
      (tr.calendar, Icons.calendar_month_outlined),
    ],
    selected: showCalendar ? 1 : 0,
    onChange: (index) => onChange(index == 1),
  );
}

// grey pill with one white segment for the selected option
// used by List | Calendar and History's Completed | Deleted
Widget segmentedToggle({
  required List<(String label, IconData icon)> options,
  required int selected,
  required void Function(int index) onChange,
}) {
  Widget option(int index) {
    bool isSelected = index == selected;
    var (label, icon) = options[index];
    return Expanded(
      child: GestureDetector(
        onTap: () => onChange(index),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: EdgeInsets.symmetric(vertical: 8.h),
          decoration: BoxDecoration(
            color: isSelected
                ? AppColors.primaryBackground
                : Colors.transparent,
            borderRadius: BorderRadius.circular(10.r),
            boxShadow: isSelected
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
                color: isSelected
                    ? AppColors.primaryElement
                    : AppColors.primaryThirdElementText,
              ),
              SizedBox(width: 6.w),
              Flexible(
                child: Text(
                  label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 14.sp,
                    fontWeight:
                        isSelected ? FontWeight.w600 : FontWeight.normal,
                    color: isSelected
                        ? AppColors.primaryText
                        : AppColors.primarySecondaryElementText,
                  ),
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
    child: Row(children: [for (int i = 0; i < options.length; i++) option(i)]),
  );
}

// ----------------------------------------------------------------------------
// tiles
// ----------------------------------------------------------------------------

// one reminder (the schedule) : type icon , title , repeat , next due time
// edit only from the slide "Edit" button , tapping the tile does nothing
// onDone : an overdue one shows a done circle instead of the type icon
// (appointments , exp : vet / hotel bookings , are never in Home's tasks , so this is where they get ticked)
Widget reminderTile({
  required ReminderItem reminder,
  bool showPet = true,
  void Function()? onDone,
}) {
  DateTime? next = reminder.nextDueLocal;
  bool overdue = next != null && next.isBefore(DateTime.now());
  String? detail = reminderDetail(
    type: reminder.type,
    portion: reminder.portion,
    dose: reminder.dose,
    notes: reminder.notes,
  );

  return Padding(
    padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 12.h),
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        overdue && onDone != null
            ? doneCircle(done: false, overdue: true, onTap: onDone)
            : reminderTypeAvatar(reminder.type),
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
                      tr.nothingComingUp,
                      AppColors.primaryThirdElementText,
                    )
                  : statusBadge(
                      overdue
                          ? tr.overdueAt(formatDayTime(next))
                          : tr.nextAt(formatDayTime(next)),
                      overdue
                          ? AppColors.primaryElementError
                          : AppColors.primaryElement,
                    ),
            ],
          ),
        ),
      ],
    ),
  );
}

// one occurrence (one due time) : status icon , time , title , pet
// subtitle / badge replace the default ones (history shows when it was done)
// onToggle : shows the done circle instead of the type icon
Widget occurrenceTile({
  required TaskItem task,
  void Function()? onTap,
  void Function()? onToggle,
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
          if (onToggle != null)
            // checked for old skipped ones too , tapping undoes them
            doneCircle(
              done: task.isClosed,
              overdue: task.overdue,
              onTap: onToggle,
            )
          else
            Stack(
              clipBehavior: Clip.none,
              children: [
                reminderTypeAvatar(task.type, color: color),
                if (task.done || task.skipped)
                  Positioned(
                    right: -2.w,
                    bottom: -2.w,
                    child: Container(
                      decoration: BoxDecoration(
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
            statusBadge(tr.overdue, AppColors.primaryElementError)
          else if (task.skipped)
            statusBadge(tr.skipped, AppColors.primaryThirdElementText)
          else if (task.done)
            statusBadge(tr.done, AppColors.primaryElementStatus)
          else if (task.rescheduled)
            statusBadge(tr.moved, AppColors.primaryElementBg),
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
                  tr.deletedAt(formatDayTime(deleted)),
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

// ----------------------------------------------------------------------------
// calendar
// ----------------------------------------------------------------------------

// M T W T F S S , Monday first like the grid
List<String> get _weekdayHeaders => [
  for (int weekday = 1; weekday <= 7; weekday++) weekdayLetter(weekday),
];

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
              icon: Icon(Icons.chevron_left, color: AppColors.primaryText),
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
                      child: CircularProgressIndicator(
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
              icon: Icon(Icons.chevron_right, color: AppColors.primaryText),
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
  String? errorText,
}) {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      Container(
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
            prefixIcon: icon == null
                ? null
                : Icon(
                    icon,
                    size: 20.sp,
                    color: AppColors.primarySecondaryElementText,
                  ),
            contentPadding: EdgeInsets.symmetric(
              horizontal: 14.w,
              vertical: 14.h,
            ),
            border: InputBorder.none,
          ),
        ),
      ),
      if (errorText != null)
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 24.w),
          child: fieldErrorText(errorText),
        ),
    ],
  );
}

// the picked date on top + the calendar , without the "Select date" text of showDatePicker
// returns null when the user cancels or taps outside
// selectable : days that can be picked (initial must be one)
Future<DateTime?> showDateCalendar(
  BuildContext context, {
  required DateTime initial,
  required DateTime firstDate,
  required DateTime lastDate,
  bool Function(DateTime day)? selectable,
}) {
  // the calendar only changes this , Done returns it
  DateTime picked = dateOnly(initial);

  return showDialog<DateTime>(
    context: context,
    // StatefulBuilder : the date on top follows the tapped day
    builder: (dialogContext) => StatefulBuilder(
      builder: (dialogContext, setDialogState) {
        return Dialog(
          backgroundColor: AppColors.primaryBackground,
          surfaceTintColor: Colors.transparent,
          insetPadding: EdgeInsets.symmetric(horizontal: 20.w),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20.r),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // exp : Wed, 4 Nov 2026
              Padding(
                padding: EdgeInsets.fromLTRB(24.w, 20.h, 24.w, 4.h),
                child: SizedBox(
                  width: double.infinity,
                  child: Text(
                    formatFullDate(picked),
                    style: TextStyle(
                      fontSize: 22.sp,
                      fontWeight: FontWeight.w600,
                      color: AppColors.primaryText,
                    ),
                  ),
                ),
              ),
              // CalendarDatePicker needs a fixed height (month header + 6 week rows)
              SizedBox(
                height: 360,
                child: CalendarDatePicker(
                  initialDate: picked,
                  firstDate: firstDate,
                  lastDate: lastDate,
                  selectableDayPredicate: selectable,
                  onDateChanged: (value) =>
                      setDialogState(() => picked = value),
                ),
              ),
              Padding(
                padding: EdgeInsets.fromLTRB(8.w, 0, 8.w, 8.h),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    TextButton(
                      onPressed: () => Navigator.of(dialogContext).pop(),
                      child: Text(
                        tr.cancel,
                        style: TextStyle(
                          fontSize: 15.sp,
                          color: AppColors.primarySecondaryElementText,
                        ),
                      ),
                    ),
                    TextButton(
                      onPressed: () => Navigator.of(dialogContext).pop(picked),
                      child: Text(
                        tr.done,
                        style: TextStyle(
                          fontSize: 15.sp,
                          fontWeight: FontWeight.w600,
                          color: AppColors.primaryElement,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    ),
  );
}

// time as scroll wheels (hour , minute , AM / PM) in a bottom sheet
// returns null when the user cancels or closes it
Future<TimeOfDay?> showTimeWheel(
  BuildContext context, {
  required DateTime initial,
  String? title,
}) {
  // the wheel only changes this , Done returns it
  DateTime picked = initial;

  Widget headerButton(
    String label,
    void Function() onTap, {
    bool bold = false,
  }) {
    return TextButton(
      onPressed: onTap,
      child: Text(
        label,
        style: TextStyle(
          fontSize: 15.sp,
          fontWeight: bold ? FontWeight.w600 : FontWeight.normal,
          color: bold
              ? AppColors.primaryElement
              : AppColors.primarySecondaryElementText,
        ),
      ),
    );
  }

  return showModalBottomSheet<TimeOfDay>(
    context: context,
    backgroundColor: AppColors.primaryBackground,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(20.r)),
    ),
    builder: (sheetContext) {
      return SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Cancel · Time · Done
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
              child: Row(
                children: [
                  headerButton(
                    tr.cancel,
                    () => Navigator.of(sheetContext).pop(),
                  ),
                  Expanded(
                    child: Text(
                      title ?? tr.time,
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w600,
                        color: AppColors.primaryText,
                      ),
                    ),
                  ),
                  headerButton(
                    tr.done,
                    () =>
                        Navigator.of(sheetContext)
                            .pop(TimeOfDay.fromDateTime(picked)),
                    bold: true,
                  ),
                ],
              ),
            ),
            const Divider(height: 1),
            SizedBox(
              height: 216.h,
              child: CupertinoDatePicker(
                mode: CupertinoDatePickerMode.time,
                initialDateTime: initial,
                // follows the phone's 12 / 24 hour setting
                use24hFormat: MediaQuery.of(sheetContext).alwaysUse24HourFormat,
                onDateTimeChanged: (value) => picked = value,
              ),
            ),
          ],
        ),
      );
    },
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
