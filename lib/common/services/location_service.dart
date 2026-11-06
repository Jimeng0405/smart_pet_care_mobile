import 'package:flutter/foundation.dart';
import 'package:geolocator/geolocator.dart';
import 'package:latlong2/latlong.dart';

// the phone's position for "near me" , with a fallback when location is off or denied
class LocationService {
  // Kuala Lumpur city centre
  static const LatLng fallback = LatLng(3.139, 101.6869);

  static LatLng? _last;

  // null when location is off / denied (the caller uses fallback and says so)
  static Future<LatLng?> current() async {
    try {
      if (!await Geolocator.isLocationServiceEnabled()) return null;
      LocationPermission permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
      }
      if (permission == LocationPermission.denied ||
          permission == LocationPermission.deniedForever) {
        return null;
      }
      // a recent position is enough , and much faster than a fresh GPS fix
      Position? position = await Geolocator.getLastKnownPosition();
      position ??= await Geolocator.getCurrentPosition(
        locationSettings: const LocationSettings(
          accuracy: LocationAccuracy.medium,
          timeLimit: Duration(seconds: 10),
        ),
      );
      _last = LatLng(position.latitude, position.longitude);
      return _last;
    } catch (e) {
      if (kDebugMode) {
        print("Location error: $e");
      }
      return _last;
    }
  }

  static LatLng? get last => _last;
}
