// small date helpers , so we don't need the intl package

const _weekdays = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];
const _months = [
  'Jan',
  'Feb',
  'Mar',
  'Apr',
  'May',
  'Jun',
  'Jul',
  'Aug',
  'Sep',
  'Oct',
  'Nov',
  'Dec',
];

String _twoDigits(int n) => n.toString().padLeft(2, '0');

// 2026-11-03 , the format the server expects for ?date=
String formatApiDate(DateTime date) {
  return "${date.year}-${_twoDigits(date.month)}-${_twoDigits(date.day)}";
}

// 8:05 AM
String formatTime(DateTime date) {
  int hour = date.hour % 12 == 0 ? 12 : date.hour % 12;
  String period = date.hour < 12 ? "AM" : "PM";
  return "$hour:${_twoDigits(date.minute)} $period";
}

// Today , Tomorrow , Yesterday , or Thu, 5 Nov
String formatDayLabel(DateTime date) {
  DateTime now = DateTime.now();
  DateTime today = DateTime(now.year, now.month, now.day);
  int diff = DateTime(date.year, date.month, date.day).difference(today).inDays;
  if (diff == 0) return "Today";
  if (diff == 1) return "Tomorrow";
  if (diff == -1) return "Yesterday";
  return "${_weekdays[date.weekday - 1]}, ${date.day} ${_months[date.month - 1]}";
}

// Tuesday-style header , exp : Tue, 3 Nov
String formatShortDate(DateTime date) {
  return "${_weekdays[date.weekday - 1]}, ${date.day} ${_months[date.month - 1]}";
}

String formatMonth(DateTime date) => _months[date.month - 1].toUpperCase();
