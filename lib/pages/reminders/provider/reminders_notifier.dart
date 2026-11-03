import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:smart_pet_care/common/utils/date_format.dart';
import 'package:smart_pet_care/pages/reminders/provider/reminders_state.dart';
import 'package:smart_pet_care/pages/reminders/repo/reminders_repo.dart';
part 'reminders_notifier.g.dart';

@riverpod
class RemindersNotifier extends _$RemindersNotifier {
  // switching pet / month fast , only the latest request may update the state
  int _listRequestId = 0;
  int _calendarRequestId = 0;

  @override
  RemindersState build() {
    return RemindersState.initial();
  }

  // pets for the filter , then the reminders (+ the month if the calendar is open)
  Future<void> init({int? petId}) async {
    try {
      final result = await RemindersRepo.getPets();
      if (!ref.mounted) return;
      if (result.code != 200 || result.data == null) {
        throw Exception(result.msg);
      }
      state = state.copyWith(
        pets: result.data,
        petId: petId ?? RemindersState.allPets,
      );
    } catch (e) {
      if (!ref.mounted) return;
      if (kDebugMode) {
        print("Load pets failed: $e");
      }
      state = state.copyWith(isLoading: false, errorMsg: _errorMessage(e));
      return;
    }
    await reload();
  }

  // after anything changed : the list , and the month if it was loaded
  Future<void> reload() async {
    await Future.wait([loadReminders(), if (state.showCalendar) loadMonth()]);
  }

  Future<void> loadReminders() async {
    int requestId = ++_listRequestId;
    try {
      final result = await RemindersRepo.getReminders(petId: state.petFilter);
      if (!ref.mounted || requestId != _listRequestId) return;
      if (result.code != 200 || result.data == null) {
        throw Exception(result.msg);
      }
      state = state.copyWith(
        isLoading: false,
        reminders: result.data,
        calendarError: state.calendarError,
      );
    } catch (e) {
      if (!ref.mounted || requestId != _listRequestId) return;
      if (kDebugMode) {
        print("Load reminders failed: $e");
      }
      state = state.copyWith(
        isLoading: false,
        errorMsg: _errorMessage(e),
        calendarError: state.calendarError,
      );
    }
  }

  Future<void> loadMonth() async {
    int requestId = ++_calendarRequestId;
    state = state.copyWith(isCalendarLoading: true, errorMsg: state.errorMsg);
    try {
      final result = await RemindersRepo.getOccurrences(
        from: state.gridStart,
        to: state.gridEnd,
        petId: state.petFilter,
      );
      if (!ref.mounted || requestId != _calendarRequestId) return;
      if (result.code != 200 || result.data == null) {
        throw Exception(result.msg);
      }
      state = state.copyWith(
        isCalendarLoading: false,
        occurrences: result.data,
        errorMsg: state.errorMsg,
      );
    } catch (e) {
      if (!ref.mounted || requestId != _calendarRequestId) return;
      if (kDebugMode) {
        print("Load calendar failed: $e");
      }
      state = state.copyWith(
        isCalendarLoading: false,
        occurrences: [],
        errorMsg: state.errorMsg,
        calendarError: _errorMessage(e),
      );
    }
  }

  Future<void> selectPet(int petId) async {
    if (petId == state.petId) return;
    state = state.copyWith(petId: petId, reminders: [], occurrences: []);
    await reload();
  }

  Future<void> showCalendar(bool show) async {
    if (show == state.showCalendar) return;
    state = state.copyWith(showCalendar: show, errorMsg: state.errorMsg);
    if (show) await loadMonth();
  }

  // -1 previous month , 1 next month
  Future<void> changeMonth(int delta) async {
    DateTime month = DateTime(state.month.year, state.month.month + delta);
    DateTime today = dateOnly(DateTime.now());
    // select today when going back to this month , else the 1st
    bool isThisMonth = month.year == today.year && month.month == today.month;
    state = state.copyWith(
      month: month,
      selectedDay: isThisMonth ? today : month,
      occurrences: [],
      errorMsg: state.errorMsg,
    );
    await loadMonth();
  }

  void selectDay(DateTime day) {
    state = state.copyWith(
      selectedDay: dateOnly(day),
      errorMsg: state.errorMsg,
      calendarError: state.calendarError,
    );
  }

  String _errorMessage(Object e) {
    if (e is DioException && e.response?.data is Map) {
      return e.response?.data["msg"] ?? "Something went wrong";
    }
    return "Could not connect to the server. Please try again";
  }
}
