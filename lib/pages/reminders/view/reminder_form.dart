import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:smart_pet_care/common/utils/app_colors.dart';
import 'package:smart_pet_care/common/utils/date_format.dart';
import 'package:smart_pet_care/common/utils/reminder_format.dart';
import 'package:smart_pet_care/common/widgets/app_bar.dart';
import 'package:smart_pet_care/common/widgets/button_widgets.dart';
import 'package:smart_pet_care/common/widgets/text_widgets.dart';
import 'package:smart_pet_care/pages/reminders/controller/reminder_actions.dart';
import 'package:smart_pet_care/pages/reminders/controller/reminder_form_controller.dart';
import 'package:smart_pet_care/pages/reminders/provider/reminder_form_notifier.dart';
import 'package:smart_pet_care/pages/reminders/provider/reminder_form_state.dart';
import 'package:smart_pet_care/pages/reminders/view/widgets/reminder_widgets.dart';
import 'package:smart_pet_care/common/utils/app_locale.dart';

// add & edit reminder , route argument : ReminderFormArgs
// pops true after saving / deleting so the page below reloads
class ReminderForm extends ConsumerStatefulWidget {
  const ReminderForm({super.key});

  @override
  ConsumerState<ReminderForm> createState() => _ReminderFormState();
}

class _ReminderFormState extends ConsumerState<ReminderForm> {
  late ReminderFormController _controller;
  final _title = TextEditingController();
  final _portion = TextEditingController();
  final _dose = TextEditingController();
  final _location = TextEditingController();
  final _notes = TextEditingController();
  final _repeatEvery = TextEditingController(text: "2");
  bool _started = false;
  // Save was tapped -> the empty required field shows its red message
  bool _showErrors = false;

  @override
  void initState() {
    _controller = ReminderFormController();
    super.initState();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_started) return;
    _started = true;

