import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/foundation.dart';
import 'package:smart_pet_care/common/models/entities.dart';

// the bell on Home : my notifications , live from Firestore (the backend writes them)
// writes are not awaited , same as ChatService (a slow network must not freeze the app)
class NotificationService {
  static CollectionReference<Map<String, dynamic>> get _col =>
      FirebaseFirestore.instance.collection('notifications');

  // newest first , sorted here so Firestore needs no extra index
  static Stream<List<AppNotification>> watchMine(String uid) => _col
      .where('uid', isEqualTo: uid)
      .snapshots()
      .map((s) {
        var list = s.docs.map(AppNotification.fromFirestore).toList();
        list.sort(
          (a, b) => (b.createdAt ?? DateTime(2100)).compareTo(
            a.createdAt ?? DateTime(2100),
          ),
        );
        return list;
      });

  static void markRead(AppNotification n) {
    if (n.read) return;
    _col.doc(n.id).update({'read': true}).catchError(_logError);
  }

  static void markAllRead(Iterable<AppNotification> list) {
    var unread = list.where((n) => !n.read).toList();
    if (unread.isEmpty) return;
    var batch = FirebaseFirestore.instance.batch();
    for (var n in unread) {
      batch.update(_col.doc(n.id), {'read': true});
    }
    batch.commit().catchError(_logError);
  }

  // swiped away in the bell , gone for good (only I can see my notifications)
  static void delete(AppNotification n) {
    _col.doc(n.id).delete().catchError(_logError);
  }

  static void _logError(Object e) => debugPrint("notification write failed: $e");
}
