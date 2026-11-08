import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:smart_pet_care/common/models/entities.dart';
import 'package:smart_pet_care/common/routes/app_routes_names.dart';
import 'package:smart_pet_care/common/utils/app_colors.dart';
import 'package:smart_pet_care/common/utils/date_format.dart';
import 'package:smart_pet_care/common/widgets/popup_messages.dart';
import 'package:smart_pet_care/pages/marketplace/provider/marketplace_notifier.dart';
import 'package:smart_pet_care/pages/marketplace/repo/marketplace_repo.dart';
import 'package:smart_pet_care/pages/marketplace/view/widgets/listing_actions.dart';
import 'package:smart_pet_care/pages/marketplace/view/widgets/marketplace_widgets.dart';

// the seller's own listings : Active / Sold , edit , mark as sold , share , delete
class MyListingsPage extends ConsumerStatefulWidget {
  const MyListingsPage({super.key});

  @override
  ConsumerState<MyListingsPage> createState() => _MyListingsPageState();
}

class _MyListingsPageState extends ConsumerState<MyListingsPage> {
  List<ListingCard>? _items;
  String? _error;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    try {
      var items = await MarketplaceRepo.mine();
      if (!mounted) return;
      setState(() {
        _items = items;
        _error = null;
      });
    } catch (e) {
      if (mounted) setState(() => _error = marketErrorMessage(e));
    }
  }

  // something changed : this list and the Market tab grid
  Future<void> _changed() async {
    ref.read(marketplaceProvider.notifier).refresh();
    await _load();
  }

  Future<void> _open(ListingCard item) async {
    await Navigator.of(context)
        .pushNamed(AppRoutesNames.MARKET_LISTING, arguments: item.id);
    _load();
  }

  Future<void> _sell() async {
    var created = await Navigator.of(context)
        .pushNamed(AppRoutesNames.MARKET_FORM);
    if (created != null) _changed();
  }

  Future<void> _action(ListingCard item, String action) async {
    switch (action) {
      case "edit":
        try {
          var detail = await MarketplaceRepo.detail(item.id);
          if (!mounted) return;
          var saved = await Navigator.of(context)
              .pushNamed(AppRoutesNames.MARKET_FORM, arguments: detail);
          if (saved != null) _changed();
        } catch (e) {
          toastInfo(msg: marketErrorMessage(e));
        }
      case "sold":
        if (await markListingSold(context, item.id) != null) _changed();
      case "share":
        try {
          await shareListing(await MarketplaceRepo.detail(item.id));
        } catch (e) {
          toastInfo(msg: marketErrorMessage(e));
        }
      case "delete":
        if (await deleteListingConfirmed(context, item.id)) _changed();
    }
  }

  @override
  Widget build(BuildContext context) {
    var items = _items;
    var active = items?.where((i) => !i.isSold).toList() ?? [];
    var sold = items?.where((i) => i.isSold).toList() ?? [];

    return DefaultTabController(
      length: 2,
      child: Scaffold(
        backgroundColor: AppColors.primarySecondaryBackground,
        appBar: AppBar(
          title: const Text("My listings"),
          centerTitle: true,
          backgroundColor: Colors.white,
          surfaceTintColor: Colors.transparent,
          actions: [
            IconButton(
              tooltip: "Sell an item",
              onPressed: _sell,
              icon: const Icon(Icons.add),
            ),
          ],
          bottom: TabBar(
            labelColor: AppColors.primaryElement,
            indicatorColor: AppColors.primaryElement,
            unselectedLabelColor: AppColors.primarySecondaryElementText,
            tabs: [
              Tab(text: items == null ? "Active" : "Active (${active.length})"),
              Tab(text: items == null ? "Sold" : "Sold (${sold.length})"),
            ],
          ),
        ),
        body: items == null
            ? (_error == null
                  ? Center(
                      child: CircularProgressIndicator(
                        color: AppColors.primaryElement,
                      ),
                    )
                  : marketEmptyState(
                      icon: Icons.wifi_off_rounded,
                      title: "Couldn't load your listings",
                      message: _error,
                      actionText: "Try again",
                      onAction: _load,
                    ))
            : TabBarView(
                children: [
                  _list(
                    active,
                    empty: marketEmptyState(
                      icon: Icons.storefront_outlined,
                      title: "You're not selling anything",
                      message: "Pet items you don't need any more can help another pet owner.",
                      actionText: "Sell an item",
                      onAction: _sell,
                    ),
                  ),
                  _list(
                    sold,
                    empty: marketEmptyState(
                      icon: Icons.sell_outlined,
                      title: "Nothing sold yet",
                      message: "Items you mark as sold show up here.",
                    ),
                  ),
                ],
              ),
      ),
    );
  }

  Widget _list(List<ListingCard> items, {required Widget empty}) {
    return RefreshIndicator(
      color: AppColors.primaryElement,
      onRefresh: _load,
      child: items.isEmpty
          ? ListView(
              children: [
                SizedBox(height: 60.h),
                empty,
              ],
            )
          : ListView.separated(
              padding: EdgeInsets.all(12.w),
              itemCount: items.length,
              separatorBuilder: (_, _) => SizedBox(height: 10.h),
              itemBuilder: (context, i) => _tile(items[i]),
            ),
    );
  }

  Widget _tile(ListingCard item) {
    return Material(
      color: AppColors.primaryBackground,
      borderRadius: BorderRadius.circular(14.r),
      child: InkWell(
        borderRadius: BorderRadius.circular(14.r),
        onTap: () => _open(item),
        child: Padding(
          padding: EdgeInsets.all(10.w),
          child: Row(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(10.r),
                child: SizedBox(
                  width: 76.w,
                  height: 76.w,
                  child: listingPhoto(item.coverUrl),
                ),
              ),
              SizedBox(width: 12.w),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      item.title,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 15.sp,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    SizedBox(height: 4.h),
                    priceRow(
                      price: item.price,
                      originalPrice: item.originalPrice,
                      fontSize: 14,
                    ),
                    SizedBox(height: 4.h),
                    Row(
                      children: [
                        if (item.isSold) ...[
                          photoBadge(
                            "SOLD",
                            color: AppColors.primaryElementError,
                            textColor: Colors.white,
                          ),
                          SizedBox(width: 6.w),
                        ],
                        Flexible(
                          child: Text(
                            item.createdAt == null
                                ? item.location
                                : listedAgo(item.createdAt!),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontSize: 12.sp,
                              color: AppColors.primarySecondaryElementText,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              PopupMenuButton<String>(
                icon: const Icon(Icons.more_vert),
                onSelected: (a) => _action(item, a),
                itemBuilder: (context) => [
                  // sold listings can't be edited anymore
                  if (!item.isSold) ...[
                    const PopupMenuItem(value: "edit", child: Text("Edit")),
                    const PopupMenuItem(
                      value: "sold",
                      child: Text("Mark as sold"),
                    ),
                  ],
                  const PopupMenuItem(value: "share", child: Text("Share")),
                  PopupMenuItem(
                    value: "delete",
                    child: Text(
                      "Delete",
                      style: TextStyle(color: AppColors.primaryElementError),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
