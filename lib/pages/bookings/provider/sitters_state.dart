import 'package:latlong2/latlong.dart';
import 'package:smart_pet_care/common/models/entities.dart';

class SittersState {
  final bool isLoading;
  final String? errorMsg;
  final List<SitterItem> sitters;
  // for the distance , null when location is off
  final LatLng? myLocation;
  // filters , null = any
  final String query;
  final String? service;
  final String? animal;
  final double? maxPrice;
  final double? minRating;
  final DateTime? date;

  SittersState({
    this.isLoading = true,
    this.errorMsg,
    this.sitters = const [],
    this.myLocation,
    this.query = "",
    this.service,
    this.animal,
    this.maxPrice,
    this.minRating,
    this.date,
  });

  int get filterCount => [
    service,
    animal,
    maxPrice,
    minRating,
    date,
  ].where((f) => f != null).length;

  // the filters are nullable , so copyWith takes them all (pass the old value to keep one)
  SittersState copyWith({
    bool? isLoading,
    String? errorMsg,
    List<SitterItem>? sitters,
    LatLng? myLocation,
    String? query,
  }) {
    return SittersState(
      isLoading: isLoading ?? this.isLoading,
      errorMsg: errorMsg,
      sitters: sitters ?? this.sitters,
      myLocation: myLocation ?? this.myLocation,
      query: query ?? this.query,
      service: service,
      animal: animal,
      maxPrice: maxPrice,
      minRating: minRating,
      date: date,
    );
  }

  SittersState withFilters({
    required String? service,
    required String? animal,
    required double? maxPrice,
    required double? minRating,
    required DateTime? date,
  }) {
    return SittersState(
      isLoading: isLoading,
      sitters: sitters,
      myLocation: myLocation,
      query: query,
      service: service,
      animal: animal,
      maxPrice: maxPrice,
      minRating: minRating,
      date: date,
    );
  }
}
