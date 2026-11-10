import 'package:flutter/foundation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:smart_pet_care/common/models/entities.dart';
import 'package:smart_pet_care/pages/bookings/controller/booking_actions.dart';
import 'package:smart_pet_care/pages/bookings/provider/bookings_state.dart';
import 'package:smart_pet_care/pages/bookings/repo/bookings_repo.dart';
part 'bookings_notifier.g.dart';

// My Bookings (the Bookings tab)
@riverpod
class BookingsNotifier extends _$BookingsNotifier {
  int _requestId = 0;

  @override
  BookingsState build() {
    return BookingsState();
  }

  // bookings + am I a sitter (+ how many requests wait for me)
  Future<void> load() async {
    int requestId = ++_requestId;
    try {
      var results = await Future.wait([
        BookingsRepo.getBookings(),
        _loadSitter(),
      ]);
      if (!ref.mounted || requestId != _requestId) return;
      var bookings = results[0] as BookingListResponseEntity;
      if (bookings.code != 200 || bookings.data == null) {
        throw Exception(bookings.msg);
      }
      var (profile, pending) = results[1] as (SitterItem?, int);
      state = BookingsState(
        isLoading: false,
        bookings: bookings.data!,
        tab: state.tab,
        type: state.type,
        sitterProfile: profile,
        pendingRequests: pending,
      );
    } catch (e) {
      if (!ref.mounted || requestId != _requestId) return;
      if (kDebugMode) {
        print("Load bookings failed: $e");
      }
      state = state.copyWith(
        isLoading: false,
        errorMsg: BookingActions.errorMessage(e),
      );
    }
  }

  // a sitter profile problem must not hide my own bookings
  Future<(SitterItem?, int)> _loadSitter() async {
    try {
      var profile = await BookingsRepo.getMySitterProfile();
      if (profile == null || !profile.hasSubscribed) return (profile, 0);
      var requests = await BookingsRepo.getSitterRequests();
      int pending = (requests.data ?? [])
          .where((b) => b.status == "pending")
          .length;
      return (profile, pending);
    } catch (e) {
      if (kDebugMode) {
        print("Load sitter profile failed: $e");
      }
      return (null, 0);
    }
  }

  void selectTab(String tab) {
    state = state.copyWith(tab: tab, errorMsg: state.errorMsg);
  }

  void selectType(String? type) {
    state = state.copyWith(
      type: type,
      allTypes: type == null,
      errorMsg: state.errorMsg,
    );
  }
}
