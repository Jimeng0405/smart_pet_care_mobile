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

const _fullMonths = [
  'January',
  'February',
  'March',
  'April',
  'May',
  'June',
  'July',
  'August',
  'September',
  'October',
  'November',
  'December',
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

// November 2026 , calendar header
String formatMonthYear(DateTime date) {
  return "${_fullMonths[date.month - 1]} ${date.year}";
}

// Tue, 3 Nov 2026
String formatFullDate(DateTime date) {
  return "${formatShortDate(date)} ${date.year}";
}

// Today · 8:05 AM , Thu, 5 Nov · 8:05 AM
String formatDayTime(DateTime date) {
  return "${formatDayLabel(date)} · ${formatTime(date)}";
}

// 1st , 2nd , 3rd , 4th ... 11th , 12th , 13th ... 21st
String ordinal(int n) {
  if (n % 100 >= 11 && n % 100 <= 13) return "${n}th";
  switch (n % 10) {
    case 1:
      return "${n}st";
    case 2:
      return "${n}nd";
    case 3:
      return "${n}rd";
    default:
      return "${n}th";
  }
}

bool isSameDay(DateTime a, DateTime b) {
  return a.year == b.year && a.month == b.month && a.day == b.day;
}

// midnight of that day
DateTime dateOnly(DateTime date) => DateTime(date.year, date.month, date.day);

// chat history , exp : Just now , 5 min ago , 3:20 PM (today) , Yesterday , 2 days ago , Thu, 5 Nov
String formatRelative(DateTime date) {
  DateTime now = DateTime.now();
  Duration diff = now.difference(date);
  if (diff.inMinutes < 1) return "Just now";
  if (diff.inMinutes < 60 && isSameDay(date, now)) {
    return "${diff.inMinutes} min ago";
  }
  int days = dateOnly(now).difference(dateOnly(date)).inDays;
  if (days == 0) return formatTime(date);
  if (days == 1) return "Yesterday";
  if (days < 7) return "$days days ago";
  return date.year == now.year ? formatShortDate(date) : formatFullDate(date);
}

// marketplace listing age , exp : Just listed , Listed 5 hours ago , Listed 3 days ago , Listed on Thu, 5 Nov
String listedAgo(DateTime date) {
  Duration diff = DateTime.now().difference(date);
  if (diff.inHours < 1) return "Just listed";
  if (diff.inHours < 24) {
    return "Listed ${diff.inHours} ${diff.inHours == 1 ? 'hour' : 'hours'} ago";
  }
  if (diff.inDays < 7) {
    return "Listed ${diff.inDays} ${diff.inDays == 1 ? 'day' : 'days'} ago";
  }
  return "Listed on ${date.year == DateTime.now().year ? formatShortDate(date) : formatFullDate(date)}";
}
