// PetBot (AI chatbot) models , see the backend's /chat routes

// how many AI questions are left today , FAQ answers don't count
class ChatUsage {
  final int limit;
  final int used;
  final int remaining;

  const ChatUsage({this.limit = 30, this.used = 0, this.remaining = 30});

  factory ChatUsage.fromJson(Map<String, dynamic> json) {
    return ChatUsage(
      limit: json["limit"] ?? 30,
      used: json["used"] ?? 0,
      remaining: json["remaining"] ?? 0,
    );
  }
}

// a suggested-question chip , the answer is served by the server when tapped
class FaqItem {
  int? id;
  String? question;

  FaqItem({this.id, this.question});

  factory FaqItem.fromJson(Map<String, dynamic> json) {
    return FaqItem(id: json["id"], question: json["question"]);
  }
}

// GET /chat/faqs response
class FaqListResponseEntity {
  int? code;
  String? msg;
  List<FaqItem> faqs;
  ChatUsage? usage;

  FaqListResponseEntity({
    this.code,
    this.msg,
    this.faqs = const [],
    this.usage,
  });

  factory FaqListResponseEntity.fromJson(Map<String, dynamic> json) {
    var data = json["data"];
    return FaqListResponseEntity(
      code: json["code"],
      msg: json["msg"],
      faqs: data == null || data["faqs"] == null
          ? []
          : List<FaqItem>.from(
              (data["faqs"] as List).map((x) => FaqItem.fromJson(x)),
            ),
      usage: data == null || data["usage"] == null
          ? null
          : ChatUsage.fromJson(data["usage"]),
    );
  }
}

class ChatMessage {
  int? id;
  // user , assistant
  String role;
  String content;
  // assistant only : ai , faq
  String? source;
  String? created_at;

  ChatMessage({
    this.id,
    required this.role,
    required this.content,
    this.source,
    this.created_at,
  });

  bool get isUser => role == "user";
  bool get fromFaq => source == "faq";

  DateTime? get createdAtLocal =>
      created_at == null ? null : DateTime.tryParse(created_at!)?.toLocal();

  factory ChatMessage.fromJson(Map<String, dynamic> json) {
    return ChatMessage(
      id: json["id"],
      role: json["role"] ?? "assistant",
      content: json["content"] ?? "",
      source: json["source"],
      created_at: json["created_at"],
    );
  }
}

// one row of the chat history
class ChatConversation {
  int? id;
  String? title;
  String? last_message;
  String? created_at;
  String? updated_at;

  ChatConversation({
    this.id,
    this.title,
    this.last_message,
    this.created_at,
    this.updated_at,
  });

  DateTime? get updatedAtLocal =>
      updated_at == null ? null : DateTime.tryParse(updated_at!)?.toLocal();

  factory ChatConversation.fromJson(Map<String, dynamic> json) {
    return ChatConversation(
      id: json["id"],
      title: json["title"],
      last_message: json["last_message"],
      created_at: json["created_at"],
      updated_at: json["updated_at"],
    );
  }
}

// GET /chat/conversations response
class ConversationListResponseEntity {
  int? code;
  String? msg;
  List<ChatConversation> data;

  ConversationListResponseEntity({this.code, this.msg, this.data = const []});

  factory ConversationListResponseEntity.fromJson(Map<String, dynamic> json) {
    return ConversationListResponseEntity(
      code: json["code"],
      msg: json["msg"],
      data: json["data"] == null
          ? []
          : List<ChatConversation>.from(
              (json["data"] as List).map((x) => ChatConversation.fromJson(x)),
            ),
    );
  }
}

// GET /chat/conversations/:id response
class ConversationDetailResponseEntity {
  int? code;
  String? msg;
  ChatConversation? conversation;
  List<ChatMessage> messages;

  ConversationDetailResponseEntity({
    this.code,
    this.msg,
    this.conversation,
    this.messages = const [],
  });

  factory ConversationDetailResponseEntity.fromJson(Map<String, dynamic> json) {
    var data = json["data"];
    return ConversationDetailResponseEntity(
      code: json["code"],
      msg: json["msg"],
      conversation: data == null || data["conversation"] == null
          ? null
          : ChatConversation.fromJson(data["conversation"]),
      messages: data == null || data["messages"] == null
          ? []
          : List<ChatMessage>.from(
              (data["messages"] as List).map((x) => ChatMessage.fromJson(x)),
            ),
    );
  }
}

// POST /chat/messages response
class SendMessageResponseEntity {
  int? code;
  String? msg;
  ChatConversation? conversation;
  ChatMessage? user_message;
  ChatMessage? reply;
  ChatUsage? usage;

  SendMessageResponseEntity({
    this.code,
    this.msg,
    this.conversation,
    this.user_message,
    this.reply,
    this.usage,
  });

  factory SendMessageResponseEntity.fromJson(Map<String, dynamic> json) {
    var data = json["data"];
    return SendMessageResponseEntity(
      code: json["code"],
      msg: json["msg"],
      conversation: data == null || data["conversation"] == null
          ? null
          : ChatConversation.fromJson(data["conversation"]),
      user_message: data == null || data["user_message"] == null
          ? null
          : ChatMessage.fromJson(data["user_message"]),
      reply: data == null || data["reply"] == null
          ? null
          : ChatMessage.fromJson(data["reply"]),
      usage: data == null || data["usage"] == null
          ? null
          : ChatUsage.fromJson(data["usage"]),
    );
  }
}
