import 'package:flutter/foundation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:smart_pet_care/common/models/entities.dart';
import 'package:smart_pet_care/common/utils/date_format.dart';
import 'package:smart_pet_care/common/utils/reminder_format.dart';
import 'package:smart_pet_care/pages/reminders/provider/reminder_form_state.dart';
import 'package:smart_pet_care/pages/reminders/repo/reminders_repo.dart';
import 'package:smart_pet_care/common/utils/app_locale.dart';
part 'reminder_form_notifier.g.dart';

@riverpod
class ReminderFormNotifier extends _$ReminderFormNotifier {
  @override
  ReminderFormState build() {
    DateTime now = DateTime.now();
    // the next full hour
    return ReminderFormState(
      startAt: DateTime(now.year, now.month, now.day, now.hour + 1),
    );
  }

  // edit : fill the form from the reminder
  // add : preselect the pet from home , or start filled in (type / title / time)
  Future<void> init({
    ReminderItem? reminder,
    int? petId,
    String? type,
    String? title,
    DateTime? startAt,
  }) async {
    if (reminder != null) {
      state = ReminderFormState(
        editing: reminder,
        petIds: {?reminder.pet_id},
        type: reminder.type ?? "other",
        title: reminder.title ?? "",
        portion: reminder.portion ?? "",
        dose: reminder.dose ?? "",
        location: reminder.location ?? "",
        notes: reminder.notes ?? "",
        startAt: reminder.startAtLocal ?? state.startAt,
        repeat: reminder.repeat,
        repeatDays: reminder.repeat_days.toSet(),
        repeatEvery: reminder.repeat_every ?? 2,
        endDate: reminder.endDate,
      );
    } else {
      state = state.copyWith(
        petIds: petId == null ? null : {petId},
        type: type,
        title: title,
        startAt: startAt,
      );
    }

    try {
      final result = await RemindersRepo.getPets();
      if (!ref.mounted) return;
      List<PetItem> pets = result.data ?? [];
      // only one pet , nothing to choose
      Set<int> petIds = state.petIds.isEmpty && pets.length == 1
          ? {pets.first.id!}
          : state.petIds;
      state = state.copyWith(isLoadingPets: false, pets: pets, petIds: petIds);
    } catch (e) {
      if (!ref.mounted) return;
      if (kDebugMode) {
        print("Load pets failed: $e");
      }
      state = state.copyWith(isLoadingPets: false);
    }
  }

  // add : pick several pets , edit : this reminder belongs to one pet
  void togglePet(int petId) {
    if (state.isEditing) {
      state = state.copyWith(petIds: {petId});
      return;
    }
    Set<int> petIds = {...state.petIds};
    if (!petIds.remove(petId)) petIds.add(petId);
    state = state.copyWith(petIds: petIds);
  }

  // "All pets" : select every pet , or unselect all when they are all selected already
  void toggleAllPets() {
    bool allSelected = state.petIds.length == state.pets.length;
    state = state.copyWith(
      petIds: allSelected ? {} : state.pets.map((p) => p.id!).toSet(),
    );
  }

  void onTypeChange(String type) {
    state = state.copyWith(type: type);
  }

  void onTitleChange(String title) {
    state = state.copyWith(title: title);
  }

  void onPortionChange(String portion) {
    state = state.copyWith(portion: portion);
  }

  void onDoseChange(String dose) {
    state = state.copyWith(dose: dose);
  }

  void onLocationChange(String location) {
    state = state.copyWith(location: location);
  }

  void onNotesChange(String notes) {
    state = state.copyWith(notes: notes);
  }

  // keeps the time
  void onDateChange(DateTime date) {
    // weekly : the first one is the first chosen weekday on or after this date
    DateTime old = state.startAt;
    state = state.copyWith(
      startAt: DateTime(date.year, date.month, date.day, old.hour, old.minute),
    );
  }

  // keeps the date
  void onTimeChange(int hour, int minute) {
    DateTime old = state.startAt;
    state = state.copyWith(
      startAt: DateTime(old.year, old.month, old.day, hour, minute),
    );
  }

  void onRepeatChange(String repeat) {
    Set<int> repeatDays = repeat == "weekly" && state.repeatDays.isEmpty
        ? {serverWeekday(state.startAt)}
        : state.repeatDays;
    state = state.copyWith(
      repeat: repeat,
      repeatDays: repeatDays,
      // a one-off reminder has no end date
      clearEndDate: repeat == "none",
    );
  }

  // the last chosen day can't be removed
  void toggleRepeatDay(int day) {
    Set<int> days = {...state.repeatDays};
    if (days.contains(day)) {
      if (days.length == 1) return;
      days.remove(day);
    } else {
      days.add(day);
    }
    state = state.copyWith(repeatDays: days);
  }

  void onRepeatEveryChange(int days) {
    state = state.copyWith(repeatEvery: days);
  }

  void onEndDateChange(DateTime? endDate) {
    state = state.copyWith(endDate: endDate, clearEndDate: endDate == null);
  }

  void setSaving(bool saving) {
    state = state.copyWith(isSaving: saving);
  }

  // returns what is wrong , or null when the form can be saved
  String? validate() {
    if (state.petIds.isEmpty) return tr.chooseOnePet;
    if (state.title.trim().isEmpty) return tr.fillMissingDetails;
    if (state.repeat == "interval" &&
        (state.repeatEvery < 1 || state.repeatEvery > 365)) {
      return tr.repeatRange;
    }
    if (state.repeat == "none" &&
        !state.isEditing &&
        state.startAt.isBefore(DateTime.now())) {
      return tr.pickFutureTime;
    }
    DateTime? end = state.endDate;
    if (end != null && dateOnly(end).isBefore(dateOnly(state.startAt))) {
      return tr.endBeforeStart;
    }
    return null;
  }

  // the form as the reminder to send to the server
  ReminderItem toReminder() {
    String text(String value) => value.trim();
    String? optional(String value) =>
        value.trim().isEmpty ? null : value.trim();
    DateTime? end = state.endDate;

    return ReminderItem(
      id: state.editing?.id,
      pet_id: state.petIds.isEmpty ? null : state.petIds.first,
      title: text(state.title),
      type: state.type,
      notes: optional(state.notes),
      location: optional(state.location),
      portion: state.type == "feeding" ? optional(state.portion) : null,
      dose: state.type == "medication" ? optional(state.dose) : null,
      start_at: state.startAt.toUtc().toIso8601String(),
      repeat: state.repeat,
      repeat_every: state.repeat == "interval" ? state.repeatEvery : null,
      repeat_days: state.repeat == "weekly" ? state.repeatDays.toList() : [],
      end_date: state.repeat == "none" || end == null
          ? null
          : formatApiDate(end),
    );
  }
}
