import 'package:flutter/material.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:smart_pet_care/common/models/entities.dart';
import 'package:smart_pet_care/common/utils/app_colors.dart';
import 'package:smart_pet_care/common/utils/date_format.dart';
import 'package:smart_pet_care/common/utils/reminder_format.dart';
import 'package:smart_pet_care/common/widgets/app_shadow.dart';
import 'package:smart_pet_care/common/widgets/button_widgets.dart';
import 'package:smart_pet_care/common/widgets/text_widgets.dart';
import 'package:smart_pet_care/pages/global.dart';
import 'package:smart_pet_care/pages/reminders/view/widgets/reminder_widgets.dart';

// "Hello, Ali" + today's date , chat & notification icons on the right
Widget homeHeader({
  required int unreadMessages,
  required int unreadNotifications,
  required void Function() onChat,
  required void Function() onNotifications,
}) {
  String name = "there";
  if (Global.storageService.isLoggedIn()) {
    String? profileName = Global.storageService.getUserProfile().name;
    if (profileName != null && profileName.trim().isNotEmpty) {
      // first name only
      name = profileName.trim().split(" ").first;
    }
  }

  return Padding(
    padding: EdgeInsets.fromLTRB(20.w, 16.h, 12.w, 8.h),
    child: Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              text14Normal(text: formatShortDate(DateTime.now())),
              SizedBox(height: 2.h),
              text24Normal(text: "Hello, $name", fontweight: FontWeight.w600),
            ],
          ),
        ),
        _headerIconButton(
          icon: Icons.chat_bubble_outline,
          count: unreadMessages,
          onTap: onChat,
        ),
        SizedBox(width: 8.w),
        _headerIconButton(
          icon: Icons.notifications_none,
          count: unreadNotifications,
          onTap: onNotifications,
        ),
      ],
    ),
  );
}

// round icon button with a red unread badge on the top right corner
Widget _headerIconButton({
  required IconData icon,
  required int count,
  required void Function() onTap,
}) {
  return GestureDetector(
    onTap: onTap,
    child: Stack(
      // let the badge stick out of the button
      clipBehavior: Clip.none,
      children: [
        Container(
          width: 44.w,
          height: 44.w,
          decoration: appBoxShadow(
            color: AppColors.primaryBackground,
            radius: 22,
          ),
          child: Icon(icon, size: 22.sp, color: AppColors.primaryText),
        ),
        if (count > 0)
          Positioned(top: -4.h, right: -4.w, child: _countBadge(count)),
      ],
    ),
  );
}

// exp : 3 , 99+
Widget _countBadge(int count) {
  return Container(
    constraints: BoxConstraints(minWidth: 20.w, minHeight: 20.w),
    padding: EdgeInsets.symmetric(horizontal: 5.w),
    alignment: Alignment.center,
    decoration: BoxDecoration(
      color: AppColors.primaryElementError,
      borderRadius: BorderRadius.circular(10.r),
      // white ring so the badge stands out from the button
      border: Border.all(color: AppColors.primaryBackground, width: 1.5),
    ),
    child: Text(
      count > 99 ? "99+" : "$count",
      style: TextStyle(
        color: AppColors.primaryElementText,
        fontSize: 11.sp,
        fontWeight: FontWeight.w600,
        height: 1.2,
      ),
    ),
  );
}

// round pet photo , falls back to a paw icon when there is no photo or it fails to load
Widget petAvatar(PetItem pet, {double size = 56}) {
  Widget fallback = Container(
    width: size.w,
    height: size.w,
    color: AppColors.primaryElement.withValues(alpha: 0.1),
    child: Icon(
      Icons.pets,
      size: (size * 0.45).sp,
      color: AppColors.primaryElement,
    ),
  );

  return ClipOval(
    child: pet.photo_url == null || pet.photo_url!.isEmpty
        ? fallback
        : Image.network(
            pet.photo_url!,
            width: size.w,
            height: size.w,
            fit: BoxFit.cover,
            errorBuilder: (context, error, stackTrace) => fallback,
          ),
  );
}

// horizontal avatars , tap one to switch pet , last one adds a pet
Widget petSwitcher({
  required List<PetItem> pets,
  required int? selectedPetId,
  required void Function(int petId) onSelect,
  required void Function() onAddPet,
}) {
  return SizedBox(
    height: 92.h,
    child: ListView.separated(
      scrollDirection: Axis.horizontal,
      padding: EdgeInsets.symmetric(horizontal: 20.w),
      itemCount: pets.length + 1,
      separatorBuilder: (context, index) => SizedBox(width: 14.w),
      itemBuilder: (context, index) {
        if (index == pets.length) {
          return _switcherItem(
            label: "Add",
            selected: false,
            onTap: onAddPet,
            avatar: Container(
              width: 56.w,
              height: 56.w,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: AppColors.primaryBackground,
                border: Border.all(color: AppColors.primaryFourthElementText),
              ),
              child: Icon(
                Icons.add,
                color: AppColors.primarySecondaryElementText,
              ),
            ),
          );
        }

        PetItem pet = pets[index];
        return _switcherItem(
          label: pet.name ?? "",
          selected: pet.id == selectedPetId,
          onTap: () => onSelect(pet.id!),
          avatar: petAvatar(pet),
        );
      },
    ),
  );
}

