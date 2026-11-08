import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:smart_pet_care/common/models/entities.dart';
import 'package:smart_pet_care/common/routes/app_routes_names.dart';
import 'package:smart_pet_care/common/services/chat_service.dart';
import 'package:smart_pet_care/common/utils/app_colors.dart';
import 'package:smart_pet_care/common/utils/date_format.dart';
import 'package:smart_pet_care/common/widgets/app_bar.dart';
import 'package:smart_pet_care/pages/marketplace/view/widgets/listing_actions.dart';
import 'package:smart_pet_care/pages/marketplace/view/widgets/marketplace_widgets.dart';
import 'package:smart_pet_care/pages/messages/provider/messages_provider.dart';

// Messages (from the message button on Home) : every chat , latest first.
// A normal chat list , whoever it is with (buyer , seller , pet sitter , ...)
class MessagesPage extends ConsumerWidget {
  const MessagesPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    String? uid = FirebaseAuth.instance.currentUser?.uid;
    if (uid == null) return const SizedBox.shrink();
    final chats = ref.watch(myChatsProvider(uid));

    return Scaffold(
      backgroundColor: AppColors.primaryBackground,
      appBar: buildAppBar(title: "Messages"),
      body: chats.when(
        loading: () => Center(
          child: CircularProgressIndicator(color: AppColors.primaryElement),
        ),
        error: (e, _) => marketEmptyState(
          icon: Icons.cloud_off_rounded,
          title: "Couldn't load your messages",
          message: e.toString().contains("permission-denied")
              ? "Chat isn't set up yet. Publish the Firestore rules in the Firebase console."
              : "Please check your connection and try again.",
          actionText: "Try again",
          onAction: () => ref.invalidate(myChatsProvider(uid)),
        ),
        data: (list) => list.isEmpty
            ? marketEmptyState(
                icon: Icons.chat_bubble_outline,
                title: "No messages yet",
                message:
                    "Chats with sellers, buyers and pet sitters show up here.",
              )
            : ListView.separated(
                padding: EdgeInsets.symmetric(vertical: 6.h),
                itemCount: list.length,
                separatorBuilder: (_, _) => Divider(
                  height: 1,
                  indent: 82.w,
                  color: Colors.grey.withValues(alpha: 0.15),
                ),
                itemBuilder: (context, i) => _ChatTile(chat: list[i], uid: uid),
              ),
      ),
    );
  }
}

class _ChatTile extends StatelessWidget {
  final DirectChat chat;
  final String uid;
  const _ChatTile({required this.chat, required this.uid});

  // only on my side , the other person keeps the whole conversation
  Future<void> _delete(BuildContext context) async {
    bool ok = await confirmDialog(
      context,
      title: "Delete conversation?",
      message:
          "It will be removed from your messages only. ${chat.otherName(uid)} will still have the whole conversation.",
    );
    if (ok) ChatService.deleteForMe(chat);
  }

  @override
  Widget build(BuildContext context) {
    int unread = chat.unreadFor(uid);
    bool bold = unread > 0;
    String preview = chat.lastMessage ?? "";
    if (chat.lastSenderUid == uid) preview = "You: $preview";
    String name = chat.otherName(uid);
    // the listing / Community post the chat is about , shown on the avatar corner and in the title
    String? aboutTitle = chat.listing?.title ?? chat.post?.title;
    String? aboutPhoto = chat.listing?.photo ?? chat.post?.photo;
    bool isAbout = chat.listing != null || chat.post != null;

    return Slidable(
      key: ValueKey(chat.id),
      endActionPane: ActionPane(
        motion: const ScrollMotion(),
        extentRatio: 0.25,
        children: [
          SlidableAction(
            onPressed: _delete,
            backgroundColor: AppColors.primaryElementError,
            foregroundColor: AppColors.primaryElementText,
            icon: Icons.delete_outline,
            label: "Delete",
          ),
        ],
      ),
      child: InkWell(
        onTap: () =>
            Navigator.of(context)
                .pushNamed(AppRoutesNames.CHAT_ROOM, arguments: chat.id),
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 10.h),
          child: Row(
            children: [
              // the person , with the listing photo on the corner when the chat is about one
              SizedBox(
                width: 54.w,
                height: 54.w,
                child: Stack(
                  clipBehavior: Clip.none,
                  children: [
                    userAvatar(chat.otherAvatar(uid), name, radius: 26.w),
                    if (isAbout)
                      Positioned(
                        right: -4.w,
                        bottom: -4.w,
                        child: Container(
                          padding: const EdgeInsets.all(2),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(8.r),
                          ),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(6.r),
                            child: SizedBox(
                              width: 24.w,
                              height: 24.w,
                              child: listingPhoto(aboutPhoto, iconSize: 12.sp),
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
              ),
              SizedBox(width: 12.w),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            aboutTitle == null ? name : "$name · $aboutTitle",
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontSize: 15.sp,
                              fontWeight: bold
                                  ? FontWeight.w700
                                  : FontWeight.w600,
                            ),
                          ),
                        ),
                        if (chat.lastAt != null)
                          Padding(
                            padding: EdgeInsets.only(left: 8.w),
                            child: Text(
                              formatRelative(chat.lastAt!),
                              style: TextStyle(
                                fontSize: 12.sp,
                                color: bold
                                    ? AppColors.primaryElement
                                    : AppColors.primarySecondaryElementText,
                              ),
                            ),
                          ),
                      ],
                    ),
                    SizedBox(height: 3.h),
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            preview,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontSize: 13.sp,
                              fontWeight: bold
                                  ? FontWeight.w600
                                  : FontWeight.normal,
                              color: bold
                                  ? AppColors.primaryText
                                  : AppColors.primarySecondaryElementText,
                            ),
                          ),
                        ),
                        if (unread > 0)
                          Container(
                            margin: EdgeInsets.only(left: 8.w),
                            padding: EdgeInsets.symmetric(
                              horizontal: 6.w,
                              vertical: 1.h,
                            ),
                            decoration: BoxDecoration(
                              color: AppColors.primaryElement,
                              borderRadius: BorderRadius.circular(10.r),
                            ),
                            child: Text(
                              unread > 99 ? "99+" : "$unread",
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 11.sp,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
