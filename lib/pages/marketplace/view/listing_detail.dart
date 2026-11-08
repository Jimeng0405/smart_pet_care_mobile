import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:smart_pet_care/common/models/entities.dart';
import 'package:smart_pet_care/common/routes/app_routes_names.dart';
import 'package:smart_pet_care/common/services/chat_service.dart';
import 'package:smart_pet_care/common/utils/app_colors.dart';
import 'package:smart_pet_care/common/utils/date_format.dart';
import 'package:smart_pet_care/common/widgets/popup_messages.dart';
import 'package:smart_pet_care/pages/marketplace/provider/marketplace_notifier.dart';
import 'package:smart_pet_care/pages/marketplace/repo/marketplace_repo.dart';
import 'package:smart_pet_care/pages/marketplace/view/widgets/listing_actions.dart';
import 'package:smart_pet_care/pages/marketplace/view/widgets/marketplace_widgets.dart';

// one listing : photos , price , details , seller , and
//   buyer  -> Chat with seller , wishlist , share (rate seller after buying)
//   seller -> Edit , Mark as sold , Delete , share
class ListingDetailPage extends ConsumerStatefulWidget {
  const ListingDetailPage({super.key});

  @override
  ConsumerState<ListingDetailPage> createState() => _ListingDetailPageState();
}

