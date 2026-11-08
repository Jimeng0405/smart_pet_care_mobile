import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:smart_pet_care/common/models/entities.dart';
import 'package:smart_pet_care/common/routes/app_routes_names.dart';
import 'package:smart_pet_care/common/services/chat_service.dart';
import 'package:smart_pet_care/common/utils/app_colors.dart';
import 'package:smart_pet_care/common/utils/community_format.dart';
import 'package:smart_pet_care/pages/community/provider/lost_found_notifier.dart';
import 'package:smart_pet_care/pages/community/repo/community_repo.dart';
import 'package:smart_pet_care/pages/community/view/widgets/community_actions.dart';
import 'package:smart_pet_care/pages/community/view/widgets/community_widgets.dart';

// one lost pet : photos , looks , special features , last seen (map + time) , owner , and
//   others -> I've seen this pet (pin + chat) , Chat with owner
//   owner  -> Edit , Mark reunited , Delete (once reunited : Delete only)
class LostPostDetailPage extends ConsumerStatefulWidget {
  const LostPostDetailPage({super.key});

  @override
  ConsumerState<LostPostDetailPage> createState() => _LostPostDetailPageState();
}

class _LostPostDetailPageState extends ConsumerState<LostPostDetailPage> {
  int? _id;
  LostPost? _post;
  String? _error;
  bool _notFound = false;
  bool _busy = false;
  // the chat room underneath , when this page was opened from it
  String? _fromChatId;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_id != null) return;
    var args = ModalRoute.of(context)?.settings.arguments;
    if (args is Map) {
      _fromChatId = args["from_chat"]?.toString();
      args = args["id"];
    }
    _id = args is int ? args : int.tryParse("$args");
    _load();
  }

  Future<void> _load() async {
    if (_id == null) {
      setState(() {
        _notFound = true;
        _error = "Post not found";
      });
      return;
    }
    setState(() => _error = null);
    try {
      var post = await CommunityRepo.lostPost(_id!);
      if (mounted) setState(() => _post = post);
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _notFound = isCommunityNotFound(e);
        _error = communityErrorMessage(e);
      });
    }
  }

  void _refreshFeed() => ref.read(lostFoundProvider.notifier).refresh();

  // a plain chat with the owner , no pin
  Future<void> _chat() async {
    var post = _post!;
    String chatId = ChatService.openPostChat(
      type: "lost",
      postId: post.id,
      title: post.title,
      photo: post.coverUrl,
      poster: post.owner!,
    );
    if (chatId == _fromChatId) {
      Navigator.of(context).pop();
      return;
    }
    await Navigator.of(context)
        .pushNamed(AppRoutesNames.CHAT_ROOM, arguments: chatId);
    // the owner may have marked it reunited in the chat
    if (mounted) _load();
  }

  Future<void> _seen() async {
    await reportSighting(context, _post!, fromChatId: _fromChatId);
    if (mounted) _load();
  }

  Future<void> _edit() async {
    var saved = await Navigator.of(context)
        .pushNamed(AppRoutesNames.LOST_FORM, arguments: _post);
    if (saved is LostPost && mounted) {
      setState(() => _post = saved);
      _refreshFeed();
    }
  }

  Future<void> _reunited() async {
    setState(() => _busy = true);
    var updated = await markLostReunited(context, _post!);
    if (!mounted) return;
    setState(() {
      _busy = false;
      if (updated != null) _post = updated;
    });
    if (updated != null) _refreshFeed();
  }

  Future<void> _delete() async {
    if (await deleteLostConfirmed(context, _post!.id)) {
      _refreshFeed();
      if (mounted) Navigator.of(context).pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    var p = _post;
    if (p == null) {
      return detailPlaceholder(
        error: _error,
        notFound: _notFound,
        notFoundTitle: "Post not found",
        onRetry: _load,
      );
    }
    return Scaffold(
      backgroundColor: AppColors.primaryBackground,
      body: RefreshIndicator(
        color: AppColors.primaryElement,
        onRefresh: _load,
        child: CustomScrollView(
          slivers: [
            PhotoHeader(
              photos: p.photos,
              actions: [
                // reunited : no menu , delete is the button at the bottom
                if (p.isMine && !p.isReunited)
                  photoMenuButton(
                    items: {
                      "edit": "Edit post",
                      "reunited": "Mark as reunited",
                      "delete": "Delete",
                    },
                    onSelected: (v) {
                      if (v == "edit") _edit();
                      if (v == "reunited") _reunited();
                      if (v == "delete") _delete();
                    },
                  ),
              ],
            ),
            SliverToBoxAdapter(child: _info(p)),
          ],
        ),
      ),
      bottomNavigationBar: _bottomBar(p),
    );
  }

  Widget _info(LostPost p) {
    return Padding(
      padding: EdgeInsets.fromLTRB(16.w, 16.h, 16.w, 24.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (p.isReunited)
            statusBanner(
              icon: Icons.home_rounded,
              color: reunitedColor,
              title: "REUNITED",
              text: p.isMine
                  ? "You marked ${p.title} as home. Thank you, community!"
                  : "${p.title} is back home. Thank you for helping!",
            ),
          Row(
            children: [
              lostStatusBadge(p),
              SizedBox(width: 8.w),
              if (p.createdAt != null)
                Text(
                  postedText(p.createdAt!),
                  style: TextStyle(
                    fontSize: 12.sp,
                    color: AppColors.primarySecondaryElementText,
                  ),
                ),
            ],
          ),
          SizedBox(height: 8.h),
          Text(
            p.title,
            style: TextStyle(
              fontSize: 22.sp,
              fontWeight: FontWeight.w800,
              color: AppColors.primaryText,
            ),
          ),
          SizedBox(height: 12.h),
          Wrap(
            spacing: 8.w,
            runSpacing: 6.h,
            children: [
              infoTag(
                communitySpeciesIcon(p.species),
                communitySpeciesLabel(p.species),
              ),
              if (p.breed != null && p.breed!.isNotEmpty)
                infoTag(Icons.badge_outlined, p.breed!),
              infoTag(Icons.palette_outlined, p.colour),
            ],
          ),
          sectionDivider(),
          sectionTitle("Special features"),
          bodyText(p.specialFeatures, empty: "None given."),
          sectionDivider(),
          sectionTitle("Last seen"),
          iconLine(
            Icons.schedule,
            formatDateAndTime(p.lastSeenAt),
            size: 14,
            color: AppColors.primaryText,
          ),
          if (p.lastSeenPlace != null && p.lastSeenPlace!.isNotEmpty) ...[
            SizedBox(height: 6.h),
            iconLine(
              Icons.location_on_outlined,
              p.lastSeenPlace!,
              size: 14,
              color: AppColors.primaryText,
              maxLines: 3,
            ),
          ],
          SizedBox(height: 10.h),
          staticMap(p.point, onTap: () => openInMaps(p.point)),
          SizedBox(height: 4.h),
          Text(
            "Tap the map for directions.",
            style: TextStyle(
              fontSize: 12.sp,
              color: AppColors.primarySecondaryElementText,
            ),
          ),
          sectionDivider(),
          sectionTitle("Posted by"),
          if (p.owner != null)
            posterRow(
              p.owner!,
              isMe: p.isMine,
              subtitle: p.isMine
                  ? null
                  : "Seen this pet? Let ${p.owner!.name} know in the chat.",
            ),
          if (p.isMine && !p.isReunited && p.expiresAt != null) ...[
            SizedBox(height: 14.h),
            iconLine(
              Icons.timer_outlined,
              "${expiresInText(p.expiresAt!)} if it isn't marked as reunited.",
              size: 12,
              maxLines: 2,
            ),
          ],
        ],
      ),
    );
  }

  Widget? _bottomBar(LostPost p) {
    if (p.isMine) {
      return detailBottomBar(
        p.isReunited
            ? [
                secondaryButton(
                  "Delete post",
                  Icons.delete_outline,
                  _delete,
                  color: AppColors.primaryElementError,
                ),
              ]
            : [
                secondaryButton("Edit", Icons.edit_outlined, _edit),
                SizedBox(width: 10.w),
                primaryButton(
                  "Reunited",
                  Icons.home_rounded,
                  _reunited,
                  busy: _busy,
                  color: reunitedColor,
                ),
              ],
      );
    }
    if (p.isReunited || p.owner == null) return null;
    return detailBottomBar([
      SizedBox(
        width: 48.h,
        height: 48.h,
        child: IconButton.outlined(
          onPressed: _chat,
          tooltip: "Chat with ${p.owner!.name}",
          style: IconButton.styleFrom(
            side: BorderSide(color: Colors.grey.withValues(alpha: 0.4)),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12.r),
            ),
          ),
          icon: Icon(Icons.chat_bubble_outline, color: AppColors.primaryText),
        ),
      ),
      SizedBox(width: 10.w),
      primaryButton("I've seen this pet", Icons.visibility_outlined, _seen),
    ]);
  }
}
