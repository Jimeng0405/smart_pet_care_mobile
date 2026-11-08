import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:smart_pet_care/common/models/entities.dart';
import 'package:smart_pet_care/common/services/chat_service.dart';
part 'messages_provider.g.dart';

// every chat of [uid] , latest first , live from Firestore (Messages page + Home badge)
// keyed by uid , so another account on this phone never sees the old chats
// chats without any message yet are hidden (opened and left without writing)
// so are the ones this user deleted , until a new message arrives
@riverpod
Stream<List<DirectChat>> myChats(Ref ref, String uid) {
  return ChatService.watchMyChats(uid).map(
    (chats) => ChatService.sortLatest(
      chats.where((c) => c.lastMessage != null && !c.isDeletedFor(uid)),
    ),
  );
}

int unreadTotal(List<DirectChat>? chats, String uid) =>
    chats?.fold<int>(0, (sum, c) => sum + c.unreadFor(uid)) ?? 0;
