import 'package:smart_pet_care/common/models/entities.dart';
import 'package:smart_pet_care/common/utils/date_format.dart';

class RemindersState {
  // pet filter value for "All pets"
  static const int allPets = 0;

  // first load of pets + reminders (full screen spinner)
  final bool isLoading;
  final String? errorMsg;
  final List<PetItem> pets;
  // allPets or a pet id
  final int petId;
  final List<ReminderItem> reminders;

  // calendar tab
  final bool showCalendar;
  // first day of the month shown
  final DateTime month;
  final DateTime selectedDay;
  // every occurrence in the weeks shown by the month grid
  final List<TaskItem> occurrences;
  // ids of the occurrences that were already done / skipped when the month loaded
  // they are hidden from the day list , a tick made now stays visible until a refresh
  final Set<String> hiddenIds;
  final bool isCalendarLoading;
  final String? calendarError;

  RemindersState({
    this.isLoading = true,
    this.errorMsg,
    this.pets = const [],
    this.petId = allPets,
    this.reminders = const [],
    this.showCalendar = false,
    required this.month,
    required this.selectedDay,
    this.occurrences = const [],
    this.hiddenIds = const {},
    this.isCalendarLoading = false,
    this.calendarError,
  });

  factory RemindersState.initial() {
    DateTime today = dateOnly(DateTime.now());
    return RemindersState(
      month: DateTime(today.year, today.month),
      selectedDay: today,
    );
  }

  // null = all pets , for the API
  int? get petFilter => petId == allPets ? null : petId;

  // the month grid shows whole weeks , Monday first
  // DateTime(y, m, d) instead of add(Duration) so daylight saving can't shift the day
  DateTime get gridStart =>
      DateTime(month.year, month.month, 1 - (month.weekday - 1));

  DateTime get gridEnd {
    DateTime last = DateTime(month.year, month.month + 1, 0);
    return DateTime(last.year, last.month, last.day + (7 - last.weekday));
  }

  // the day list under the calendar , without the ones done before the last load
  List<TaskItem> occurrencesOn(DateTime day) {
    return occurrences.where((t) {
      DateTime? due = t.dueAtLocal;
      return due != null && isSameDay(due, day) && !hiddenIds.contains(t.id);
    }).toList();
  }

  // errorMsg and calendarError are always replaced , pass them again to keep them
  RemindersState copyWith({
    bool? isLoading,
    String? errorMsg,
    List<PetItem>? pets,
    int? petId,
    List<ReminderItem>? reminders,
    bool? showCalendar,
    DateTime? month,
    DateTime? selectedDay,
    List<TaskItem>? occurrences,
    Set<String>? hiddenIds,
    bool? isCalendarLoading,
    String? calendarError,
  }) {
    return RemindersState(
      isLoading: isLoading ?? this.isLoading,
      errorMsg: errorMsg,
      pets: pets ?? this.pets,
      petId: petId ?? this.petId,
      reminders: reminders ?? this.reminders,
      showCalendar: showCalendar ?? this.showCalendar,
      month: month ?? this.month,
      selectedDay: selectedDay ?? this.selectedDay,
      occurrences: occurrences ?? this.occurrences,
      hiddenIds: hiddenIds ?? this.hiddenIds,
      isCalendarLoading: isCalendarLoading ?? this.isCalendarLoading,
      calendarError: calendarError,
    );
  }
}
