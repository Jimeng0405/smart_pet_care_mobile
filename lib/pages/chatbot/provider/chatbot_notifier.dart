import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:smart_pet_care/common/models/entities.dart';
import 'package:smart_pet_care/pages/chatbot/provider/chatbot_state.dart';
import 'package:smart_pet_care/pages/chatbot/repo/chatbot_repo.dart';
part 'chatbot_notifier.g.dart';

const _unavailableMsg =
    "Sorry, the AI assistant is temporarily unavailable. Please try again later.";
const _offlineMsg =
    "Could not connect to the server. Please check your connection and try again.";

// the conversation open on the PetBot tab , so switching tabs and coming back reopens it
// cleared on logout (see logout() in application widgets)
class ChatbotSession {
  static int? openConversationId;

  static void clear() => openConversationId = null;
}

enum SendResult { sent, failed, limited }

@riverpod
class ChatbotNotifier extends _$ChatbotNotifier {
  // only the latest FAQ request may update the chips (new chat tapped fast)
  int _faqRequestId = 0;

  @override
  ChatbotState build() {
    return const ChatbotState();
  }

  // first open of the tab : chips , or the conversation that was open before
  Future<void> init() async {
    int? openId = ChatbotSession.openConversationId;
    if (openId != null) {
      await openConversation(openId);
    } else {
      await loadFaqs();
    }
  }

  // 5 random suggested questions (a new set every time) + today's AI usage
  // failing is fine : no chips , typing still works
  Future<void> loadFaqs() async {
    int requestId = ++_faqRequestId;
    try {
      final result = await ChatbotRepo.getFaqs();
      if (!ref.mounted || requestId != _faqRequestId) return;
      if (result.code != 200) throw Exception(result.msg);
      state = state.copyWith(faqs: result.faqs, usage: result.usage);
    } catch (e) {
      if (kDebugMode) {
        print("Chatbot load faqs failed: $e");
      }
    }
  }

  // the "new chat" button , also shows a new set of suggestions
  void newConversation() {
    ChatbotSession.openConversationId = null;
    state = ChatbotState(usage: state.usage, faqs: state.faqs);
    loadFaqs();
  }

  // reopen from the history
  Future<void> openConversation(int id) async {
    state = ChatbotState(usage: state.usage, isLoadingConversation: true);
    try {
      final result = await ChatbotRepo.getConversation(id);
      if (!ref.mounted) return;
      if (result.code != 200 || result.conversation == null) {
        throw Exception(result.msg);
      }
      ChatbotSession.openConversationId = id;
      state = state.copyWith(
        conversation: result.conversation,
        messages: result.messages,
        isLoadingConversation: false,
      );
    } catch (e) {
      if (!ref.mounted) return;
      if (kDebugMode) {
        print("Open conversation failed: $e");
      }
      // deleted on another phone : start fresh instead of showing an error forever
      if (e is DioException && e.response?.statusCode == 404) {
        ChatbotSession.openConversationId = null;
        state = state.copyWith(isLoadingConversation: false);
      } else {
        state = state.copyWith(
          isLoadingConversation: false,
          loadError: _errorMessage(e),
        );
        return;
      }
    }
    await loadFaqs();
  }

  // the conversation was deleted from the history page
  void conversationDeleted(int id) {
    if (state.conversation?.id == id) newConversation();
  }

  // typed question or a tapped suggestion (faqId)
  Future<SendResult> send(String text, {int? faqId}) async {
    String message = text.trim();
    if (message.isEmpty || state.isSending) return SendResult.failed;

    // shown right away , replaced by the saved copy once the answer comes back
    var temp = ChatMessage(
      role: "user",
      content: message,
      created_at: DateTime.now().toUtc().toIso8601String(),
    );
    // a failed question that was not retried is dropped
    List<ChatMessage> before = [...state.messages];
    if (state.failed != null &&
        before.isNotEmpty &&
        before.last.isUser &&
        before.last.id == null) {
      before.removeLast();
    }
    state = state.copyWith(
      messages: [...before, temp],
      isSending: true,
      clearFailed: true,
      clearNotice: true,
    );

    try {
      final result = await ChatbotRepo.sendMessage(
        message: message,
        conversationId: state.conversation?.id,
        faqId: faqId,
      );
      if (!ref.mounted) return SendResult.failed;
      if (result.code != 200 || result.reply == null) {
        throw Exception(result.msg);
      }
      ChatbotSession.openConversationId = result.conversation?.id;
      state = state.copyWith(
        conversation: result.conversation,
        messages: [...before, result.user_message ?? temp, result.reply!],
        usage: result.usage,
        isSending: false,
      );
      return SendResult.sent;
    } catch (e) {
      if (!ref.mounted) return SendResult.failed;
      int? status = e is DioException ? e.response?.statusCode : null;
      // 429 = today's AI limit is used up , expected , shown to the user as a notice
      if (kDebugMode && status != 429) {
        print("Chatbot send failed: $e");
      }

      if (status == 429) {
        // daily limit : nothing was sent , the text goes back into the input box
        var data = (e as DioException).response?.data;
        state = state.copyWith(
          messages: before,
          isSending: false,
          usage: data is Map && data["data"]?["usage"] is Map
              ? ChatUsage.fromJson(
                  Map<String, dynamic>.from(data["data"]["usage"]),
                )
              : null,
          notice: ChatNotice(ChatNoticeType.limit, _errorMessage(e)),
        );
        return SendResult.limited;
      }

      // AI down (503) , no internet , timeout ... : keep the question so it can be sent again
      state = state.copyWith(
        isSending: false,
        failed: PendingQuestion(message, faqId: faqId),
        notice: ChatNotice(
          ChatNoticeType.unavailable,
          status == 503 || status == null && _isTimeout(e)
              ? _unavailableMsg
              : status == null
              ? _offlineMsg
              : _errorMessage(e),
        ),
      );
      return SendResult.failed;
    }
  }

