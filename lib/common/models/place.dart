import 'package:geolocator/geolocator.dart';

// a vet clinic or pet hotel (not a partner of the app) , from the server's places table
// (TomTom data) or , when that is down , OpenStreetMap
class PlaceItem {
  // exp : "place/12" (saved place) , "node/123456" (OpenStreetMap)
  String ref;
  String name;
  double lat;
  double lng;
  String? phone;
  String? address;
  String? openingHours;
  String? website;
  // an admin checked the details
  bool verified;
  // from the search point
  double? distanceKm;

  PlaceItem({
    required this.ref,
    required this.name,
    required this.lat,
    required this.lng,
    this.phone,
    this.address,
    this.openingHours,
    this.website,
    this.verified = false,
    this.distanceKm,
  });

  // one element of the server's answer (Overpass shape) , null when it has no name / position
  static PlaceItem? fromOsm(
    Map<String, dynamic> element, {
    double? originLat,
    double? originLng,
  }) {
    Map<String, dynamic> tags = Map<String, dynamic>.from(
      element["tags"] ?? {},
    );
    String? name = tags["name"] ?? tags["name:en"];
    // a node has lat / lon , a way / relation has a center
    num? lat = element["lat"] ?? element["center"]?["lat"];
    num? lng = element["lon"] ?? element["center"]?["lon"];
    if (name == null || lat == null || lng == null) return null;

    String? phone =
        tags["phone"] ?? tags["contact:phone"] ?? tags["contact:mobile"];
    // several numbers : "+60 3-1234 5678;+60 12-345 6789" -> the first
    phone = phone?.split(RegExp(r'[;,]')).first.trim();

    String? address = tags["addr:full"];
    if (address == null) {
      var street = [
        tags["addr:housenumber"],
        tags["addr:street"],
      ].whereType<String>().join(" ");
      address = [
        street,
        tags["addr:suburb"],
        tags["addr:postcode"],
        tags["addr:city"],
      ].whereType<String>().where((s) => s.trim().isNotEmpty).join(", ");
      if (address.isEmpty) address = null;
    }

    String hours = tags["opening_hours"] ?? "";

    double? distance;
    if (originLat != null && originLng != null) {
      distance =
          Geolocator.distanceBetween(
            originLat,
            originLng,
            lat.toDouble(),
            lng.toDouble(),
          ) /
          1000;
    }

    return PlaceItem(
      ref: "${element["type"]}/${element["id"]}",
      name: name,
      lat: lat.toDouble(),
      lng: lng.toDouble(),
      phone: phone,
      address: address,
      openingHours: hours.isEmpty ? null : hours,
      website: tags["website"] ?? tags["contact:website"],
      verified: tags["verified"] == "yes",
      distanceKm: distance,
    );
  }
}
