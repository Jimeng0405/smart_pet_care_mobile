import 'package:smart_pet_care/common/utils/app_locale.dart';
import 'package:latlong2/latlong.dart';

// Community models , see the backend's /lost-found and /adoptions routes

double? _toDouble(dynamic value) {
  if (value == null) return null;
  if (value is num) return value.toDouble();
  return double.tryParse(value.toString());
}

DateTime? _toDate(dynamic value) {
  if (value == null) return null;
  return DateTime.tryParse(value.toString())?.toLocal();
}

// the person who posted (firebase uid , used for the Firestore chat)
class CommunityUser {
  final String uid;
  final String name;
  final String? avatar;

  const CommunityUser({required this.uid, required this.name, this.avatar});

  factory CommunityUser.fromJson(Map<String, dynamic>? json) {
    json ??= const {};
    return CommunityUser(
      uid: json["uid"] ?? "",
      name: json["name"] ?? tr.defaultUserName,
      avatar: json["avatar"],
    );
  }
}

// ---------------------------------------------------------------------------
// Lost & Found
// ---------------------------------------------------------------------------

// one lost pet , the feed / map / my posts use the card fields ,
// GET /lost-found/:id also fills photos , specialFeatures and owner
class LostPost {
  final int id;
  final String? petName;
  final String species;
  final String? breed;
  final String colour;
  final String? specialFeatures;
  final double lat;
  final double lng;
  final String? lastSeenPlace;
  final DateTime lastSeenAt;
  // active / reunited
  final String status;
  final DateTime? reunitedAt;
  final String? coverUrl;
  final List<String> photos;
  // only when the request had my location
  final double? distanceKm;
  final bool isMine;
  final DateTime? createdAt;
  // when the server deletes it , null once reunited
  final DateTime? expiresAt;
  final CommunityUser? owner;

  const LostPost({
    required this.id,
    this.petName,
    required this.species,
    this.breed,
    required this.colour,
    this.specialFeatures,
    required this.lat,
    required this.lng,
    this.lastSeenPlace,
    required this.lastSeenAt,
    this.status = "active",
    this.reunitedAt,
    this.coverUrl,
    this.photos = const [],
    this.distanceKm,
    this.isMine = false,
    this.createdAt,
    this.expiresAt,
    this.owner,
  });

  bool get isReunited => status == "reunited";
  LatLng get point => LatLng(lat, lng);

  // the name , or "Lost cat" when the owner left it empty
  String get title {
    String name = petName?.trim() ?? "";
    if (name.isNotEmpty) return name;
    return switch (species) {
      "dog" => tr.lostDog,
      "cat" => tr.lostCat,
      "rabbit" => tr.lostRabbit,
      "hamster" => tr.lostHamster,
      _ => tr.lostPet,
    };
  }

  factory LostPost.fromJson(Map<String, dynamic> json) {
    var photos = List<String>.from(json["photos"] ?? const []);
    return LostPost(
      id: json["id"],
      petName: json["pet_name"],
      species: json["species"] ?? "other",
      breed: json["breed"],
      colour: json["colour"] ?? "",
      specialFeatures: json["special_features"],
      lat: _toDouble(json["last_seen_lat"]) ?? 0,
      lng: _toDouble(json["last_seen_lng"]) ?? 0,
      lastSeenPlace: json["last_seen_place"],
      lastSeenAt: _toDate(json["last_seen_at"]) ?? DateTime.now(),
      status: json["status"] ?? "active",
      reunitedAt: _toDate(json["reunited_at"]),
      coverUrl: json["cover_url"] ?? (photos.isEmpty ? null : photos.first),
      photos: photos,
      distanceKm: _toDouble(json["distance_km"]),
      isMine: json["is_mine"] == true,
      createdAt: _toDate(json["created_at"]),
      expiresAt: _toDate(json["expires_at"]),
      owner: json["owner"] is Map
          ? CommunityUser.fromJson(Map<String, dynamic>.from(json["owner"]))
          : null,
    );
  }
}

// species chips , distance and "last seen within" in the filter sheet
class LostFilter {
  final String? species;
  // null = any distance
  final double? withinKm;
  // 1 / 3 / 7 / 30 , null = any time
  final int? lastSeenDays;

  const LostFilter({this.species, this.withinKm, this.lastSeenDays});

  // options set in the sheet (species has its own chips)
  int get sheetCount =>
      (withinKm != null ? 1 : 0) + (lastSeenDays != null ? 1 : 0);

