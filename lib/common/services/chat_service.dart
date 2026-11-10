import 'package:smart_pet_care/common/utils/app_locale.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:smart_pet_care/common/models/entities.dart';
import 'package:smart_pet_care/common/services/http_util.dart';
import 'package:smart_pet_care/pages/global.dart';

// One-to-one chats in Firestore (see DirectChat for the layout , firestore.rules for access).
//
// Writes are NOT awaited : Firestore saves them on the phone straight away (the chat shows
// them at once) and sends them when the connection is there. Awaiting them would freeze the
// app on a slow / offline network , exp : a router that takes 5s+ to answer DNS.
// Errors (exp : rules not published) still arrive later and are passed to [onError].
class ChatService {
  static final FirebaseFirestore _db = FirebaseFirestore.instance;

  static CollectionReference<Map<String, dynamic>> get _chats =>
      _db.collection('chats');

  static CollectionReference<Map<String, dynamic>> _messages(String chatId) =>
      _chats.doc(chatId).collection('messages');

  static String? get myUid => FirebaseAuth.instance.currentUser?.uid;

  // the name / photo the other person sees , from the profile saved at sign in
  static String get myName {
    try {
      String? name = Global.storageService.getUserProfile().name;
      if (name != null && name.trim().isNotEmpty) return name.trim();
    } catch (_) {
      // no saved profile , use firebase below
    }
    var user = FirebaseAuth.instance.currentUser;
    return user?.displayName ?? user?.phoneNumber ?? tr.defaultUserName;
  }

  static String? get myAvatar {
    try {
      String? avatar = Global.storageService.getUserProfile().avatar;
      if (avatar != null && avatar.isNotEmpty) return avatar;
    } catch (_) {
      // no saved profile
    }
    return FirebaseAuth.instance.currentUser?.photoURL;
  }

  static void _logError(Object e) => debugPrint("chat write failed: $e");

  // every chat I'm in , live (from the phone's cache first , then the server)
  static Stream<List<DirectChat>> watchMyChats(String uid) => _chats
      .where('members', arrayContains: uid)
      .snapshots()
      .map((s) => s.docs.map(DirectChat.fromFirestore).toList());

  static Stream<DirectChat?> watchChat(String chatId) => _chats
      .doc(chatId)
      .snapshots(includeMetadataChanges: true)
      // "does not exist" only counts when the server says so , not an empty cache
      .where((d) => d.exists || !d.metadata.isFromCache)
      .map((d) => d.exists ? DirectChat.fromFirestore(d) : null);

  // newest first (the chat list is reversed)
  // A brand-new chat is still on its way to the server when its page opens , and until it
  // arrives the rules refuse its messages. That refusal ends the listener , so listen again
  // once the chat is saved. Refused again = a real problem , shown on the page.
  static Stream<List<DirectMessage>> watchMessages(String chatId) async* {
    bool retried = false;
    while (true) {
      try {
        await for (var s
            in _messages(chatId)
                .orderBy('created_at', descending: true)
                .limit(300)
                .snapshots(includeMetadataChanges: true)) {
          yield s.docs.map(DirectMessage.fromFirestore).toList();
        }
        return;
      } on FirebaseException catch (e) {
        if (retried ||
            e.code != 'permission-denied' ||
            !await _isSavedOnServer(chatId)) {
          rethrow;
        }
        retried = true;
      }
    }
  }

  // waits for the phone's pending write of this chat to reach the server
  static Future<bool> _isSavedOnServer(String chatId) async {
    var doc = await _chats
        .doc(chatId)
        .snapshots(includeMetadataChanges: true)
        .firstWhere((d) => !d.metadata.hasPendingWrites)
        .timeout(const Duration(seconds: 20));
    return doc.exists;
  }

