import 'package:dio/dio.dart';
import 'package:smart_pet_care/common/models/place.dart';
import 'package:smart_pet_care/common/services/http_util.dart';

// Vet clinics and pet hotels around a point , from OpenStreetMap.
// The server does the Overpass search (busy public servers , mirrors , a one day cache) ,
// the app works out distance , open now and services from the tags.
class PlacesService {
  // the search radius choices (the server only accepts these)
  static const List<int> radii = [2000, 5000, 10000, 20000];

  // type : vet , hotel
  static Future<List<PlaceItem>> search({
    required String type,
    required double lat,
    required double lng,
    required int radiusMeters,
  }) async {
    var response = await HttpUtil().get(
      'places',
      queryParameters: {
        "type": type,
        "lat": lat,
        "lng": lng,
        "radius": radiusMeters,
      },
      // the first search of an area can take up to ~45s on the server
      options: Options(receiveTimeout: const Duration(seconds: 60)),
    );
    if (response["code"] != 200) throw Exception(response["msg"]);

    List elements = response["data"]?["elements"] ?? [];
    List<PlaceItem> places = [];
    for (var element in elements) {
      var place = PlaceItem.fromOsm(
        Map<String, dynamic>.from(element),
        originLat: lat,
        originLng: lng,
      );
      if (place != null) places.add(place);
    }
    places.sort((a, b) => (a.distanceKm ?? 0).compareTo(b.distanceKm ?? 0));
    return places;
  }
}
