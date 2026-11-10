import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:latlong2/latlong.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:smart_pet_care/common/models/entities.dart';
import 'package:smart_pet_care/common/routes/app_routes_names.dart';
import 'package:smart_pet_care/common/services/chat_service.dart';
import 'package:smart_pet_care/common/services/push_notifications.dart';
import 'package:smart_pet_care/common/utils/app_colors.dart';
import 'package:smart_pet_care/common/utils/date_format.dart';
import 'package:smart_pet_care/common/utils/community_format.dart';
import 'package:smart_pet_care/common/widgets/popup_messages.dart';
import 'package:smart_pet_care/pages/community/repo/community_repo.dart';
import 'package:smart_pet_care/pages/community/view/location_picker.dart';
import 'package:smart_pet_care/pages/community/view/widgets/community_actions.dart';
import 'package:smart_pet_care/pages/community/view/widgets/community_widgets.dart';
import 'package:smart_pet_care/pages/marketplace/provider/marketplace_notifier.dart';
import 'package:smart_pet_care/pages/marketplace/repo/marketplace_repo.dart';
import 'package:smart_pet_care/pages/marketplace/view/widgets/listing_actions.dart';
import 'package:smart_pet_care/pages/marketplace/view/widgets/marketplace_widgets.dart';

// first-message suggestions when a chat about a listing is empty
const _listingQuickReplies = [
  "Hi, is this still available?",
  "Is the price negotiable?",
  "Where can we meet?",
];

// first-message suggestions for the person who started a Community chat
const _lostQuickReplies = [
  "I think I saw your pet!",
  "Is your pet still missing?",
  "Does it come when called?",
];
const _adoptionQuickReplies = [
  "Hi! I'd love to adopt them.",
  "Can I visit to meet them?",
  "Are they good with kids?",
];

// One chat with another user (pass the chat id).
// A chat started from a listing also shows that listing pinned on top ,
// "Mark sold" for the seller and an optional "Rate seller" card for the buyer.
// A chat started from a Community post shows that post pinned on top ,
// "Reunited" (lost pet owner) or "Approve" (adoption poster) , and lost-pet chats can share a map pin.
class ChatRoomPage extends ConsumerStatefulWidget {
  const ChatRoomPage({super.key});

  @override
  ConsumerState<ChatRoomPage> createState() => _ChatRoomPageState();
}

class _ChatRoomPageState extends ConsumerState<ChatRoomPage> {
  final TextEditingController _input = TextEditingController();
  String? _chatId;
  Stream<List<DirectMessage>>? _messageStream;
  StreamSubscription<DirectChat?>? _chatSub;
  DirectChat? _chat;
  bool _chatError = false;
  bool _chatMissing = false;

  // the live listing (price / sold) , null while loading , _listingGone when deleted
  ListingDetail? _listing;
  bool _listingGone = false;
  // the live Community post (status / photo) , _postGone when deleted
  LostPost? _lostPost;
  AdoptionAnimal? _animal;
  bool _postGone = false;
  bool _busy = false;
  bool _canSend = false;
  // messages the server refused (exp : rules) , shown as "Not sent · Tap to retry"
  final List<String> _failed = [];
  // the chat could not be read from the server , shown as a banner
  String? _syncError;

  String get _me => ChatService.myUid ?? "";

