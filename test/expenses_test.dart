import 'package:flutter_test/flutter_test.dart';
import 'package:smart_pet_care/common/models/entities.dart';
import 'package:smart_pet_care/common/utils/expense_format.dart';
import 'package:smart_pet_care/pages/expenses/provider/expenses_state.dart';

ExpenseItem _e(int id, String kind, double amount, int day, [String c = 'food']) =>
    ExpenseItem.fromJson({
      "id": id,
      "kind": kind,
      "amount": amount,
      "category": c,
      "date": "2026-11-${day.toString().padLeft(2, '0')}",
    });

void main() {
  test('compact amounts under a calendar day', () {
    expect(formatCompact(100), '+100');
    expect(formatCompact(-45.5), '-45.5');
    expect(formatCompact(0), '0');
    expect(formatCompact(1250), '+1.3k');
    expect(formatCompact(-12000), '-12k');
    expect(formatSignedRM(-45.5), '-RM45.50');
    expect(formatSignedRM(100), '+RM100');
  });

  test('day nets , month totals , spending by category', () {
    var state = ExpensesState.initial().copyWith(
      month: DateTime(2026, 11),
      items: [
        _e(1, 'income', 100, 3, 'sale'),
        _e(2, 'expense', 100, 3, 'vet'),
        _e(3, 'expense', 40, 5, 'food'),
        _e(4, 'expense', 60, 6, 'vet'),
        _e(5, 'income', 25, 7, 'gift'),
      ],
    );
    expect(state.dayTotals[DateTime(2026, 11, 3)], 0); // grey 0
    expect(state.dayTotals[DateTime(2026, 11, 5)], -40); // red
    expect(state.dayTotals[DateTime(2026, 11, 7)], 25); // green
    expect(state.dayTotals.containsKey(DateTime(2026, 11, 4)), false); // nothing shown
    expect(state.income, 125);
    expect(state.spending, 200);
    expect(state.spendingByCategory, [('vet', 160.0), ('food', 40.0)]);
    expect(state.itemsOn(DateTime(2026, 11, 3)).length, 2);
  });
}
