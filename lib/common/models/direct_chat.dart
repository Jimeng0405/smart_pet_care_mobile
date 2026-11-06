import 'package:cloud_firestore/cloud_firestore.dart';

// One-to-one chat between two users , stored in Firestore :
//   chats/{chatId}                     DirectChat
//   chats/{chatId}/messages/{auto id}  DirectMessage
// It is a normal chat (buyer / seller , owner / pet sitter , ...).
// A chat started from a marketplace listing also carries that listing
// (shown pinned on top , and used for "mark as sold" + rating the seller).
// see firestore.rules for who may read / write

DateTime? _time(dynamic value) => value is Timestamp ? value.toDate() : null;

Map<String, String> _stringMap(dynamic value) {
  var map = <String, String>{};
  if (value is Map) {
    value.forEach((k, v) {
      if (v is String) map[k.toString()] = v;
    });
  }
  return map;
}

// the listing a chat was started from
class ChatListing {
  final int id;
  final String title;
  final double price;
  final String? photo;
  final String sellerUid;
  final String buyerUid;

  const ChatListing({
    required this.id,
    required this.title,
    required this.price,
    this.photo,
    required this.sellerUid,
    required this.buyerUid,
  });
}

class DirectChat {
  final String id;
  // the two user uids
  final List<String> members;
  final Map<String, String> names;
  final Map<String, String> avatars;
  final String? lastMessage;
  final String? lastSenderUid;
  final DateTime? lastAt;
  // unread count per user uid
  final Map<String, int> unread;
  // null = a plain chat
  final ChatListing? listing;
  // listing chats : the seller picked this buyer on "Mark as sold" -> the buyer may rate
  final bool soldToBuyer;
  final bool rated;
  final bool ratingDismissed;

  const DirectChat({
    required this.id,
    required this.members,
    this.names = const {},
    this.avatars = const {},
    this.lastMessage,
    this.lastSenderUid,
    this.lastAt,
    this.unread = const {},
    this.listing,
    this.soldToBuyer = false,
    this.rated = false,
    this.ratingDismissed = false,
  });

  // one chat per listing per buyer
  static String listingChatId(int listingId, String buyerUid) =>
      "listing_${listingId}_$buyerUid";

  // one plain chat per pair of users , the same id whoever starts it
  static String directChatId(String a, String b) {
    var pair = [a, b]..sort();
    return "dm_${pair[0]}_${pair[1]}";
  }

  String otherUid(String me) =>
      members.firstWhere((m) => m != me, orElse: () => me);
  String otherName(String me) => names[otherUid(me)] ?? "Pet Care User";
  String? otherAvatar(String me) => avatars[otherUid(me)];
  int unreadFor(String uid) => unread[uid] ?? 0;

  bool isSellerOfListing(String uid) => listing?.sellerUid == uid;

  // the buyer sees the optional "Rate seller" card
  bool canRate(String me) =>
      listing != null &&
      listing!.buyerUid == me &&
      soldToBuyer &&
      !rated &&
      !ratingDismissed;

  factory DirectChat.fromFirestore(DocumentSnapshot<Map<String, dynamic>> doc) {
    var d = doc.data() ?? const {};
    var unread = <String, int>{};
    if (d["unread"] is Map) {
      (d["unread"] as Map).forEach((k, v) {
        if (v is num) unread[k.toString()] = v.toInt();
      });
    }
    ChatListing? listing;
    if (d["listing_id"] is num) {
      listing = ChatListing(
        id: (d["listing_id"] as num).toInt(),
        title: d["listing_title"] ?? "",
        price: (d["listing_price"] as num?)?.toDouble() ?? 0,
        photo: d["listing_photo"],
        sellerUid: d["seller_uid"] ?? "",
        buyerUid: d["buyer_uid"] ?? "",
      );
    }
    return DirectChat(
      id: doc.id,
      members: List<String>.from(d["members"] ?? const []),
      names: _stringMap(d["names"]),
      avatars: _stringMap(d["avatars"]),
      lastMessage: d["last_message"],
      lastSenderUid: d["last_sender_uid"],
      // a write that has not reached the server yet has no time , use now
      lastAt:
          _time(d["last_at"]) ??
          (doc.metadata.hasPendingWrites ? DateTime.now() : null),
      unread: unread,
      listing: listing,
      soldToBuyer: d["sold_to_buyer"] == true,
      rated: d["rated"] == true,
      ratingDismissed: d["rating_dismissed"] == true,
    );
  }
}

enum DirectMessageType {
  text,
  // "marked this item as sold to you" , sent by the seller
  sold,
  // "rated the seller ★★★★★" , sent by the buyer
  rated,
}

class DirectMessage {
  final String id;
  final String senderUid;
  final String text;
  final DirectMessageType type;
  final DateTime? createdAt;
  // still on the phone , not on the server yet
  final bool pending;

  const DirectMessage({
    required this.id,
    required this.senderUid,
    required this.text,
    this.type = DirectMessageType.text,
    this.createdAt,
    this.pending = false,
  });

  factory DirectMessage.fromFirestore(
    DocumentSnapshot<Map<String, dynamic>> doc,
  ) {
    var d = doc.data() ?? const {};
    bool pending = doc.metadata.hasPendingWrites;
    return DirectMessage(
      id: doc.id,
      senderUid: d["sender_uid"] ?? "",
      text: d["text"] ?? "",
      type: DirectMessageType.values.firstWhere(
        (t) => t.name == d["type"],
        orElse: () => DirectMessageType.text,
      ),
      // a just-sent message has no server time yet , show the phone's time until it arrives
      createdAt: _time(d["created_at"]) ?? (pending ? DateTime.now() : null),
      pending: pending,
    );
  }
}
