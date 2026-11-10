import 'package:flutter/material.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:smart_pet_care/common/models/entities.dart';
import 'package:smart_pet_care/common/routes/app_routes_names.dart';
import 'package:smart_pet_care/common/utils/app_colors.dart';
import 'package:smart_pet_care/common/widgets/app_bar.dart';
import 'package:smart_pet_care/pages/marketplace/repo/marketplace_repo.dart';
import 'package:smart_pet_care/pages/marketplace/view/widgets/marketplace_widgets.dart';
import 'package:smart_pet_care/common/utils/app_locale.dart';

// saved listings (the heart on a listing) , sold ones stay with a SOLD badge
class WishlistPage extends StatefulWidget {
  const WishlistPage({super.key});

  @override
  State<WishlistPage> createState() => _WishlistPageState();
}

class _WishlistPageState extends State<WishlistPage> {
  List<ListingCard>? _items;
  String? _error;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    try {
      var items = await MarketplaceRepo.favourites();
      if (!mounted) return;
      setState(() {
        _items = items;
        _error = null;
      });
    } catch (e) {
      if (mounted) setState(() => _error = marketErrorMessage(e));
    }
  }

  Future<void> _open(ListingCard item) async {
    await Navigator.of(context)
        .pushNamed(AppRoutesNames.MARKET_LISTING, arguments: item.id);
    // un-saved on the detail page -> drop it here
    _load();
  }

  @override
  Widget build(BuildContext context) {
    var items = _items;
    return Scaffold(
      backgroundColor: AppColors.primaryBackground,
      appBar: buildAppBar(title: tr.wishlist),
      body: items == null
          ? (_error == null
                ? Center(
                    child: CircularProgressIndicator(
                      color: AppColors.primaryElement,
                    ),
                  )
                : marketEmptyState(
                    icon: Icons.wifi_off_rounded,
                    title: tr.cannotLoadWishlist,
                    message: _error,
                    actionText: tr.tryAgain,
                    onAction: _load,
                  ))
          : RefreshIndicator(
              color: AppColors.primaryElement,
              onRefresh: _load,
              child: CustomScrollView(
                physics: const AlwaysScrollableScrollPhysics(),
                slivers: items.isEmpty
                    ? [
                        SliverFillRemaining(
                          hasScrollBody: false,
                          child: marketEmptyState(
                            icon: Icons.favorite_border,
                            title: tr.wishlistEmpty,
                            message:
                                tr.wishlistEmptyHint,
                          ),
                        ),
                      ]
                    : [
                        SliverPadding(
                          padding: EdgeInsets.only(top: 8.h, bottom: 24.h),
                          sliver: listingSliverGrid(items: items, onTap: _open),
                        ),
                      ],
              ),
            ),
    );
  }
}
