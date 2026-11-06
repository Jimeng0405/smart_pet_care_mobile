import 'package:intl/intl.dart';
import 'package:smart_pet_care/common/utils/app_locale.dart';

// small date helpers in the app's language (DateFormat translates the month / weekday names)
// English keeps the Malaysian style , exp : Tue, 3 Nov · 8:05 AM

// DateFormat pattern of each language , [en / ms , zh]
String _pattern(String other, String zh) => AppLocale.code == 'zh' ? zh : other;

String _format(DateTime date, String pattern) {
  return DateFormat(pattern, AppLocale.code).format(date);
}

String _twoDigits(int n) => n.toString().padLeft(2, '0');

// 2026-11-03 , the format the server expects for ?date=
String formatApiDate(DateTime date) {
  return "${date.year}-${_twoDigits(date.month)}-${_twoDigits(date.day)}";
}

// 8:05 AM , 上午8:05 , 8:05 PG
String formatTime(DateTime date) {
  return _format(date, _pattern("h:mm a", "ah:mm"));
}

// Today , Tomorrow , Yesterday , or Thu, 5 Nov
String formatDayLabel(DateTime date) {
  DateTime now = DateTime.now();
  DateTime today = DateTime(now.year, now.month, now.day);
  int diff = DateTime(date.year, date.month, date.day).difference(today).inDays;
  if (diff == 0) return tr.today;
  if (diff == 1) return tr.tomorrow;
  if (diff == -1) return tr.yesterday;
  return formatShortDate(date);
}

// Tuesday-style header , exp : Tue, 3 Nov , 11月3日 周二
String formatShortDate(DateTime date) {
  return _format(date, _pattern("EEE, d MMM", "M月d日 EEE"));
}

// NOV , 11月
String formatMonth(DateTime date) {
  return _format(date, _pattern("MMM", "M月")).toUpperCase();
}

// November 2026 , calendar header
String formatMonthYear(DateTime date) {
  return _format(date, _pattern("MMMM y", "y年M月"));
}

// Tue, 3 Nov 2026
String formatFullDate(DateTime date) {
  return _format(date, _pattern("EEE, d MMM y", "y年M月d日 EEE"));
}

// Mon , 周一 , Isn (weekday is DateTime.weekday , 1 = Monday ... 7 = Sunday)
String weekdayShortName(int weekday) {
  // 2024-01-01 was a Monday
  return _format(DateTime(2024, 1, weekday), "EEE");
}

// M , 一 , I (the calendar header)
String weekdayLetter(int weekday) {
  return _format(DateTime(2024, 1, weekday), "EEEEE");
}

// Today · 8:05 AM , Thu, 5 Nov · 8:05 AM
String formatDayTime(DateTime date) {
  return "${formatDayLabel(date)} · ${formatTime(date)}";
}

// 1st , 2nd , 3rd , 4th ... 11th , 12th , 13th ... 21st
// only English has these endings , the other languages show the number
String ordinal(int n) {
  if (AppLocale.code != 'en') return "$n";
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
