import 'package:intl/date_symbol_data_local.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:smart_pet_care/common/models/entities.dart';
import 'package:smart_pet_care/common/utils/date_format.dart';
import 'package:smart_pet_care/common/utils/reminder_format.dart';
import 'package:smart_pet_care/pages/reminders/provider/reminder_form_notifier.dart';
import 'package:smart_pet_care/pages/reminders/provider/reminders_state.dart';

// local time as the ISO string the server sends
String _iso(DateTime local) => local.toUtc().toIso8601String();

void main() {
  // the app loads these in Global.init
  setUpAll(() => initializeDateFormatting());

  group('ReminderItem', () {
    test('parses GET /reminders', () {
      var result = ReminderListResponseEntity.fromJson({
        "code": 200,
        "msg": "OK",
        "data": [
          {
            "id": 7,
            "group_id": "abc",
            "pet_id": 1,
            "pet_name": "Milo",
            "title": "Breakfast",
            "type": "feeding",
            "portion": "1 cup",
            "start_at": "2026-11-01T00:00:00.000Z",
            "repeat": "weekly",
            "repeat_days": [1, 3, 5],
            "end_date": "2026-12-31",
            "next_due_at": "2026-11-04T00:00:00.000Z",
            "next_scheduled_for": "2026-11-04T00:00:00.000Z",
          },
        ],
      });
      ReminderItem reminder = result.data!.single;
      expect(reminder.repeat_days, [1, 3, 5]);
      expect(reminder.endDate, DateTime(2026, 12, 31));

      // the list's actions work on the next occurrence
      TaskItem next = reminder.nextTask!;
      expect(next.reminder_id, 7);
      expect(next.logScheduledFor, "2026-11-04T00:00:00.000Z");
      expect(next.rescheduled, false);
    });

    test('nextTask is null when nothing is coming up', () {
      expect(ReminderItem(id: 1).nextTask, isNull);
    });

    test('history : deleted gives reminders , the others occurrences', () {
      var deleted = ReminderHistoryResponseEntity.fromJson({
        "code": 200,
        "data": {
          "status": "deleted",
          "items": [
            {"id": 1, "title": "Walk", "deleted_at": "2026-11-01T00:00:00Z"},
          ],
        },
      });
      expect(deleted.reminders.single.deletedAtLocal, isNotNull);
      expect(deleted.occurrences, isEmpty);

      var completed = ReminderHistoryResponseEntity.fromJson({
        "code": 200,
        "data": {
          "status": "completed",
          "items": [
            {
              "id": "1-5",
              "reminder_id": 1,
              "status": "skipped",
              "skipped": true,
              "logged_at": "2026-11-01T00:00:00Z",
            },
          ],
        },
      });
      expect(completed.occurrences.single.isClosed, true);
      expect(completed.occurrences.single.loggedAtLocal, isNotNull);
    });
  });

  test('TaskItem.copyWith keeps status in sync', () {
    var task = TaskItem(status: "skipped", skipped: true);
    var done = task.copyWith(done: true, skipped: false);
    expect(done.status, "done");
    expect(done.isClosed, true);
    expect(task.copyWith(skipped: false).status, "pending");
  });

  group('repeatText', () {
    DateTime start = DateTime(2026, 11, 3, 8, 0);
    ReminderItem make(String repeat, {List<int> days = const [], int? every}) {
      return ReminderItem(
        start_at: _iso(start),
        repeat: repeat,
        repeat_days: days,
        repeat_every: every,
      );
    }

    test('every repeat type', () {
      expect(repeatText(make("daily")), "Daily · 8:00 AM");
      expect(
        repeatText(make("weekly", days: [1, 3, 5])),
        "Mon, Wed, Fri · 8:00 AM",
      );
      // no days = the weekday of the start (3 Nov 2026 is a Tuesday)
      expect(repeatText(make("weekly")), "Tue · 8:00 AM");
      expect(repeatText(make("monthly")), "Monthly on the 3rd · 8:00 AM");
      expect(repeatText(make("interval", every: 3)), "Every 3 days · 8:00 AM");
      expect(repeatText(make("none")), "Once · Tue, 3 Nov · 8:00 AM");
    });

    test('end date', () {
      var reminder = make("daily")..end_date = "2026-12-01";
      expect(repeatText(reminder), "Daily · 8:00 AM · until Tue, 1 Dec");
    });
  });

  test('reminderDetail picks portion , dose or notes', () {
    expect(reminderDetail(type: "feeding", portion: "1 cup"), "1 cup");
    expect(reminderDetail(type: "medication", dose: "1 tab"), "1 tab");
    expect(reminderDetail(type: "walk", portion: "x", notes: "park"), "park");
    expect(reminderDetail(type: "walk"), isNull);
  });

  test('ordinal', () {
    expect([1, 2, 3, 4, 11, 12, 13, 21, 22, 31].map(ordinal).toList(), [
      "1st",
      "2nd",
      "3rd",
      "4th",
      "11th",
      "12th",
      "13th",
      "21st",
      "22nd",
      "31st",
    ]);
  });

  test('calendar grid covers whole weeks , Monday first', () {
    // November 2026 starts on a Sunday and ends on a Monday
    var state = RemindersState(
      month: DateTime(2026, 11),
      selectedDay: DateTime(2026, 11, 3),
    );
    expect(state.gridStart, DateTime(2026, 10, 26));
    expect(state.gridEnd, DateTime(2026, 12, 6));
    expect(state.gridStart.weekday, DateTime.monday);
    expect(state.gridEnd.weekday, DateTime.sunday);
  });

  group('ReminderFormNotifier', () {
    late ProviderContainer container;
    late ReminderFormNotifier form;

    setUp(() {
      container = ProviderContainer();
      // keep the autoDispose provider alive during the test
      container.listen(reminderFormProvider, (previous, next) {});
      form = container.read(reminderFormProvider.notifier);
    });

    tearDown(() => container.dispose());

    test('validates pets , title , interval and end date', () {
      expect(form.validate(), "Choose at least one pet");
      form.togglePet(1);
      expect(form.validate(), "Please fill in the missing details");
      form.onTitleChange("Breakfast");
      expect(form.validate(), isNull);

      form.onRepeatChange("interval");
      form.onRepeatEveryChange(0);
      expect(form.validate(), "Repeat every 1 - 365 days");
      form.onRepeatEveryChange(3);

      DateTime start = container.read(reminderFormProvider).startAt;
      form.onEndDateChange(start.subtract(const Duration(days: 2)));
      expect(form.validate(), "The end date is before the start date");
    });

    test('several pets when adding , weekly starts on the start weekday', () {
      form.togglePet(1);
      form.togglePet(2);
      expect(container.read(reminderFormProvider).petIds, {1, 2});
      form.togglePet(1);
      expect(container.read(reminderFormProvider).petIds, {2});

      form.onRepeatChange("weekly");
      DateTime start = container.read(reminderFormProvider).startAt;
      expect(container.read(reminderFormProvider).repeatDays, {
        serverWeekday(start),
      });
      // the last day can't be removed
      form.toggleRepeatDay(serverWeekday(start));
      expect(container.read(reminderFormProvider).repeatDays, isNotEmpty);
    });

    test('All pets selects every pet , pressing again unselects them', () {
      container.read(reminderFormProvider.notifier).state = container
          .read(reminderFormProvider)
          .copyWith(
            pets: [PetItem(id: 1), PetItem(id: 2), PetItem(id: 3)],
            petIds: {2},
          );
      form.toggleAllPets();
      expect(container.read(reminderFormProvider).petIds, {1, 2, 3});
      form.toggleAllPets();
      expect(container.read(reminderFormProvider).petIds, isEmpty);
    });

    test('toReminder only sends the fields of the chosen type / repeat', () {
      form.togglePet(1);
      form.onTitleChange("  Pill  ");
      form.onTypeChange("medication");
      form.onDoseChange("1 tablet");
      form.onPortionChange("ignored");
      form.onRepeatChange("daily");
      form.onEndDateChange(DateTime(2030, 1, 15));

      var reminder = form.toReminder();
      expect(reminder.title, "Pill");
      expect(reminder.dose, "1 tablet");
      expect(reminder.portion, isNull);
      expect(reminder.end_date, "2030-01-15");
      expect(reminder.repeat_days, isEmpty);
      expect(reminder.start_at, endsWith("Z"));

      // once : no end date
      form.onRepeatChange("none");
      expect(form.toReminder().end_date, isNull);
    });

    test('edit fills the form and keeps one pet', () async {
      var reminder = ReminderItem(
        id: 9,
        pet_id: 4,
        title: "Walk",
        type: "walk",
        start_at: _iso(DateTime(2026, 11, 3, 18, 30)),
        repeat: "interval",
        repeat_every: 3,
      );
      // init also loads the pets , that fails without a server and is ignored
      await form.init(reminder: reminder);
      var state = container.read(reminderFormProvider);
      expect(state.isEditing, true);
      expect(state.petIds, {4});
      expect(state.repeatEvery, 3);
      expect(state.startAt, DateTime(2026, 11, 3, 18, 30));

      form.togglePet(5);
      expect(container.read(reminderFormProvider).petIds, {5});
      expect(form.toReminder().id, 9);
    });
  });
}