  // "Chat with seller" : creates the chat , or refreshes the listing copy on it.
  // Returns the chat id straight away , no waiting for the server.
  static String openListingChat(
    ListingDetail listing, {
    void Function(Object error)? onError,
  }) {
    String me = myUid!;
    String id = DirectChat.listingChatId(listing.id, me);
    // merge : a new chat is created , an existing one keeps its messages / unread / sold flags
    _chats
        .doc(id)
        .set({
          'members': [listing.seller.uid, me],
          'names': {listing.seller.uid: listing.seller.name, me: myName},
          'avatars': {
            if (listing.seller.avatar != null)
              listing.seller.uid: listing.seller.avatar,
            if (myAvatar != null) me: myAvatar,
          },
          'listing_id': listing.id,
          'listing_title': listing.title,
          'listing_price': listing.price,
          'listing_photo': listing.coverUrl,
          'seller_uid': listing.seller.uid,
          'buyer_uid': me,
        }, SetOptions(merge: true))
        .catchError((Object e) {
          _logError(e);
          onError?.call(e);
        });
    return id;
  }

  // "I've seen this pet" (type lost) / "Apply to adopt" (type adoption) :
  // creates the chat with the poster , or refreshes the post copy on it.
  // Returns the chat id straight away , no waiting for the server.
  static String openPostChat({
    required String type,
    required int postId,
    required String title,
    String? photo,
    required CommunityUser poster,
    void Function(Object error)? onError,
  }) {
    String me = myUid!;
    String id = DirectChat.postChatId(type, postId, me);
    _chats
        .doc(id)
        .set({
          'members': [poster.uid, me],
          'names': {poster.uid: poster.name, me: myName},
          'avatars': {
            poster.uid: ?poster.avatar,
            if (myAvatar != null) me: myAvatar,
          },
          'post_type': type,
          'post_id': postId,
          'post_title': title,
          'post_photo': photo,
          'poster_uid': poster.uid,
          'asker_uid': me,
        }, SetOptions(merge: true))
        .catchError((Object e) {
          _logError(e);
          onError?.call(e);
        });
    return id;
  }

  // keep the pinned card / inbox in step with the post (exp : the owner changed the photo)
  static void refreshPostCopy(DirectChat chat, String title, String? photo) {
    var copy = chat.post;
    if (copy == null || (copy.title == title && copy.photo == photo)) return;
    _chats
        .doc(chat.id)
        .update({'post_title': title, 'post_photo': photo})
        .catchError(_logError);
  }

  // a plain chat with someone (exp : a pet sitter) , same id whoever starts it
  static String openDirectChat({
    required String otherUid,
    required String otherName,
    String? otherAvatar,
    void Function(Object error)? onError,
  }) {
    String me = myUid!;
    String id = DirectChat.directChatId(me, otherUid);
    var members = [me, otherUid]..sort();
    _chats
        .doc(id)
        .set({
          'members': members,
          'names': {otherUid: otherName, me: myName},
          'avatars': {
            otherUid: ?otherAvatar,
            if (myAvatar != null) me: myAvatar,
          },
        }, SetOptions(merge: true))
        .catchError((Object e) {
          _logError(e);
          onError?.call(e);
        });
    return id;
  }

  // keep the pinned card / inbox in step with the listing (exp : the seller lowered the price)
  static void refreshListingCopy(DirectChat chat, ListingDetail listing) {
    var copy = chat.listing;
    if (copy == null ||
        (copy.title == listing.title &&
            copy.price == listing.price &&
            copy.photo == listing.coverUrl)) {
      return;
    }
    _chats
        .doc(chat.id)
        .update({
          'listing_title': listing.title,
          'listing_price': listing.price,
          'listing_photo': listing.coverUrl,
        })
        .catchError(_logError);
  }

  static void send(
    DirectChat chat,
    String text, {
    DirectMessageType type = DirectMessageType.text,
    // more message fields , exp : lat / lng of a sighting
    Map<String, dynamic>? extra,
    void Function(Object error)? onError,
  }) {
    String? me = myUid;
    if (me == null) return;
    var batch = _db.batch();
    batch.set(_messages(chat.id).doc(), {
      'sender_uid': me,
      'text': text,
      'type': type.name,
      'created_at': FieldValue.serverTimestamp(),
      ...?extra,
    });
    batch.update(_chats.doc(chat.id), {
      'last_message': text,
      'last_sender_uid': me,
      'last_at': FieldValue.serverTimestamp(),
      'unread.${chat.otherUid(me)}': FieldValue.increment(1),
    });
    batch.commit().then((_) => _notify(chat.id, text)).catchError((Object e) {
      _logError(e);
      onError?.call(e);
    });
  }

