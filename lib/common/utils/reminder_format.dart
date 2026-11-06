import 'package:flutter/material.dart';
import 'package:smart_pet_care/common/models/entities.dart';
import 'package:smart_pet_care/common/utils/app_locale.dart';
import 'package:smart_pet_care/common/utils/date_format.dart';

// one reminder type , value is what the server stores
class ReminderType {
  final String value;
  final IconData icon;

  const ReminderType(this.value, this.icon);

  // in the app's language
  String get label {
    switch (value) {
      case "feeding":
        return tr.typeFeeding;
      case "medication":
        return tr.typeMedication;
      case "grooming":
        return tr.typeGrooming;
      case "bath":
        return tr.typeBath;
      case "nail":
        return tr.typeNail;
      case "vaccination":
        return tr.typeVaccination;
      case "deworming":
        return tr.typeDeworming;
      case "walk":
        return tr.typeWalk;
      case "appointment":
        return tr.typeAppointment;
      default:
        return tr.typeOther;
    }
  }
}

// same order as the chips on the add reminder page
const reminderTypes = <ReminderType>[
  ReminderType("feeding", Icons.restaurant),
  ReminderType("medication", Icons.medication_outlined),
  ReminderType("grooming", Icons.content_cut),
  ReminderType("bath", Icons.bathtub_outlined),
  ReminderType("nail", Icons.back_hand_outlined),
  ReminderType("vaccination", Icons.vaccines_outlined),
  ReminderType("deworming", Icons.bug_report_outlined),
  ReminderType("walk", Icons.directions_walk),
  ReminderType("appointment", Icons.local_hospital_outlined),
  ReminderType("other", Icons.event_note),
];

ReminderType reminderType(String? value) {
  return reminderTypes.firstWhere(
    (t) => t.value == value,
    orElse: () => reminderTypes.last,
  );
}

IconData reminderTypeIcon(String? value) => reminderType(value).icon;

// repeat options , value is what the server stores
List<(String, String)> get repeatOptions => [
  ("none", tr.repeatOnce),
  ("daily", tr.repeatDaily),
  ("weekly", tr.repeatWeekly),
  ("monthly", tr.repeatMonthly),
  ("interval", tr.repeatInterval),
];

// weekday chips start on Monday , the server counts 0 = Sunday ... 6 = Saturday
// DateTime.weekday is 1 = Mon ... 7 = Sun , % 7 turns Sunday into 0
List<(int, String)> get weekdayChips => [
  for (int weekday = 1; weekday <= 7; weekday++)
    (weekday % 7, weekdayShortName(weekday)),
];

// DateTime.weekday is 1 = Mon ... 7 = Sun
int serverWeekday(DateTime date) => date.weekday % 7;

// exp : Daily · 8:00 AM , Mon, Wed, Fri · 9:00 AM , Every 3 days · 7:30 PM , Once · Thu, 5 Nov
String repeatText(ReminderItem reminder) {
  DateTime? start = reminder.startAtLocal;
  if (start == null) return "";
  String time = formatTime(start);

  String text;
  switch (reminder.repeat) {
    case "daily":
      text = tr.repeatTextDaily(time);
      break;
    case "weekly":
      List<int> days = reminder.repeat_days.isEmpty
          ? [serverWeekday(start)]
          : reminder.repeat_days;
      String names = weekdayChips
          .where((d) => days.contains(d.$1))
          .map((d) => d.$2)
          .join(", ");
      text = days.length == 7 ? tr.repeatTextEveryDay(time) : "$names · $time";
      break;
    case "monthly":
      text = tr.repeatTextMonthly(ordinal(start.day), time);
      break;
    case "interval":
      int n = reminder.repeat_every ?? 1;
      text = n == 1 ? tr.repeatTextDaily(time) : tr.repeatTextInterval(n, time);
      break;
    default:
      return tr.repeatTextOnce(formatShortDate(start), time);
  }

  DateTime? end = reminder.endDate;
  if (end != null) text += " · ${tr.repeatUntil(formatShortDate(end))}";
  return text;
}

// extra line under the title : portion for feeding , dose for medication , else the notes
String? reminderDetail({
  String? type,
  String? portion,
  String? dose,
  String? notes,
}) {
  bool has(String? text) => text != null && text.isNotEmpty;
  if (type == "feeding" && has(portion)) return portion;
  if (type == "medication" && has(dose)) return dose;
  if (has(notes)) return notes;
  return null;
}
