import 'package:flutter_test/flutter_test.dart';
import 'package:smart_pet_care/common/utils/opening_hours.dart';

void main() {
  // 2026-11-02 is a Monday
  DateTime at(int weekdayOffset, int h, [int m = 0]) =>
      DateTime(2026, 11, 2 + weekdayOffset, h, m);

  test('24/7 is always open', () {
    expect(isOpenAt('24/7', at(6, 3)), true);
    expect(isAlwaysOpen('24/7'), true);
  });

  test('weekday ranges and off days', () {
    const hours = 'Mo-Fr 09:00-18:00; Sa 09:00-13:00; Su off';
    expect(isOpenAt(hours, at(0, 10)), true);
    expect(isOpenAt(hours, at(0, 18)), false);
    expect(isOpenAt(hours, at(5, 12, 59)), true);
    expect(isOpenAt(hours, at(5, 13)), false);
    expect(isOpenAt(hours, at(6, 10)), false);
  });

  test('day lists , split times , every day', () {
    expect(isOpenAt('Mo,We,Fr 10:00-12:00,14:00-18:00', at(2, 13)), false);
    expect(isOpenAt('Mo,We,Fr 10:00-12:00,14:00-18:00', at(2, 15)), true);
    expect(isOpenAt('Mo,We,Fr 10:00-12:00,14:00-18:00', at(1, 15)), false);
    expect(isOpenAt('09:00-21:00', at(6, 20)), true);
  });

  test('later rule wins , wrap past midnight and around the week', () {
    expect(isOpenAt('Mo-Su 09:00-18:00; Su off', at(6, 10)), false);
    expect(isOpenAt('Fr 18:00-02:00', at(4, 23)), true);
    expect(isOpenAt('Fr 18:00-02:00', at(5, 1)), true);
    expect(isOpenAt('Fr 18:00-02:00', at(5, 3)), false);
    expect(isOpenAt('Fr-Mo 10:00-16:00', at(6, 11)), true);
    expect(isOpenAt('Fr-Mo 10:00-16:00', at(1, 11)), false);
  });

  test('unknown formats are null , PH is ignored', () {
    expect(isOpenAt(null, at(0, 10)), null);
    expect(isOpenAt('Jan-Mar Mo-Fr 09:00-17:00', at(0, 10)), null);
    expect(isOpenAt('sunrise-sunset', at(0, 10)), null);
    expect(isOpenAt('Mo-Fr 09:00-17:00; PH off', at(0, 10)), true);
  });
}
