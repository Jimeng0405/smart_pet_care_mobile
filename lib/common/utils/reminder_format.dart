import 'package:flutter/material.dart';
import 'package:smart_pet_care/common/models/entities.dart';
import 'package:smart_pet_care/common/utils/date_format.dart';

// one reminder type , value is what the server stores
class ReminderType {
  final String value;
  final String label;
  final IconData icon;

  const ReminderType(this.value, this.label, this.icon);
}

// same order as the chips on the add reminder page
const reminderTypes = <ReminderType>[
  ReminderType("feeding", "Feeding", Icons.restaurant),
  ReminderType("medication", "Medication", Icons.medication_outlined),
  ReminderType("grooming", "Grooming", Icons.content_cut),
  ReminderType("bath", "Bath", Icons.bathtub_outlined),
  ReminderType("nail", "Nail trim", Icons.back_hand_outlined),
  ReminderType("vaccination", "Vaccination", Icons.vaccines_outlined),
  ReminderType("deworming", "Deworming", Icons.bug_report_outlined),
  ReminderType("walk", "Walk", Icons.directions_walk),
  ReminderType("appointment", "Vet visit", Icons.local_hospital_outlined),
  ReminderType("other", "Custom", Icons.event_note),
];

ReminderType reminderType(String? value) {
  return reminderTypes.firstWhere(
    (t) => t.value == value,
    orElse: () => reminderTypes.last,
  );
}

IconData reminderTypeIcon(String? value) => reminderType(value).icon;

// repeat options , value is what the server stores
const repeatOptions = <(String, String)>[
  ("none", "Once"),
  ("daily", "Daily"),
  ("weekly", "Weekly"),
  ("monthly", "Monthly"),
  ("interval", "Every N days"),
];

// weekday chips start on Monday , the server counts 0 = Sunday ... 6 = Saturday
const weekdayChips = <(int, String)>[
  (1, "Mon"),
  (2, "Tue"),
  (3, "Wed"),
  (4, "Thu"),
  (5, "Fri"),
  (6, "Sat"),
  (0, "Sun"),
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
      text = "Daily · $time";
      break;
    case "weekly":
      List<int> days = reminder.repeat_days.isEmpty
          ? [serverWeekday(start)]
          : reminder.repeat_days;
      String names = weekdayChips
          .where((d) => days.contains(d.$1))
          .map((d) => d.$2)
          .join(", ");
      text = days.length == 7 ? "Every day · $time" : "$names · $time";
      break;
    case "monthly":
      text = "Monthly on the ${ordinal(start.day)} · $time";
      break;
    case "interval":
      int n = reminder.repeat_every ?? 1;
      text = n == 1 ? "Daily · $time" : "Every $n days · $time";
      break;
    default:
      return "Once · ${formatShortDate(start)} · $time";
  }

  DateTime? end = reminder.endDate;
  if (end != null) text += " · until ${formatShortDate(end)}";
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
