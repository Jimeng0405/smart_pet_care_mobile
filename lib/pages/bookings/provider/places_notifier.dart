import 'package:flutter/foundation.dart';
import 'package:latlong2/latlong.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:smart_pet_care/common/services/location_service.dart';
import 'package:smart_pet_care/common/services/places_service.dart';
import 'package:smart_pet_care/pages/bookings/controller/booking_actions.dart';
import 'package:smart_pet_care/pages/bookings/provider/places_state.dart';
part 'places_notifier.g.dart';

// vet clinics (type "vet") or pet hotels (type "hotel") on the map
@riverpod
class PlacesNotifier extends _$PlacesNotifier {
  int _requestId = 0;

  @override
  PlacesState build(String type) {
    return PlacesState(
      center: LocationService.last ?? LocationService.fallback,
    );
  }

  // near me , or Kuala Lumpur when location is off
  Future<void> init() async {
    LatLng? me = await LocationService.current();
    if (!ref.mounted) return;
    state = state.copyWith(
      center: me ?? LocationService.fallback,
      myLocation: me,
    );
    await search();
  }

  Future<void> search({LatLng? center}) async {
    int requestId = ++_requestId;
    state = state.copyWith(isLoading: true, center: center);
    try {
      var places = await PlacesService.search(
        type: type,
        lat: state.center.latitude,
        lng: state.center.longitude,
        radiusMeters: state.radius,
      );
      if (!ref.mounted || requestId != _requestId) return;
      state = state.copyWith(isLoading: false, places: places);
    } catch (e) {
      if (!ref.mounted || requestId != _requestId) return;
      if (kDebugMode) {
        print("Search places failed: $e");
      }
      state = state.copyWith(
        isLoading: false,
        places: [],
        errorMsg: BookingActions.errorMessage(e),
      );
    }
  }

  Future<void> setRadius(int radius) async {
    if (radius == state.radius) return;
    state = state.copyWith(radius: radius);
    await search();
  }

  void toggleOpenNow() {
    state = state.copyWith(
      openNowOnly: !state.openNowOnly,
      errorMsg: state.errorMsg,
    );
  }

  void toggleService(String service) {
    var services = {...state.services};
    if (!services.remove(service)) services.add(service);
    state = state.copyWith(services: services, errorMsg: state.errorMsg);
  }

  void showMap(bool show) {
    state = state.copyWith(
      showMap: show,
      errorMsg: state.errorMsg,
      selectedRef: state.selectedRef,
    );
  }

  // null = unselect
  void select(String? ref) {
    state = state.copyWith(errorMsg: state.errorMsg, selectedRef: ref);
  }
}
