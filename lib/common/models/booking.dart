// num from json -> double (the server sends 25 or 25.5)
double? _toDouble(dynamic value) =>
    value == null ? null : (value as num).toDouble();

DateTime? _local(String? iso) =>
    iso == null ? null : DateTime.tryParse(iso)?.toLocal();

// GET /bookings , GET /sitter/requests response
class BookingListResponseEntity {
  int? code;
  String? msg;
  List<BookingItem>? data;

  BookingListResponseEntity({this.code, this.msg, this.data});

  factory BookingListResponseEntity.fromJson(Map<String, dynamic> json) {
    return BookingListResponseEntity(
      code: json["code"],
      msg: json["msg"],
      data: json["data"] == null
          ? null
          : List<BookingItem>.from(
              (json["data"] as List).map((x) => BookingItem.fromJson(x)),
            ),
    );
  }
}

// GET /bookings/:id , POST /bookings , cancel , accept ... response
class BookingResponseEntity {
  int? code;
  String? msg;
  BookingItem? data;

  BookingResponseEntity({this.code, this.msg, this.data});

  factory BookingResponseEntity.fromJson(Map<String, dynamic> json) {
    return BookingResponseEntity(
      code: json["code"],
      msg: json["msg"],
      data: json["data"] == null ? null : BookingItem.fromJson(json["data"]),
    );
  }
}

class BookingPet {
  int? id;
  String? name;
  String? species;
  String? photo_url;

  BookingPet({this.id, this.name, this.species, this.photo_url});

  factory BookingPet.fromJson(Map<String, dynamic> json) {
    return BookingPet(
      id: json["id"],
      name: json["name"],
      species: json["species"],
      photo_url: json["photo_url"],
    );
  }
}

// one step of the status timeline on the booking detail
class BookingTimelineEntry {
  String? status;
  String? note;
  String? created_at;

  BookingTimelineEntry({this.status, this.note, this.created_at});

  factory BookingTimelineEntry.fromJson(Map<String, dynamic> json) {
    return BookingTimelineEntry(
      status: json["status"],
      note: json["note"],
      created_at: json["created_at"],
    );
  }

  DateTime? get createdAtLocal => _local(created_at);
}

// a vet visit / hotel stay saved by the owner , or a sitter booking made in the app
class BookingItem {
  int? id;
  // vet , hotel , sitter
  String? type;
  // pending , accepted , rejected , in_progress , completed , cancelled
  String? status;
  // owner , sitter : who is looking at it
  String? role;
  String? title;
  // sitter : home_visit , feeding , walking , overnight , sitter_place
  String? service;
  String? start_at;
  String? end_at;
  double? price;
  String? notes;
  String? diet;
  String? medication;
  String? emergency_contact;
  String? cancel_reason;
  // vet / hotel : the place found on the map
  String? place_name;
  String? place_phone;
  String? place_address;
  double? place_lat;
  double? place_lng;
  int? sitter_id;
  String? sitter_name;
  String? sitter_phone;
  String? sitter_avatar;
  // Firebase uids , for the chat in Messages
  String? sitter_uid;
  String? owner_uid;
  String? owner_avatar;
  String? owner_name;
  String? owner_phone;
  List<BookingPet> pets;
  int? review_rating;
  String? review_comment;
  bool can_cancel;
  bool can_review;
  bool has_chat;
  // detail only
  List<BookingTimelineEntry> timeline;

  BookingItem({
    this.id,
    this.type,
    this.status,
    this.role,
    this.title,
    this.service,
    this.start_at,
    this.end_at,
    this.price,
    this.notes,
    this.diet,
    this.medication,
    this.emergency_contact,
    this.cancel_reason,
    this.place_name,
    this.place_phone,
    this.place_address,
    this.place_lat,
    this.place_lng,
    this.sitter_id,
    this.sitter_name,
    this.sitter_phone,
    this.sitter_avatar,
    this.sitter_uid,
    this.owner_uid,
    this.owner_avatar,
    this.owner_name,
    this.owner_phone,
    this.pets = const [],
    this.review_rating,
    this.review_comment,
    this.can_cancel = false,
    this.can_review = false,
    this.has_chat = false,
    this.timeline = const [],
  });

  factory BookingItem.fromJson(Map<String, dynamic> json) {
    var review = json["review"];
    return BookingItem(
      id: json["id"],
      type: json["type"],
      status: json["status"],
      role: json["role"],
      title: json["title"],
      service: json["service"],
      start_at: json["start_at"],
      end_at: json["end_at"],
      price: _toDouble(json["price"]),
      notes: json["notes"],
      diet: json["diet"],
      medication: json["medication"],
      emergency_contact: json["emergency_contact"],
      cancel_reason: json["cancel_reason"],
      place_name: json["place_name"],
      place_phone: json["place_phone"],
      place_address: json["place_address"],
      place_lat: _toDouble(json["place_lat"]),
      place_lng: _toDouble(json["place_lng"]),
      sitter_id: json["sitter_id"],
      sitter_name: json["sitter_name"],
      sitter_phone: json["sitter_phone"],
      sitter_avatar: json["sitter_avatar"],
      sitter_uid: json["sitter_uid"],
      owner_uid: json["owner_uid"],
      owner_avatar: json["owner_avatar"],
      owner_name: json["owner_name"],
      owner_phone: json["owner_phone"],
      pets: json["pets"] == null
          ? []
          : List<BookingPet>.from(
              (json["pets"] as List).map((x) => BookingPet.fromJson(x)),
            ),
      review_rating: review?["rating"],
      review_comment: review?["comment"],
      can_cancel: json["can_cancel"] ?? false,
      can_review: json["can_review"] ?? false,
      has_chat: json["has_chat"] ?? false,
      timeline: json["timeline"] == null
          ? []
          : List<BookingTimelineEntry>.from(
              (json["timeline"] as List).map(
                (x) => BookingTimelineEntry.fromJson(x),
              ),
            ),
    );
  }

