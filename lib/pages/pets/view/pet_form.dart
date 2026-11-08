import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:smart_pet_care/common/models/entities.dart';
import 'package:smart_pet_care/common/utils/app_colors.dart';
import 'package:smart_pet_care/common/utils/app_locale.dart';
import 'package:smart_pet_care/common/utils/date_format.dart';
import 'package:smart_pet_care/common/utils/pet_format.dart';
import 'package:smart_pet_care/common/widgets/app_bar.dart';
import 'package:smart_pet_care/common/widgets/app_shadow.dart';
import 'package:smart_pet_care/common/widgets/app_textfields.dart';
import 'package:smart_pet_care/common/widgets/button_widgets.dart';
import 'package:smart_pet_care/pages/pets/controller/pet_form_controller.dart';
import 'package:smart_pet_care/pages/pets/provider/pet_form_notifier.dart';
import 'package:smart_pet_care/pages/pets/provider/pets_state.dart';
import 'package:smart_pet_care/pages/pets/view/widgets/pet_widgets.dart';
import 'package:smart_pet_care/pages/reminders/view/widgets/reminder_widgets.dart';

// add & edit pet , route argument : the PetItem to edit (none = add)
// pops PetFormResult.saved / deleted so the page below reloads
class PetForm extends ConsumerStatefulWidget {
  const PetForm({super.key});

  @override
  ConsumerState<PetForm> createState() => _PetFormState();
}

class _PetFormState extends ConsumerState<PetForm> {
  late PetFormController _controller;
  final _name = TextEditingController();
  final _breed = TextEditingController();
  final _weight = TextEditingController();
  bool _started = false;
  // Save was tapped -> the empty required fields show their red message
  bool _showErrors = false;

  @override
  void initState() {
    _controller = PetFormController();
    super.initState();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_started) return;
    _started = true;

    var args = ModalRoute.of(context)?.settings.arguments;
    PetItem? pet = args is PetItem ? args : null;
    final start = PetFormState.from(pet);
    // edit : the text fields start with the saved values
    _name.text = start.name;
    _breed.text = start.breed;
    _weight.text = start.weight;
    // a provider cannot be changed while the widget tree is building , so wait for the first frame
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(petFormProvider.notifier).init(pet);
    });
  }

  @override
  void dispose() {
    for (var c in [_name, _breed, _weight]) {
      c.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(petFormProvider);
    final notifier = ref.read(petFormProvider.notifier);

    return Scaffold(
      backgroundColor: AppColors.primarySecondaryBackground,
      appBar: buildAppBar(title: state.isEditing ? tr.editPet : tr.addPet),
      body: SafeArea(
        child: Stack(
          children: [
            ListView(
              padding: EdgeInsets.only(bottom: 32.h),
              children: [
                SizedBox(height: 20.h),
                _photo(state),
                formLabel(tr.name),
                formTextField(
                  controller: _name,
                  icon: Icons.pets,
                  hintText: tr.petNameHint,
                  maxLength: 100,
                  onChanged: notifier.onNameChange,
                  errorText: _showErrors && state.name.trim().isEmpty
                      ? tr.petNameEmpty
                      : null,
                ),
                formLabel(tr.species),
                chipWrap([
                  for (var species in petSpecies)
                    selectChip(
                      label: speciesLabel(species),
                      icon: speciesIcon(species),
                      selected: state.species == species,
                      onTap: () => notifier.onSpeciesChange(species),
                    ),
                ]),
                formLabel(tr.breedOptional),
                formTextField(
                  controller: _breed,
                  icon: Icons.label_outline,
                  hintText: tr.breedHint,
                  maxLength: 100,
                  onChanged: notifier.onBreedChange,
                ),
                formLabel(tr.gender),
                chipWrap([
                  for (var gender in petGenders)
                    selectChip(
                      label: genderLabel(gender),
                      icon: genderIcon(gender),
                      selected: state.gender == gender,
                      onTap: () => notifier.onGenderChange(gender),
                    ),
                ]),
                formLabel(tr.birthday),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 20.w),
                  child: pickerField(
                    icon: Icons.cake_outlined,
                    text: state.dob == null
                        ? tr.notSet
                        : "${formatFullDate(state.dob!)} · ${PetItem(dob: formatApiDate(state.dob!)).ageText}",
                    onTap: () => _pickDob(state, notifier),
                  ),
                ),
                formLabel(tr.weight),
                Container(
                  margin: EdgeInsets.symmetric(horizontal: 20.w),
                  decoration: appBoxDecorationTextField(),
                  child: TextField(
                    controller: _weight,
                    onChanged: notifier.onWeightChange,
                    keyboardType: const TextInputType.numberWithOptions(
                      decimal: true,
                    ),
                    inputFormatters: [
                      FilteringTextInputFormatter.allow(RegExp(r'[0-9.,]')),
                      LengthLimitingTextInputFormatter(6),
                    ],
                    style: TextStyle(color: AppColors.primaryText),
                    decoration: InputDecoration(
                      hintText: tr.weightHint,
                      suffixText: "kg",
                      prefixIcon: Icon(
                        Icons.monitor_weight_outlined,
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
                if (_showErrors && state.weight.trim().isEmpty)
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 24.w),
                    child: fieldErrorText(tr.petWeightEmpty),
                  ),
                SizedBox(height: 32.h),
                Center(
                  child: appButton(
                    buttonName: state.isEditing ? tr.saveChanges : tr.addPet,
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
                        tr.deletePet,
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

  // big round photo with a camera badge , tap to change
  Widget _photo(PetFormState state) {
    return Center(
      child: GestureDetector(
        onTap: state.isSaving ? null : () => _controller.changePhoto(ref),
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            petPhoto(
              url: state.photoUrl,
              file: state.newPhoto,
              species: state.species,
              size: 96,
            ),
            Positioned(
              right: -2.w,
              bottom: -2.w,
              child: Container(
                padding: EdgeInsets.all(6.w),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: AppColors.primaryElement,
                  border: Border.all(
                    color: AppColors.primarySecondaryBackground,
                    width: 2,
                  ),
                ),
                child: Icon(
                  Icons.photo_camera,
                  size: 16.sp,
                  color: AppColors.primaryElementText,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _pickDob(PetFormState state, PetFormNotifier notifier) async {
    DateTime today = dateOnly(DateTime.now());
    DateTime? date = await showDateCalendar(
      context,
      initial: state.dob ?? DateTime(today.year - 1, today.month, today.day),
      firstDate: DateTime(today.year - 40),
      lastDate: today,
    );
    if (date != null) notifier.onDobChange(date);
  }
}