Widget _switcherItem({
  required String label,
  required bool selected,
  required Widget avatar,
  required void Function() onTap,
}) {
  return GestureDetector(
    onTap: onTap,
    behavior: HitTestBehavior.opaque,
    child: SizedBox(
      width: 64.w,
      child: Column(
        children: [
          Container(
            padding: EdgeInsets.all(2.w),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(
                color: selected ? AppColors.primaryElement : Colors.transparent,
                width: 2,
              ),
            ),
            child: avatar,
          ),
          SizedBox(height: 4.h),
          Text(
            label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              fontSize: 12.sp,
              color: selected
                  ? AppColors.primaryElement
                  : AppColors.primarySecondaryElementText,
              fontWeight: selected ? FontWeight.w600 : FontWeight.normal,
            ),
          ),
        ],
      ),
    ),
  );
}

// selected pet : photo , name , species , age
Widget petCard(PetItem pet) {
  String speciesText = [
    pet.species,
    pet.breed,
  ].where((s) => s != null && s.isNotEmpty).join(" · ");

  return Container(
    margin: EdgeInsets.fromLTRB(20.w, 8.h, 20.w, 0),
    padding: EdgeInsets.all(16.w),
    decoration: appBoxShadow(radius: 20),
    child: Row(
      children: [
        Container(
          padding: EdgeInsets.all(3.w),
          decoration: const BoxDecoration(
            shape: BoxShape.circle,
            color: AppColors.primaryBackground,
          ),
          child: petAvatar(pet, size: 72),
        ),
        SizedBox(width: 16.w),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                pet.name ?? "",
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  color: AppColors.primaryElementText,
                  fontSize: 22.sp,
                  fontWeight: FontWeight.w600,
                ),
              ),
              SizedBox(height: 2.h),
              Text(
                speciesText,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  color: AppColors.primaryElementText.withValues(alpha: 0.85),
                  fontSize: 14.sp,
                ),
              ),
              SizedBox(height: 8.h),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 4.h),
                decoration: BoxDecoration(
                  color: AppColors.primaryElementText.withValues(alpha: 0.2),
                  borderRadius: BorderRadius.circular(20.r),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.cake_outlined,
                      size: 14.sp,
                      color: AppColors.primaryElementText,
                    ),
                    SizedBox(width: 4.w),
                    Text(
                      pet.ageText,
                      style: TextStyle(
                        color: AppColors.primaryElementText,
                        fontSize: 12.sp,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    ),
  );
}

// shown instead of the switcher + card when the user has no pets yet
Widget noPetCard({required void Function() onAddPet}) {
  return Container(
    margin: EdgeInsets.fromLTRB(20.w, 8.h, 20.w, 0),
    padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 24.h),
    decoration: appBoxShadow(color: AppColors.primaryBackground, radius: 20),
    child: Column(
      children: [
        Icon(Icons.pets, size: 48.sp, color: AppColors.primaryElement),
        SizedBox(height: 12.h),
        text16Normal(text: "No pets yet", color: AppColors.primaryText),
        SizedBox(height: 4.h),
        text14Normal(text: "Add your first pet to see their daily tasks here."),
        SizedBox(height: 20.h),
        appButton(
          width: 200,
          height: 44,
          buttonName: "Add Pet",
          func: onAddPet,
        ),
      ],
    ),
  );
}

// chat & notifications moved to the header , add reminder stays here
Widget quickActions({required void Function() onAddReminder}) {
  return GestureDetector(
    onTap: onAddReminder,
    child: Container(
      margin: EdgeInsets.fromLTRB(20.w, 20.h, 20.w, 0),
      padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 12.h),
      decoration: appBoxShadow(color: AppColors.primaryBackground),
      child: Row(
        children: [
          Container(
            width: 40.w,
            height: 40.w,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: AppColors.primaryElement.withValues(alpha: 0.1),
            ),
            child: Icon(
              Icons.alarm_add,
              size: 20.sp,
              color: AppColors.primaryElement,
            ),
          ),
          SizedBox(width: 12.w),
          Expanded(
            child: Text(
              "Add reminder",
              style: TextStyle(
                fontSize: 15.sp,
                fontWeight: FontWeight.w500,
                color: AppColors.primaryText,
              ),
            ),
          ),
          Icon(Icons.chevron_right, color: AppColors.primaryThirdElementText),
        ],
      ),
    ),
  );
}

