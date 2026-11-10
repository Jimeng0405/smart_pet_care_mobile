import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:smart_pet_care/common/models/entities.dart';
import 'package:smart_pet_care/common/routes/app_routes_names.dart';
import 'package:smart_pet_care/common/services/notification_service.dart';
import 'package:smart_pet_care/common/utils/app_colors.dart';
import 'package:smart_pet_care/common/utils/app_locale.dart';
import 'package:smart_pet_care/common/utils/date_format.dart';
import 'package:smart_pet_care/pages/marketplace/view/widgets/listing_actions.dart';
import 'package:smart_pet_care/pages/marketplace/view/widgets/marketplace_widgets.dart';
import 'package:smart_pet_care/pages/notifications/provider/notifications_provider.dart';

// the bell on Home : every notification , newest first , like the Messages list
// tap one -> it is read , and the post / booking it is about opens
// swipe left -> Delete , like the Messages list
class NotificationsPage extends ConsumerWidget {
  const NotificationsPage({super.key});

  void _open(BuildContext context, AppNotification n) {
    NotificationService.markRead(n);
    if (n.animalId != null) {
      Navigator.of(context)
          .pushNamed(AppRoutesNames.ADOPTION_DETAIL, arguments: n.animalId);
    } else if (n.bookingId != null) {
      Navigator.of(context)
          .pushNamed(AppRoutesNames.BOOKING_DETAIL, arguments: n.bookingId);
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    String? uid = FirebaseAuth.instance.currentUser?.uid;
    var async = uid == null ? null : ref.watch(myNotificationsProvider(uid));
    var list = async?.value;
    bool hasUnread = unreadNotificationCount(list) > 0;

    Widget body;
    if (uid == null) {
      body = marketEmptyState(
        icon: Icons.lock_outline,
        title: "Please sign in",
      );
    } else if (list == null) {
      body = async!.hasError
          ? marketEmptyState(
              icon: Icons.cloud_off_rounded,
              title: "Couldn't load notifications",
              message: "Please check your connection and try again.",
            )
          : Center(
              child: CircularProgressIndicator(color: AppColors.primaryElement),
            );
    } else if (list.isEmpty) {
      body = marketEmptyState(
        icon: Icons.notifications_none,
        title: "No notifications yet",
        message:
            "When someone applies to adopt your animal, you'll see it here.",
      );
    } else {
      body = ListView.separated(
        padding: EdgeInsets.symmetric(vertical: 4.h),
        itemCount: list.length,
        separatorBuilder: (_, _) => Divider(
          height: 1,
          indent: 82.w,
          color: Colors.grey.withValues(alpha: 0.15),
        ),
        itemBuilder: (context, i) => _NotificationTile(
          item: list[i],
          onTap: () => _open(context, list[i]),
        ),
      );
    }

    return Scaffold(
      backgroundColor: AppColors.primaryBackground,
      appBar: AppBar(
        backgroundColor: AppColors.primaryBackground,
        surfaceTintColor: Colors.transparent,
        centerTitle: true,
        title: Text(tr.notifications),
        actions: [
          if (hasUnread)
            TextButton(
              onPressed: () => NotificationService.markAllRead(list!),
              child: const Text("Read all"),
            ),
        ],
      ),
      body: body,
    );
  }
}

class _NotificationTile extends StatelessWidget {
  final AppNotification item;
  final VoidCallback onTap;
  const _NotificationTile({required this.item, required this.onTap});

  @override
  Widget build(BuildContext context) {
    bool unread = !item.read;
    String name = item.actorName ?? "Pet Care User";
    return Slidable(
      key: ValueKey(item.id),
      endActionPane: ActionPane(
        motion: const ScrollMotion(),
        extentRatio: 0.25,
        children: [
          SlidableAction(
            onPressed: (_) => NotificationService.delete(item),
            backgroundColor: AppColors.primaryElementError,
            foregroundColor: AppColors.primaryElementText,
            icon: Icons.delete_outline,
            label: "Delete",
          ),
        ],
      ),
      child: InkWell(
        onTap: onTap,
        child: Container(
          color: unread
              ? AppColors.primaryElement.withValues(alpha: 0.05)
              : Colors.transparent,
          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
          child: Row(
            children: [
              // the person , with the animal photo on the corner
              SizedBox(
                width: 54.w,
                height: 54.w,
                child: Stack(
                  clipBehavior: Clip.none,
                  children: [
                    userAvatar(item.actorAvatar, name, radius: 26.w),
                    if (item.photo != null)
                      Positioned(
                        right: -4.w,
                        bottom: -4.w,
                        child: Container(
                          padding: const EdgeInsets.all(2),
                          decoration: BoxDecoration(
                            color: AppColors.primaryBackground,
                            borderRadius: BorderRadius.circular(8.r),
                          ),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(6.r),
                            child: SizedBox(
                              width: 24.w,
                              height: 24.w,
                              child: listingPhoto(item.photo, iconSize: 12.sp),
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
                            item.title,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontSize: 15.sp,
                              fontWeight: unread
                                  ? FontWeight.w700
                                  : FontWeight.w600,
                            ),
                          ),
                        ),
                        if (item.createdAt != null)
                          Padding(
                            padding: EdgeInsets.only(left: 8.w),
                            child: Text(
                              formatRelative(item.createdAt!),
                              style: TextStyle(
                                fontSize: 12.sp,
                                color: unread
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
                            item.body,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontSize: 13.sp,
                              color: unread
                                  ? AppColors.primaryText
                                  : AppColors.primarySecondaryElementText,
                            ),
                          ),
                        ),
                        if (unread)
                          Container(
                            width: 9.w,
                            height: 9.w,
                            margin: EdgeInsets.only(left: 8.w),
                            decoration: BoxDecoration(
                              color: AppColors.primaryElement,
                              shape: BoxShape.circle,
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
