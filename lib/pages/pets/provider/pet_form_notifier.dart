import 'dart:io';

import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:smart_pet_care/common/models/entities.dart';
import 'package:smart_pet_care/common/utils/app_locale.dart';
import 'package:smart_pet_care/common/utils/date_format.dart';
import 'package:smart_pet_care/pages/pets/provider/pets_state.dart';
part 'pet_form_notifier.g.dart';

// add & edit pet
@riverpod
class PetFormNotifier extends _$PetFormNotifier {
  @override
  PetFormState build() {
    return PetFormState();
  }

  // edit : fill the form from the pet
  void init(PetItem? pet) {
    state = PetFormState.from(pet);
  }

  void onNameChange(String value) => state = state.copyWith(name: value);

  void onSpeciesChange(String value) => state = state.copyWith(species: value);

  void onBreedChange(String value) => state = state.copyWith(breed: value);

  void onGenderChange(String value) => state = state.copyWith(gender: value);

  void onDobChange(DateTime? value) {
    state = state.copyWith(dob: value, clearDob: value == null);
  }

  void onWeightChange(String value) => state = state.copyWith(weight: value);

  void onPhotoPicked(File file) {
    state = state.copyWith(newPhoto: file, removePhoto: false);
  }

  void onRemovePhoto() {
    state = state.copyWith(clearPhoto: true, removePhoto: true);
  }

  void setSaving(bool value) => state = state.copyWith(isSaving: value);

  // "4,5" (some keyboards) -> 4.5 , null when empty
  double? get _weight {
    String text = state.weight.trim().replaceAll(",", ".");
    return text.isEmpty ? null : double.tryParse(text);
  }

  // null when ok , else the message to show
  String? validate() {
    // the empty fields show their own red message
    if (state.name.trim().isEmpty || state.weight.trim().isEmpty) {
      return tr.fillMissingDetails;
    }
    if (state.dob == null) return tr.petBirthdayEmpty;
    double? weight = _weight;
    if (weight == null || weight <= 0 || weight > 500) {
      return tr.petWeightInvalid;
    }
    return null;
  }

  // body of POST / PUT /pets (photo_url is added by the controller after uploading)
  Map<String, dynamic> body() {
    String breed = state.breed.trim();
    return {
      "name": state.name.trim(),
      "species": state.species,
      "breed": breed.isEmpty ? null : breed,
      "gender": state.gender,
      "dob": state.dob == null ? null : formatApiDate(state.dob!),
      "weight_kg": _weight,
    };
  }
}