  bool get isEmpty => species == null && sheetCount == 0;

  LostFilter copyWith({
    String? species,
    bool clearSpecies = false,
    double? withinKm,
    bool clearWithinKm = false,
    int? lastSeenDays,
    bool clearLastSeenDays = false,
  }) {
    return LostFilter(
      species: clearSpecies ? null : (species ?? this.species),
      withinKm: clearWithinKm ? null : (withinKm ?? this.withinKm),
      lastSeenDays: clearLastSeenDays
          ? null
          : (lastSeenDays ?? this.lastSeenDays),
    );
  }

  Map<String, dynamic> toQuery({
    LatLng? me,
    int page = 1,
    int limit = 20,
  }) => {
    "species": ?species,
    "last_seen_days": ?lastSeenDays,
    if (me != null) ...{"lat": me.latitude, "lng": me.longitude},
    if (me != null && withinKm != null) "within_km": withinKm,
    "page": page,
    "limit": limit,
  };
}

// the body of POST / PUT /lost-found
class LostPostInput {
  final String species;
  final String petName;
  final String breed;
  final String colour;
  final String specialFeatures;
  final LatLng point;
  final String lastSeenPlace;
  final DateTime lastSeenAt;
  // server paths in order , the first is the cover
  final List<String> photos;

  const LostPostInput({
    required this.species,
    required this.petName,
    required this.breed,
    required this.colour,
    required this.specialFeatures,
    required this.point,
    required this.lastSeenPlace,
    required this.lastSeenAt,
    required this.photos,
  });

  Map<String, dynamic> toJson() => {
    "species": species,
    "pet_name": petName,
    "breed": breed,
    "colour": colour,
    "special_features": specialFeatures,
    "last_seen_lat": point.latitude,
    "last_seen_lng": point.longitude,
    "last_seen_place": lastSeenPlace,
    "last_seen_at": lastSeenAt.toUtc().toIso8601String(),
    "photos": photos,
  };
}

// ---------------------------------------------------------------------------
// Stray Adoption
// ---------------------------------------------------------------------------

class AdoptionAnimal {
  final int id;
  final String name;
  final String species;
  final String? breed;
  // male / female / unknown
  final String gender;
  // estimated age
  final int ageMonths;
  final bool vaccinated;
  final bool neutered;
  final String area;
  final double lat;
  final double lng;
  // available / adopted
  final String status;
  final String? coverUrl;
  final List<String> photos;
  final double? distanceKm;
  final bool isMine;
  final int applicationCount;
  final DateTime? createdAt;
  // detail only
  final String? healthNotes;
  final List<String> temperament;
  final String? careNeeds;
  // null = I have not applied , pending / approved / declined
  final String? myApplication;
  final String? adoptedByUid;
  final DateTime? adoptedAt;
  final CommunityUser? poster;

  const AdoptionAnimal({
    required this.id,
    required this.name,
    required this.species,
    this.breed,
    this.gender = "unknown",
    required this.ageMonths,
    this.vaccinated = false,
    this.neutered = false,
    required this.area,
    required this.lat,
    required this.lng,
    this.status = "available",
    this.coverUrl,
    this.photos = const [],
    this.distanceKm,
    this.isMine = false,
    this.applicationCount = 0,
    this.createdAt,
    this.healthNotes,
    this.temperament = const [],
    this.careNeeds,
    this.myApplication,
    this.adoptedByUid,
    this.adoptedAt,
    this.poster,
  });

  bool get isAdopted => status == "adopted";
  LatLng get point => LatLng(lat, lng);
  // the area is optional when posting
  String get areaLabel => area.isEmpty ? tr.areaNotSpecified : area;

  factory AdoptionAnimal.fromJson(Map<String, dynamic> json) {
    var photos = List<String>.from(json["photos"] ?? const []);
    return AdoptionAnimal(
      id: json["id"],
      name: json["name"] ?? "",
      species: json["species"] ?? "other",
      breed: json["breed"],
      gender: json["gender"] ?? "unknown",
      ageMonths: (json["age_months"] as num?)?.toInt() ?? 0,
      vaccinated: json["vaccinated"] == true,
      neutered: json["neutered"] == true,
      area: json["area"] ?? "",
      lat: _toDouble(json["lat"]) ?? 0,
      lng: _toDouble(json["lng"]) ?? 0,
      status: json["status"] ?? "available",
      coverUrl: json["cover_url"] ?? (photos.isEmpty ? null : photos.first),
      photos: photos,
      distanceKm: _toDouble(json["distance_km"]),
      isMine: json["is_mine"] == true,
      applicationCount: (json["application_count"] as num?)?.toInt() ?? 0,
      createdAt: _toDate(json["created_at"]),
      healthNotes: json["health_notes"],
      temperament: List<String>.from(json["temperament"] ?? const []),
      careNeeds: json["care_needs"],
      myApplication: json["my_application"],
      adoptedByUid: json["adopted_by_uid"],
      adoptedAt: _toDate(json["adopted_at"]),
      poster: json["poster"] is Map
          ? CommunityUser.fromJson(Map<String, dynamic>.from(json["poster"]))
          : null,
    );
  }
}