    var args = ModalRoute.of(context)?.settings.arguments;
    ReminderFormArgs formArgs = args is ReminderFormArgs
        ? args
        : const ReminderFormArgs();
    // edit : the text fields start with the saved values
    var reminder = formArgs.reminder;
    if (reminder != null) {
      _title.text = reminder.title ?? "";
      _portion.text = reminder.portion ?? "";
      _dose.text = reminder.dose ?? "";
      _location.text = reminder.location ?? "";
      _notes.text = reminder.notes ?? "";
      _repeatEvery.text = "${reminder.repeat_every ?? 2}";
    } else {
      _title.text = formArgs.title ?? "";
    }
    // a provider cannot be changed while the widget tree is building , so wait for the first frame
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref
          .read(reminderFormProvider.notifier)
          .init(
            reminder: reminder,
            petId: formArgs.petId,
            type: formArgs.type,
            title: formArgs.title,
            startAt: formArgs.startAt,
          );
    });
  }

  @override
  void dispose() {
    for (var c in [_title, _portion, _dose, _location, _notes, _repeatEvery]) {
      c.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(reminderFormProvider);
    final notifier = ref.read(reminderFormProvider.notifier);

    return Scaffold(
      backgroundColor: AppColors.primarySecondaryBackground,
      appBar: buildAppBar(
        title: state.isEditing ? tr.details : tr.addReminderTitle,
      ),
      body: SafeArea(
        child: Stack(
          children: [
            ListView(
              padding: EdgeInsets.only(bottom: 32.h),
              children: [
                ..._petSection(state, notifier),
                formLabel(tr.type),
                chipWrap([
                  for (var type in reminderTypes)
                    selectChip(
                      label: type.label,
                      icon: type.icon,
                      selected: state.type == type.value,
                      onTap: () => notifier.onTypeChange(type.value),
                    ),
                ]),
                formLabel(tr.title),
                formTextField(
                  controller: _title,
                  hintText: _titleHint(state.type),
                  maxLength: 150,
                  onChanged: notifier.onTitleChange,
                  errorText: _showErrors && state.title.trim().isEmpty
                      ? tr.enterTitle
                      : null,
                ),
                if (state.type == "feeding") ...[
                  formLabel(tr.portion),
                  formTextField(
                    controller: _portion,
                    icon: Icons.scale_outlined,
                    hintText: tr.portionHint,
                    maxLength: 100,
                    onChanged: notifier.onPortionChange,
                  ),
                ],
                if (state.type == "medication") ...[
                  formLabel(tr.dose),
                  formTextField(
                    controller: _dose,
                    icon: Icons.medication_outlined,
                    hintText: tr.doseHint,
                    maxLines: 3,
                    maxLength: 500,
                    onChanged: notifier.onDoseChange,
                  ),
                ],
                if (_showsLocation(state.type)) ...[
                  formLabel(tr.locationOptional),
                  formTextField(
                    controller: _location,
                    icon: Icons.location_on_outlined,
                    hintText: tr.locationHint,
                    maxLength: 255,
                    onChanged: notifier.onLocationChange,
                  ),
                ],
                ..._timeSection(state, notifier),
                ..._repeatSection(state, notifier),
                formLabel(tr.notesOptional),
                formTextField(
                  controller: _notes,
                  hintText: tr.notesHint,
                  maxLines: 4,
                  maxLength: 1000,
                  onChanged: notifier.onNotesChange,
                ),
                SizedBox(height: 32.h),
                Center(
                  child: appButton(
                    buttonName: state.isEditing
                        ? tr.saveChanges
                        : tr.addReminder,
                    func: state.isSaving
                        ? null
                        : () {
                            setState(() => _showErrors = true);
                            _controller.save(ref);
                          },
                  ),
                ),
                if (state.isEditing) ...[
                  SizedBox(height: 12.h),
                  Center(
                    child: TextButton.icon(
                      onPressed: state.isSaving
                          ? null
                          : () => _controller.delete(ref),
                      icon: Icon(
                        Icons.delete_outline,
                        color: AppColors.primaryElementError,
                      ),
                      label: Text(
                        tr.deleteReminder,
                        style: TextStyle(
                          fontSize: 15.sp,
                          color: AppColors.primaryElementError,
                        ),
                      ),
                    ),
                  ),
                ],
              ],
            ),
            if (state.isSaving)
              Positioned.fill(
                child: ColoredBox(
                  color: AppColors.primaryBackground.withValues(alpha: 0.2),
                  child: Center(
                    child: CircularProgressIndicator(
                      color: AppColors.primaryElement,
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }

  List<Widget> _petSection(
    ReminderFormState state,
    ReminderFormNotifier notifier,
  ) {
    Widget content;
    if (state.isLoadingPets) {
      content = Padding(
        padding: EdgeInsets.symmetric(horizontal: 20.w),
        child: LinearProgressIndicator(color: AppColors.primaryElement),
      );
    } else if (state.pets.isEmpty) {
      content = Padding(
        padding: EdgeInsets.symmetric(horizontal: 20.w),
        child: text14Normal(text: tr.addPetFirst),
      );
    } else {
      content = chipWrap([
        for (var pet in state.pets)
          selectChip(
            label: pet.name ?? "",
            icon: state.petIds.contains(pet.id) ? Icons.check : Icons.pets,
            selected: state.petIds.contains(pet.id),
            onTap: () => notifier.togglePet(pet.id!),
          ),
        if (!state.isEditing && state.pets.length > 1)
          selectChip(
            label: tr.allPets,
            selected: state.petIds.length == state.pets.length,
            onTap: notifier.toggleAllPets,
          ),
      ]);
    }

    return [formLabel(state.isEditing ? tr.pet : tr.forWhichPets), content];
  }

  List<Widget> _timeSection(
    ReminderFormState state,
    ReminderFormNotifier notifier,
  ) {
    return [
      formLabel(state.repeat == "none" ? tr.when : tr.startsOn),
      Padding(
        padding: EdgeInsets.symmetric(horizontal: 20.w),
        child: Row(
          children: [
            Expanded(
              flex: 3,
              child: pickerField(
                icon: Icons.calendar_today_outlined,
                text: formatFullDate(state.startAt),
                onTap: () => _pickStartDate(state, notifier),
              ),
            ),
            SizedBox(width: 10.w),
            Expanded(
              flex: 2,
              child: pickerField(
                icon: Icons.access_time,
                text: formatTime(state.startAt),
                onTap: () => _pickStartTime(state, notifier),
              ),
            ),
          ],
        ),
      ),
    ];
  }

  List<Widget> _repeatSection(
    ReminderFormState state,
    ReminderFormNotifier notifier,
  ) {
    return [
      formLabel(tr.repeat),
      chipWrap([
        for (var option in repeatOptions)
          selectChip(
            label: option.$2,
            selected: state.repeat == option.$1,
            onTap: () => notifier.onRepeatChange(option.$1),
          ),
      ]),
      if (state.repeat == "weekly") ...[
        formLabel(tr.onTheseDays),
        chipWrap([
          for (var day in weekdayChips)
            selectChip(
              label: day.$2,
              selected: state.repeatDays.contains(day.$1),
              onTap: () => notifier.toggleRepeatDay(day.$1),
            ),
        ]),
      ],
      if (state.repeat == "interval") ...[
        formLabel(tr.everyHowManyDays),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.w),
          child: Row(
            children: [
              SizedBox(
                width: 110.w,
                child: TextField(
                  controller: _repeatEvery,
                  keyboardType: TextInputType.number,
                  inputFormatters: [
                    FilteringTextInputFormatter.digitsOnly,
                    LengthLimitingTextInputFormatter(3),
                  ],
                  onChanged: (value) =>
                      notifier.onRepeatEveryChange(int.tryParse(value) ?? 0),
                  decoration: InputDecoration(
                    filled: true,
                    fillColor: AppColors.primaryBackground,
                    contentPadding: EdgeInsets.symmetric(
                      horizontal: 14.w,
                      vertical: 12.h,
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(15.r),
                      borderSide: BorderSide(
                        color: AppColors.primaryFourthElementText,
                      ),
                    ),
                  ),
                ),
              ),
              SizedBox(width: 10.w),
              text14Normal(text: tr.days),
            ],
          ),
        ),
      ],
      if (state.repeat != "none") ...[
        formLabel(tr.ends),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.w),
          child: pickerField(
            icon: Icons.event_busy_outlined,
            text: state.endDate == null
                ? tr.never
                : tr.endsOn(formatFullDate(state.endDate!)),
            onTap: () => _pickEndDate(state, notifier),
            onClear: state.endDate == null
                ? null
                : () => notifier.onEndDateChange(null),
          ),
        ),
      ],
    ];
  }

  Future<void> _pickStartDate(
    ReminderFormState state,
    ReminderFormNotifier notifier,
  ) async {
    DateTime today = dateOnly(DateTime.now());
    DateTime start = dateOnly(state.startAt);
    DateTime? date = await showDateCalendar(
      context,
      initial: state.startAt,
      // editing an old reminder keeps its start date pickable
      firstDate: start.isBefore(today) ? start : today,
      lastDate: DateTime(today.year + 2, today.month, today.day),
    );
    if (date != null) notifier.onDateChange(date);
  }

  Future<void> _pickStartTime(
    ReminderFormState state,
    ReminderFormNotifier notifier,
  ) async {
    // scroll wheels instead of the clock face
    TimeOfDay? time = await showTimeWheel(context, initial: state.startAt);
    if (time != null) notifier.onTimeChange(time.hour, time.minute);
  }

  Future<void> _pickEndDate(
    ReminderFormState state,
    ReminderFormNotifier notifier,
  ) async {
    DateTime start = dateOnly(state.startAt);
    DateTime? date = await showDateCalendar(
      context,
      initial:
          state.endDate ?? DateTime(start.year, start.month + 1, start.day),
      firstDate: start,
      lastDate: DateTime(start.year + 5, start.month, start.day),
    );
    if (date != null) notifier.onEndDateChange(date);
  }

  String _titleHint(String type) {
    switch (type) {
      case "feeding":
        return tr.hintBreakfast;
      case "medication":
        return tr.hintHeartworm;
      case "vaccination":
        return tr.hintRabies;
      case "deworming":
        return tr.hintDeworming;
      case "walk":
        return tr.hintEveningWalk;
      case "appointment":
        return tr.hintCheckup;
      default:
        return tr.hintGeneric(reminderType(type).label);
    }
  }

  bool _showsLocation(String type) {
    return [
      "appointment",
      "vaccination",
      "deworming",
      "grooming",
    ].contains(type);
  }
}
