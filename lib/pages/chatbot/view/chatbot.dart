import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:smart_pet_care/common/models/entities.dart';
import 'package:smart_pet_care/common/routes/app_routes_names.dart';
import 'package:smart_pet_care/common/utils/app_colors.dart';
import 'package:smart_pet_care/common/utils/date_format.dart';
import 'package:smart_pet_care/common/widgets/app_bar.dart';
import 'package:smart_pet_care/common/widgets/popup_messages.dart';
import 'package:smart_pet_care/pages/chatbot/provider/chatbot_notifier.dart';
import 'package:smart_pet_care/pages/chatbot/provider/chatbot_state.dart';
import 'package:smart_pet_care/pages/chatbot/view/widgets/chatbot_widgets.dart';
import 'package:smart_pet_care/pages/reminders/view/widgets/reminder_widgets.dart';

// PetBot tab : AI pet care assistant
class Chatbot extends ConsumerStatefulWidget {
  const Chatbot({super.key});

  @override
  ConsumerState<Chatbot> createState() => _ChatbotState();
}

class _ChatbotState extends ConsumerState<Chatbot> {
  final TextEditingController _input = TextEditingController();
  final FocusNode _focus = FocusNode();

  @override
  void initState() {
    super.initState();
    // a provider cannot be changed while the widget tree is building , so wait for the first frame
    WidgetsBinding.instance.addPostFrameCallback(
      (_) => ref.read(chatbotProvider.notifier).init(),
    );
  }

  @override
  void dispose() {
    _input.dispose();
    _focus.dispose();
    super.dispose();
  }

  ChatbotNotifier get _notifier => ref.read(chatbotProvider.notifier);

  Future<void> _sendTyped() async {
    String text = _input.text.trim();
    if (text.isEmpty) return;
    _input.clear();
    SendResult result = await _notifier.send(text);
    // over the daily limit nothing was sent , give the text back so it is not lost
    if (result == SendResult.limited && mounted && _input.text.isEmpty) {
      _input.text = text;
    }
  }

  void _sendFaq(FaqItem faq) {
    if (faq.question == null) return;
    _focus.unfocus();
    _notifier.send(faq.question!, faqId: faq.id);
  }

  Future<void> _openHistory() async {
    _focus.unfocus();
    // the history page pops with the id of the conversation to reopen
    var id = await Navigator.of(context).pushNamed(AppRoutesNames.CHAT_HISTORY);
    if (id is int && mounted) _notifier.openConversation(id);
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(chatbotProvider);
    // the floating nav bar's height , the input sits right above it
    double navBarSpace = MediaQuery.of(context).padding.bottom;

    return Scaffold(
      backgroundColor: AppColors.primarySecondaryBackground,
      appBar: buildAppBar(
        title: "PetBot",
        bold: true,
        actions: [
          IconButton(
            tooltip: "New chat",
            onPressed: state.isSending
                ? null
                : () {
                    _input.clear();
                    _notifier.newConversation();
                  },
            icon: const Icon(Icons.add_comment_outlined),
          ),
          IconButton(
            tooltip: "Chat history",
            // wait for the answer , it belongs to the conversation open now
            onPressed: state.isSending ? null : _openHistory,
            icon: const Icon(Icons.history),
          ),
        ],
      ),
      // true : the floating nav bar stays visible while scrolling the chat
      body: NotificationListener<ScrollNotification>(
        onNotification: (_) => true,
        child: Column(
          children: [
            disclaimerBanner(),
            SizedBox(height: 10.h),
            Expanded(
              child: GestureDetector(
                onTap: _focus.unfocus,
                behavior: HitTestBehavior.translucent,
                child: _body(state),
              ),
            ),
            // before the first question : all suggestions right above the input
            if (_showWelcome(state) && state.faqs.isNotEmpty)
              suggestionPanel(
                faqs: state.faqs,
                enabled: !state.isSending,
                onTap: _sendFaq,
              )
            // during the conversation : one row that scrolls sideways
            else if (state.messages.isNotEmpty &&
                state.faqs.isNotEmpty &&
                !state.isSending) ...[
              SizedBox(height: 6.h),
              suggestionRow(
                faqs: state.faqs,
                enabled: !state.isSending,
                onTap: _sendFaq,
              ),
              SizedBox(height: 6.h),
            ],
            chatInputBar(
              controller: _input,
              focusNode: _focus,
              canSend: !state.isSending && !state.isLoadingConversation,
              onSend: _sendTyped,
              usage: state.usage,
            ),
            Container(height: navBarSpace, color: AppColors.primaryBackground),
          ],
        ),
      ),
    );
  }

  // a new conversation with nothing asked yet
  bool _showWelcome(ChatbotState state) {
    return !state.isLoadingConversation &&
        state.loadError == null &&
        state.messages.isEmpty &&
        state.notice == null;
  }

