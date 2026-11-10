import 'package:smart_pet_care/common/utils/app_locale.dart';

// Marketplace models , see the backend's /listings routes

double? _toDouble(dynamic value) {
  if (value == null) return null;
  if (value is num) return value.toDouble();
  return double.tryParse(value.toString());
}

DateTime? _toDate(dynamic value) {
  if (value == null) return null;
  return DateTime.tryParse(value.toString())?.toLocal();
}

// the fixed categories , slug is what the server stores
class ListingCategory {
  final String slug;
  // the server's (English) name , only used for a category the app doesn't know
  final String serverName;

  const ListingCategory({required this.slug, required String name})
    : serverName = name;

  // in the app's language
  String get name => switch (slug) {
    "food_treats" => tr.catFoodTreats,
    "toys" => tr.catToys,
    "collars_leashes" => tr.catCollarsLeashes,
    "beds" => tr.catBeds,
    "feeding_equipment" => tr.catFeedingEquipment,
    "others" => tr.catOthers,
    _ => serverName,
  };

  factory ListingCategory.fromJson(Map<String, dynamic> json) {
    return ListingCategory(slug: json["slug"], name: json["name"]);
  }

  // shown before GET /listings/categories answers (and when it fails) , same as the server's table
  static const List<ListingCategory> defaults = [
    ListingCategory(slug: "food_treats", name: "Food & Treats"),
    ListingCategory(slug: "toys", name: "Toys"),
    ListingCategory(slug: "collars_leashes", name: "Collars & Leashes"),
    ListingCategory(slug: "beds", name: "Beds"),
    ListingCategory(slug: "feeding_equipment", name: "Feeding Equipment"),
    ListingCategory(slug: "others", name: "Others"),
  ];

  static String nameOf(String? slug) {
    for (var c in defaults) {
      if (c.slug == slug) return c.name;
    }
    return tr.catOthers;
  }
}

// one card in the grid (browse , search , wishlist , my listings)
class ListingCard {
  final int id;
  final String title;
  final double price;
  // the price before it was lowered , shown crossed out
  final double? originalPrice;
  final String location;
  // active / sold
  final String status;
  final String condition;
  final String category;
  final String? coverUrl;
  final bool isFavourite;
  final bool isMine;
  final DateTime? createdAt;

  const ListingCard({
    required this.id,
    required this.title,
    required this.price,
    this.originalPrice,
    this.location = "",
    this.status = "active",
    this.condition = "used",
    this.category = "others",
    this.coverUrl,
    this.isFavourite = false,
    this.isMine = false,
    this.createdAt,
  });

  bool get isSold => status == "sold";

  // "Just listed" badge , like Facebook Marketplace
  bool get isJustListed =>
      createdAt != null && DateTime.now().difference(createdAt!).inHours < 24;

  factory ListingCard.fromJson(Map<String, dynamic> json) {
    return ListingCard(
      id: json["id"],
      title: json["title"] ?? "",
      price: _toDouble(json["price"]) ?? 0,
      originalPrice: _toDouble(json["original_price"]),
      location: json["location"] ?? "",
      status: json["status"] ?? "active",
      condition: json["condition"] ?? "used",
      category: json["category"] ?? "others",
      coverUrl: json["cover_url"],
      isFavourite: json["is_favourite"] == true,
      isMine: json["is_mine"] == true,
      createdAt: _toDate(json["created_at"]),
    );
  }

  ListingCard copyWith({bool? isFavourite}) {
    return ListingCard(
      id: id,
      title: title,
      price: price,
      originalPrice: originalPrice,
      location: location,
      status: status,
      condition: condition,
      category: category,
      coverUrl: coverUrl,
      isFavourite: isFavourite ?? this.isFavourite,
      isMine: isMine,
      createdAt: createdAt,
    );
  }
}

class ListingSeller {
  // firebase uid , used for the Firestore chat
  final String uid;
  final String name;
  final String? avatar;
  // null = no ratings yet
  final double? ratingAvg;
  final int ratingCount;

  const ListingSeller({
    required this.uid,
    required this.name,
    this.avatar,
    this.ratingAvg,
    this.ratingCount = 0,
  });

  factory ListingSeller.fromJson(Map<String, dynamic> json) {
    return ListingSeller(
      uid: json["uid"] ?? "",
      name: json["name"] ?? tr.defaultUserName,
      avatar: json["avatar"],
      ratingAvg: _toDouble(json["rating_avg"]),
      ratingCount: json["rating_count"] ?? 0,
    );
  }
}

// GET /listings/:id
class ListingDetail {
  final int id;
  final String title;
  final String? description;
  final double price;
  final double? originalPrice;
  final String category;
  final String condition;
  final String location;
  final String status;
  // in order , the first one is the cover
  final List<String> photos;
  final bool isFavourite;
  final bool isMine;
  // the chat buyer the seller picked on "Mark as sold"
  final String? soldToUid;
  // the rating left for this sale , null = not rated
  final int? ratingStars;
  final String? ratingComment;
  final ListingSeller seller;
  final String shareUrl;
  final DateTime? createdAt;

