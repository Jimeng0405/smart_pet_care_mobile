import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:smart_pet_care/common/models/entities.dart';
import 'package:smart_pet_care/common/utils/app_locale.dart';
import 'package:smart_pet_care/common/utils/date_format.dart';
import 'package:smart_pet_care/pages/pets/provider/pets_state.dart';
import 'package:smart_pet_care/pages/reminders/controller/reminder_actions.dart';
part 'vaccination_form_notifier.g.dart';

// the Add reminder page opens with this time on the next due date
const int vaccinationReminderHour = 7;

// add & edit one vaccination record
@riverpod
class VaccinationFormNotifier extends _$VaccinationFormNotifier {
  @override
  VaccinationFormState build() {
    return VaccinationFormState(petId: 0, dateGiven: dateOnly(DateTime.now()));
  }

  void init({required int petId, VaccinationItem? vaccination}) {
    state = VaccinationFormState(
      petId: petId,
      editing: vaccination,
      vaccine: vaccination?.vaccine ?? "",
      dateGiven: vaccination?.dateGiven ?? dateOnly(DateTime.now()),
      nextDue: vaccination?.nextDue,
      notes: vaccination?.notes ?? "",
      // a new record opens Add reminder by default , editing one would add a second reminder
      remind: vaccination == null,
    );
  }

  void onVaccineChange(String value) => state = state.copyWith(vaccine: value);

  void onDateGivenChange(DateTime value) {
    state = state.copyWith(dateGiven: value);
  }

  void onNextDueChange(DateTime? value) {
    state = state.copyWith(nextDue: value, clearNextDue: value == null);
  }

  void onNotesChange(String value) => state = state.copyWith(notes: value);

  void onRemindChange(bool value) => state = state.copyWith(remind: value);

  void setSaving(bool value) => state = state.copyWith(isSaving: value);

  // null when ok , else the message to show
  String? validate() {
    if (state.vaccine.trim().isEmpty) return tr.fillMissingDetails;
    DateTime? due = state.nextDue;
    if (due != null && !due.isAfter(state.dateGiven)) {
      return tr.nextDueBeforeGiven;
    }
    return null;
  }

  // the Add reminder page after saving : null = don't open it
  ReminderFormArgs? reminderArgs() {
    DateTime? due = state.nextDue;
    if (!state.remind || !state.canRemind || due == null) return null;
    return ReminderFormArgs(
      petId: state.petId,
      type: "vaccination",
      title: state.vaccine.trim(),
      startAt: DateTime(due.year, due.month, due.day, vaccinationReminderHour),
    );
  }

  // body of POST / PUT /pets/:id/vaccinations
  Map<String, dynamic> body() {
    String vaccine = state.vaccine.trim();
    String notes = state.notes.trim();
    DateTime? due = state.nextDue;
    return {
      "vaccine": vaccine,
      "date_given": formatApiDate(state.dateGiven),
      "next_due": due == null ? null : formatApiDate(due),
      "notes": notes.isEmpty ? null : notes,
    };
  }
}