  // "Try again" on the failed question
  Future<void> retry() async {
    PendingQuestion? failed = state.failed;
    if (failed == null || state.isSending) return;
    // remove the unsent bubble , send() adds it again
    List<ChatMessage> messages = [...state.messages];
    if (messages.isNotEmpty &&
        messages.last.isUser &&
        messages.last.id == null) {
      messages.removeLast();
    }
    state = state.copyWith(
      messages: messages,
      clearFailed: true,
      clearNotice: true,
    );
    await send(failed.text, faqId: failed.faqId);
  }

  void dismissNotice() {
    state = state.copyWith(clearNotice: true);
  }

  bool _isTimeout(Object e) {
    return e is DioException &&
        (e.type == DioExceptionType.receiveTimeout ||
            e.type == DioExceptionType.sendTimeout);
  }

  String _errorMessage(Object e) {
    if (e is DioException && e.response?.data is Map) {
      return e.response?.data["msg"] ?? "Something went wrong";
    }
    return _offlineMsg;
  }
}

@riverpod
class ChatHistoryNotifier extends _$ChatHistoryNotifier {
  @override
  ChatHistoryState build() {
    return const ChatHistoryState();
  }

  Future<void> load() async {
    if (state.isLoading) return;
    state = ChatHistoryState(
      isLoading: true,
      loaded: state.loaded,
      conversations: state.conversations,
    );
    try {
      final result = await ChatbotRepo.getConversations();
      if (!ref.mounted) return;
      if (result.code != 200) throw Exception(result.msg);
      state = ChatHistoryState(loaded: true, conversations: result.data);
    } catch (e) {
      if (!ref.mounted) return;
      if (kDebugMode) {
        print("Load chat history failed: $e");
      }
      state = ChatHistoryState(
        loaded: true,
        conversations: state.conversations,
        errorMsg: e is DioException && e.response?.data is Map
            ? e.response?.data["msg"] ?? "Something went wrong"
            : "Could not connect to the server. Please try again",
      );
    }
  }

  // returns null when renamed , otherwise the message to show
  Future<String?> rename(ChatConversation conversation, String title) async {
    String name = title.trim();
    if (name.isEmpty) return "Please enter a name";
    if (name == conversation.title) return null;
    try {
      await ChatbotRepo.renameConversation(conversation.id!, name);
      if (!ref.mounted) return null;
      state = ChatHistoryState(
        loaded: true,
        conversations: [
          for (var c in state.conversations)
            c.id == conversation.id
                ? ChatConversation(
                    id: c.id,
                    title: name,
                    last_message: c.last_message,
                    created_at: c.created_at,
                    updated_at: c.updated_at,
                  )
                : c,
        ],
      );
      return null;
    } catch (e) {
      if (kDebugMode) {
        print("Rename conversation failed: $e");
      }
      return e is DioException && e.response?.data is Map
          ? e.response?.data["msg"] ?? "Could not rename. Please try again"
          : "Could not rename. Please try again";
    }
  }

  // removed from the list right away , put back if the server fails
  Future<bool> delete(ChatConversation conversation) async {
    List<ChatConversation> old = state.conversations;
    state = ChatHistoryState(
      loaded: true,
      conversations: old.where((c) => c.id != conversation.id).toList(),
    );
    try {
      await ChatbotRepo.deleteConversation(conversation.id!);
      if (ChatbotSession.openConversationId == conversation.id) {
        ChatbotSession.clear();
      }
      return true;
    } catch (e) {
      if (kDebugMode) {
        print("Delete conversation failed: $e");
      }
      if (ref.mounted) {
        state = ChatHistoryState(loaded: true, conversations: old);
      }
      return false;
    }
  }
}
