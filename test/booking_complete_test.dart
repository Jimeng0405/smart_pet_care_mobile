import 'package:flutter_test/flutter_test.dart';
import 'package:smart_pet_care/common/models/entities.dart';

void main() {
  group('sitter marks a booking as completed', () {
    var start = DateTime.utc(2026, 11, 10, 9);
    BookingItem booking(String status) => BookingItem.fromJson({
      "id": 1,
      "status": status,
      "role": "sitter",
      "start_at": start.toIso8601String(),
    });

    test('not before the booking starts', () {
      var before = start.subtract(const Duration(minutes: 1));
      expect(booking("accepted").canCompleteAt(before), isFalse);
    });

    test('from the start time on', () {
      expect(booking("accepted").canCompleteAt(start), isTrue);
      expect(
        booking("accepted").canCompleteAt(start.add(const Duration(days: 2))),
        isTrue,
      );
    });

    test('an older started booking can still be completed', () {
      expect(booking("in_progress").canCompleteAt(start), isTrue);
    });

    test('not when pending or already finished', () {
      for (var status in ["pending", "completed", "cancelled", "rejected"]) {
        expect(booking(status).canCompleteAt(start), isFalse);
      }
    });
  });
}