  @override
  void initState() {
    super.initState();
    _input.addListener(() {
      bool canSend = _input.text.trim().isNotEmpty;
      if (canSend != _canSend) setState(() => _canSend = canSend);
    });
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_chatId != null) return;
    _chatId = ModalRoute.of(context)?.settings.arguments as String?;
    if (_chatId == null) return;
    // no push for this chat's messages while it is open
    PushNotifications.openChatId = _chatId;
    _messageStream = ChatService.watchMessages(_chatId!);
    _chatSub = ChatService.watchChat(_chatId!).listen(
      (chat) {
        if (!mounted) return;
        if (chat == null) {
          // a brand-new chat may not be in the cache for a moment , only give up
          // once the server says it does not exist
          setState(() => _chatMissing = true);
          return;
        }
        bool first = _chat == null;
        setState(() {
          _chat = chat;
          _chatMissing = false;
        });
        // new messages while the chat is open are read straight away
        ChatService.markRead(chat);
        if (first && chat.listing != null) _loadListing(chat);
        if (first && chat.post != null) _loadPost(chat);
      },
      onError: (e) {
        debugPrint("watch chat failed: $e");
        if (mounted) {
          setState(() {
            _chatError = true;
            _syncError = _describe(e);
          });
        }
      },
    );
  }

  @override
  void dispose() {
    if (PushNotifications.openChatId == _chatId) {
      PushNotifications.openChatId = null;
    }
    _chatSub?.cancel();
    _input.dispose();
    super.dispose();
  }

  Future<void> _loadListing(DirectChat chat) async {
    try {
      var listing = await MarketplaceRepo.detail(chat.listing!.id);
      if (!mounted) return;
      setState(() => _listing = listing);
      ChatService.refreshListingCopy(chat, listing);
    } catch (e) {
      if (mounted && isNotFound(e)) setState(() => _listingGone = true);
    }
  }

  Future<void> _loadPost(DirectChat chat) async {
    var post = chat.post!;
    try {
      if (post.isLost) {
        var lost = await CommunityRepo.lostPost(post.id);
        if (!mounted) return;
        setState(() => _lostPost = lost);
        ChatService.refreshPostCopy(chat, lost.title, lost.coverUrl);
      } else {
        var animal = await CommunityRepo.adoption(post.id);
        if (!mounted) return;
        setState(() => _animal = animal);
        ChatService.refreshPostCopy(chat, animal.name, animal.coverUrl);
      }
    } catch (e) {
      if (mounted && isCommunityNotFound(e)) setState(() => _postGone = true);
    }
  }

  // lost pet owner : the pet is home , thanks this person
  Future<void> _markReunited(DirectChat chat) async {
    setState(() => _busy = true);
    var updated = await markLostReunited(context, _lostPost!, chat: chat);
    if (!mounted) return;
    setState(() {
      _busy = false;
      if (updated != null) _lostPost = updated;
    });
  }

  // adoption poster : this person adopts the animal
  Future<void> _approveAdopter(DirectChat chat) async {
    setState(() => _busy = true);
    var updated = await markAnimalAdopted(context, _animal!, chat: chat);
    if (!mounted) return;
    setState(() {
      _busy = false;
      if (updated != null) _animal = updated;
    });
  }

  // lost-pet chats : pin a spot on the map and send it
  Future<void> _shareSpot(DirectChat chat) async {
    var point = await pickLocation(
      context,
      LocationPickerArgs(
        initial: _lostPost?.point,
        title: "Share a location",
        hint: "Move the map to put the pin where you saw the pet",
        confirmText: "Send this spot",
      ),
    );
    if (point == null || !mounted) return;
    ChatService.sendSighting(
      chat,
      point.latitude,
      point.longitude,
      onError: (e) {
        if (mounted) setState(() => _syncError = _describe(e));
      },
    );
  }

  void _send(DirectChat chat, [String? text]) {
    String message = (text ?? _input.text).trim();
    if (message.isEmpty) return;
    if (text == null) _input.clear();
    // shows at once , Firestore sends it when the connection is there
    ChatService.send(
      chat,
      message,
      onError: (e) {
        if (!mounted) return;
        setState(() {
          _failed.add(message);
          _syncError = _describe(e);
        });
      },
    );
  }

  void _retry(DirectChat chat, int index) {
    String text = _failed[index];
    setState(() {
      _failed.removeAt(index);
      _syncError = null;
    });
    _send(chat, text);
  }

  static String _describe(Object e) {
    String s = e.toString();
    if (s.contains("permission-denied")) {
      return "Chat isn't set up on the server yet (Firestore rules not published), so messages can't be sent.";
    }
    if (s.contains("unavailable")) {
      return "Can't reach the chat server. Check your internet connection.";
    }
    return "Messages couldn't be sent. Please try again.";
  }

  // seller shortcut : sold to the person in this chat
  Future<void> _markSoldToBuyer(DirectChat chat) async {
    String buyer = chat.otherName(_me);
    bool ok = await confirmDialog(
      context,
      title: "Mark as sold to $buyer?",
      message: "The listing will be marked as sold and $buyer can rate you.",
      confirmText: "Mark as sold",
      destructive: false,
    );
    if (!ok) return;
    setState(() => _busy = true);
    try {
      var updated = await MarketplaceRepo.markSold(
        chat.listing!.id,
        buyerUid: chat.listing!.buyerUid,
      );
      ChatService.markSoldTo(chat);
      ref.read(marketplaceProvider.notifier).refresh();
      if (mounted) setState(() => _listing = updated);
    } catch (e) {
      toastInfo(msg: marketErrorMessage(e));
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _rate(DirectChat chat) async {
    var input = await showRateSellerSheet(
      context,
      sellerName: chat.otherName(_me),
    );
    if (input == null || !mounted) return;
    setState(() => _busy = true);
    try {
      var updated = await MarketplaceRepo.rateSeller(
        chat.listing!.id,
        stars: input.stars,
        comment: input.comment.isEmpty ? null : input.comment,
      );
      ChatService.markRated(chat, input.stars);
      if (mounted) setState(() => _listing = updated);
      toastInfo(msg: "Thanks for rating!");
    } catch (e) {
      // already rated from the listing page : just hide the card
      if (isConflict(e)) ChatService.markRated(chat, input.stars);
      toastInfo(msg: marketErrorMessage(e));
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    var chat = _chat;
    if (chat != null) return _chatScaffold(chat);
    return Scaffold(
      backgroundColor: AppColors.primaryBackground,
      appBar: AppBar(backgroundColor: AppColors.primaryBackground),
      body: _chatId == null || _chatMissing
          ? marketEmptyState(
              icon: Icons.search_off_rounded,
              title: "Chat not found",
            )
          : _chatError
          ? marketEmptyState(
              icon: Icons.cloud_off_rounded,
              title: "Couldn't open this chat",
              message: "Please check your connection and try again.",
            )
          : Center(
              child: CircularProgressIndicator(color: AppColors.primaryElement),
            ),
    );
  }

  Widget _chatScaffold(DirectChat chat) {
    return Scaffold(
      backgroundColor: AppColors.primarySecondaryBackground,
      appBar: AppBar(
        backgroundColor: AppColors.primaryBackground,
        surfaceTintColor: Colors.transparent,
        titleSpacing: 0,
        title: Row(
          children: [
            userAvatar(chat.otherAvatar(_me), chat.otherName(_me), radius: 18),
            SizedBox(width: 10.w),
            Expanded(
              child: Text(
                chat.otherName(_me),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.w600),
              ),
            ),
          ],
        ),
      ),
      body: Column(
        children: [
          if (chat.listing != null) _pinnedListing(chat),
          if (chat.post != null) _pinnedPost(chat),
          if (chat.canRate(_me) && _listing?.ratingStars == null)
            _rateCard(chat),
          Expanded(child: _messages(chat)),
          if (_syncError != null) _syncBanner(),
          _inputBar(chat),
        ],
      ),
    );
  }

  Widget _pinnedListing(DirectChat chat) {
    var copy = chat.listing!;
    var l = _listing;
    bool sold = l?.isSold ?? false;
    bool iAmSeller = chat.isSellerOfListing(_me);
    return Material(
      color: AppColors.primaryBackground,
      child: InkWell(
        onTap: _listingGone
            ? null
            : () => Navigator.of(context).pushNamed(
                AppRoutesNames.MARKET_LISTING,
                arguments: {"id": copy.id, "from_chat": chat.id},
              ),
        child: Container(
          padding: EdgeInsets.fromLTRB(16.w, 10.h, 12.w, 10.h),
          decoration: BoxDecoration(
            border: Border(
              bottom: BorderSide(color: Colors.grey.withValues(alpha: 0.2)),
            ),
          ),
          child: Row(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(8.r),
                child: SizedBox(
                  width: 46.w,
                  height: 46.w,
                  child: listingPhoto(
                    l?.coverUrl ?? copy.photo,
                    iconSize: 18.sp,
                  ),
                ),
              ),
              SizedBox(width: 10.w),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      l?.title ?? copy.title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    SizedBox(height: 2.h),
                    _listingGone
                        ? Text(
                            "This listing was removed",
                            style: TextStyle(
                              fontSize: 13.sp,
                              color: AppColors.primarySecondaryElementText,
                            ),
                          )
                        : Row(
                            children: [
                              if (sold) ...[
                                photoBadge(
                                  "SOLD",
                                  color: AppColors.primaryElementError,
                                  textColor: Colors.white,
                                ),
                                SizedBox(width: 6.w),
                              ],
                              Flexible(
                                child: priceRow(
                                  price: l?.price ?? copy.price,
                                  originalPrice: l?.originalPrice,
                                  fontSize: 13,
                                  weight: FontWeight.w600,
                                ),
                              ),
                            ],
                          ),
                  ],
                ),
              ),
              if (iAmSeller && l != null && !sold)
                TextButton(
                  onPressed: _busy ? null : () => _markSoldToBuyer(chat),
                  child: const Text("Mark sold"),
                )
              else if (!_listingGone)
                Icon(
                  Icons.chevron_right,
                  color: AppColors.primaryThirdElementText,
                ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _pinnedPost(DirectChat chat) {
    var copy = chat.post!;
    bool iAmPoster = chat.isPosterOfPost(_me);
    var lost = _lostPost;
    var animal = _animal;
    String title = lost?.title ?? animal?.name ?? copy.title;
    String? photo = lost?.coverUrl ?? animal?.coverUrl ?? copy.photo;

    Widget status;
    Widget? action;
    if (_postGone) {
      status = Text(
        "This post was removed",
        style: TextStyle(
          fontSize: 13.sp,
          color: AppColors.primarySecondaryElementText,
        ),
      );
    } else if (copy.isLost) {
      bool reunited = lost?.isReunited ?? false;
      status = Row(
        children: [
          reunited
              ? communityBadge("REUNITED", color: reunitedColor)
              : communityBadge("LOST", color: lostColor),
          if (lost != null && !reunited) ...[
            SizedBox(width: 6.w),
            Flexible(
              child: Text(
                lastSeenText(lost.lastSeenAt),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: 12.sp,
                  color: AppColors.primarySecondaryElementText,
                ),
              ),
            ),
          ],
        ],
      );
      if (iAmPoster && lost != null && !reunited) {
        action = TextButton(
          onPressed: _busy ? null : () => _markReunited(chat),
          style: TextButton.styleFrom(foregroundColor: reunitedColor),
          child: const Text("Reunited"),
        );
      }
    } else {
      bool adopted = animal?.isAdopted ?? false;
      bool adoptedByThem = adopted && animal?.adoptedByUid == copy.askerUid;
      status = Row(
        children: [
          adopted
              ? communityBadge("ADOPTED", color: adoptedColor)
              : communityBadge("AVAILABLE", color: AppColors.primaryElement),
          if (animal != null) ...[
            SizedBox(width: 6.w),
            Flexible(
              child: Text(
                adoptedByThem
                    ? (iAmPoster ? "by ${chat.otherName(_me)}" : "by you")
                    : animal.areaLabel,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: 12.sp,
                  color: AppColors.primarySecondaryElementText,
                ),
              ),
            ),
          ],
        ],
      );
      if (iAmPoster && animal != null && !adopted) {
        action = TextButton(
          onPressed: _busy ? null : () => _approveAdopter(chat),
          style: TextButton.styleFrom(foregroundColor: adoptedColor),
          child: const Text("Approve"),
        );
      }
    }

    return Material(
      color: AppColors.primaryBackground,
      child: InkWell(
        onTap: _postGone
            ? null
            : () async {
                await Navigator.of(context).pushNamed(
                  copy.isLost
                      ? AppRoutesNames.LOST_POST
                      : AppRoutesNames.ADOPTION_DETAIL,
                  arguments: {"id": copy.id, "from_chat": chat.id},
                );
                // reunited / adopted / edited on that page
                if (mounted) _loadPost(chat);
              },
        child: Container(
          padding: EdgeInsets.fromLTRB(16.w, 10.h, 12.w, 10.h),
          decoration: BoxDecoration(
            border: Border(
              bottom: BorderSide(color: Colors.grey.withValues(alpha: 0.2)),
            ),
          ),
          child: Row(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(8.r),
                child: SizedBox(
                  width: 46.w,
                  height: 46.w,
                  child: listingPhoto(photo, iconSize: 18.sp),
                ),
              ),
              SizedBox(width: 10.w),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    SizedBox(height: 3.h),
                    status,
                  ],
                ),
              ),
              if (action != null)
                action
              else if (!_postGone)
                Icon(
                  Icons.chevron_right,
                  color: AppColors.primaryThirdElementText,
                ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _rateCard(DirectChat chat) {
    return Container(
      margin: EdgeInsets.fromLTRB(12.w, 10.h, 12.w, 0),
      padding: EdgeInsets.all(12.w),
      decoration: BoxDecoration(
        color: const Color(0xFFFFF8E1),
        borderRadius: BorderRadius.circular(14.r),
        border: Border.all(color: const Color(0xFFFFE082)),
      ),
      child: Row(
        children: [
          Icon(Icons.star_rounded, color: const Color(0xFFFFB300), size: 28.sp),
          SizedBox(width: 10.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "You bought this item",
                  style: TextStyle(
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Text(
                  "Rate ${chat.otherName(_me)}? It's optional.",
                  style: TextStyle(
                    fontSize: 12.sp,
                    color: AppColors.primarySecondaryElementText,
                  ),
                ),
              ],
            ),
          ),
          TextButton(
            onPressed: _busy ? null : () => ChatService.dismissRating(chat),
            child: const Text("Not now"),
          ),
          FilledButton(
            onPressed: _busy ? null : () => _rate(chat),
            style: FilledButton.styleFrom(
              backgroundColor: AppColors.primaryElement,
            ),
            child: const Text("Rate"),
          ),
        ],
      ),
    );
  }

  Widget _messages(DirectChat chat) {
    return StreamBuilder<List<DirectMessage>>(
      stream: _messageStream,
      builder: (context, snap) {
        if (!snap.hasData) {
          return snap.hasError
              ? marketEmptyState(
                  icon: Icons.cloud_off_rounded,
                  title: "Couldn't load messages",
                )
              : Center(
                  child: CircularProgressIndicator(
                    color: AppColors.primaryElement,
                  ),
                );
        }
        if (snap.hasError && _syncError == null) {
          // keep showing what we have , explain why nothing new arrives
          var error = snap.error!;
          WidgetsBinding.instance.addPostFrameCallback((_) {
            if (mounted) setState(() => _syncError = _describe(error));
          });
        }
        // I deleted this chat before : only what came after that
        var messages = snap.data!.where(chat.isVisibleTo(_me)).toList();
        if (messages.isEmpty && _failed.isEmpty) return _emptyChat(chat);
        // newest first : the failed ones are the newest (bottom of the screen)
        int failedCount = _failed.length;
        return ListView.builder(
          reverse: true,
          keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
          padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
          itemCount: failedCount + messages.length,
          itemBuilder: (context, index) {
            if (index < failedCount) {
              int f = failedCount - 1 - index;
              return _failedBubble(chat, f);
            }
            int i = index - failedCount;
            var m = messages[i];
            // newest first : the one above on screen is i + 1
            var older = i + 1 < messages.length ? messages[i + 1] : null;
            bool newDay =
                m.createdAt != null &&
                (older?.createdAt == null ||
                    !isSameDay(older!.createdAt!, m.createdAt!));
            return Column(
              children: [
                if (newDay) _dayLabel(m.createdAt!),
                switch (m.type) {
                  DirectMessageType.text => _bubble(m),
                  DirectMessageType.sighting => _sightingBubble(m),
                  _ => _systemMessage(chat, m),
                },
              ],
            );
          },
        );
      },
    );
  }

  Widget _emptyChat(DirectChat chat) {
    // the buyer asking about a listing gets some first-message ideas
    bool askingAboutListing =
        chat.listing != null && !chat.isSellerOfListing(_me);
    // so does the person who started a Community chat
    bool askingAboutPost = chat.post != null && !chat.isPosterOfPost(_me);
    var quickReplies = askingAboutListing
        ? _listingQuickReplies
        : chat.post?.isLost == true
        ? _lostQuickReplies
        : _adoptionQuickReplies;
    String hint = askingAboutListing
        ? "Arrange the meet-up or delivery together in this chat."
        : chat.post?.isLost == true
        ? "Share where and when you saw the pet. Tap 📍 to send a spot on the map."
        : "Introduce yourself and arrange a visit to meet ${chat.post?.title ?? "them"}.";
    return ListView(
      padding: EdgeInsets.all(24.w),
      children: [
        SizedBox(height: 30.h),
        Icon(
          Icons.forum_outlined,
          size: 44.sp,
          color: AppColors.primaryThirdElementText,
        ),
        SizedBox(height: 10.h),
        Text(
          "Say hi to ${chat.otherName(_me)}",
          textAlign: TextAlign.center,
          style: TextStyle(fontSize: 15.sp, fontWeight: FontWeight.w600),
        ),
        if (askingAboutListing || askingAboutPost) ...[
          SizedBox(height: 4.h),
          Text(
            hint,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 13.sp,
              color: AppColors.primarySecondaryElementText,
            ),
          ),
          SizedBox(height: 18.h),
          Wrap(
            alignment: WrapAlignment.center,
            spacing: 8.w,
            runSpacing: 8.h,
            children: [
              for (var q in quickReplies)
                ActionChip(
                  label: Text(q),
                  onPressed: () => _send(chat, q),
                  backgroundColor: AppColors.primaryBackground,
                  side: BorderSide(
                    color: AppColors.primaryElement.withValues(alpha: 0.4),
                  ),
                  labelStyle: TextStyle(color: AppColors.primaryElement),
                ),
            ],
          ),
        ],
      ],
    );
  }

  Widget _dayLabel(DateTime date) => Padding(
    padding: EdgeInsets.symmetric(vertical: 10.h),
    child: Text(
      formatDayLabel(date),
      style: TextStyle(
        fontSize: 12.sp,
        color: AppColors.primarySecondaryElementText,
        fontWeight: FontWeight.w500,
      ),
    ),
  );

  Widget _syncBanner() => Container(
    width: double.infinity,
    color: AppColors.primaryElementError.withValues(alpha: 0.08),
    padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
    child: Row(
      children: [
        Icon(
          Icons.cloud_off_rounded,
          size: 18.sp,
          color: AppColors.primaryElementError,
        ),
        SizedBox(width: 8.w),
        Expanded(
          child: Text(
            _syncError!,
            style: TextStyle(fontSize: 12.sp, color: AppColors.primaryText),
          ),
        ),
      ],
    ),
  );

  // a message the server refused , tap to send it again
  Widget _failedBubble(DirectChat chat, int index) {
    return Align(
      alignment: Alignment.centerRight,
      child: GestureDetector(
        onTap: () => _retry(chat, index),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Container(
              constraints: BoxConstraints(maxWidth: 0.75.sw),
              margin: EdgeInsets.only(top: 3.h),
              padding: EdgeInsets.fromLTRB(12.w, 8.h, 12.w, 8.h),
              decoration: BoxDecoration(
                color: AppColors.primaryElement.withValues(alpha: 0.45),
                borderRadius: BorderRadius.circular(16.r),
              ),
              child: Text(
                _failed[index],
                style: TextStyle(fontSize: 15.sp, color: Colors.white),
              ),
            ),
            Padding(
              padding: EdgeInsets.only(top: 2.h, bottom: 3.h),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    Icons.error_outline,
                    size: 14.sp,
                    color: AppColors.primaryElementError,
                  ),
                  SizedBox(width: 3.w),
                  Text(
                    "Not sent · Tap to retry",
                    style: TextStyle(
                      fontSize: 11.sp,
                      color: AppColors.primaryElementError,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _bubble(DirectMessage m) {
    bool mine = m.senderUid == _me;
    return Align(
      alignment: mine ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        constraints: BoxConstraints(maxWidth: 0.75.sw),
        margin: EdgeInsets.symmetric(vertical: 3.h),
        padding: EdgeInsets.fromLTRB(12.w, 8.h, 12.w, 6.h),
        decoration: BoxDecoration(
          color: mine ? AppColors.primaryElement : AppColors.primaryBackground,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(16.r),
            topRight: Radius.circular(16.r),
            bottomLeft: Radius.circular(mine ? 16.r : 4.r),
            bottomRight: Radius.circular(mine ? 4.r : 16.r),
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              m.text,
              style: TextStyle(
                fontSize: 15.sp,
                color: mine ? Colors.white : AppColors.primaryText,
                height: 1.3,
              ),
            ),
            SizedBox(height: 2.h),
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  m.createdAt == null ? "" : formatTime(m.createdAt!),
                  style: TextStyle(
                    fontSize: 10.sp,
                    color: mine
                        ? Colors.white70
                        : AppColors.primarySecondaryElementText,
                  ),
                ),
                if (mine) ...[
                  SizedBox(width: 3.w),
                  // clock = saved on the phone , not on the server yet
                  Icon(
                    m.pending ? Icons.schedule : Icons.done,
                    size: 12.sp,
                    color: Colors.white70,
                  ),
                ],
              ],
            ),
          ],
        ),
      ),
    );
  }

  // a pin on the map : "I saw your pet here" , tap -> directions in Google Maps
  Widget _sightingBubble(DirectMessage m) {
    bool mine = m.senderUid == _me;
    if (!m.hasLocation) return _bubble(m);
    var point = LatLng(m.lat!, m.lng!);
    return Align(
      alignment: mine ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        width: 0.7.sw,
        margin: EdgeInsets.symmetric(vertical: 3.h),
        padding: EdgeInsets.all(4.w),
        decoration: BoxDecoration(
          color: mine ? AppColors.primaryElement : AppColors.primaryBackground,
          borderRadius: BorderRadius.circular(16.r),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            staticMap(point, height: 130.h, onTap: () => openInMaps(point)),
            Padding(
              padding: EdgeInsets.fromLTRB(8.w, 6.h, 8.w, 2.h),
              child: Text(
                m.text,
                style: TextStyle(
                  fontSize: 14.sp,
                  color: mine ? Colors.white : AppColors.primaryText,
                ),
              ),
            ),
            Padding(
              padding: EdgeInsets.fromLTRB(8.w, 0, 8.w, 4.h),
              child: Row(
                children: [
                  Text(
                    "Tap the map for directions",
                    style: TextStyle(
                      fontSize: 11.sp,
                      color: mine
                          ? Colors.white70
                          : AppColors.primarySecondaryElementText,
                    ),
                  ),
                  const Spacer(),
                  Text(
                    m.createdAt == null ? "" : formatTime(m.createdAt!),
                    style: TextStyle(
                      fontSize: 10.sp,
                      color: mine
                          ? Colors.white70
                          : AppColors.primarySecondaryElementText,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // "marked as sold to you" / "rated the seller" / reunited / adopted , in the middle
  Widget _systemMessage(DirectChat chat, DirectMessage m) {
    bool mine = m.senderUid == _me;
    String who = mine ? "You" : chat.otherName(_me);
    String text = switch (m.type) {
      DirectMessageType.sold =>
        mine
            ? "You marked this item as sold to ${chat.otherName(_me)}."
            : "$who marked this item as sold to you.",
      DirectMessageType.rated =>
        "$who ${m.text.replaceFirst("Rated", "rated")}",
      DirectMessageType.reunited =>
        mine
            ? "You marked ${chat.post?.title ?? "your pet"} as reunited. 🎉"
            : "${chat.post?.title ?? "The pet"} is home! ${chat.otherName(_me)} thanks you for your help. 🎉",
      DirectMessageType.adopted =>
        mine
            ? "You approved ${chat.otherName(_me)} to adopt ${chat.post?.title ?? "this animal"}. 🎉"
            : "$who approved you to adopt ${chat.post?.title ?? "this animal"}! 🎉",
      DirectMessageType.text || DirectMessageType.sighting => m.text,
    };
    var (IconData icon, Color iconColor) = switch (m.type) {
      DirectMessageType.sold => (Icons.sell_outlined, AppColors.primaryElement),
      DirectMessageType.reunited => (Icons.home_rounded, reunitedColor),
      DirectMessageType.adopted => (Icons.favorite, adoptedColor),
      _ => (Icons.star_rounded, const Color(0xFFFFB300)),
    };
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 8.h, horizontal: 24.w),
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
        decoration: BoxDecoration(
          color: AppColors.primaryElement.withValues(alpha: 0.08),
          borderRadius: BorderRadius.circular(12.r),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 16.sp, color: iconColor),
            SizedBox(width: 6.w),
            Flexible(
              child: Text(
                text,
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 13.sp),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _inputBar(DirectChat chat) {
    return Container(
      color: AppColors.primaryBackground,
      child: SafeArea(
        top: false,
        child: Padding(
          padding: EdgeInsets.fromLTRB(12.w, 8.h, 8.w, 8.h),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              // lost-pet chats : send a spot on the map
              if (chat.post?.isLost == true)
                IconButton(
                  tooltip: "Share a location",
                  onPressed: () => _shareSpot(chat),
                  icon: Icon(
                    Icons.add_location_alt_outlined,
                    color: AppColors.primaryElement,
                  ),
                ),
              Expanded(
                child: TextField(
                  controller: _input,
                  minLines: 1,
                  maxLines: 5,
                  maxLength: 2000,
                  textCapitalization: TextCapitalization.sentences,
                  decoration: InputDecoration(
                    hintText: "Message",
                    counterText: "",
                    filled: true,
                    fillColor: AppColors.primarySecondaryBackground,
                    isDense: true,
                    contentPadding: EdgeInsets.symmetric(
                      horizontal: 16.w,
                      vertical: 10.h,
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(22.r),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),
              ),
              SizedBox(width: 6.w),
              IconButton.filled(
                onPressed: _canSend ? () => _send(chat) : null,
                style: IconButton.styleFrom(
                  backgroundColor: AppColors.primaryElement,
                ),
                icon: const Icon(Icons.send_rounded, color: Colors.white),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