  DateTime? get startAtLocal => _local(start_at);

  DateTime? get endAtLocal => _local(end_at);

  bool get isSitterView => role == "sitter";

  // accepted (or an older in_progress) and its start time has come
  bool canCompleteAt(DateTime now) {
    var start = startAtLocal;
    return (status == "accepted" || status == "in_progress") &&
        start != null &&
        !start.isAfter(now);
  }

  // exp : "Milo, Luna"
  String get petNames => pets.map((p) => p.name ?? "").join(", ");
}

// GET /sitters response
class SitterListResponseEntity {
  int? code;
  String? msg;
  List<SitterItem>? data;

  SitterListResponseEntity({this.code, this.msg, this.data});

  factory SitterListResponseEntity.fromJson(Map<String, dynamic> json) {
    return SitterListResponseEntity(
      code: json["code"],
      msg: json["msg"],
      data: json["data"] == null
          ? null
          : List<SitterItem>.from(
              (json["data"] as List).map((x) => SitterItem.fromJson(x)),
            ),
    );
  }
}

class SitterService {
  // home_visit , feeding , walking , overnight , sitter_place
  String service;
  double price;
  // visit , hour , night
  String unit;

  SitterService({
    required this.service,
    required this.price,
    this.unit = "visit",
  });

  factory SitterService.fromJson(Map<String, dynamic> json) {
    return SitterService(
      service: json["service"],
      price: _toDouble(json["price"]) ?? 0,
      unit: json["unit"] ?? "visit",
    );
  }
}

class SitterReview {
  int? id;
  int? rating;
  String? comment;
  String? user_name;
  String? created_at;

  SitterReview({
    this.id,
    this.rating,
    this.comment,
    this.user_name,
    this.created_at,
  });

  factory SitterReview.fromJson(Map<String, dynamic> json) {
    return SitterReview(
      id: json["id"],
      rating: json["rating"],
      comment: json["comment"],
      user_name: json["user_name"],
      created_at: json["created_at"],
    );
  }

  DateTime? get createdAtLocal => _local(created_at);
}

// my paid sitter subscription (Stripe) , only on GET /sitter/me
class SitterSubscription {
  // Stripe's status : active , past_due , canceled ...
  final String status;
  // paid until
  final DateTime? periodEnd;
  // cancelled , stays active until periodEnd
  final bool cancelAtPeriodEnd;

  const SitterSubscription({
    required this.status,
    this.periodEnd,
    this.cancelAtPeriodEnd = false,
  });

  bool get paymentFailed => status == "past_due" || status == "unpaid";

  factory SitterSubscription.fromJson(Map<String, dynamic> json) {
    return SitterSubscription(
      status: json["status"] ?? "",
      periodEnd: _local(json["period_end"]),
      cancelAtPeriodEnd: json["cancel_at_period_end"] ?? false,
    );
  }
}

// a sitter with an active subscription (the list) , or the full profile (GET /sitters/:id , GET /sitter/me)
class SitterItem {
  int? id;
  String? name;
  String? avatar;
  String? bio;
  int experience_years;
  List<String> animal_types;
  String? service_area;
  double? lat;
  double? lng;
  // has a paid subscription right now , owners can find and book them
  bool active;
  // null = never subscribed
  SitterSubscription? subscription;
  double rating;
  int review_count;
  double? min_price;
  double? distance_km;
  List<SitterService> services;
  // profile only
  List<SitterReview> reviews;
  bool is_me;

  SitterItem({
    this.id,
    this.name,
    this.avatar,
    this.bio,
    this.experience_years = 0,
    this.animal_types = const [],
    this.service_area,
    this.lat,
    this.lng,
    this.active = false,
    this.subscription,
    this.rating = 0,
    this.review_count = 0,
    this.min_price,
    this.distance_km,
    this.services = const [],
    this.reviews = const [],
    this.is_me = false,
  });

  factory SitterItem.fromJson(Map<String, dynamic> json) {
    return SitterItem(
      id: json["id"],
      name: json["name"],
      avatar: json["avatar"],
      bio: json["bio"],
      experience_years: json["experience_years"] ?? 0,
      animal_types: json["animal_types"] == null
          ? []
          : List<String>.from(json["animal_types"]),
      service_area: json["service_area"],
      lat: _toDouble(json["lat"]),
      lng: _toDouble(json["lng"]),
      active: json["active"] ?? false,
      subscription: json["subscription"] == null
          ? null
          : SitterSubscription.fromJson(json["subscription"]),
      rating: _toDouble(json["rating"]) ?? 0,
      review_count: json["review_count"] ?? 0,
      min_price: _toDouble(json["min_price"]),
      distance_km: _toDouble(json["distance_km"]),
      services: json["services"] == null
          ? []
          : List<SitterService>.from(
              (json["services"] as List).map((x) => SitterService.fromJson(x)),
            ),
      reviews: json["reviews"] == null
          ? []
          : List<SitterReview>.from(
              (json["reviews"] as List).map((x) => SitterReview.fromJson(x)),
            ),
      is_me: json["is_me"] ?? false,
    );
  }

  // has paid at least once : keeps the sitter side , to finish accepted bookings after it ended
  bool get hasSubscribed => subscription != null;

  SitterService? serviceOf(String service) {
    for (var s in services) {
      if (s.service == service) return s;
    }
    return null;
  }
}
