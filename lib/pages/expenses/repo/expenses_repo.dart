import 'package:smart_pet_care/common/models/entities.dart';
import 'package:smart_pet_care/common/services/http_util.dart';
import 'package:smart_pet_care/common/utils/date_format.dart';

class ExpensesRepo {
  // GET /expenses?from&to -> entries between two days (both included)
  static Future<List<ExpenseItem>> getRange(DateTime from, DateTime to) async {
    var response = await HttpUtil().get(
      'expenses',
      queryParameters: {"from": formatApiDate(from), "to": formatApiDate(to)},
    );
    if (response["code"] != 200 || response["data"] == null) {
      throw Exception(response["msg"]);
    }
    return ExpenseItem.listFromJson(response["data"]);
  }

  static Map<String, dynamic> _body({
    required String kind,
    required double amount,
    required String category,
    String? note,
    required DateTime date,
  }) => {
    "kind": kind,
    "amount": amount,
    "category": category,
    "note": note,
    "date": formatApiDate(date),
  };

  // POST /expenses , PUT /expenses/:id when id is given
  static Future<void> save({
    int? id,
    required String kind,
    required double amount,
    required String category,
    String? note,
    required DateTime date,
  }) async {
    var data = _body(
      kind: kind,
      amount: amount,
      category: category,
      note: note,
      date: date,
    );
    if (id == null) {
      await HttpUtil().post('expenses', data: data);
    } else {
      await HttpUtil().put('expenses/$id', data: data);
    }
  }

  // DELETE /expenses/:id
  static Future<void> delete(int id) async {
    await HttpUtil().delete('expenses/$id');
  }
}
