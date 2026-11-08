import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:latlong2/latlong.dart';
import 'package:smart_pet_care/common/models/entities.dart';
import 'package:smart_pet_care/common/utils/app_colors.dart';
import 'package:smart_pet_care/common/utils/app_locale.dart';
import 'package:smart_pet_care/common/utils/community_format.dart';
import 'package:smart_pet_care/common/widgets/app_bar.dart';
import 'package:smart_pet_care/common/widgets/popup_messages.dart';
import 'package:smart_pet_care/pages/community/repo/community_repo.dart';
import 'package:smart_pet_care/pages/community/view/location_picker.dart';
import 'package:smart_pet_care/pages/community/view/widgets/community_widgets.dart';
import 'package:smart_pet_care/pages/marketplace/view/widgets/marketplace_widgets.dart';

const int _maxPhotos = 5;

// Post an animal for adoption (new) and Edit (pass an AdoptionAnimal) , pops with the saved AdoptionAnimal
class AdoptionFormPage extends StatefulWidget {
  const AdoptionFormPage({super.key});

  @override
  State<AdoptionFormPage> createState() => _AdoptionFormPageState();
}

class _AdoptionFormPageState extends State<AdoptionFormPage> {
  final _formKey = GlobalKey<FormState>();
  final _name = TextEditingController();
  final _breed = TextEditingController();
  final _age = TextEditingController();
  final _health = TextEditingController();
  final _care = TextEditingController();
  final _area = TextEditingController();