  // the server pushes it to the other member (unless they turned chat notifications off)
  static void _notify(String chatId, String text) {
    HttpUtil()
        .post('messages/$chatId/notify', data: {'text': text})
        .catchError((Object e) => debugPrint("chat push failed: $e"));
  }

  // opened the chat : nothing unread for me any more
  static void markRead(DirectChat chat) {
    String? me = myUid;
    if (me == null || chat.unreadFor(me) == 0) return;
    _chats.doc(chat.id).update({'unread.$me': 0}).catchError(_logError);
  }

  // delete a conversation on my side only : the chat and its messages stay for the other
  // person , I just stop seeing everything older than this moment
  static void deleteForMe(DirectChat chat) {
    String? me = myUid;
    if (me == null) return;
    _chats
        .doc(chat.id)
        .update({
          'deleted_at.$me': FieldValue.serverTimestamp(),
          'unread.$me': 0,
        })
        .catchError(_logError);
  }

  // the seller's chats about one listing , for "Who bought it?"
  // (works from the phone's cache when the network is slow)
  static Future<List<DirectChat>> chatsForListing(int listingId) async {
    String? me = myUid;
    if (me == null) return [];
    var snap = await _chats.where('members', arrayContains: me).get();
    var chats = snap.docs
        .map(DirectChat.fromFirestore)
        .where((c) => c.listing?.id == listingId && c.listing?.sellerUid == me)
        .toList();
    return sortLatest(chats);
  }

  static Future<DirectChat?> getChat(String chatId) async {
    try {
      var snap = await _chats.doc(chatId).get();
      return snap.exists ? DirectChat.fromFirestore(snap) : null;
    } catch (e) {
      // offline and not cached
      return null;
    }
  }

  // the seller picked this buyer : tell them in the chat , they can now rate the seller
  static void markSoldTo(DirectChat chat) {
    _chats.doc(chat.id).update({'sold_to_buyer': true}).catchError(_logError);
    send(
      chat,
      tr.chatSoldToYouMsg,
      type: DirectMessageType.sold,
    );
  }

  static void markRated(DirectChat chat, int stars) {
    _chats.doc(chat.id).update({'rated': true}).catchError(_logError);
    send(
      chat,
      // the chat room reads the stars back from this text
      tr.chatRatedSellerMsg("${"★" * stars}${"☆" * (5 - stars)}"),
      type: DirectMessageType.rated,
    );
  }

  // "Not now" on the rate card , the buyer can still rate from the listing page
  static void dismissRating(DirectChat chat) {
    _chats
        .doc(chat.id)
        .update({'rating_dismissed': true})
        .catchError(_logError);
  }

  // Lost & Found : where I saw the pet , shown as a small map in the chat
  static void sendSighting(
    DirectChat chat,
    double lat,
    double lng, {
    String? note,
    void Function(Object error)? onError,
  }) {
    String text = (note == null || note.trim().isEmpty)
        ? "📍 ${tr.chatSightingDefault}"
        : "📍 ${note.trim()}";
    send(
      chat,
      text,
      type: DirectMessageType.sighting,
      extra: {'lat': lat, 'lng': lng},
      onError: onError,
    );
  }

  // the owner marked the pet as home : thank the person in this chat
  static void sendReunited(DirectChat chat) {
    send(
      chat,
      "🎉 ${tr.chatReunitedMsg(chat.post?.title ?? tr.myPet)}",
      type: DirectMessageType.reunited,
    );
  }

  // the poster picked the person in this chat as the adopter
  static void sendAdopted(DirectChat chat) {
    send(
      chat,
      "🎉 ${tr.chatAdoptedMsg(chat.post?.title ?? tr.thisAnimal)}",
      type: DirectMessageType.adopted,
    );
  }

  static List<DirectChat> sortLatest(Iterable<DirectChat> chats) {
    var list = chats.toList()
      ..sort(
        (a, b) =>
            (b.lastAt ?? DateTime(2000)).compareTo(a.lastAt ?? DateTime(2000)),
      );
    return list;
  }
}