class AdoptionFilter {
  final String? species;
  final String? gender;
  // baby / young / adult / senior
  final String? age;
  final double? withinKm;

  const AdoptionFilter({this.species, this.gender, this.age, this.withinKm});

  int get sheetCount =>
      (gender != null ? 1 : 0) + (age != null ? 1 : 0) + (withinKm != null ? 1 : 0);

  bool get isEmpty => species == null && sheetCount == 0;

  AdoptionFilter copyWith({
    String? species,
    bool clearSpecies = false,
    String? gender,
    bool clearGender = false,
    String? age,
    bool clearAge = false,
    double? withinKm,
    bool clearWithinKm = false,
  }) {
    return AdoptionFilter(
      species: clearSpecies ? null : (species ?? this.species),
      gender: clearGender ? null : (gender ?? this.gender),
      age: clearAge ? null : (age ?? this.age),
      withinKm: clearWithinKm ? null : (withinKm ?? this.withinKm),
    );
  }

  Map<String, dynamic> toQuery({LatLng? me, int page = 1, int limit = 20}) => {
    "species": ?species,
    "gender": ?gender,
    "age": ?age,
    if (me != null) ...{"lat": me.latitude, "lng": me.longitude},
    if (me != null && withinKm != null) "within_km": withinKm,
    "page": page,
    "limit": limit,
  };
}

// the body of POST / PUT /adoptions
class AdoptionInput {
  final String name;
  final String species;
  final String breed;
  final String gender;
  final int ageMonths;
  final bool vaccinated;
  final bool neutered;
  final String healthNotes;
  final List<String> temperament;
  final String careNeeds;
  final LatLng point;
  final String area;
  final List<String> photos;

  const AdoptionInput({
    required this.name,
    required this.species,
    required this.breed,
    required this.gender,
    required this.ageMonths,
    required this.vaccinated,
    required this.neutered,
    required this.healthNotes,
    required this.temperament,
    required this.careNeeds,
    required this.point,
    required this.area,
    required this.photos,
  });

  Map<String, dynamic> toJson() => {
    "name": name,
    "species": species,
    "breed": breed,
    "gender": gender,
    "age_months": ageMonths,
    "vaccinated": vaccinated,
    "neutered": neutered,
    "health_notes": healthNotes,
    "temperament": temperament,
    "care_needs": careNeeds,
    "lat": point.latitude,
    "lng": point.longitude,
    "area": area,
    "photos": photos,
  };
}

// GET /adoptions/:id/applications
class AdoptionApplication {
  final int id;
  // pending / approved / declined
  final String status;
  final DateTime? createdAt;
  final CommunityUser applicant;

  const AdoptionApplication({
    required this.id,
    required this.status,
    this.createdAt,
    required this.applicant,
  });

  factory AdoptionApplication.fromJson(Map<String, dynamic> json) {
    return AdoptionApplication(
      id: json["id"],
      status: json["status"] ?? "pending",
      createdAt: _toDate(json["created_at"]),
      applicant: CommunityUser.fromJson(
        json["applicant"] is Map
            ? Map<String, dynamic>.from(json["applicant"])
            : null,
      ),
    );
  }
}

// a page of GET /lost-found or GET /adoptions
class CommunityPage<T> {
  final List<T> items;
  final bool hasMore;

  const CommunityPage({this.items = const [], this.hasMore = false});

  factory CommunityPage.fromJson(
    Map<String, dynamic> json,
    T Function(Map<String, dynamic>) item,
  ) {
    return CommunityPage(
      items: (json["items"] as List? ?? const [])
          .map((x) => item(Map<String, dynamic>.from(x)))
          .toList(),
      hasMore: json["has_more"] == true,
    );
  }
}
