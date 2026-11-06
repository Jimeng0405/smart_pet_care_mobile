import 'package:flutter/material.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:smart_pet_care/common/models/entities.dart';
import 'package:smart_pet_care/common/utils/app_colors.dart';
import 'package:smart_pet_care/common/widgets/app_shadow.dart';
import 'package:smart_pet_care/pages/chatbot/provider/chatbot_state.dart';
import 'package:smart_pet_care/pages/reminders/view/widgets/reminder_widgets.dart';

// warm colors for the "not a vet" notice
const Color _noticeBg = Color(0xFFFFF4E5);
const Color _noticeText = Color(0xFF8A5300);

// ----------------------------------------------------------------------------
// top of the page : disclaimer
// ----------------------------------------------------------------------------

// always visible , PetBot is not a veterinarian
Widget disclaimerBanner() {
  return Container(
    width: double.infinity,
    margin: EdgeInsets.fromLTRB(16.w, 10.h, 16.w, 0),
    padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
    decoration: BoxDecoration(
      color: _noticeBg,
      borderRadius: BorderRadius.circular(12.r),
    ),
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(Icons.info_outline, size: 16.sp, color: _noticeText),
        SizedBox(width: 8.w),
        Expanded(
          child: Text.rich(
            TextSpan(
              children: [
                TextSpan(
                  text: "Important Notice: ",
                  style: TextStyle(fontWeight: FontWeight.w700),
                ),
                TextSpan(
                  text: "This AI assistant provides general pet care information and recommendations. It is not a substitute for a veterinarian.",
                ),
              ],
            ),
            style: TextStyle(fontSize: 11.sp, color: _noticeText, height: 1.35),
          ),
        ),
      ],
    ),
  );
}

// ----------------------------------------------------------------------------
// messages
// ----------------------------------------------------------------------------

Widget _botAvatar({double size = 30}) {
  return Container(
    width: size.w,
    height: size.w,
    decoration: BoxDecoration(
      shape: BoxShape.circle,
      color: AppColors.primaryElement.withValues(alpha: 0.1),
    ),
    child: Icon(
      Icons.smart_toy_outlined,
      size: (size * 0.55).sp,
      color: AppColors.primaryElement,
    ),
  );
}

