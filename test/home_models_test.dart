import 'package:intl/date_symbol_data_local.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:smart_pet_care/common/models/entities.dart';
import 'package:smart_pet_care/common/utils/date_format.dart';

String _dobAgo({int years = 0, int months = 0, int days = 0}) {
  DateTime now = DateTime.now();
  return formatApiDate(
    DateTime(now.year - years, now.month - months, now.day - days),
  );
}

void main() {
  // the app loads these in Global.init
  setUpAll(() => initializeDateFormatting());

  group('PetItem.ageText', () {
    test('years and months', () {
      expect(PetItem(dob: _dobAgo(years: 2, months: 3)).ageText, '2 yrs 3 mos');
      expect(PetItem(dob: _dobAgo(years: 1)).ageText, '1 yr');
      expect(PetItem(dob: _dobAgo(months: 8)).ageText, '8 mos');
      expect(PetItem(dob: _dobAgo(months: 1)).ageText, '1 mo');
    });

    test('under a month shows days', () {
      expect(PetItem(dob: _dobAgo(days: 12)).ageText, '12 days');
    });

    test('missing or future dob', () {
      expect(PetItem().ageText, 'Age unknown');
      expect(PetItem(dob: _dobAgo(months: -2)).ageText, 'Age unknown');
    });
  });

  group('date_format', () {
    test('formatTime', () {
      expect(formatTime(DateTime(2026, 11, 3, 0, 5)), '12:05 AM');
      expect(formatTime(DateTime(2026, 11, 3, 12, 0)), '12:00 PM');
      expect(formatTime(DateTime(2026, 11, 3, 18, 30)), '6:30 PM');
    });

    test('formatDayLabel', () {
      DateTime now = DateTime.now();
      expect(formatDayLabel(now), 'Today');
      expect(formatDayLabel(now.add(const Duration(days: 1))), 'Tomorrow');
      expect(
        formatDayLabel(DateTime(2026, 11, 5, 10)),
        anyOf('Thu, 5 Nov', 'Today', 'Tomorrow', 'Yesterday'),
      );
    });
  });

  test('TaskListResponseEntity parses /tasks', () {
    var result = TaskListResponseEntity.fromJson({
      "code": 200,
      "msg": "OK",
      "data": {
        "date": "2026-11-03",
        "tasks": [
          {
            "id": "5-1",
            "reminder_id": 5,
            "pet_id": 1,
            "title": "Morning feeding",
            "type": "feeding",
            "due_at": "2026-11-03T00:00:00.000Z",
            "done": false,
            "overdue": true,
          },
        ],
        "upcoming_appointments": [],
      },
    });
    expect(result.data!.tasks.single.overdue, true);
    expect(result.data!.tasks.single.copyWith(done: true).done, true);
    expect(result.data!.upcoming_appointments, isEmpty);
  });
}