// onTrailingTap : the trailing text becomes a link , exp : See all
Widget _sectionTitle(
  String title, {
  String? trailing,
  void Function()? onTrailingTap,
}) {
  return Padding(
    padding: EdgeInsets.fromLTRB(20.w, 24.h, 20.w, 10.h),
    child: Row(
      children: [
        Expanded(
          child: Text(
            title,
            style: TextStyle(
              fontSize: 18.sp,
              fontWeight: FontWeight.w600,
              color: AppColors.primaryText,
            ),
          ),
        ),
        if (trailing != null && onTrailingTap == null)
          text14Normal(text: trailing),
        if (trailing != null && onTrailingTap != null)
          GestureDetector(
            onTap: onTrailingTap,
            behavior: HitTestBehavior.opaque,
            child: Row(
              children: [
                Text(
                  trailing,
                  style: TextStyle(
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w500,
                    color: AppColors.primaryElement,
                  ),
                ),
                Icon(
                  Icons.chevron_right,
                  size: 18.sp,
                  color: AppColors.primaryElement,
                ),
              ],
            ),
          ),
      ],
    ),
  );
}

// grey box used for empty / error / loading inside a section
Widget _sectionMessage({required Widget child}) {
  return Container(
    margin: EdgeInsets.symmetric(horizontal: 20.w),
    padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 20.h),
    width: double.infinity,
    decoration: appBoxShadow(color: AppColors.primaryBackground),
    child: Center(child: child),
  );
}

Widget _sectionLoader() {
  return _sectionMessage(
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

// how many "My reminders" fit on home , "See all" shows the rest
const int _homeReminderCount = 5;

// the selected pet's reminders , right under "Add reminder"
Widget myRemindersSection({
  required List<ReminderItem> reminders,
  required bool isLoading,
  required void Function(ReminderItem reminder) onTap,
  required void Function() onSeeAll,
}) {
  Widget content;
  if (isLoading && reminders.isEmpty) {
    content = _sectionLoader();
  } else if (reminders.isEmpty) {
    content = _sectionMessage(
      child: text14Normal(
        text: "No reminders yet. Tap Add reminder to create one.",
      ),
    );
  } else {
    content = tileCard([
      for (var reminder in reminders.take(_homeReminderCount))
        reminderTile(
          reminder: reminder,
          // home already shows one pet
          showPet: false,
          onTap: () => onTap(reminder),
        ),
    ]);
  }

  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      _sectionTitle(
        "My reminders",
        trailing: reminders.length > _homeReminderCount
            ? "See all (${reminders.length})"
            : "See all",
        onTrailingTap: onSeeAll,
      ),
      content,
    ],
  );
}

Widget todayTasksSection({
  required List<TaskItem> tasks,
  required bool isLoading,
  required String? errorMsg,
  required void Function(TaskItem task) onToggle,
  required void Function(TaskItem task) onLongPress,
  required void Function() onRetry,
}) {
  // skipped counts as handled
  int doneCount = tasks.where((t) => t.isClosed).length;

  Widget content;
  if (isLoading && tasks.isEmpty) {
    content = _sectionLoader();
  } else if (errorMsg != null) {
    content = _sectionMessage(
      child: Column(
        children: [
          text14Normal(text: errorMsg),
          textUnderline(text: "Try again", func: onRetry),
        ],
      ),
    );
  } else if (tasks.isEmpty) {
    content = _sectionMessage(child: text14Normal(text: "Nothing due today"));
  } else {
    content = Container(
      margin: EdgeInsets.symmetric(horizontal: 20.w),
      decoration: appBoxShadow(color: AppColors.primaryBackground),
      child: Column(
        children: [
          for (int i = 0; i < tasks.length; i++) ...[
            if (i > 0)
              Divider(
                height: 1,
                indent: 56.w,
                color: AppColors.primarySecondaryBackground,
              ),
            _taskTile(tasks[i], onToggle, onLongPress),
          ],
        ],
      ),
    );
  }

  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      _sectionTitle(
        "Today's tasks",
        trailing: tasks.isEmpty ? null : "$doneCount/${tasks.length} done",
      ),
      content,
    ],
  );
}