// user : right , primary color . PetBot : left , white with the bot avatar
// unsent : a question that failed , shown faded with "Not sent"
Widget messageBubble(ChatMessage message, {bool unsent = false}) {
  bool isUser = message.isUser;
  Widget bubble = Container(
    padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 10.h),
    decoration: BoxDecoration(
      color: isUser
          ? AppColors.primaryElement.withValues(alpha: unsent ? 0.5 : 1)
          : AppColors.primaryBackground,
      borderRadius: BorderRadius.only(
        topLeft: Radius.circular(16.r),
        topRight: Radius.circular(16.r),
        bottomLeft: Radius.circular(isUser ? 16.r : 4.r),
        bottomRight: Radius.circular(isUser ? 4.r : 16.r),
      ),
      boxShadow: isUser
          ? null
          : [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.05),
                blurRadius: 6.r,
                offset: const Offset(0, 2),
              ),
            ],
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        // long press to copy the answer
        SelectableText(
          message.content,
          style: TextStyle(
            fontSize: 14.sp,
            height: 1.4,
            color: isUser
                ? AppColors.primaryElementText
                : AppColors.primaryText,
          ),
        ),
        // tells the answer came from the prepared FAQ , not the AI
        if (message.fromFaq) ...[
          SizedBox(height: 6.h),
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                Icons.menu_book_outlined,
                size: 12.sp,
                color: AppColors.primaryThirdElementText,
              ),
              SizedBox(width: 4.w),
              Text(
                "Saved answer",
                style: TextStyle(
                  fontSize: 10.sp,
                  color: AppColors.primaryThirdElementText,
                ),
              ),
            ],
          ),
        ],
      ],
    ),
  );

  return Padding(
    padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 4.h),
    child: Row(
      mainAxisAlignment: isUser
          ? MainAxisAlignment.end
          : MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        if (!isUser) ...[_botAvatar(), SizedBox(width: 8.w)],
        Flexible(
          child: ConstrainedBox(
            constraints: BoxConstraints(maxWidth: 280.w),
            child: Column(
              crossAxisAlignment: isUser
                  ? CrossAxisAlignment.end
                  : CrossAxisAlignment.start,
              children: [
                bubble,
                if (unsent)
                  Padding(
                    padding: EdgeInsets.only(top: 3.h),
                    child: Text(
                      "Not sent",
                      style: TextStyle(
                        fontSize: 10.sp,
                        color: AppColors.primaryElementError,
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ],
    ),
  );
}

// PetBot is writing its answer
class TypingBubble extends StatefulWidget {
  const TypingBubble({super.key});

  @override
  State<TypingBubble> createState() => _TypingBubbleState();
}

class _TypingBubbleState extends State<TypingBubble>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1200),
  )..repeat();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 4.h),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          _botAvatar(),
          SizedBox(width: 8.w),
          Container(
            padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 14.h),
            decoration: appBoxShadow(color: AppColors.primaryBackground),
            child: AnimatedBuilder(
              animation: _controller,
              builder: (context, child) {
                return Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    for (int i = 0; i < 3; i++) ...[
                      if (i > 0) SizedBox(width: 4.w),
                      _dot(i),
                    ],
                  ],
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  // each dot fades in a bit later than the one before
  Widget _dot(int i) {
    double t = (_controller.value - i * 0.2) % 1.0;
    double opacity = t < 0.5 ? 0.3 + t * 1.4 : 1.0 - (t - 0.5) * 1.4;
    return Opacity(
      opacity: opacity.clamp(0.3, 1.0),
      child: Container(
        width: 7.w,
        height: 7.w,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: AppColors.primaryThirdElementText,
        ),
      ),
    );
  }
}

// AI down / daily limit , under the question that got no answer
Widget noticeBubble({
  required ChatNotice notice,
  void Function()? onRetry,
  required void Function() onDismiss,
}) {
  bool isLimit = notice.type == ChatNoticeType.limit;
  return Padding(
    padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 6.h),
    child: Container(
      padding: EdgeInsets.fromLTRB(12.w, 10.h, 4.w, 10.h),
      decoration: BoxDecoration(
        color: isLimit
            ? _noticeBg
            : AppColors.primaryElementError.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(12.r),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            isLimit ? Icons.hourglass_bottom : Icons.cloud_off_outlined,
            size: 18.sp,
            color: isLimit ? _noticeText : AppColors.primaryElementError,
          ),
          SizedBox(width: 8.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  notice.message,
                  style: TextStyle(
                    fontSize: 13.sp,
                    height: 1.35,
                    color: isLimit ? _noticeText : AppColors.primaryText,
                  ),
                ),
                if (onRetry != null)
                  GestureDetector(
                    onTap: onRetry,
                    behavior: HitTestBehavior.opaque,
                    child: Padding(
                      padding: EdgeInsets.only(top: 6.h),
                      child: Text(
                        "Try again",
                        style: TextStyle(
                          fontSize: 13.sp,
                          fontWeight: FontWeight.w600,
                          color: AppColors.primaryElement,
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ),
          GestureDetector(
            onTap: onDismiss,
            behavior: HitTestBehavior.opaque,
            child: Padding(
              padding: EdgeInsets.all(4.w),
              child: Icon(
                Icons.close,
                size: 16.sp,
                color: AppColors.primaryThirdElementText,
              ),
            ),
          ),
        ],
      ),
    ),
  );
}

// ----------------------------------------------------------------------------
// suggested questions
// ----------------------------------------------------------------------------

