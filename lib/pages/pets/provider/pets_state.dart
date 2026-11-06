import 'dart:io';

import 'package:smart_pet_care/common/models/entities.dart';

// My pets list (also the pet picker on the QR page)
class PetsListState {
  final bool isLoading;
  final String? errorMsg;
  final List<PetItem> pets;

  PetsListState({this.isLoading = true, this.errorMsg, this.pets = const []});
}

// one pet + its vaccination records
class PetDetailState {
  final bool isLoading;
  final String? errorMsg;
  final PetItem? pet;
  final List<VaccinationItem> vaccinations;

  PetDetailState({
    this.isLoading = true,
    this.errorMsg,
    this.pet,
    this.vaccinations = const [],
  });
}

class PetFormState {
  // set when editing , null when adding
  final PetItem? editing;
  final String name;
  final String species;
  final String breed;
  final String gender;
  final DateTime? dob;
  // as typed , exp : "4.5"
  final String weight;
  // picked , not uploaded yet
  final File? newPhoto;
  // "Remove photo" was tapped
  final bool removePhoto;
  final bool isSaving;

  PetFormState({
    this.editing,
    this.name = "",
    this.species = "dog",
    this.breed = "",
    this.gender = "unknown",
    this.dob,
    this.weight = "",
    this.newPhoto,
    this.removePhoto = false,
    this.isSaving = false,
  });

  factory PetFormState.from(PetItem? pet) {
    if (pet == null) return PetFormState();
    double? weight = pet.weight_kg;
    return PetFormState(
      editing: pet,
      name: pet.name ?? "",
      species: pet.species ?? "other",
      breed: pet.breed ?? "",
      gender: pet.gender,
      dob: pet.dobDate,
      weight: weight == null
          ? ""
          : weight.toString().replaceFirst(RegExp(r'\.0$'), ''),
    );
  }

  bool get isEditing => editing != null;

  // the photo shown on the form
  String? get photoUrl => removePhoto ? null : editing?.photo_url;

  // clearDob : back to no birthday , clearPhoto : back to no new photo
  PetFormState copyWith({
    String? name,
    String? species,
    String? breed,
    String? gender,
    DateTime? dob,
    bool clearDob = false,
    String? weight,
    File? newPhoto,
    bool clearPhoto = false,
    bool? removePhoto,
    bool? isSaving,
  }) {
    return PetFormState(
      editing: editing,
      name: name ?? this.name,
      species: species ?? this.species,
      breed: breed ?? this.breed,
      gender: gender ?? this.gender,
      dob: clearDob ? null : dob ?? this.dob,
      weight: weight ?? this.weight,
      newPhoto: clearPhoto ? null : newPhoto ?? this.newPhoto,
      removePhoto: removePhoto ?? this.removePhoto,
      isSaving: isSaving ?? this.isSaving,
    );
  }
}

class VaccinationFormState {
  final int petId;
  // set when editing , null when adding
  final VaccinationItem? editing;
  final String vaccine;
  final DateTime dateGiven;
  final DateTime? nextDue;
  final String notes;
  // a one-off reminder on the next due date
  final bool remind;
  final bool isSaving;

  VaccinationFormState({
    required this.petId,
    this.editing,
    this.vaccine = "",
    required this.dateGiven,
    this.nextDue,
    this.notes = "",
    this.remind = true,
    this.isSaving = false,
  });

  bool get isEditing => editing != null;

  // a reminder only makes sense for a next due date that has not passed
  bool get canRemind {
    DateTime? due = nextDue;
    if (due == null) return false;
    DateTime now = DateTime.now();
    return !due.isBefore(DateTime(now.year, now.month, now.day));
  }

  VaccinationFormState copyWith({
    String? vaccine,
    DateTime? dateGiven,
    DateTime? nextDue,
    bool clearNextDue = false,
    String? notes,
    bool? remind,
    bool? isSaving,
  }) {
    return VaccinationFormState(
      petId: petId,
      editing: editing,
      vaccine: vaccine ?? this.vaccine,
      dateGiven: dateGiven ?? this.dateGiven,
      nextDue: clearNextDue ? null : nextDue ?? this.nextDue,
      notes: notes ?? this.notes,
      remind: remind ?? this.remind,
      isSaving: isSaving ?? this.isSaving,
    );
  }
}