// tap : tick / untick , long press : skip , snooze , reschedule ...
Widget _taskTile(
  TaskItem task,
  void Function(TaskItem task) onToggle,
  void Function(TaskItem task) onLongPress,
) {
  DateTime? due = task.dueAtLocal;
  Color titleColor = task.overdue
      ? AppColors.primaryElementError
      : task.isClosed
      ? AppColors.primaryThirdElementText
      : AppColors.primaryText;

  String timeText = "";
  if (due != null) {
    String day = formatDayLabel(due);
    // overdue from an earlier day shows the day too , exp : Yesterday · 9:00 AM
    timeText = day == "Today" ? formatTime(due) : "$day · ${formatTime(due)}";
  }

  return InkWell(
    onTap: () => onToggle(task),
    onLongPress: () => onLongPress(task),
    child: Padding(
      padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 6.h),
      child: Row(
        children: [
          Checkbox(
            value: task.done,
            onChanged: (_) => onToggle(task),
            activeColor: AppColors.primaryElement,
            side: BorderSide(
              color: task.overdue
                  ? AppColors.primaryElementError
                  : AppColors.primaryThirdElementText,
              width: 1.5,
            ),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(4.r),
            ),
          ),
          SizedBox(width: 4.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  task.title ?? "",
                  style: TextStyle(
                    fontSize: 15.sp,
                    fontWeight: FontWeight.w500,
                    color: titleColor,
                    decoration: task.done ? TextDecoration.lineThrough : null,
                    decorationColor: AppColors.primaryThirdElementText,
                  ),
                ),
                SizedBox(height: 2.h),
                Row(
                  children: [
                    Icon(
                      reminderTypeIcon(task.type),
                      size: 13.sp,
                      color: task.overdue
                          ? AppColors.primaryElementError
                          : AppColors.primaryThirdElementText,
                    ),
                    SizedBox(width: 4.w),
                    Flexible(
                      child: Text(
                        timeText,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: 12.sp,
                          color: task.overdue
                              ? AppColors.primaryElementError
                              : AppColors.primarySecondaryElementText,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          if (task.overdue || task.skipped)
            Padding(
              padding: EdgeInsets.only(right: 8.w),
              child: task.overdue
                  ? statusBadge("Overdue", AppColors.primaryElementError)
                  : statusBadge("Skipped", AppColors.primaryThirdElementText),
            ),
        ],
      ),
    ),
  );
}

// next 3 appointments of the selected pet
Widget appointmentsSection({
  required List<TaskItem> appointments,
  required bool isLoading,
}) {
  Widget content;
  if (isLoading && appointments.isEmpty) {
    content = _sectionLoader();
  } else if (appointments.isEmpty) {
    content = _sectionMessage(
      child: text14Normal(text: "No upcoming appointments"),
    );
  } else {
    content = Column(
      children: [
        for (var appointment in appointments) _appointmentTile(appointment),
      ],
    );
  }

  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [_sectionTitle("Upcoming appointments"), content],
  );
}

Widget _appointmentTile(TaskItem appointment) {
  DateTime? due = appointment.dueAtLocal;
  String subtitle = due == null
      ? ""
      : "${formatDayLabel(due)} · ${formatTime(due)}";

  return Container(
    margin: EdgeInsets.fromLTRB(20.w, 0, 20.w, 10.h),
    padding: EdgeInsets.all(12.w),
    decoration: appBoxShadow(color: AppColors.primaryBackground),
    child: Row(
      children: [
        // date block , exp : 05 / NOV
        Container(
          width: 52.w,
          padding: EdgeInsets.symmetric(vertical: 8.h),
          decoration: BoxDecoration(
            color: AppColors.primaryElement.withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(12.r),
          ),
          child: Column(
            children: [
              Text(
                due == null ? "--" : due.day.toString().padLeft(2, "0"),
                style: TextStyle(
                  fontSize: 18.sp,
                  fontWeight: FontWeight.w700,
                  color: AppColors.primaryElement,
                ),
              ),
              Text(
                due == null ? "" : formatMonth(due),
                style: TextStyle(
                  fontSize: 11.sp,
                  fontWeight: FontWeight.w600,
                  color: AppColors.primaryElement,
                ),
              ),
            ],
          ),
        ),
        SizedBox(width: 12.w),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                appointment.title ?? "",
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: 15.sp,
                  fontWeight: FontWeight.w500,
                  color: AppColors.primaryText,
                ),
              ),
              SizedBox(height: 2.h),
              text14Normal(text: subtitle),
              if (appointment.location != null &&
                  appointment.location!.isNotEmpty)
                Row(
                  children: [
                    Icon(
                      Icons.location_on_outlined,
                      size: 13.sp,
                      color: AppColors.primaryThirdElementText,
                    ),
                    SizedBox(width: 2.w),
                    Flexible(
                      child: Text(
                        appointment.location!,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: 12.sp,
                          color: AppColors.primaryThirdElementText,
                        ),
                      ),
                    ),
                  ],
                ),
            ],
          ),
        ),
      ],
    ),
  );
}
