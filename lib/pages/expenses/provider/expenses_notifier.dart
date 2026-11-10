import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:smart_pet_care/common/utils/app_locale.dart';
import 'package:smart_pet_care/common/utils/date_format.dart';
import 'package:smart_pet_care/pages/expenses/provider/expenses_state.dart';
import 'package:smart_pet_care/pages/expenses/repo/expenses_repo.dart';
part 'expenses_notifier.g.dart';

@riverpod
class ExpensesNotifier extends _$ExpensesNotifier {
  // changing month fast , only the latest request may update the state
  int _requestId = 0;

  @override
  ExpensesState build() => ExpensesState.initial();

  Future<void> load() async {
    int requestId = ++_requestId;
    var month = state.month;
    try {
      var items = await ExpensesRepo.getRange(month, state.monthEnd);
      if (!ref.mounted || requestId != _requestId) return;
      state = state.copyWith(items: items, isLoading: false);
    } catch (e) {
      if (!ref.mounted || requestId != _requestId) return;
      if (kDebugMode) print("Load expenses failed: $e");
      state = state.copyWith(isLoading: false, errorMsg: errorMessage(e));
    }
  }

  // -1 / +1 , the selected day moves to the 1st (or today in the current month)
  Future<void> changeMonth(int delta) async {
    DateTime month = DateTime(state.month.year, state.month.month + delta);
    DateTime today = dateOnly(DateTime.now());
    bool isThisMonth = month.year == today.year && month.month == today.month;
    state = state.copyWith(
      month: month,
      selectedDay: isThisMonth ? today : month,
      items: [],
      isLoading: true,
    );
    await load();
  }

  void selectDay(DateTime day) {
    // a grey day of the next / previous month opens that month
    if (day.month != state.month.month || day.year != state.month.year) {
      state = state.copyWith(
        month: DateTime(day.year, day.month),
        selectedDay: day,
        items: [],
        isLoading: true,
      );
      load();
      return;
    }
    state = state.copyWith(
      selectedDay: day,
      items: state.items,
      isLoading: false,
    );
  }

  static String errorMessage(Object e) {
    if (e is DioException && e.response?.data is Map) {
      return e.response?.data["msg"] ?? tr.somethingWentWrong;
    }
    return tr.cannotConnect;
  }
}
