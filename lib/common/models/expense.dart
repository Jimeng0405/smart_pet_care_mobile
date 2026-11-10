// one entry on the Expenses calendar (Profile) : money in (income) or out (expense)
class ExpenseItem {
  final int id;
  // income | expense
  final String kind;
  // always more than 0 , kind says if it is + or -
  final double amount;
  final String category;
  final String? note;
  // the local day it happened , no time
  final DateTime date;

  ExpenseItem({
    required this.id,
    required this.kind,
    required this.amount,
    required this.category,
    this.note,
    required this.date,
  });

  bool get isIncome => kind == 'income';
  // + for income , - for expense
  double get signed => isIncome ? amount : -amount;

  factory ExpenseItem.fromJson(Map<String, dynamic> json) {
    // "2026-11-10" -> local midnight (DateTime.parse would be fine too , but keep it local)
    var parts = (json["date"] as String).split('-').map(int.parse).toList();
    return ExpenseItem(
      id: json["id"],
      kind: json["kind"],
      amount: (json["amount"] as num).toDouble(),
      category: json["category"] ?? 'other',
      note: json["note"],
      date: DateTime(parts[0], parts[1], parts[2]),
    );
  }

  static List<ExpenseItem> listFromJson(List<dynamic> list) =>
      list.map((x) => ExpenseItem.fromJson(x)).toList();
}
