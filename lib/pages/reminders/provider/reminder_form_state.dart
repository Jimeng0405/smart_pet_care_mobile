import 'package:smart_pet_care/common/models/entities.dart';

class ReminderFormState {
  // set when editing , null when adding
  final ReminderItem? editing;
  final bool isLoadingPets;
  final List<PetItem> pets;
  // add : one or more pets , edit : exactly one
  final Set<int> petIds;
  final String type;
  final String title;
  final String portion;
  final String dose;
  final String location;
  final String notes;
  // first due date + time
  final DateTime startAt;
  // none , daily , weekly , monthly , interval
  final String repeat;
  // weekly : 0 = Sun ... 6 = Sat
  final Set<int> repeatDays;
  final int repeatEvery;
  final DateTime? endDate;
  final bool isSaving;

  ReminderFormState({
    this.editing,
    this.isLoadingPets = true,
    this.pets = const [],
    this.petIds = const {},
    this.type = "feeding",
    this.title = "",
    this.portion = "",
    this.dose = "",
    this.location = "",
    this.notes = "",
    required this.startAt,
    this.repeat = "daily",
    this.repeatDays = const {},
    this.repeatEvery = 2,
    this.endDate,
    this.isSaving = false,
  });

  bool get isEditing => editing != null;

  // clearEndDate : back to "no end date"
  ReminderFormState copyWith({
    ReminderItem? editing,
    bool? isLoadingPets,
    List<PetItem>? pets,
    Set<int>? petIds,
    String? type,
    String? title,
    String? portion,
    String? dose,
    String? location,
    String? notes,
    DateTime? startAt,
    String? repeat,
    Set<int>? repeatDays,
    int? repeatEvery,
    DateTime? endDate,
    bool clearEndDate = false,
    bool? isSaving,
  }) {
    return ReminderFormState(
      editing: editing ?? this.editing,
      isLoadingPets: isLoadingPets ?? this.isLoadingPets,
      pets: pets ?? this.pets,
      petIds: petIds ?? this.petIds,
      type: type ?? this.type,
      title: title ?? this.title,
      portion: portion ?? this.portion,
      dose: dose ?? this.dose,
      location: location ?? this.location,
      notes: notes ?? this.notes,
      startAt: startAt ?? this.startAt,
      repeat: repeat ?? this.repeat,
      repeatDays: repeatDays ?? this.repeatDays,
      repeatEvery: repeatEvery ?? this.repeatEvery,
      endDate: clearEndDate ? null : endDate ?? this.endDate,
      isSaving: isSaving ?? this.isSaving,
    );
  }
}
