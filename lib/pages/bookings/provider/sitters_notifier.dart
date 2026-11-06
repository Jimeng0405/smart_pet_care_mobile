import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:smart_pet_care/common/services/location_service.dart';
import 'package:smart_pet_care/pages/bookings/controller/booking_actions.dart';
import 'package:smart_pet_care/pages/bookings/provider/sitters_state.dart';
import 'package:smart_pet_care/pages/bookings/repo/bookings_repo.dart';
part 'sitters_notifier.g.dart';

// approved sitters , with search + filters
@riverpod
class SittersNotifier extends _$SittersNotifier {
  int _requestId = 0;
  Timer? _debounce;

  @override
  SittersState build() {
    ref.onDispose(() => _debounce?.cancel());
    return SittersState(myLocation: LocationService.last);
  }

  Future<void> init() async {
    var me = await LocationService.current();
    if (!ref.mounted) return;
    state = state.copyWith(myLocation: me);
    await load();
  }

  Future<void> load() async {
    int requestId = ++_requestId;
    state = state.copyWith(isLoading: true);
    try {
      var result = await BookingsRepo.getSitters(
        lat: state.myLocation?.latitude,
        lng: state.myLocation?.longitude,
        q: state.query,
        service: state.service,
        animal: state.animal,
        maxPrice: state.maxPrice,
        minRating: state.minRating,
        date: state.date,
      );
      if (!ref.mounted || requestId != _requestId) return;
      if (result.code != 200 || result.data == null) {
        throw Exception(result.msg);
      }
      state = state.copyWith(isLoading: false, sitters: result.data);
    } catch (e) {
      if (!ref.mounted || requestId != _requestId) return;
      if (kDebugMode) {
        print("Load sitters failed: $e");
      }
      state = state.copyWith(
        isLoading: false,
        errorMsg: BookingActions.errorMessage(e),
      );
    }
  }

  // typing in the search box : wait until the user stops
  void onQueryChange(String query) {
    state = state.copyWith(query: query, errorMsg: state.errorMsg);
    _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 400), load);
  }

  Future<void> setFilters({
    required String? service,
    required String? animal,
    required double? maxPrice,
    required double? minRating,
    required DateTime? date,
  }) async {
    state = state.withFilters(
      service: service,
      animal: animal,
      maxPrice: maxPrice,
      minRating: minRating,
      date: date,
    );
    await load();
  }
}
