import 'package:latlong2/latlong.dart';
import 'package:smart_pet_care/common/models/entities.dart';

class PlacesState {
  final bool isLoading;
  final String? errorMsg;
  // where the search was made
  final LatLng center;
  // the phone's position , null when location is off / denied
  final LatLng? myLocation;
  final List<PlaceItem> places;
  final int radius;
  final bool showMap;
  // the place picked on the map
  final String? selectedRef;

  PlacesState({
    this.isLoading = true,
    this.errorMsg,
    required this.center,
    this.myLocation,
    this.places = const [],
    this.radius = 5000,
    this.showMap = true,
    this.selectedRef,
  });

  PlaceItem? get selected {
    for (var p in places) {
      if (p.ref == selectedRef) return p;
    }
    return null;
  }

  // errorMsg and selectedRef are always replaced , pass them again to keep them
  PlacesState copyWith({
    bool? isLoading,
    String? errorMsg,
    LatLng? center,
    LatLng? myLocation,
    List<PlaceItem>? places,
    int? radius,
    bool? showMap,
    String? selectedRef,
  }) {
    return PlacesState(
      isLoading: isLoading ?? this.isLoading,
      errorMsg: errorMsg,
      center: center ?? this.center,
      myLocation: myLocation ?? this.myLocation,
      places: places ?? this.places,
      radius: radius ?? this.radius,
      showMap: showMap ?? this.showMap,
      selectedRef: selectedRef,
    );
  }
}