// one tappable suggestion
Widget suggestionChip({
  required FaqItem faq,
  required bool enabled,
  required void Function(FaqItem faq) onTap,
}) {
  return Opacity(
    opacity: enabled ? 1 : 0.5,
    child: Material(
      color: AppColors.primaryBackground,
      borderRadius: BorderRadius.circular(18.r),
      child: InkWell(
        borderRadius: BorderRadius.circular(18.r),
        onTap: enabled ? () => onTap(faq) : null,
        child: Container(
          padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(18.r),
            border: Border.all(
              color: AppColors.primaryElement.withValues(alpha: 0.3),
            ),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                Icons.lightbulb_outline,
                size: 14.sp,
                color: AppColors.primaryElement,
              ),
              SizedBox(width: 6.w),
              Flexible(
                child: Text(
                  faq.question ?? "",
                  style: TextStyle(
                    fontSize: 12.sp,
                    color: AppColors.primaryElement,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    ),
  );
}

// empty conversation : greeting in the middle , the suggestions sit above the input
Widget chatWelcome() {
  return Padding(
    padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 16.h),
    child: Column(
      children: [
        _botAvatar(size: 64),
        SizedBox(height: 12.h),
        Text(
          "How can I help your pet today?",
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 18.sp,
            fontWeight: FontWeight.w700,
            color: AppColors.primaryText,
          ),
        ),
        SizedBox(height: 4.h),
        Text(
          "Get tips on feeding, grooming, training and everyday care.",
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 13.sp,
            color: AppColors.primarySecondaryElementText,
          ),
        ),
      ],
    ),
  );
}

// before the first question : every suggestion , right above the input
// scrolls when the chips are taller than the space (small phone , keyboard open)
Widget suggestionPanel({
  required List<FaqItem> faqs,
  required bool enabled,
  required void Function(FaqItem faq) onTap,
}) {
  return Padding(
    padding: EdgeInsets.fromLTRB(16.w, 6.h, 16.w, 8.h),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          "Suggested questions",
          style: TextStyle(
            fontSize: 12.sp,
            fontWeight: FontWeight.w600,
            color: AppColors.primarySecondaryElementText,
          ),
        ),
        SizedBox(height: 8.h),
        ConstrainedBox(
          constraints: BoxConstraints(maxHeight: 170.h),
          child: SingleChildScrollView(
            child: Wrap(
              spacing: 8.w,
              runSpacing: 8.h,
              children: [
                for (var faq in faqs)
                  suggestionChip(faq: faq, enabled: enabled, onTap: onTap),
              ],
            ),
          ),
        ),
      ],
    ),
  );
}

// during a conversation : one row of suggestions above the input , scrolls sideways
Widget suggestionRow({
  required List<FaqItem> faqs,
  required bool enabled,
  required void Function(FaqItem faq) onTap,
}) {
  return SizedBox(
    height: 36.h,
    child: ListView.separated(
      scrollDirection: Axis.horizontal,
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      itemCount: faqs.length,
      separatorBuilder: (context, index) => SizedBox(width: 8.w),
      itemBuilder: (context, index) =>
          suggestionChip(faq: faqs[index], enabled: enabled, onTap: onTap),
    ),
  );
}

// ----------------------------------------------------------------------------
// input
// ----------------------------------------------------------------------------

