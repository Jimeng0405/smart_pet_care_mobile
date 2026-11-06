import 'package:geolocator/geolocator.dart';
import 'package:smart_pet_care/common/utils/opening_hours.dart';

// a vet clinic or pet hotel from OpenStreetMap (not a partner of the app)
class PlaceItem {
  // exp : "node/123456"
  String ref;
  String name;
  double lat;
  double lng;
  String? phone;
  String? address;
  String? openingHours;
  String? website;
  // vet services we can tell from the map data : vaccination , surgery , 24_hour , exotic
  Set<String> services;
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
    this.services = const {},
    this.distanceKm,
  });

  // one element of an Overpass answer , null when it has no name / position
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
    String text = [
      name,
      tags["description"],
      tags["healthcare:speciality"],
      tags["veterinary"],
    ].whereType<String>().join(" ").toLowerCase();
    Set<String> services = {
      if (isAlwaysOpen(hours) || tags["emergency"] == "yes") "24_hour",
      if (text.contains("vaccin")) "vaccination",
      if (text.contains("surg")) "surgery",
      if (text.contains("exotic") || tags["veterinary:exotic"] == "yes")
        "exotic",
    };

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
      services: services,
      distanceKm: distance,
    );
  }

  // true / false , null = the map has no (readable) hours
  bool? get openNow => isOpenAt(openingHours, DateTime.now());
}
