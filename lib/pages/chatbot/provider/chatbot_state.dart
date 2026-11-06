import 'package:smart_pet_care/common/models/entities.dart';

// why the last question got no answer , shown as a bubble under it
enum ChatNoticeType {
  // AI service down / server unreachable : can try again
  unavailable,
  // used all AI questions today : suggested questions still work
  limit,
}

class ChatNotice {
  final ChatNoticeType type;
  final String message;
  const ChatNotice(this.type, this.message);
}

// the question that failed , kept so "Try again" can send it again
class PendingQuestion {
  final String text;
  final int? faqId;
  const PendingQuestion(this.text, {this.faqId});
}

class ChatbotState {
  // null = a new conversation that has no message yet
  final ChatConversation? conversation;
  final List<ChatMessage> messages;
  final List<FaqItem> faqs;
  final ChatUsage? usage;
  // waiting for PetBot's answer
  final bool isSending;
  // reopening an old conversation from the history
  final bool isLoadingConversation;
  final String? loadError;
  final PendingQuestion? failed;
  final ChatNotice? notice;

  const ChatbotState({
    this.conversation,
    this.messages = const [],
    this.faqs = const [],
    this.usage,
    this.isSending = false,
    this.isLoadingConversation = false,
    this.loadError,
    this.failed,
    this.notice,
  });

  // nullable fields : pass clearX to set them back to null
  ChatbotState copyWith({
    ChatConversation? conversation,
    bool clearConversation = false,
    List<ChatMessage>? messages,
    List<FaqItem>? faqs,
    ChatUsage? usage,
    bool? isSending,
    bool? isLoadingConversation,
    String? loadError,
    bool clearLoadError = false,
    PendingQuestion? failed,
    bool clearFailed = false,
    ChatNotice? notice,
    bool clearNotice = false,
  }) {
    return ChatbotState(
      conversation: clearConversation
          ? null
          : conversation ?? this.conversation,
      messages: messages ?? this.messages,
      faqs: faqs ?? this.faqs,
      usage: usage ?? this.usage,
      isSending: isSending ?? this.isSending,
      isLoadingConversation:
          isLoadingConversation ?? this.isLoadingConversation,
      loadError: clearLoadError ? null : loadError ?? this.loadError,
      failed: clearFailed ? null : failed ?? this.failed,
      notice: clearNotice ? null : notice ?? this.notice,
    );
  }
}

class ChatHistoryState {
  final bool isLoading;
  final bool loaded;
  final String? errorMsg;
  final List<ChatConversation> conversations;

  const ChatHistoryState({
    this.isLoading = false,
    this.loaded = false,
    this.errorMsg,
    this.conversations = const [],
  });
}
