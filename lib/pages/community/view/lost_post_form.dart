import 'package:flutter/material.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:latlong2/latlong.dart';
import 'package:smart_pet_care/common/models/entities.dart';
import 'package:smart_pet_care/common/utils/app_colors.dart';
import 'package:smart_pet_care/common/utils/app_locale.dart';
import 'package:smart_pet_care/common/utils/community_format.dart';
import 'package:smart_pet_care/common/utils/date_format.dart';
import 'package:smart_pet_care/common/widgets/app_bar.dart';
import 'package:smart_pet_care/common/widgets/popup_messages.dart';
import 'package:smart_pet_care/pages/community/repo/community_repo.dart';
import 'package:smart_pet_care/pages/community/view/location_picker.dart';
import 'package:smart_pet_care/pages/community/view/widgets/community_widgets.dart';
import 'package:smart_pet_care/pages/marketplace/view/widgets/marketplace_widgets.dart';
import 'package:smart_pet_care/pages/reminders/view/widgets/reminder_widgets.dart'
    show showDateCalendar, showTimeWheel, pickerField;

const int _maxPhotos = 5;

// Report a lost pet (new) and Edit (pass a LostPost) , pops with the saved LostPost
class LostPostFormPage extends StatefulWidget {
  const LostPostFormPage({super.key});

  @override
  State<LostPostFormPage> createState() => _LostPostFormPageState();
}

class _LostPostFormPageState extends State<LostPostFormPage> {
  final _formKey = GlobalKey<FormState>();
  final _name = TextEditingController();
  final _breed = TextEditingController();
  final _colour = TextEditingController();
  final _features = TextEditingController();
  final _place = TextEditingController();