Widget chatInputBar({
  required TextEditingController controller,
  required FocusNode focusNode,
  required bool canSend,
  required void Function() onSend,
  ChatUsage? usage,
}) {
  return Container(
    color: AppColors.primaryBackground,
    padding: EdgeInsets.fromLTRB(12.w, 8.h, 8.w, 6.h),
    child: Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Expanded(
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: 14.w),
                decoration: BoxDecoration(
                  color: AppColors.primarySecondaryBackground,
                  borderRadius: BorderRadius.circular(22.r),
                ),
                child: TextField(
                  controller: controller,
                  focusNode: focusNode,
                  minLines: 1,
                  maxLines: 4,
                  maxLength: 1000,
                  textCapitalization: TextCapitalization.sentences,
                  style: TextStyle(fontSize: 14.sp),
                  decoration: InputDecoration(
                    hintText: "Ask about pet care...",
                    hintStyle: TextStyle(
                      fontSize: 14.sp,
                      color: AppColors.primaryThirdElementText,
                    ),
                    border: InputBorder.none,
                    counterText: "",
                    isDense: true,
                    contentPadding: EdgeInsets.symmetric(vertical: 11.h),
                  ),
                ),
              ),
            ),
            SizedBox(width: 6.w),
            // ValueListenableBuilder : the button turns on as soon as there is text
            ValueListenableBuilder<TextEditingValue>(
              valueListenable: controller,
              builder: (context, value, child) {
                bool active = canSend && value.text.trim().isNotEmpty;
                return Material(
                  color: active
                      ? AppColors.primaryElement
                      : AppColors.primaryFourthElementText,
                  shape: const CircleBorder(),
                  child: InkWell(
                    customBorder: const CircleBorder(),
                    onTap: active ? onSend : null,
                    child: Padding(
                      padding: EdgeInsets.all(10.w),
                      child: Icon(
                        Icons.send_rounded,
                        size: 20.sp,
                        color: AppColors.primaryElementText,
                      ),
                    ),
                  ),
                );
              },
            ),
          ],
        ),
        if (usage != null)
          Padding(
            padding: EdgeInsets.only(top: 4.h),
            child: Text(
              "${usage.remaining} of ${usage.limit} AI questions left today · suggested questions are free",
              style: TextStyle(
                fontSize: 10.sp,
                color: AppColors.primaryThirdElementText,
              ),
            ),
          ),
      ],
    ),
  );
}

// ----------------------------------------------------------------------------
// history
// ----------------------------------------------------------------------------

Widget conversationTile({
  required ChatConversation conversation,
  required String when,
  required void Function() onTap,
  required void Function() onRename,
  required void Function() onDelete,
}) {
  return plainCard(
    InkWell(
      onTap: onTap,
      child: Padding(
        padding: EdgeInsets.fromLTRB(14.w, 12.h, 4.w, 12.h),
        child: Row(
          children: [
            _botAvatar(size: 40),
            SizedBox(width: 12.w),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    conversation.title ?? "Conversation",
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w600,
                      color: AppColors.primaryText,
                    ),
                  ),
                  SizedBox(height: 2.h),
                  Text(
                    when,
                    style: TextStyle(
                      fontSize: 12.sp,
                      color: AppColors.primarySecondaryElementText,
                    ),
                  ),
                  if (conversation.last_message != null) ...[
                    SizedBox(height: 2.h),
                    Text(
                      conversation.last_message!.replaceAll("\n", " "),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 12.sp,
                        color: AppColors.primaryThirdElementText,
                      ),
                    ),
                  ],
                ],
              ),
            ),
            // ⋮ : rename , delete
            PopupMenuButton<String>(
              tooltip: "More",
              icon: Icon(
                Icons.more_vert,
                size: 20.sp,
                color: AppColors.primarySecondaryElementText,
              ),
              color: AppColors.primaryBackground,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12.r),
              ),
              onSelected: (value) =>
                  value == "rename" ? onRename() : onDelete(),
              itemBuilder: (context) => [
                _menuItem("rename", Icons.edit_outlined, "Rename"),
                _menuItem(
                  "delete",
                  Icons.delete_outline,
                  "Delete",
                  color: AppColors.primaryElementError,
                ),
              ],
            ),
          ],
        ),
      ),
    ),
  );
}

PopupMenuItem<String> _menuItem(
  String value,
  IconData icon,
  String label, {
  // default : the normal text colour (follows dark mode , so not a const default)
  Color? color,
}) {
  color ??= AppColors.primaryText;
  return PopupMenuItem<String>(
    value: value,
    child: Row(
      children: [
        Icon(icon, size: 18.sp, color: color),
        SizedBox(width: 10.w),
        Text(
          label,
          style: TextStyle(fontSize: 14.sp, color: color),
        ),
      ],
    ),
  );
}