  Widget _body(ChatbotState state) {
    if (state.isLoadingConversation) {
      return Center(child: reminderLoader());
    }
    if (state.loadError != null) {
      return Center(
        child: reminderError(state.loadError!, () {
          int? id = ChatbotSession.openConversationId;
          id == null
              ? _notifier.newConversation()
              : _notifier.openConversation(id);
        }),
      );
    }
    if (_showWelcome(state)) {
      // greeting in the middle of the empty space
      return LayoutBuilder(
        builder: (context, constraints) => SingleChildScrollView(
          child: ConstrainedBox(
            constraints: BoxConstraints(minHeight: constraints.maxHeight),
            child: Center(child: chatWelcome()),
          ),
        ),
      );
    }

    // newest at the bottom , reverse keeps the list scrolled to the latest message
    List<Widget> items = [
      for (int i = 0; i < state.messages.length; i++)
        messageBubble(
          state.messages[i],
          unsent:
              state.failed != null &&
              i == state.messages.length - 1 &&
              state.messages[i].isUser &&
              state.messages[i].id == null,
        ),
      if (state.isSending) const TypingBubble(),
      if (state.notice != null)
        noticeBubble(
          notice: state.notice!,
          onRetry: state.failed == null ? null : _notifier.retry,
          onDismiss: _notifier.dismissNotice,
        ),
    ];

    return ListView(
      reverse: true,
      padding: EdgeInsets.symmetric(vertical: 8.h),
      children: items.reversed.toList(),
    );
  }
}

// GET /chat/conversations : view , reopen , delete
class ChatHistory extends ConsumerStatefulWidget {
  const ChatHistory({super.key});

  @override
  ConsumerState<ChatHistory> createState() => _ChatHistoryState();
}

class _ChatHistoryState extends ConsumerState<ChatHistory> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback(
      (_) => ref.read(chatHistoryProvider.notifier).load(),
    );
  }

  Future<void> _rename(ChatConversation conversation) async {
    String? name = await showDialog<String>(
      context: context,
      builder: (context) => _RenameDialog(initial: conversation.title ?? ""),
    );
    if (name == null || !mounted) return;
    String? error = await ref
        .read(chatHistoryProvider.notifier)
        .rename(conversation, name);
    if (!mounted) return;
    toastInfo(msg: error ?? "Conversation renamed");
  }

  Future<void> _delete(ChatConversation conversation) async {
    bool? confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Delete conversation?"),
        content: Text(
          "\"${conversation.title ?? "This conversation"}\" and all its messages will be deleted. This cannot be undone.",
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: const Text("Cancel"),
          ),
          TextButton(
            onPressed: () => Navigator.of(context).pop(true),
            style: TextButton.styleFrom(
              foregroundColor: AppColors.primaryElementError,
            ),
            child: const Text("Delete"),
          ),
        ],
      ),
    );
    if (confirmed != true || !mounted) return;

    bool ok = await ref.read(chatHistoryProvider.notifier).delete(conversation);
    if (!mounted) return;
    if (ok) {
      // it may be the one open on the PetBot tab
      ref.read(chatbotProvider.notifier).conversationDeleted(conversation.id!);
      toastInfo(msg: "Conversation deleted");
    } else {
      toastInfo(msg: "Could not delete. Please try again");
    }
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(chatHistoryProvider);

    return Scaffold(
      backgroundColor: AppColors.primarySecondaryBackground,
      appBar: buildAppBar(title: "Chat History"),
      body: SafeArea(
        child: RefreshIndicator(
          color: AppColors.primaryElement,
          onRefresh: () => ref.read(chatHistoryProvider.notifier).load(),
          child: ListView(
            physics: const AlwaysScrollableScrollPhysics(),
            padding: EdgeInsets.only(top: 16.h, bottom: 24.h),
            children: [_content(state)],
          ),
        ),
      ),
    );
  }

  Widget _content(ChatHistoryState state) {
    if (state.isLoading && !state.loaded) return reminderLoader();
    if (state.errorMsg != null && state.conversations.isEmpty) {
      return reminderError(
        state.errorMsg!,
        () => ref.read(chatHistoryProvider.notifier).load(),
      );
    }
    if (state.conversations.isEmpty) {
      return reminderMessageBox(
        child: Column(
          children: [
            Icon(
              Icons.chat_bubble_outline,
              size: 32.sp,
              color: AppColors.primaryThirdElementText,
            ),
            SizedBox(height: 8.h),
            Text(
              "No conversations yet.\nAsk PetBot a question to start one.",
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 14.sp,
                color: AppColors.primarySecondaryElementText,
              ),
            ),
          ],
        ),
      );
    }
    return cardList([
      for (var c in state.conversations)
        conversationTile(
          conversation: c,
          when: c.updatedAtLocal == null
              ? ""
              : formatRelative(c.updatedAtLocal!),
          onTap: () => Navigator.of(context).pop(c.id),
          onRename: () => _rename(c),
          onDelete: () => _delete(c),
        ),
    ]);
  }
}

// text box prefilled with the current title , Save is off while it is empty
class _RenameDialog extends StatefulWidget {
  final String initial;
  const _RenameDialog({required this.initial});

  @override
  State<_RenameDialog> createState() => _RenameDialogState();
}

class _RenameDialogState extends State<_RenameDialog> {
  late final TextEditingController _controller = TextEditingController(
    text: widget.initial,
  );

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _save() {
    String name = _controller.text.trim();
    if (name.isNotEmpty) Navigator.of(context).pop(name);
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text("Rename chat"),
      content: TextField(
        controller: _controller,
        autofocus: true,
        maxLength: 80,
        textCapitalization: TextCapitalization.sentences,
        textInputAction: TextInputAction.done,
        onSubmitted: (_) => _save(),
        decoration: const InputDecoration(hintText: "Chat name"),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text("Cancel"),
        ),
        ValueListenableBuilder<TextEditingValue>(
          valueListenable: _controller,
          builder: (context, value, child) => TextButton(
            onPressed: value.text.trim().isEmpty ? null : _save,
            child: const Text("Save"),
          ),
        ),
      ],
    );
  }
}
