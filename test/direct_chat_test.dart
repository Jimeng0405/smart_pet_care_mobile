import 'package:flutter_test/flutter_test.dart';
import 'package:smart_pet_care/common/models/entities.dart';

void main() {
  final deleted = DateTime(2026, 1, 10, 12);
  final before = deleted.subtract(const Duration(hours: 1));
  final after = deleted.add(const Duration(hours: 1));

  DirectChat chat({required DateTime lastAt}) => DirectChat(
    id: "dm_a_b",
    members: const ["a", "b"],
    lastAt: lastAt,
    deletedAt: {"a": deleted},
  );

  DirectMessage message(DateTime? at) =>
      DirectMessage(id: "m", senderUid: "b", text: "hi", createdAt: at);

  group('delete a conversation on one side', () {
    test('hidden for the user who deleted it , not for the other user', () {
      var c = chat(lastAt: before);
      expect(c.isDeletedFor("a"), isTrue);
      expect(c.isDeletedFor("b"), isFalse);
    });

    test('a new message brings the conversation back', () {
      expect(chat(lastAt: after).isDeletedFor("a"), isFalse);
    });

    test('after deleting , only newer messages are shown', () {
      var visible = chat(lastAt: after).isVisibleTo("a");
      expect(visible(message(before)), isFalse);
      expect(visible(message(after)), isTrue);
      // just sent , no server time yet
      expect(visible(message(null)), isTrue);
    });

    test('the other user still sees every message', () {
      var visible = chat(lastAt: after).isVisibleTo("b");
      expect(visible(message(before)), isTrue);
      expect(visible(message(after)), isTrue);
    });
  });
}
