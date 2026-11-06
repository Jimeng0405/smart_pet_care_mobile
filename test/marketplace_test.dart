import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:smart_pet_care/common/models/entities.dart';
import 'package:smart_pet_care/common/services/deep_links.dart';
import 'package:smart_pet_care/common/utils/date_format.dart';
import 'package:smart_pet_care/common/utils/price_format.dart';

void main() {
  // the app loads the date names at start (main.dart) , dates are language aware
  setUpAll(() => initializeDateFormatting());

  group('formatRM', () {
    test('whole numbers have no decimals , thousands get commas', () {
      expect(formatRM(170), 'RM170');
      expect(formatRM(139000), 'RM139,000');
      expect(formatRM(1000000), 'RM1,000,000');
      expect(formatRM(0), 'RM0');
    });

    test('cents keep 2 decimals', () {
      expect(formatRM(12.5), 'RM12.50');
      expect(formatRM(1234.99), 'RM1,234.99');
    });
  });

  group('listing models', () {
    test('GET /listings card , NUMERIC prices come as strings', () {
      var page = ListingPage.fromJson({
        "items": [
          {
            "id": 2,
            "title": "Slow feeder dog bowl",
            "price": "18.00",
            "original_price": "25.00",
            "location": "Bangsar South",
            "status": "active",
            "condition": "used",
            "category": "feeding_equipment",
            "cover_url": "uploads/listings/a.jpg",
            "is_favourite": true,
            "is_mine": false,
            "created_at": DateTime.now().toUtc().toIso8601String(),
          },
        ],
        "has_more": true,
      });
      expect(page.hasMore, isTrue);
      var card = page.items.single;
      expect(card.price, 18);
      expect(card.originalPrice, 25);
      expect(card.isFavourite, isTrue);
      expect(card.isJustListed, isTrue);
      expect(card.isSold, isFalse);
      expect(card.copyWith(isFavourite: false).isFavourite, isFalse);
    });

    test('GET /listings/:id detail with seller , rating and photos', () {
      var d = ListingDetail.fromJson({
        "id": 9,
        "title": "Cat bed",
        "description": null,
        "price": 30,
        "original_price": null,
        "category": "beds",
        "condition": "used",
        "location": "Cheras",
        "status": "sold",
        "photos": ["uploads/listings/1.jpg", "uploads/listings/2.jpg"],
        "is_favourite": false,
        "is_mine": false,
        "sold_to_uid": "buyer-uid",
        "rating": {"stars": 4, "comment": "Smooth deal"},
        "seller": {
          "uid": "seller-uid",
          "name": "JM",
          "avatar": null,
          "rating_avg": 4.5,
          "rating_count": 2,
        },
        "share_url": "http://192.168.1.33:8000/l/9",
      });
      expect(d.isSold, isTrue);
      expect(d.coverUrl, "uploads/listings/1.jpg");
      expect(d.categoryName, "Beds");
      expect(d.ratingStars, 4);
      expect(d.ratingComment, "Smooth deal");
      expect(d.seller.ratingAvg, 4.5);
      expect(d.seller.ratingCount, 2);
      expect(d.soldToUid, "buyer-uid");
    });

    test('filter query only sends what is set', () {
      var f = const ListingFilter();
      expect(f.toQuery(), {"sort": "newest", "page": 1, "limit": 20});
      expect(f.sheetCount, 0);

      f = f.copyWith(
        query: "  leash ",
        category: "collars_leashes",
        minPrice: 10,
        condition: "new",
        sort: "price_asc",
      );
      expect(f.toQuery(page: 2), {
        "q": "leash",
        "category": "collars_leashes",
        "min_price": 10.0,
        "condition": "new",
        "sort": "price_asc",
        "page": 2,
        "limit": 20,
      });
      // price range , condition , sort (category has its own chips)
      expect(f.sheetCount, 3);

      f = f.copyWith(
        clearCategory: true,
        clearMinPrice: true,
        clearCondition: true,
      );
      expect(f.category, isNull);
      expect(f.minPrice, isNull);
      expect(f.condition, isNull);
      expect(f.query, "  leash ");
    });
  });

  group('direct chat', () {
    test('chat ids', () {
      expect(DirectChat.listingChatId(12, "buyer"), "listing_12_buyer");
      // same id whoever starts the chat
      expect(DirectChat.directChatId("b", "a"), "dm_a_b");
      expect(DirectChat.directChatId("a", "b"), "dm_a_b");
    });

    test('a plain chat has no listing and no rating', () {
      var chat = DirectChat(
        id: "dm_a_b",
        members: const ["a", "b"],
        names: const {"a": "Ann", "b": "Ben"},
        unread: const {"a": 3},
      );
      expect(chat.otherName("a"), "Ben");
      expect(chat.otherUid("b"), "a");
      expect(chat.unreadFor("a"), 3);
      expect(chat.unreadFor("b"), 0);
      expect(chat.listing, isNull);
      expect(chat.canRate("a"), isFalse);
    });

    test('only the buyer the listing was sold to can rate', () {
      var chat = DirectChat(
        id: "listing_12_buyer",
        members: const ["seller", "buyer"],
        names: const {"seller": "Sam", "buyer": "Bea"},
        listing: const ChatListing(
          id: 12,
          title: "Leash",
          price: 35,
          sellerUid: "seller",
          buyerUid: "buyer",
        ),
        soldToBuyer: true,
      );
      expect(chat.isSellerOfListing("seller"), isTrue);
      expect(chat.canRate("buyer"), isTrue);
      expect(chat.canRate("seller"), isFalse);
    });
  });

  group('deep links', () {
    test('share links open the listing', () {
      expect(
        DeepLinks.listingIdFrom(Uri.parse("smartpetcare://listing/42")),
        42,
      );
      expect(
        DeepLinks.listingIdFrom(Uri.parse("http://192.168.1.33:8000/l/7")),
        7,
      );
      expect(
        DeepLinks.listingIdFrom(Uri.parse("https://example.com/l/abc")),
        isNull,
      );
      expect(
        DeepLinks.listingIdFrom(Uri.parse("smartpetcare://other/42")),
        isNull,
      );
      expect(
        DeepLinks.listingIdFrom(Uri.parse("smartpetcare://listing")),
        isNull,
      );
    });
  });

  group('listedAgo', () {
    test('wording by age', () {
      var now = DateTime.now();
      expect(
        listedAgo(now.subtract(const Duration(minutes: 5))),
        "Just listed",
      );
      expect(
        listedAgo(now.subtract(const Duration(hours: 1))),
        "Listed 1 hour ago",
      );
      expect(
        listedAgo(now.subtract(const Duration(hours: 5))),
        "Listed 5 hours ago",
      );
      expect(
        listedAgo(now.subtract(const Duration(days: 3))),
        "Listed 3 days ago",
      );
      expect(
        listedAgo(now.subtract(const Duration(days: 30))),
        startsWith("Listed on "),
      );
    });
  });
}
