import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:smart_pet_care/common/models/entities.dart';
import 'package:smart_pet_care/common/routes/app_routes_names.dart';
import 'package:smart_pet_care/common/utils/app_colors.dart';
import 'package:smart_pet_care/common/widgets/app_bar.dart';
import 'package:smart_pet_care/pages/marketplace/provider/marketplace_notifier.dart';
import 'package:smart_pet_care/pages/marketplace/view/widgets/marketplace_widgets.dart';
import 'package:smart_pet_care/common/utils/app_locale.dart';

// Market tab , like Facebook Marketplace :
//            Marketplace (centered)     search  ⋯ (My listings , Wishlist)
//   [+ Sell] [Filter] | All  Food & Treats  Toys  ...
//   2-column grid of listing cards
class Marketplace extends ConsumerStatefulWidget {
  const Marketplace({super.key});

  @override
  ConsumerState<Marketplace> createState() => _MarketplaceState();
}

class _MarketplaceState extends ConsumerState<Marketplace> {
  final ScrollController _scroll = ScrollController();

  MarketplaceNotifier get _notifier => ref.read(marketplaceProvider.notifier);

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _notifier.init());
    _scroll.addListener(() {
      // near the bottom : next page
      if (_scroll.position.extentAfter < 600) _notifier.loadMore();
    });
  }

  @override
  void dispose() {
    _scroll.dispose();
    super.dispose();
  }

  Future<void> _openListing(ListingCard item) async {
    // the detail page updates this grid itself (heart , edit , sold , delete)
    await Navigator.of(context)
        .pushNamed(AppRoutesNames.MARKET_LISTING, arguments: item.id);
  }

  Future<void> _sell() async {
    var created = await Navigator.of(context)
        .pushNamed(AppRoutesNames.MARKET_FORM);
    if (created != null && mounted) _notifier.refresh();
  }

  Future<void> _filter(ListingFilter current) async {
    var result = await showFilterSheet(context, current);
    if (result != null) _notifier.applyFilter(result);
  }

  Future<void> _push(String route) async {
    await Navigator.of(context).pushNamed(route);
    if (mounted) _notifier.refresh();
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(marketplaceProvider);
    double navBarSpace = MediaQuery.of(context).padding.bottom;

    return Scaffold(
      backgroundColor: AppColors.primaryBackground,
      appBar: buildAppBar(title: tr.marketplace, bold: true, actions: _actions()),
      body: SafeArea(
        bottom: false,
        child: RefreshIndicator(
          color: AppColors.primaryElement,
          onRefresh: _notifier.refresh,
          child: CustomScrollView(
            controller: _scroll,
            physics: const AlwaysScrollableScrollPhysics(),
            slivers: [
              SliverToBoxAdapter(child: SizedBox(height: 6.h)),
              // the chips stay on top while scrolling the grid
              SliverPersistentHeader(
                pinned: true,
                delegate: _ChipBarDelegate(
                  height: 52.h,
                  child: _chipBar(state),
                ),
              ),
              ..._content(state),
              SliverToBoxAdapter(child: SizedBox(height: navBarSpace + 20.h)),
            ],
          ),
        ),
      ),
    );
  }

  // the header's right-side buttons
  List<Widget> _actions() {
    return [
      IconButton(
        tooltip: tr.search,
        onPressed: () => _push(AppRoutesNames.MARKET_SEARCH),
        icon: const Icon(Icons.search),
      ),
      // Wishlist is in this menu (no own button , so the title stays centered)
      PopupMenuButton<String>(
        tooltip: tr.more,
        icon: const Icon(Icons.more_horiz),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12.r),
        ),
        onSelected: _push,
        itemBuilder: (context) => [
          PopupMenuItem(
            value: AppRoutesNames.MARKET_MY_LISTINGS,
            child: _menuRow(Icons.storefront_outlined, tr.myListings),
          ),
          PopupMenuItem(
            value: AppRoutesNames.MARKET_WISHLIST,
            child: _menuRow(Icons.favorite_border, tr.wishlist),
          ),
        ],
      ),
    ];
  }

  Widget _menuRow(IconData icon, String text) => Row(
    children: [
      Icon(icon, size: 20.sp),
      SizedBox(width: 10.w),
      Text(text),
    ],
  );

  Widget _chipBar(MarketplaceState state) {
    var filter = state.filter;
    return Container(
      color: AppColors.primaryBackground,
      alignment: Alignment.centerLeft,
      child: ListView(
        scrollDirection: Axis.horizontal,
        padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
        children: [
          marketChip(label: tr.sell, icon: Icons.add, onTap: _sell),
          SizedBox(width: 8.w),
          marketChip(
            label: tr.filter,
            icon: Icons.tune,
            selected: filter.sheetCount > 0,
            badge: filter.sheetCount,
            onTap: () => _filter(filter),
          ),
          // divider between the actions and the categories , like the screenshot
          Container(
            width: 1,
            margin: EdgeInsets.symmetric(horizontal: 10.w, vertical: 6.h),
            color: AppColors.primaryFourthElementText,
          ),
          marketChip(
            label: tr.all,
            selected: filter.category == null,
            onTap: () => _notifier.setCategory(null),
          ),
          for (var c in state.categories) ...[
            SizedBox(width: 8.w),
            marketChip(
              label: c.name,
              selected: filter.category == c.slug,
              onTap: () => _notifier.setCategory(c.slug),
            ),
          ],
        ],
      ),
    );
  }

  List<Widget> _content(MarketplaceState state) {
    if (state.isLoading && state.items.isEmpty) {
      return [
        SliverFillRemaining(
          hasScrollBody: false,
          child: Center(
            child: CircularProgressIndicator(color: AppColors.primaryElement),
          ),
        ),
      ];
    }
    if (state.error != null && state.items.isEmpty) {
      return [
        SliverFillRemaining(
          hasScrollBody: false,
          child: marketEmptyState(
            icon: Icons.wifi_off_rounded,
            title: tr.cannotLoadMarketplace,
            message: state.error,
            actionText: tr.tryAgain,
            onAction: _notifier.refresh,
          ),
        ),
      ];
    }
    if (state.items.isEmpty) {
      bool filtered =
          state.filter.category != null || state.filter.sheetCount > 0;
      return [
        SliverFillRemaining(
          hasScrollBody: false,
          child: marketEmptyState(
            icon: Icons.storefront_outlined,
            title: filtered
                ? tr.noListingsMatch
                : tr.noListingsYet,
            message: filtered
                ? tr.tryAnotherCategory
                : tr.beFirstToSell,
            actionText: filtered ? tr.clearFilters : tr.sellAnItem,
            onAction: filtered
                ? () => _notifier.applyFilter(const ListingFilter())
                : _sell,
          ),
        ),
      ];
    }
    return [
      SliverPadding(
        padding: EdgeInsets.only(top: 4.h),
        sliver: listingSliverGrid(items: state.items, onTap: _openListing),
      ),
      if (state.isLoadingMore)
        SliverToBoxAdapter(
          child: Padding(
            padding: EdgeInsets.all(16.w),
            child: Center(
              child: CircularProgressIndicator(
                color: AppColors.primaryElement,
                strokeWidth: 2.5,
              ),
            ),
          ),
        ),
    ];
  }
}

class _ChipBarDelegate extends SliverPersistentHeaderDelegate {
  final double height;
  final Widget child;

  _ChipBarDelegate({required this.height, required this.child});

  @override
  double get minExtent => height;
  @override
  double get maxExtent => height;

  @override
  Widget build(
    BuildContext context,
    double shrinkOffset,
    bool overlapsContent,
  ) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.primaryBackground,
        // a thin line once the grid scrolls under it
        border: shrinkOffset > 0 || overlapsContent
            ? Border(
                bottom: BorderSide(color: Colors.grey.withValues(alpha: 0.2)),
              )
            : null,
      ),
      child: child,
    );
  }

  @override
  bool shouldRebuild(covariant _ChipBarDelegate oldDelegate) =>
      oldDelegate.child != child || oldDelegate.height != height;
}
