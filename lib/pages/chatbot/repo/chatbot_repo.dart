import 'package:dio/dio.dart';
import 'package:smart_pet_care/common/models/entities.dart';
import 'package:smart_pet_care/common/services/http_util.dart';

int get _tzOffset => DateTime.now().timeZoneOffset.inMinutes;

class ChatbotRepo {
  // GET /chat/faqs -> 5 random suggested questions + AI usage today
  static Future<FaqListResponseEntity> getFaqs() async {
    var response = await HttpUtil().get(
      'chat/faqs',
      queryParameters: {"tz_offset": _tzOffset},
    );
    return FaqListResponseEntity.fromJson(response);
  }

  // GET /chat/conversations -> chat history , latest first
  static Future<ConversationListResponseEntity> getConversations() async {
    var response = await HttpUtil().get('chat/conversations');
    return ConversationListResponseEntity.fromJson(response);
  }

  // GET /chat/conversations/:id -> reopen an old conversation
  static Future<ConversationDetailResponseEntity> getConversation(
    int id,
  ) async {
    var response = await HttpUtil().get('chat/conversations/$id');
    return ConversationDetailResponseEntity.fromJson(response);
  }

  // PUT /chat/conversations/:id -> rename it in the history
  static Future<ChatConversation?> renameConversation(
    int id,
    String title,
  ) async {
    var response = await HttpUtil().put(
      'chat/conversations/$id',
      data: {"title": title},
    );
    var data = response["data"];
    return data == null ? null : ChatConversation.fromJson(data);
  }

  // DELETE /chat/conversations/:id
  static Future<void> deleteConversation(int id) async {
    await HttpUtil().delete('chat/conversations/$id');
  }

  // POST /chat/messages
  // no conversationId = start a new conversation
  // faqId = a tapped suggestion , answered from the database
  static Future<SendMessageResponseEntity> sendMessage({
    required String message,
    int? conversationId,
    int? faqId,
  }) async {
    var response = await HttpUtil().post(
      'chat/messages',
      data: {
        "message": message,
        "conversation_id": ?conversationId,
        "faq_id": ?faqId,
        "tz_offset": _tzOffset,
      },
      // the AI can take a while , longer than the usual 15s
      options: Options(receiveTimeout: const Duration(seconds: 35)),
    );
    return SendMessageResponseEntity.fromJson(response);
  }
}