  AdoptionAnimal? _editing;
  bool _initialised = false;
  List<FormPhoto> _photos = [];
  String? _species;
  String _gender = "unknown";
  // the age box is in years or months
  bool _ageInYears = true;
  bool _vaccinated = false;
  bool _neutered = false;
  final Set<String> _temperament = {};
  LatLng? _point;
  bool _saving = false;
  bool _dirty = false;
  bool _showErrors = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_initialised) return;
    _initialised = true;
    var args = ModalRoute.of(context)?.settings.arguments;
    if (args is AdoptionAnimal) {
      _editing = args;
      _name.text = args.name;
      _breed.text = args.breed ?? "";
      // whole years stay in years , anything else in months
      _ageInYears = args.ageMonths >= 12 && args.ageMonths % 12 == 0;
      _age.text = _ageInYears ? "${args.ageMonths ~/ 12}" : "${args.ageMonths}";
      _health.text = args.healthNotes ?? "";
      _care.text = args.careNeeds ?? "";
      _area.text = args.area;
      _photos = args.photos.map((p) => FormPhoto.server(p)).toList();
      _species = args.species;
      _gender = args.gender;
      _vaccinated = args.vaccinated;
      _neutered = args.neutered;
      _temperament.addAll(args.temperament);
      _point = args.point;
    }
    for (var c in [_name, _breed, _age, _health, _care, _area]) {
      c.addListener(() => _dirty = true);
    }
  }

  @override
  void dispose() {
    for (var c in [_name, _breed, _age, _health, _care, _area]) {
      c.dispose();
    }
    super.dispose();
  }

  void _change(VoidCallback fn) => setState(() {
    fn();
    _dirty = true;
  });

  Future<void> _addPhotos() async {
    var picked = await pickFormPhotos(
      context,
      remaining: _maxPhotos - _photos.length,
    );
    if (picked.isEmpty || !mounted) return;
    _change(() => _photos = [..._photos, ...picked]);
  }

  Future<void> _pickPoint() async {
    var point = await pickLocation(
      context,
      LocationPickerArgs(
        initial: _point,
        title: "Where is the animal?",
        hint: "Put the pin near where the animal is. Others only see the area.",
        confirmText: "Set location",
        pinColor: AppColors.primaryElement,
      ),
    );
    if (point != null && mounted) _change(() => _point = point);
  }

  int? get _ageMonths {
    int? n = int.tryParse(_age.text.trim());
    if (n == null) return null;
    return _ageInYears ? n * 12 : n;
  }

  Future<void> _save() async {
    FocusScope.of(context).unfocus();
    setState(() => _showErrors = true);
    bool fieldsOk = _formKey.currentState!.validate();
    if (!fieldsOk || _photos.isEmpty || _species == null || _point == null) {
      toastInfo(msg: tr.fillMissingDetails);
      return;
    }

    setState(() => _saving = true);
    try {
      var paths = await uploadFormPhotos(_photos, CommunityRepo.uploadPhotos);
      setState(() => _photos = paths.map((p) => FormPhoto.server(p)).toList());

      var input = AdoptionInput(
        name: _name.text.trim(),
        species: _species!,
        breed: _breed.text.trim(),
        gender: _gender,
        ageMonths: _ageMonths!,
        vaccinated: _vaccinated,
        neutered: _neutered,
        healthNotes: _health.text.trim(),
        // keep the chip order
        temperament: temperamentTags.where(_temperament.contains).toList(),
        careNeeds: _care.text.trim(),
        point: _point!,
        area: _area.text.trim(),
        photos: paths,
      );
      var saved = _editing == null
          ? await CommunityRepo.createAdoption(input)
          : await CommunityRepo.updateAdoption(_editing!.id, input);
      toastInfo(
        msg: _editing == null
            ? "${saved.name} is now listed for adoption"
            : "Listing updated",
      );
      _dirty = false;
      if (mounted) Navigator.of(context).pop(saved);
    } catch (e) {
      toastInfo(msg: communityErrorMessage(e));
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  Future<bool> _confirmLeave() async {
    if (_saving) return false;
    if (!_dirty) return true;
    return confirmDialog(
      context,
      title: "Discard changes?",
      message: "What you entered will be lost.",
      confirmText: "Discard",
    );
  }

  @override
  Widget build(BuildContext context) {
    bool isEdit = _editing != null;
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) async {
        if (didPop) return;
        if (await _confirmLeave() && context.mounted) {
          Navigator.of(context).pop();
        }
      },
      child: Scaffold(
        backgroundColor: AppColors.primaryBackground,
        appBar: buildAppBar(
          title: isEdit ? "Edit listing" : "Post for adoption",
        ),
        body: Form(
          key: _formKey,
          // not a ListView : it drops off-screen fields , so they would skip validation
          child: SingleChildScrollView(
            padding: EdgeInsets.fromLTRB(16.w, 16.h, 16.w, 24.h),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                formLabel("Photos", trailing: "${_photos.length}/$_maxPhotos"),
                FormPhotoGrid(
                  photos: _photos,
                  max: _maxPhotos,
                  enabled: !_saving,
                  onAdd: _addPhotos,
                  onRemove: (i) => _change(() => _photos.removeAt(i)),
                  onMakeCover: (i) {
                    if (i == 0) return;
                    _change(() => _photos.insert(0, _photos.removeAt(i)));
                  },
                ),
                if (_showErrors && _photos.isEmpty)
                  formError("Please add at least 1 photo"),
                SizedBox(height: 20.h),
                formLabel("Name"),
                TextFormField(
                  controller: _name,
                  maxLength: 60,
                  textCapitalization: TextCapitalization.words,
                  decoration: formDecoration("Give it a name, e.g. Biscuit"),
                  validator: (v) =>
                      (v ?? "").trim().isEmpty ? "Please enter a name" : null,
                ),
                SizedBox(height: 8.h),
                formLabel("Species"),
                Wrap(
                  spacing: 8.w,
                  runSpacing: 8.h,
                  children: [
                    for (var s in communitySpecies)
                      formChoiceChip(
                        label: communitySpeciesLabel(s),
                        icon: communitySpeciesIcon(s),
                        selected: _species == s,
                        onTap: () => _change(() => _species = s),
                      ),
                  ],
                ),
                if (_showErrors && _species == null)
                  formError("Please choose the species"),
                SizedBox(height: 20.h),
                formLabel("Breed", trailing: "Optional"),
                TextFormField(
                  controller: _breed,
                  maxLength: 80,
                  textCapitalization: TextCapitalization.words,
                  decoration: formDecoration("e.g. Mixed breed"),
                ),
                SizedBox(height: 8.h),
                formLabel("Gender"),
                SegmentedButton<String>(
                  showSelectedIcon: false,
                  segments: [
                    for (var g in communityGenders)
                      ButtonSegment(
                        value: g,
                        label: Text(communityGenderLabel(g)),
                        icon: Icon(communityGenderIcon(g)),
                      ),
                  ],
                  selected: {_gender},
                  onSelectionChanged: (s) => _change(() => _gender = s.first),
                  style: SegmentedButton.styleFrom(
                    selectedBackgroundColor: AppColors.primaryElement
                        .withValues(alpha: 0.15),
                    selectedForegroundColor: AppColors.primaryElement,
                  ),
                ),
                SizedBox(height: 20.h),
                formLabel("Estimated age"),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: TextFormField(
                        controller: _age,
                        keyboardType: TextInputType.number,
                        inputFormatters: [
                          FilteringTextInputFormatter.digitsOnly,
                          LengthLimitingTextInputFormatter(3),
                        ],
                        decoration: formDecoration("e.g. 2"),
                        validator: (_) {
                          int? months = _ageMonths;
                          if (months == null) return "Please enter the age";
                          if (months > 360) return "That's older than 30 years";
                          return null;
                        },
                      ),
                    ),
                    SizedBox(width: 10.w),
                    Padding(
                      padding: EdgeInsets.only(top: 4.h),
                      child: SegmentedButton<bool>(
                        showSelectedIcon: false,
                        segments: const [
                          ButtonSegment(value: false, label: Text("Months")),
                          ButtonSegment(value: true, label: Text("Years")),
                        ],
                        selected: {_ageInYears},
                        onSelectionChanged: (s) =>
                            _change(() => _ageInYears = s.first),
                        style: SegmentedButton.styleFrom(
                          selectedBackgroundColor: AppColors.primaryElement
                              .withValues(alpha: 0.15),
                          selectedForegroundColor: AppColors.primaryElement,
                        ),
                      ),
                    ),
                  ],
                ),
                Padding(
                  padding: EdgeInsets.only(top: 6.h),
                  child: Text(
                    "A guess is fine. Strays rarely have a known birthday.",
                    style: TextStyle(
                      fontSize: 12.sp,
                      color: AppColors.primarySecondaryElementText,
                    ),
                  ),
                ),
                SizedBox(height: 20.h),
                formLabel("Health"),
                _switchTile(
                  "Vaccinated",
                  Icons.vaccines_outlined,
                  _vaccinated,
                  (v) => _change(() => _vaccinated = v),
                ),
                _switchTile(
                  "Neutered / spayed",
                  Icons.health_and_safety_outlined,
                  _neutered,
                  (v) => _change(() => _neutered = v),
                ),
                SizedBox(height: 8.h),
                TextFormField(
                  controller: _health,
                  maxLength: 1000,
                  minLines: 2,
                  maxLines: 5,
                  textCapitalization: TextCapitalization.sentences,
                  decoration: formDecoration(
                    "Health notes (optional), e.g. dewormed, mild skin allergy",
                  ),
                ),
                SizedBox(height: 12.h),
                formLabel("Temperament", trailing: "Pick any"),
                Wrap(
                  spacing: 8.w,
                  runSpacing: 8.h,
                  children: [
                    for (var t in temperamentTags)
                      formChoiceChip(
                        label: temperamentLabel(t),
                        selected: _temperament.contains(t),
                        onTap: () => _change(() {
                          if (!_temperament.remove(t)) _temperament.add(t);
                        }),
                      ),
                  ],
                ),
                SizedBox(height: 20.h),
                formLabel("Care needs", trailing: "Optional"),
                TextFormField(
                  controller: _care,
                  maxLength: 1000,
                  minLines: 2,
                  maxLines: 5,
                  textCapitalization: TextCapitalization.sentences,
                  decoration: formDecoration(
                    "e.g. Kitten food 4 times a day, needs to stay indoors",
                  ),
                ),
                SizedBox(height: 12.h),
                formLabel("Location"),
                _pointPicker(),
                if (_showErrors && _point == null)
                  formError("Please pin the location on the map"),
                SizedBox(height: 10.h),
                TextFormField(
                  controller: _area,
                  maxLength: 150,
                  textCapitalization: TextCapitalization.words,
                  decoration: formDecoration(
                    "Area shown to others (optional), e.g. Bangsar, Kuala Lumpur",
                    icon: Icons.location_city_outlined,
                  ),
                ),
                SizedBox(height: 20.h),
                formSubmitButton(
                  text: isEdit ? "Save changes" : "Post",
                  busy: _saving,
                  onPressed: _save,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _switchTile(
    String label,
    IconData icon,
    bool value,
    ValueChanged<bool> onChanged,
  ) {
    // the tile paints its ink on the nearest Material , so the grey goes on a Material
    return Padding(
      padding: EdgeInsets.only(bottom: 8.h),
      child: Material(
        color: AppColors.primarySecondaryBackground,
        borderRadius: BorderRadius.circular(12.r),
        child: SwitchListTile(
          value: value,
          onChanged: _saving ? null : onChanged,
          secondary: Icon(icon, color: AppColors.primaryElement),
          title: Text(label, style: TextStyle(fontSize: 15.sp)),
          activeThumbColor: AppColors.primaryElement,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12.r),
          ),
        ),
      ),
    );
  }

  Widget _pointPicker() {
    if (_point == null) {
      return InkWell(
        onTap: _saving ? null : _pickPoint,
        borderRadius: BorderRadius.circular(14.r),
        child: Container(
          height: 100.h,
          decoration: BoxDecoration(
            color: AppColors.primaryElement.withValues(alpha: 0.06),
            borderRadius: BorderRadius.circular(14.r),
            border: Border.all(
              color: AppColors.primaryElement.withValues(alpha: 0.4),
            ),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.add_location_alt_outlined,
                color: AppColors.primaryElement,
                size: 28.sp,
              ),
              SizedBox(height: 6.h),
              Text(
                "Pin the location on the map",
                style: TextStyle(
                  color: AppColors.primaryElement,
                  fontWeight: FontWeight.w600,
                  fontSize: 14.sp,
                ),
              ),
            ],
          ),
        ),
      );
    }
    return Stack(
      children: [
        KeyedSubtree(
          key: ValueKey(_point),
          child: staticMap(
            _point!,
            height: 130.h,
            color: AppColors.primaryElement,
            onTap: _pickPoint,
          ),
        ),
        Positioned(
          right: 8.w,
          bottom: 8.h,
          child: FilledButton.tonalIcon(
            onPressed: _saving ? null : _pickPoint,
            icon: const Icon(Icons.edit_location_alt_outlined, size: 18),
            label: const Text("Change"),
          ),
        ),
      ],
    );
  }
}