  const ListingDetail({
    required this.id,
    required this.title,
    this.description,
    required this.price,
    this.originalPrice,
    required this.category,
    required this.condition,
    required this.location,
    required this.status,
    required this.photos,
    required this.isFavourite,
    required this.isMine,
    this.soldToUid,
    this.ratingStars,
    this.ratingComment,
    required this.seller,
    required this.shareUrl,
    this.createdAt,
  });

  bool get isSold => status == "sold";
  String? get coverUrl => photos.isEmpty ? null : photos.first;
  String get categoryName => ListingCategory.nameOf(category);

  factory ListingDetail.fromJson(Map<String, dynamic> json) {
    var rating = json["rating"];
    return ListingDetail(
      id: json["id"],
      title: json["title"] ?? "",
      description: json["description"],
      price: _toDouble(json["price"]) ?? 0,
      originalPrice: _toDouble(json["original_price"]),
      category: json["category"] ?? "others",
      condition: json["condition"] ?? "used",
      location: json["location"] ?? "",
      status: json["status"] ?? "active",
      photos: List<String>.from(json["photos"] ?? const []),
      isFavourite: json["is_favourite"] == true,
      isMine: json["is_mine"] == true,
      soldToUid: json["sold_to_uid"],
      ratingStars: rating is Map ? rating["stars"] : null,
      ratingComment: rating is Map ? rating["comment"] : null,
      seller: ListingSeller.fromJson(json["seller"] ?? const {}),
      shareUrl: json["share_url"] ?? "",
      createdAt: _toDate(json["created_at"]),
    );
  }

  ListingDetail copyWith({bool? isFavourite}) {
    return ListingDetail(
      id: id,
      title: title,
      description: description,
      price: price,
      originalPrice: originalPrice,
      category: category,
      condition: condition,
      location: location,
      status: status,
      photos: photos,
      isFavourite: isFavourite ?? this.isFavourite,
      isMine: isMine,
      soldToUid: soldToUid,
      ratingStars: ratingStars,
      ratingComment: ratingComment,
      seller: seller,
      shareUrl: shareUrl,
      createdAt: createdAt,
    );
  }
}

// GET /listings response
class ListingPage {
  final List<ListingCard> items;
  final bool hasMore;

  const ListingPage({this.items = const [], this.hasMore = false});

  factory ListingPage.fromJson(Map<String, dynamic> json) {
    return ListingPage(
      items: List<ListingCard>.from(
        (json["items"] as List? ?? const []).map(
          (x) => ListingCard.fromJson(x),
        ),
      ),
      hasMore: json["has_more"] == true,
    );
  }
}

// filter sheet + category chips + search text
class ListingFilter {
  final String? query;
  final String? category;
  final double? minPrice;
  final double? maxPrice;
  // new / used , null = any
  final String? condition;
  // newest / price_asc / price_desc
  final String sort;

  const ListingFilter({
    this.query,
    this.category,
    this.minPrice,
    this.maxPrice,
    this.condition,
    this.sort = "newest",
  });

  // how many filter-sheet options are set (category has its own chips)
  int get sheetCount =>
      (minPrice != null || maxPrice != null ? 1 : 0) +
      (condition != null ? 1 : 0) +
      (sort != "newest" ? 1 : 0);

  Map<String, dynamic> toQuery({int page = 1, int limit = 20}) {
    String? q = query?.trim();
    return {
      if (q != null && q.isNotEmpty) "q": q,
      "category": ?category,
      "min_price": ?minPrice,
      "max_price": ?maxPrice,
      "condition": ?condition,
      "sort": sort,
      "page": page,
      "limit": limit,
    };
  }

  // nullable fields : pass clearX to set them back to null
  ListingFilter copyWith({
    String? query,
    String? category,
    bool clearCategory = false,
    double? minPrice,
    bool clearMinPrice = false,
    double? maxPrice,
    bool clearMaxPrice = false,
    String? condition,
    bool clearCondition = false,
    String? sort,
  }) {
    return ListingFilter(
      query: query ?? this.query,
      category: clearCategory ? null : (category ?? this.category),
      minPrice: clearMinPrice ? null : (minPrice ?? this.minPrice),
      maxPrice: clearMaxPrice ? null : (maxPrice ?? this.maxPrice),
      condition: clearCondition ? null : (condition ?? this.condition),
      sort: sort ?? this.sort,
    );
  }
}

// the body of POST / PUT /listings
class ListingInput {
  final String title;
  final String description;
  final double price;
  final String category;
  final String condition;
  final String location;
  // server paths ('uploads/listings/...') in order , the first is the cover
  final List<String> photos;

  const ListingInput({
    required this.title,
    required this.description,
    required this.price,
    required this.category,
    required this.condition,
    required this.location,
    required this.photos,
  });

  Map<String, dynamic> toJson() => {
    "title": title,
    "description": description,
    "price": price,
    "category": category,
    "condition": condition,
    "location": location,
    "photos": photos,
  };
}
