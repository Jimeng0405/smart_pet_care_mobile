// OpenStreetMap opening_hours , only the common forms :
//   24/7
//   Mo-Fr 09:00-18:00; Sa 09:00-13:00; Su off
//   Mo,We,Fr 10:00-12:00,14:00-18:00
//   09:00-21:00            (every day)
// Anything else (months , week numbers , sunrise ...) is "unknown" -> null.

const _days = ['Mo', 'Tu', 'We', 'Th', 'Fr', 'Sa', 'Su'];

class _Rule {
  // 0 = Monday ... 6 = Sunday
  final Set<int> days;
  // minutes from midnight , end can be past 24:00 (exp : 18:00-02:00 -> 1080 , 1560)
  final List<(int start, int end)> ranges;

  _Rule(this.days, this.ranges);
}

int? _minutes(String hhmm) {
  var parts = hhmm.split(':');
  if (parts.length != 2) return null;
  int? h = int.tryParse(parts[0]);
  int? m = int.tryParse(parts[1]);
  if (h == null || m == null || h < 0 || h > 24 || m < 0 || m > 59) return null;
  return h * 60 + m;
}

// "Mo-Fr,Su" -> {0,1,2,3,4,6} , null when it is not a day list
Set<int>? _parseDays(String text) {
  Set<int> days = {};
  for (var part in text.split(',')) {
    part = part.trim();
    // public holidays : can't know them , ignore
    if (part == 'PH' || part == 'SH') continue;
    var range = part.split('-');
    int from = _days.indexOf(range.first);
    if (from < 0) return null;
    if (range.length == 1) {
      days.add(from);
      continue;
    }
    int to = _days.indexOf(range[1]);
    if (range.length != 2 || to < 0) return null;
    // Fr-Mo wraps around the week
    for (int d = from; ; d = (d + 1) % 7) {
      days.add(d);
      if (d == to) break;
    }
  }
  return days;
}

List<(int, int)>? _parseRanges(String text) {
  List<(int, int)> ranges = [];
  for (var part in text.split(',')) {
    var times = part.trim().split('-');
    if (times.length != 2) return null;
    int? start = _minutes(times[0].trim());
    int? end = _minutes(times[1].trim().replaceAll('+', ''));
    if (start == null || end == null) return null;
    ranges.add((start, end <= start ? end + 24 * 60 : end));
  }
  return ranges;
}

List<_Rule>? _parse(String value) {
  List<_Rule> rules = [];
  for (var raw in value.split(';')) {
    var text = raw.trim();
    if (text.isEmpty) continue;
    // "PH off" , "SH closed" : holidays , skip the whole rule
    if (RegExp(r'^(PH|SH)\b').hasMatch(text)) continue;

    Set<int> days = {0, 1, 2, 3, 4, 5, 6};
    var space = text.indexOf(' ');
    var first = space < 0 ? text : text.substring(0, space);
    if (!RegExp(r'^\d').hasMatch(first)) {
      var parsed = _parseDays(first);
      if (parsed == null) return null;
      days = parsed;
      text = space < 0 ? '' : text.substring(space + 1).trim();
    }

    if (text == 'off' || text == 'closed') {
      rules.add(_Rule(days, []));
      continue;
    }
    var ranges = _parseRanges(text);
    if (ranges == null) return null;
    rules.add(_Rule(days, ranges));
  }
  return rules.isEmpty ? null : rules;
}

// true = open , false = closed , null = no hours / can't read them
bool? isOpenAt(String? openingHours, DateTime when) {
  if (openingHours == null) return null;
  var value = openingHours.trim();
  if (value.isEmpty) return null;
  if (value == '24/7') return true;

  var rules = _parse(value);
  if (rules == null) return null;

  int today = when.weekday - 1;
  int yesterday = (today + 6) % 7;
  int now = when.hour * 60 + when.minute;

  // a later rule replaces the earlier ones for its days
  _Rule? lastFor(int day) {
    _Rule? found;
    for (var rule in rules) {
      if (rule.days.contains(day)) found = rule;
    }
    return found;
  }

  var todayRule = lastFor(today);
  if (todayRule != null) {
    for (var (start, end) in todayRule.ranges) {
      if (now >= start && now < end) return true;
    }
  }
  // still open from last night , exp : Fr 18:00-02:00 on Saturday 01:00
  var yesterdayRule = lastFor(yesterday);
  if (yesterdayRule != null) {
    for (var (_, end) in yesterdayRule.ranges) {
      if (end > 24 * 60 && now < end - 24 * 60) return true;
    }
  }
  return false;
}

bool isAlwaysOpen(String? openingHours) => openingHours?.trim() == '24/7';
