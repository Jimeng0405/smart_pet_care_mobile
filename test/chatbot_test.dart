import 'package:flutter/material.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:smart_pet_care/common/models/entities.dart';
import 'package:smart_pet_care/common/utils/date_format.dart';
import 'package:smart_pet_care/pages/chatbot/provider/chatbot_state.dart';
import 'package:smart_pet_care/pages/chatbot/view/widgets/chatbot_widgets.dart';

void main() {
  widgetTests();

  group('chat models', () {
    test('POST /chat/messages response', () {
      var res = SendMessageResponseEntity.fromJson({
        "code": 200,
        "msg": "OK",
        "data": {
          "conversation": {
            "id": 7,
            "title": "What food is suitable for my cat?",
            "last_message": "Cats are carnivores...",
            "updated_at": "2026-11-06T02:00:00.000Z",
          },
          "user_message": {"id": 11, "role": "user", "content": "What food?"},
          "reply": {
            "id": 12,
            "role": "assistant",
            "content": "Cats are carnivores...",
            "source": "faq",
          },
          "usage": {"limit": 30, "used": 4, "remaining": 26},
        },
      });
      expect(res.conversation!.id, 7);
      expect(res.user_message!.isUser, isTrue);
      expect(res.reply!.isUser, isFalse);
      expect(res.reply!.fromFaq, isTrue);
      expect(res.usage!.remaining, 26);
    });

    test('conversation + FAQ list parse', () {
      var c = ChatConversation.fromJson({"id": 1, "title": "Hi"});
      expect(c.title, 'Hi');

      var faqs = FaqListResponseEntity.fromJson({
        "code": 200,
        "data": {
          "faqs": [
            {"id": 1, "question": "How often should I groom my dog?"},
          ],
          "usage": {"limit": 30, "used": 0, "remaining": 30},
        },
      });
      expect(faqs.faqs.single.question, 'How often should I groom my dog?');
      expect(faqs.usage!.limit, 30);
    });
  });

  group('ChatbotState', () {
    test('copyWith clears nullable fields only when asked', () {
      var state = ChatbotState(
        conversation: ChatConversation(id: 1),
        notice: const ChatNotice(ChatNoticeType.unavailable, 'down'),
        failed: const PendingQuestion('Hi'),
      );
      expect(state.copyWith(isSending: true).notice, isNotNull);
      var cleared = state.copyWith(
        clearNotice: true,
        clearFailed: true,
        clearConversation: true,
      );
      expect(cleared.notice, isNull);
      expect(cleared.failed, isNull);
      expect(cleared.conversation, isNull);
    });
  });

  group('formatRelative', () {
    test('recent , yesterday , days ago', () {
      DateTime now = DateTime.now();
      expect(formatRelative(now), 'Just now');
      expect(
        formatRelative(DateTime(now.year, now.month, now.day - 1, 12)),
        'Yesterday',
      );
      expect(
        formatRelative(DateTime(now.year, now.month, now.day - 2, 12)),
        '2 days ago',
      );
    });
  });
}

// renders the new pieces on a small phone to catch overflow errors
Widget _phone(Widget child) {
  return ScreenUtilPlusInit(
    designSize: const Size(375, 812),
    builder: (context, _) => MaterialApp(home: Scaffold(body: child)),
  );
}

void widgetTests() {
  var faqs = [
    for (var q in [
      'What food is suitable for my cat?',
      'How often should I groom my dog?',
      'How can I care for a new kitten?',
      'Which human foods are dangerous for pets?',
      'How can I keep my pet cool in hot weather?',
    ])
      FaqItem(id: q.length, question: q),
  ];

  testWidgets('welcome + suggestion panel above the input fit', (tester) async {
    tester.view.physicalSize = const Size(360, 640);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      _phone(
        Column(
          children: [
            disclaimerBanner(),
            Expanded(child: SingleChildScrollView(child: chatWelcome())),
            suggestionPanel(faqs: faqs, enabled: true, onTap: (_) {}),
          ],
        ),
      ),
    );
    expect(find.text('How can I help your pet today?'), findsOneWidget);
    expect(find.text('Suggested questions'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('history ⋮ menu shows Rename and Delete', (tester) async {
    String? picked;
    await tester.pumpWidget(
      _phone(
        conversationTile(
          conversation: ChatConversation(id: 1, title: 'Cat food'),
          when: 'Yesterday',
          onTap: () {},
          onRename: () => picked = 'rename',
          onDelete: () => picked = 'delete',
        ),
      ),
    );
    await tester.tap(find.byIcon(Icons.more_vert));
    await tester.pumpAndSettle();
    expect(find.text('Rename'), findsOneWidget);
    expect(find.text('Delete'), findsOneWidget);
    await tester.tap(find.text('Rename'));
    await tester.pumpAndSettle();
    expect(picked, 'rename');
  });
}
