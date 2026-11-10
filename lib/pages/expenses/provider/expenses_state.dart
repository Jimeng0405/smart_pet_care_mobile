import 'package:smart_pet_care/common/models/entities.dart';
import 'package:smart_pet_care/common/utils/date_format.dart';

class ExpensesState {
  // first day of the month shown
  final DateTime month;
  final DateTime selectedDay;
  // every entry in that month
  final List<ExpenseItem> items;
  // nothing loaded yet for this month (spinner instead of the page)
  final bool isLoading;
  final String? errorMsg;

  ExpensesState({
    required this.month,
    required this.selectedDay,
    this.items = const [],
    this.isLoading = true,
    this.errorMsg,
  });

  factory ExpensesState.initial() {
    DateTime today = dateOnly(DateTime.now());
    return ExpensesState(
      month: DateTime(today.year, today.month),
      selectedDay: today,
    );
  }

  DateTime get monthEnd => DateTime(month.year, month.month + 1, 0);

  // the month grid shows whole weeks , Monday first
  DateTime get gridStart =>
      DateTime(month.year, month.month, 1 - (month.weekday - 1));

  // net of each day that has entries (+ income , - expense)
  Map<DateTime, double> get dayTotals {
    Map<DateTime, double> totals = {};
    for (var e in items) {
      totals[e.date] = (totals[e.date] ?? 0) + e.signed;
    }
    return totals;
  }

  List<ExpenseItem> itemsOn(DateTime day) =>
      items.where((e) => isSameDay(e.date, day)).toList();

  double get income =>
      items.where((e) => e.isIncome).fold(0, (sum, e) => sum + e.amount);
  double get spending =>
      items.where((e) => !e.isIncome).fold(0, (sum, e) => sum + e.amount);

  // spending per category , biggest first
  List<(String category, double amount)> get spendingByCategory {
    Map<String, double> totals = {};
    for (var e in items.where((e) => !e.isIncome)) {
      totals[e.category] = (totals[e.category] ?? 0) + e.amount;
    }
    var list = totals.entries.map((e) => (e.key, e.value)).toList();
    list.sort((a, b) => b.$2.compareTo(a.$2));
    return list;
  }

  ExpensesState copyWith({
    DateTime? month,
    DateTime? selectedDay,
    List<ExpenseItem>? items,
    bool? isLoading,
    String? errorMsg,
  }) {
    return ExpensesState(
      month: month ?? this.month,
      selectedDay: selectedDay ?? this.selectedDay,
      items: items ?? this.items,
      isLoading: isLoading ?? this.isLoading,
      // cleared unless given again
      errorMsg: errorMsg,
    );
  }
}