class _ListingDetailPageState extends ConsumerState<ListingDetailPage> {
  int? _id;
  ListingDetail? _listing;
  String? _error;
  bool _notFound = false;
  bool _busy = false;
  int _photoIndex = 0;
  // the chat room underneath , when this page was opened from it
  String? _fromChatId;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_id == null) {
      var args = ModalRoute.of(context)?.settings.arguments;
      // opened from a chat room : {"id": listingId, "from_chat": chatId}
      if (args is Map) {
        _fromChatId = args["from_chat"]?.toString();
        args = args["id"];
      }
      _id = args is int ? args : int.tryParse("$args");
      _load();
    }
  }

  Future<void> _load() async {
    if (_id == null) {
      setState(() => _notFound = true);
      return;
    }
    setState(() => _error = null);
    try {
      var listing = await MarketplaceRepo.detail(_id!);
      if (mounted) setState(() => _listing = listing);
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _notFound = isNotFound(e);
        _error = marketErrorMessage(e);
      });
    }
  }

  // the Market tab grid shows the same listing
  void _refreshGrid() => ref.read(marketplaceProvider.notifier).refresh();

  Future<void> _toggleFavourite() async {
    var l = _listing!;
    bool next = !l.isFavourite;
    setState(() => _listing = l.copyWith(isFavourite: next));
    try {
      await MarketplaceRepo.setFavourite(l.id, next);
      ref.read(marketplaceProvider.notifier).updateFavourite(l.id, next);
      toastInfo(msg: next ? "Saved to wishlist" : "Removed from wishlist");
    } catch (e) {
      if (mounted) setState(() => _listing = l);
      toastInfo(msg: marketErrorMessage(e));
    }
  }

  // opens at once : the chat is saved on the phone and synced in the background
  // (no waiting for the server , so a slow network can't make it fail)
  void _chat() {
    String chatId = ChatService.openListingChat(
      _listing!,
      onError: (e) => toastInfo(
        msg: e.toString().contains("permission-denied")
            ? "Chat isn't set up yet (Firestore rules not published)."
            : "Couldn't start the chat. Please try again.",
      ),
    );
    // came here from this same chat -> just go back to it (no second chat page)
    if (chatId == _fromChatId) {
      Navigator.of(context).pop();
      return;
    }
    Navigator.of(context)
        .pushNamed(AppRoutesNames.CHAT_ROOM, arguments: chatId);
  }

  Future<void> _edit() async {
    var saved = await Navigator.of(context)
        .pushNamed(AppRoutesNames.MARKET_FORM, arguments: _listing);
    if (saved is ListingDetail && mounted) {
      setState(() => _listing = saved);
      _refreshGrid();
    }
  }

  Future<void> _markSold() async {
    setState(() => _busy = true);
    var updated = await markListingSold(context, _listing!.id);
    if (!mounted) return;
    setState(() {
      _busy = false;
      if (updated != null) _listing = updated;
    });
    if (updated != null) _refreshGrid();
  }

  Future<void> _delete() async {
    if (await deleteListingConfirmed(context, _listing!.id)) {
      _refreshGrid();
      if (mounted) Navigator.of(context).pop();
    }
  }

  Future<void> _rate() async {
    var l = _listing!;
    var input = await showRateSellerSheet(context, sellerName: l.seller.name);
    if (input == null || !mounted) return;
    setState(() => _busy = true);
    try {
      var updated = await MarketplaceRepo.rateSeller(
        l.id,
        stars: input.stars,
        comment: input.comment.isEmpty ? null : input.comment,
      );
      if (mounted) setState(() => _listing = updated);
      toastInfo(msg: "Thanks for rating!");
      // tell the seller in the chat too
      String? me = ChatService.myUid;
      if (me != null) {
        var chat = await ChatService.getChat(
          DirectChat.listingChatId(l.id, me),
        );
        if (chat != null && !chat.rated)
          ChatService.markRated(chat, input.stars);
      }
    } catch (e) {
      toastInfo(msg: marketErrorMessage(e));
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  void _openPhotos(int index) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => _PhotoViewer(photos: _listing!.photos, initial: index),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    var l = _listing;
    if (l == null) {
      return Scaffold(
        backgroundColor: AppColors.primaryBackground,
        appBar: AppBar(
          backgroundColor: AppColors.primaryBackground,
          surfaceTintColor: Colors.transparent,
        ),
        body: _error == null
            ? Center(
                child: CircularProgressIndicator(
                  color: AppColors.primaryElement,
                ),
              )
            : _notFound
            ? marketEmptyState(
                icon: Icons.search_off_rounded,
                title: "Listing not found",
                message: "The seller may have removed it.",
              )
            : marketEmptyState(
                icon: Icons.wifi_off_rounded,
                title: "Couldn't load this listing",
                message: _error,
                actionText: "Try again",
                onAction: _load,
              ),
      );
    }

    return Scaffold(
      backgroundColor: AppColors.primaryBackground,
      body: RefreshIndicator(
        color: AppColors.primaryElement,
        onRefresh: _load,
        child: CustomScrollView(
          slivers: [
            _photoAppBar(l),
            SliverToBoxAdapter(child: _info(l)),
          ],
        ),
      ),
      bottomNavigationBar: _bottomBar(l),
    );
  }

  SliverAppBar _photoAppBar(ListingDetail l) {
    double size = MediaQuery.of(context).size.width;
    Widget circle(IconData icon, VoidCallback onTap, {String? tooltip}) =>
        Padding(
          padding: EdgeInsets.all(6.w),
          child: Material(
            color: Colors.black.withValues(alpha: 0.35),
            shape: const CircleBorder(),
            child: IconButton(
              tooltip: tooltip,
              onPressed: onTap,
              icon: Icon(icon, color: Colors.white, size: 21.sp),
            ),
          ),
        );

    return SliverAppBar(
      expandedHeight: size,
      pinned: true,
      stretch: true,
      backgroundColor: AppColors.primaryBackground,
      surfaceTintColor: Colors.transparent,
      automaticallyImplyLeading: false,
      leading: circle(
        Icons.arrow_back,
        () => Navigator.of(context).maybePop(),
        tooltip: "Back",
      ),
      actions: [
        circle(Icons.ios_share, () => shareListing(l), tooltip: "Share"),
        // sold listings : no menu , delete is the button at the bottom
        if (l.isMine && !l.isSold)
          Padding(
            padding: EdgeInsets.all(6.w),
            child: Material(
              color: Colors.black.withValues(alpha: 0.35),
              shape: const CircleBorder(),
              child: PopupMenuButton<String>(
                icon: Icon(Icons.more_horiz, color: Colors.white, size: 21.sp),
                onSelected: (v) {
                  if (v == "edit") _edit();
                  if (v == "sold") _markSold();
                  if (v == "delete") _delete();
                },
                itemBuilder: (context) => [
                  const PopupMenuItem(
                    value: "edit",
                    child: Text("Edit listing"),
                  ),
                  const PopupMenuItem(
                    value: "sold",
                    child: Text("Mark as sold"),
                  ),
                  PopupMenuItem(
                    value: "delete",
                    child: Text(
                      "Delete",
                      style: TextStyle(color: AppColors.primaryElementError),
                    ),
                  ),
                ],
              ),
            ),
          ),
      ],
      flexibleSpace: FlexibleSpaceBar(
        background: Stack(
          fit: StackFit.expand,
          children: [
            PageView.builder(
              itemCount: l.photos.isEmpty ? 1 : l.photos.length,
              onPageChanged: (i) => setState(() => _photoIndex = i),
              itemBuilder: (context, i) => GestureDetector(
                onTap: l.photos.isEmpty ? null : () => _openPhotos(i),
                child: listingPhoto(
                  l.photos.isEmpty ? null : l.photos[i],
                  iconSize: 48.sp,
                ),
              ),
            ),
            if (l.photos.length > 1)
              Positioned(
                bottom: 12.h,
                left: 0,
                right: 0,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    for (int i = 0; i < l.photos.length; i++)
                      AnimatedContainer(
                        duration: const Duration(milliseconds: 200),
                        margin: EdgeInsets.symmetric(horizontal: 3.w),
                        width: i == _photoIndex ? 16.w : 7.w,
                        height: 7.w,
                        decoration: BoxDecoration(
                          color: i == _photoIndex
                              ? Colors.white
                              : Colors.white.withValues(alpha: 0.55),
                          borderRadius: BorderRadius.circular(4.r),
                          boxShadow: const [
                            BoxShadow(color: Colors.black26, blurRadius: 3),
                          ],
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

  Widget _info(ListingDetail l) {
    String listed = l.createdAt == null ? "" : listedAgo(l.createdAt!);
    return Padding(
      padding: EdgeInsets.fromLTRB(16.w, 16.h, 16.w, 24.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (l.isSold) _soldBanner(l),
          Text(
            l.title,
            style: TextStyle(
              fontSize: 20.sp,
              fontWeight: FontWeight.w700,
              color: AppColors.primaryText,
            ),
          ),
          SizedBox(height: 6.h),
          priceRow(
            price: l.price,
            originalPrice: l.originalPrice,
            fontSize: 19,
          ),
          if (listed.isNotEmpty) ...[
            SizedBox(height: 4.h),
            Text(
              listed,
              style: TextStyle(
                fontSize: 13.sp,
                color: AppColors.primarySecondaryElementText,
              ),
            ),
          ],
          SizedBox(height: 14.h),
          Wrap(
            spacing: 8.w,
            runSpacing: 6.h,
            children: [
              _tag(
                l.condition == "new"
                    ? Icons.auto_awesome_outlined
                    : Icons.inventory_2_outlined,
                l.condition == "new" ? "New" : "Used",
              ),
              _tag(Icons.category_outlined, l.categoryName),
            ],
          ),
          _divider(),
          _sectionTitle("Description"),
          Text(
            (l.description == null || l.description!.isEmpty)
                ? "No description."
                : l.description!,
            style: TextStyle(
              fontSize: 14.sp,
              height: 1.45,
              color: AppColors.primaryText,
            ),
          ),
          _divider(),
          _sectionTitle("Meet-up area"),
          Row(
            children: [
              Icon(
                Icons.location_on_outlined,
                size: 20.sp,
                color: AppColors.primaryElement,
              ),
              SizedBox(width: 6.w),
              Expanded(
                child: Text(l.location, style: TextStyle(fontSize: 14.sp)),
              ),
            ],
          ),
          SizedBox(height: 4.h),
          Text(
            "Buyer and seller arrange the meet-up or delivery in the chat.",
            style: TextStyle(
              fontSize: 12.sp,
              color: AppColors.primarySecondaryElementText,
            ),
          ),
          _divider(),
          _sectionTitle("Seller"),
          Row(
            children: [
              userAvatar(l.seller.avatar, l.seller.name, radius: 22),
              SizedBox(width: 12.w),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      l.isMine ? "${l.seller.name} (you)" : l.seller.name,
                      style: TextStyle(
                        fontSize: 15.sp,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    SizedBox(height: 3.h),
                    ratingSummary(l.seller),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _soldBanner(ListingDetail l) {
    String me = ChatService.myUid ?? "";
    bool iBoughtIt = l.soldToUid != null && l.soldToUid == me;
    String text = l.isMine
        ? "You marked this item as sold."
        : iBoughtIt
        ? "You bought this item."
        : "This item has been sold.";
    return Container(
      width: double.infinity,
      margin: EdgeInsets.only(bottom: 14.h),
      padding: EdgeInsets.all(12.w),
      decoration: BoxDecoration(
        color: AppColors.primaryElementError.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(12.r),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                Icons.sell_outlined,
                color: AppColors.primaryElementError,
                size: 18.sp,
              ),
              SizedBox(width: 6.w),
              Text(
                "SOLD",
                style: TextStyle(
                  color: AppColors.primaryElementError,
                  fontWeight: FontWeight.w800,
                  fontSize: 13.sp,
                ),
              ),
              SizedBox(width: 8.w),
              Expanded(
                child: Text(text, style: TextStyle(fontSize: 13.sp)),
              ),
            ],
          ),
          if (l.ratingStars != null) ...[
            SizedBox(height: 8.h),
            Row(
              children: [
                Text(
                  "Buyer's rating  ",
                  style: TextStyle(
                    fontSize: 13.sp,
                    color: AppColors.primarySecondaryElementText,
                  ),
                ),
                for (int i = 1; i <= 5; i++)
                  Icon(
                    i <= l.ratingStars!
                        ? Icons.star_rounded
                        : Icons.star_outline_rounded,
                    size: 17.sp,
                    color: const Color(0xFFFFB300),
                  ),
              ],
            ),
            if (l.ratingComment != null && l.ratingComment!.isNotEmpty)
              Padding(
                padding: EdgeInsets.only(top: 4.h),
                child: Text(
                  "“${l.ratingComment}”",
                  style: TextStyle(
                    fontSize: 13.sp,
                    fontStyle: FontStyle.italic,
                  ),
                ),
              ),
          ],
        ],
      ),
    );
  }

  Widget _tag(IconData icon, String text) => Container(
    padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 6.h),
    decoration: BoxDecoration(
      color: AppColors.primarySecondaryBackground,
      borderRadius: BorderRadius.circular(8.r),
    ),
    child: Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 16.sp, color: AppColors.primarySecondaryElementText),
        SizedBox(width: 5.w),
        Text(
          text,
          style: TextStyle(fontSize: 13.sp, fontWeight: FontWeight.w500),
        ),
      ],
    ),
  );

  Widget _divider() => Padding(
    padding: EdgeInsets.symmetric(vertical: 16.h),
    child: Divider(height: 1, color: Colors.grey.withValues(alpha: 0.2)),
  );

  Widget _sectionTitle(String text) => Padding(
    padding: EdgeInsets.only(bottom: 8.h),
    child: Text(
      text,
      style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.w700),
    ),
  );

  Widget _bottomBar(ListingDetail l) {
    String me = ChatService.myUid ?? "";
    bool iBoughtIt = l.isSold && l.soldToUid == me;

    Widget primary(String text, IconData icon, VoidCallback? onTap) => Expanded(
      child: SizedBox(
        height: 48.h,
        child: FilledButton.icon(
          onPressed: _busy ? null : onTap,
          icon: _busy && onTap != null
              ? SizedBox(
                  width: 18.w,
                  height: 18.w,
                  child: const CircularProgressIndicator(
                    strokeWidth: 2,
                    color: Colors.white,
                  ),
                )
              : Icon(icon, size: 20.sp),
          label: Text(
            text,
            style: TextStyle(fontSize: 15.sp, fontWeight: FontWeight.w600),
          ),
          style: FilledButton.styleFrom(
            backgroundColor: AppColors.primaryElement,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12.r),
            ),
          ),
        ),
      ),
    );

    Widget secondary(String text, IconData icon, VoidCallback onTap) =>
        Expanded(
          child: SizedBox(
            height: 48.h,
            child: OutlinedButton.icon(
              onPressed: _busy ? null : onTap,
              icon: Icon(icon, size: 20.sp),
              label: Text(
                text,
                style: TextStyle(fontSize: 15.sp, fontWeight: FontWeight.w600),
              ),
              style: OutlinedButton.styleFrom(
                foregroundColor: AppColors.primaryElement,
                side: BorderSide(color: AppColors.primaryElement),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12.r),
                ),
              ),
            ),
          ),
        );

    List<Widget> children;
    if (l.isMine) {
      children = l.isSold
          ? [secondary("Delete listing", Icons.delete_outline, _delete)]
          : [
              secondary("Edit", Icons.edit_outlined, _edit),
              SizedBox(width: 10.w),
              primary("Mark as sold", Icons.sell_outlined, _markSold),
            ];
    } else {
      Widget heart = SizedBox(
        width: 48.h,
        height: 48.h,
        child: IconButton.outlined(
          onPressed: _toggleFavourite,
          tooltip: l.isFavourite ? "Remove from wishlist" : "Save to wishlist",
          style: IconButton.styleFrom(
            side: BorderSide(color: Colors.grey.withValues(alpha: 0.4)),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12.r),
            ),
          ),
          icon: Icon(
            l.isFavourite ? Icons.favorite : Icons.favorite_border,
            color: l.isFavourite
                ? AppColors.primaryElementError
                : AppColors.primaryText,
          ),
        ),
      );
      if (iBoughtIt) {
        children = [
          if (l.ratingStars == null) ...[
            secondary("Rate seller", Icons.star_outline_rounded, _rate),
            SizedBox(width: 10.w),
          ],
          primary("Chat", Icons.chat_bubble_outline, _chat),
        ];
      } else if (l.isSold) {
        children = [
          heart,
          SizedBox(width: 10.w),
          primary("Sold", Icons.sell_outlined, null),
        ];
      } else {
        children = [
          heart,
          SizedBox(width: 10.w),
          primary("Chat with seller", Icons.chat_bubble_outline, _chat),
        ];
      }
    }

    return Container(
      decoration: BoxDecoration(
        color: AppColors.primaryBackground,
        border: Border(
          top: BorderSide(color: Colors.grey.withValues(alpha: 0.2)),
        ),
      ),
      child: SafeArea(
        child: Padding(
          padding: EdgeInsets.fromLTRB(16.w, 10.h, 16.w, 10.h),
          child: Row(children: children),
        ),
      ),
    );
  }
}

// full screen photos , pinch to zoom
class _PhotoViewer extends StatelessWidget {
  final List<String> photos;
  final int initial;
  const _PhotoViewer({required this.photos, required this.initial});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        foregroundColor: Colors.white,
      ),
      body: PageView.builder(
        controller: PageController(initialPage: initial),
        itemCount: photos.length,
        itemBuilder: (context, i) => InteractiveViewer(
          maxScale: 4,
          child: Center(child: listingPhoto(photos[i], fit: BoxFit.contain)),
        ),
      ),
    );
  }
}
