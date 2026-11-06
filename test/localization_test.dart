import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:smart_pet_care/common/models/entities.dart';
import 'package:smart_pet_care/common/utils/app_locale.dart';
import 'package:smart_pet_care/common/utils/date_format.dart';
import 'package:smart_pet_care/common/utils/reminder_format.dart';

void main() {
  // the app loads these in Global.init
  setUpAll(() => initializeDateFormatting());
  // the other tests expect English
  tearDown(() => AppLocale.set('en'));

  final morning = DateTime(2026, 11, 3, 8, 5);

  test('English keeps the existing formats', () {
    AppLocale.set('en');
    expect(formatTime(morning), '8:05 AM');
    expect(formatFullDate(morning), 'Tue, 3 Nov 2026');
    expect(tr.ageYears(2), '2 yrs');
    expect(tr.ageYears(1), '1 yr');
  });

  test('Chinese dates , labels and repeat text', () {
    AppLocale.set('zh');
    expect(formatTime(morning), '上午8:05');
    expect(formatShortDate(morning), '11月3日 周二');
    expect(formatMonthYear(morning), '2026年11月');
    expect(reminderType('feeding').label, '喂食');
    expect(weekdayChips.first.$2, '周一');
    expect(weekdayChips.last.$1, 0);

    final reminder = ReminderItem(
      start_at: morning.toUtc().toIso8601String(),
      repeat: 'monthly',
    );
    expect(repeatText(reminder), '每月3日 · 上午8:05');
  });

  test('Malay dates and labels', () {
    AppLocale.set('ms');
    expect(formatTime(morning), '8:05 PG');
    expect(tr.today, 'Hari ini');
    expect(tr.ageDays(5), '5 hari');
  });

  test('unknown language falls back to English', () {
    AppLocale.set('fr');
    expect(AppLocale.code, 'en');
  });
}
