import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:smart_pet_care/common/models/entities.dart';
import 'package:smart_pet_care/common/routes/app_routes_names.dart';
import 'package:smart_pet_care/common/utils/app_colors.dart';
import 'package:smart_pet_care/pages/marketplace/provider/marketplace_notifier.dart';
import 'package:smart_pet_care/pages/marketplace/view/widgets/marketplace_widgets.dart';

// Market tab , like Facebook Marketplace :
//   Marketplace                         search  wishlist  ⋯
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
      body: SafeArea(
        bottom: false,
        child: RefreshIndicator(
          color: AppColors.primaryElement,
          onRefresh: _notifier.refresh,
          child: CustomScrollView(
            controller: _scroll,
            physics: const AlwaysScrollableScrollPhysics(),
            slivers: [
              SliverToBoxAdapter(child: _header()),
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

  Widget _header() {
    return Padding(
      padding: EdgeInsets.fromLTRB(16.w, 8.h, 4.w, 4.h),
      child: Row(
        children: [
          Text(
            "Marketplace",
            style: TextStyle(
              fontSize: 28.sp,
              fontWeight: FontWeight.w800,
              color: AppColors.primaryText,
            ),
          ),
          const Spacer(),
          IconButton(
            tooltip: "Search",
            onPressed: () => _push(AppRoutesNames.MARKET_SEARCH),
            icon: Icon(Icons.search, size: 26.sp),
          ),
          IconButton(
            tooltip: "Wishlist",
            onPressed: () => _push(AppRoutesNames.MARKET_WISHLIST),
            icon: Icon(Icons.favorite_border, size: 25.sp),
          ),
          PopupMenuButton<String>(
            tooltip: "More",
            icon: Icon(Icons.more_horiz, size: 26.sp),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12.r),
            ),
            onSelected: _push,
            itemBuilder: (context) => [
              PopupMenuItem(
                value: AppRoutesNames.MARKET_MY_LISTINGS,
                child: _menuRow(Icons.storefront_outlined, "My listings"),
              ),
              PopupMenuItem(
                value: AppRoutesNames.MARKET_WISHLIST,
                child: _menuRow(Icons.favorite_border, "Wishlist"),
              ),
            ],
          ),
        ],
      ),
    );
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
          marketChip(label: "Sell", icon: Icons.add, onTap: _sell),
          SizedBox(width: 8.w),
          marketChip(
            label: "Filter",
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
            label: "All",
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
            title: "Couldn't load the marketplace",
            message: state.error,
            actionText: "Try again",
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
                ? "No listings match your filters"
                : "No listings yet",
            message: filtered
                ? "Try another category or clear the filters."
                : "Be the first to sell something!",
            actionText: filtered ? "Clear filters" : "Sell an item",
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
