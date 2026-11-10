import 'package:flutter_test/flutter_test.dart';
import 'package:smart_pet_care/common/models/entities.dart';
import 'package:smart_pet_care/common/services/deep_links.dart';

void main() {
  group('sitter subscription', () {
    test('only the Stripe return link counts as a payment return', () {
      bool isReturn(String link) =>
          DeepLinks.isSitterPaymentReturn(Uri.parse(link));
      expect(isReturn('smartpetcare://sitter-subscription'), isTrue);
      expect(isReturn('smartpetcare://listing/5'), isFalse);
    });

    test('a sitter who never paid has no subscription', () {
      var sitter = SitterItem.fromJson({"id": 1, "active": false});
      expect(sitter.active, isFalse);
      expect(sitter.hasSubscribed, isFalse);
    });

    test('an active subscription is read from the server', () {
      var sitter = SitterItem.fromJson({
        "id": 1,
        "active": true,
        "subscription": {
          "status": "active",
          "period_end": "2026-12-09T00:00:00.000Z",
          "cancel_at_period_end": true,
        },
      });
      expect(sitter.active, isTrue);
      expect(sitter.subscription!.cancelAtPeriodEnd, isTrue);
      expect(
        sitter.subscription!.periodEnd!.toUtc(),
        DateTime.utc(2026, 12, 9),
      );
    });

    test('after it ended the sitter side stays , to finish bookings', () {
      var sitter = SitterItem.fromJson({
        "id": 1,
        "active": false,
        "subscription": {"status": "canceled"},
      });
      expect(sitter.active, isFalse);
      expect(sitter.hasSubscribed, isTrue);
      expect(sitter.subscription!.paymentFailed, isFalse);
    });

    test('a failed renewal is shown as a failed payment', () {
      for (var status in ["past_due", "unpaid"]) {
        expect(SitterSubscription(status: status).paymentFailed, isTrue);
      }
    });
  });
}