  LostPost? _editing;
  bool _initialised = false;
  List<FormPhoto> _photos = [];
  String? _species;
  LatLng? _point;
  DateTime _seenAt = DateTime.now();
  bool _saving = false;
  bool _dirty = false;
  bool _showErrors = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_initialised) return;
    _initialised = true;
    var args = ModalRoute.of(context)?.settings.arguments;
    if (args is LostPost) {
      _editing = args;
      _name.text = args.petName ?? "";
      _breed.text = args.breed ?? "";
      _colour.text = args.colour;
      _features.text = args.specialFeatures ?? "";
      _place.text = args.lastSeenPlace ?? "";
      _photos = args.photos.map((p) => FormPhoto.server(p)).toList();
      _species = args.species;
      _point = args.point;
      _seenAt = args.lastSeenAt;
    }
    for (var c in [_name, _breed, _colour, _features, _place]) {
      c.addListener(() => _dirty = true);
    }
  }

  @override
  void dispose() {
    for (var c in [_name, _breed, _colour, _features, _place]) {
      c.dispose();
    }
    super.dispose();
  }

  Future<void> _addPhotos() async {
    var picked = await pickFormPhotos(
      context,
      remaining: _maxPhotos - _photos.length,
    );
    if (picked.isEmpty || !mounted) return;
    setState(() {
      _photos = [..._photos, ...picked];
      _dirty = true;
    });
  }

  Future<void> _pickPoint() async {
    var point = await pickLocation(
      context,
      LocationPickerArgs(
        initial: _point,
        title: "Where was it last seen?",
        hint: "Move the map to put the pin where your pet was last seen",
        confirmText: "Set last-seen spot",
      ),
    );
    if (point != null && mounted) {
      setState(() {
        _point = point;
        _dirty = true;
      });
    }
  }

  Future<void> _pickDate() async {
    var now = DateTime.now();
    // the same calendar as the reminder form , up to today
    var date = await showDateCalendar(
      context,
      initial: _seenAt.isAfter(now) ? now : _seenAt,
      firstDate: now.subtract(const Duration(days: 365)),
      lastDate: now,
    );
    if (date == null || !mounted) return;
    setState(() {
      _seenAt = DateTime(
        date.year,
        date.month,
        date.day,
        _seenAt.hour,
        _seenAt.minute,
      );
      if (_seenAt.isAfter(now)) _seenAt = now;
      _dirty = true;
    });
  }

  Future<void> _pickTime() async {
    // the same scroll wheel as the reminder form
    var time = await showTimeWheel(
      context,
      initial: _seenAt,
      title: "Last seen time",
    );
    if (time == null || !mounted) return;
    var picked = DateTime(
      _seenAt.year,
      _seenAt.month,
      _seenAt.day,
      time.hour,
      time.minute,
    );
    if (picked.isAfter(DateTime.now())) {
      toastInfo(msg: "The last seen time can't be in the future");
      return;
    }
    setState(() {
      _seenAt = picked;
      _dirty = true;
    });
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
      // uploaded once , a retry after a later error does not upload again
      setState(() => _photos = paths.map((p) => FormPhoto.server(p)).toList());

      var input = LostPostInput(
        species: _species!,
        petName: _name.text.trim(),
        breed: _breed.text.trim(),
        colour: _colour.text.trim(),
        specialFeatures: _features.text.trim(),
        point: _point!,
        lastSeenPlace: _place.text.trim(),
        lastSeenAt: _seenAt,
        photos: paths,
      );
      var saved = _editing == null
          ? await CommunityRepo.createLost(input)
          : await CommunityRepo.updateLost(_editing!.id, input);
      toastInfo(
        msg: _editing == null
            ? "Posted. We hope ${saved.title} comes home soon!"
            : "Post updated",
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
        appBar: buildAppBar(title: isEdit ? "Edit post" : "Report a lost pet"),
        body: Form(
          key: _formKey,
          // not a ListView : it drops off-screen fields , so they would skip validation
          child: SingleChildScrollView(
            padding: EdgeInsets.fromLTRB(16.w, 16.h, 16.w, 24.h),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                formLabel("Photos", trailing: "${_photos.length}/$_maxPhotos"),
                Text(
                  "Clear photos help people recognise your pet. Tap a photo to make it the cover.",
                  style: TextStyle(
                    fontSize: 12.sp,
                    color: AppColors.primarySecondaryElementText,
                  ),
                ),
                SizedBox(height: 10.h),
                FormPhotoGrid(
                  photos: _photos,
                  max: _maxPhotos,
                  enabled: !_saving,
                  onAdd: _addPhotos,
                  onRemove: (i) => setState(() {
                    _photos.removeAt(i);
                    _dirty = true;
                  }),
                  onMakeCover: (i) {
                    if (i == 0) return;
                    setState(() {
                      _photos.insert(0, _photos.removeAt(i));
                      _dirty = true;
                    });
                  },
                ),
                if (_showErrors && _photos.isEmpty)
                  formError("Please add at least 1 photo"),
                SizedBox(height: 20.h),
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
                        onTap: () => setState(() {
                          _species = s;
                          _dirty = true;
                        }),
                      ),
                  ],
                ),
                if (_showErrors && _species == null)
                  formError("Please choose the species"),
                SizedBox(height: 20.h),
                formLabel("Pet's name"),
                TextFormField(
                  controller: _name,
                  maxLength: 60,
                  textCapitalization: TextCapitalization.words,
                  decoration: formDecoration("e.g. Mochi"),
                  validator: (v) => (v ?? "").trim().isEmpty
                      ? "Please enter your pet's name"
                      : null,
                ),
                SizedBox(height: 8.h),
                formLabel("Breed", trailing: "Optional"),
                TextFormField(
                  controller: _breed,
                  maxLength: 80,
                  textCapitalization: TextCapitalization.words,
                  decoration: formDecoration("e.g. Golden Retriever, mixed"),
                ),
                SizedBox(height: 8.h),
                formLabel("Colour"),
                TextFormField(
                  controller: _colour,
                  maxLength: 80,
                  textCapitalization: TextCapitalization.sentences,
                  decoration: formDecoration("e.g. Grey tabby with white paws"),
                  validator: (v) => (v ?? "").trim().length < 2
                      ? "Please describe the colour"
                      : null,
                ),
                SizedBox(height: 8.h),
                formLabel("Special features", trailing: "Optional"),
                TextFormField(
                  controller: _features,
                  maxLength: 500,
                  minLines: 2,
                  maxLines: 5,
                  textCapitalization: TextCapitalization.sentences,
                  decoration: formDecoration(
                    "e.g. Red collar, scar on the left ear, very shy",
                  ),
                ),
                SizedBox(height: 12.h),
                formLabel("Last seen"),
                _pointPicker(),
                if (_showErrors && _point == null)
                  formError("Please pin where your pet was last seen"),
                SizedBox(height: 10.h),
                TextFormField(
                  controller: _place,
                  maxLength: 150,
                  textCapitalization: TextCapitalization.sentences,
                  decoration: formDecoration(
                    "Landmark (optional), e.g. near the playground at Taman Tasik",
                    icon: Icons.signpost_outlined,
                  ),
                ),
                SizedBox(height: 4.h),
                Row(
                  children: [
                    Expanded(
                      flex: 3,
                      child: pickerField(
                        icon: Icons.calendar_today_outlined,
                        text: formatFullDate(_seenAt),
                        onTap: _saving ? () {} : _pickDate,
                      ),
                    ),
                    SizedBox(width: 10.w),
                    Expanded(
                      flex: 2,
                      child: pickerField(
                        icon: Icons.access_time,
                        text: formatTime(_seenAt),
                        onTap: _saving ? () {} : _pickTime,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 10.h),
                Text(
                  "Posts that aren't marked as reunited are deleted automatically after 60 days.",
                  style: TextStyle(
                    fontSize: 12.sp,
                    color: AppColors.primarySecondaryElementText,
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

  Widget _pointPicker() {
    if (_point == null) {
      return InkWell(
        onTap: _saving ? null : _pickPoint,
        borderRadius: BorderRadius.circular(14.r),
        child: Container(
          height: 110.h,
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
                size: 30.sp,
              ),
              SizedBox(height: 6.h),
              Text(
                "Pin the spot on the map",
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
        // a new key moves the small map when the pin changes
        KeyedSubtree(
          key: ValueKey(_point),
          child: staticMap(_point!, height: 140.h, onTap: _pickPoint),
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
