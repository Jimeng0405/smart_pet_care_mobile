import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:smart_pet_care/common/utils/app_colors.dart';
import 'package:smart_pet_care/common/utils/app_locale.dart';
import 'package:smart_pet_care/common/utils/date_format.dart';
import 'package:smart_pet_care/common/widgets/app_bar.dart';
import 'package:smart_pet_care/common/widgets/button_widgets.dart';
import 'package:smart_pet_care/common/widgets/text_widgets.dart';
import 'package:smart_pet_care/pages/pets/controller/vaccination_form_controller.dart';
import 'package:smart_pet_care/pages/pets/provider/pets_state.dart';
import 'package:smart_pet_care/pages/pets/provider/vaccination_form_notifier.dart';
import 'package:smart_pet_care/pages/profile/view/widgets/profile_widgets.dart';
import 'package:smart_pet_care/pages/reminders/view/widgets/reminder_widgets.dart';

// add & edit a vaccination record , route argument : VaccinationFormArgs
// pops true after saving / deleting so the pet page reloads
class VaccinationForm extends ConsumerStatefulWidget {
  const VaccinationForm({super.key});

  @override
  ConsumerState<VaccinationForm> createState() => _VaccinationFormState();
}

class _VaccinationFormState extends ConsumerState<VaccinationForm> {
  late VaccinationFormController _controller;
  final _vaccine = TextEditingController();
  final _notes = TextEditingController();
  bool _started = false;
  // Save was tapped -> the empty required field shows its red message
  bool _showErrors = false;

  @override
  void initState() {
    _controller = VaccinationFormController();
    super.initState();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_started) return;
    _started = true;

    var args = ModalRoute.of(context)?.settings.arguments;
    VaccinationFormArgs formArgs = args is VaccinationFormArgs
        ? args
        : const VaccinationFormArgs(petId: 0);
    // edit : the text fields start with the saved values
    _vaccine.text = formArgs.vaccination?.vaccine ?? "";
    _notes.text = formArgs.vaccination?.notes ?? "";
    // a provider cannot be changed while the widget tree is building , so wait for the first frame
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref
          .read(vaccinationFormProvider.notifier)
          .init(petId: formArgs.petId, vaccination: formArgs.vaccination);
    });
  }

  @override
  void dispose() {
    _vaccine.dispose();
    _notes.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(vaccinationFormProvider);
    final notifier = ref.read(vaccinationFormProvider.notifier);

    return Scaffold(
      backgroundColor: AppColors.primarySecondaryBackground,
      appBar: buildAppBar(
        title: state.isEditing ? tr.editVaccination : tr.addVaccination,
      ),
      body: SafeArea(
        child: Stack(
          children: [
            ListView(
              padding: EdgeInsets.only(bottom: 32.h),
              children: [
                formLabel(tr.vaccine),
                formTextField(
                  controller: _vaccine,
                  icon: Icons.vaccines_outlined,
                  hintText: tr.vaccineHint,
                  maxLength: 100,
                  onChanged: notifier.onVaccineChange,
                  errorText: _showErrors && state.vaccine.trim().isEmpty
                      ? tr.vaccineEmpty
                      : null,
                ),
                formLabel(tr.dateGiven),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 20.w),
                  child: pickerField(
                    icon: Icons.event_available_outlined,
                    text: formatFullDate(state.dateGiven),
                    onTap: () => _pickDateGiven(state, notifier),
                  ),
                ),
                formLabel(tr.nextDueOptional),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 20.w),
                  child: pickerField(
                    icon: Icons.event_repeat_outlined,
                    text: state.nextDue == null
                        ? tr.notSet
                        : formatFullDate(state.nextDue!),
                    onTap: () => _pickNextDue(state, notifier),
                    onClear: state.nextDue == null
                        ? null
                        : () => notifier.onNextDueChange(null),
                  ),
                ),
                if (state.canRemind)
                  menuSection(
                    children: [
                      switchTile(
                        icon: Icons.alarm,
                        title: tr.remindOnDueDate,
                        subtitle: tr.remindOnDueDateDesc,
                        value: state.remind,
                        onChanged: notifier.onRemindChange,
                      ),
                    ],
                  ),
                formLabel(tr.notesOptional),
                formTextField(
                  controller: _notes,
                  hintText: tr.vaccinationNotesHint,
                  maxLines: 4,
                  maxLength: 1000,
                  onChanged: notifier.onNotesChange,
                ),
                SizedBox(height: 32.h),
                Center(
                  child: appButton(
                    buttonName: state.isEditing
                        ? tr.saveChanges
                        : tr.addVaccination,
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
                        tr.deleteVaccination,
                        style: TextStyle(
                          fontSize: 15.sp,
                          color: AppColors.primaryElementError,
                        ),
                      ),
                    ),
                  ),
                ],
                if (state.nextDue != null && !state.canRemind)
                  Padding(
                    padding: EdgeInsets.fromLTRB(24.w, 12.h, 24.w, 0),
                    child: text14Normal(text: tr.nextDuePassed),
                  ),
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

  Future<void> _pickDateGiven(
    VaccinationFormState state,
    VaccinationFormNotifier notifier,
  ) async {
    DateTime today = dateOnly(DateTime.now());
    DateTime? date = await showDateCalendar(
      context,
      initial: state.dateGiven,
      firstDate: DateTime(today.year - 40),
      lastDate: today,
    );
    if (date != null) notifier.onDateGivenChange(date);
  }

  // most boosters are yearly , so start one year after the date given
  Future<void> _pickNextDue(
    VaccinationFormState state,
    VaccinationFormNotifier notifier,
  ) async {
    DateTime given = state.dateGiven;
    DateTime first = given.add(const Duration(days: 1));
    DateTime initial =
        state.nextDue ?? DateTime(given.year + 1, given.month, given.day);
    DateTime? date = await showDateCalendar(
      context,
      // the date given may have moved past the saved next due date
      initial: initial.isBefore(first) ? first : initial,
      firstDate: first,
      lastDate: DateTime(given.year + 10, given.month, given.day),
    );
    if (date != null) notifier.onNextDueChange(date);
  }
}
