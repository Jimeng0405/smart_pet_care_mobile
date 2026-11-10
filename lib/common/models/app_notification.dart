import 'package:cloud_firestore/cloud_firestore.dart';

// One in-app notification (the bell on Home) , written by the backend into Firestore :
//   notifications/{id} { uid , type , title , body , animal_id? , photo? ,
//                        actor_uid? , actor_name? , actor_avatar? , read , created_at }
// see firestore.rules : a user reads only their own and may only flip `read`
class AppNotification {
  final String id;
  // adoption_application (to the poster) , adoption_approved (to the adopter) ,
  // booking_request (to the sitter)
  final String type;
  final String title;
  final String body;
  // the adoption listing it is about
  final int? animalId;
  // the sitter booking it is about
  final int? bookingId;
  final String? photo;
  // who did it , exp : the person who applied
  final String? actorName;
  final String? actorAvatar;
  final bool read;
  final DateTime? createdAt;

  const AppNotification({
    required this.id,
    required this.type,
    required this.title,
    required this.body,
    this.animalId,
    this.bookingId,
    this.photo,
    this.actorName,
    this.actorAvatar,
    this.read = false,
    this.createdAt,
  });

  factory AppNotification.fromFirestore(
    DocumentSnapshot<Map<String, dynamic>> doc,
  ) {
    var d = doc.data() ?? const {};
    var created = d["created_at"];
    return AppNotification(
      id: doc.id,
      type: d["type"] ?? "",
      title: d["title"] ?? "",
      body: d["body"] ?? "",
      animalId: (d["animal_id"] as num?)?.toInt(),
      bookingId: (d["booking_id"] as num?)?.toInt(),
      photo: d["photo"],
      actorName: d["actor_name"],
      actorAvatar: d["actor_avatar"],
      read: d["read"] == true,
      createdAt: created is Timestamp ? created.toDate() : null,
    );
  }
}
