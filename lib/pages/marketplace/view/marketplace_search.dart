import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:smart_pet_care/common/models/entities.dart';
import 'package:smart_pet_care/common/routes/app_routes_names.dart';
import 'package:smart_pet_care/common/utils/app_colors.dart';
import 'package:smart_pet_care/pages/marketplace/repo/marketplace_repo.dart';
import 'package:smart_pet_care/pages/marketplace/view/widgets/marketplace_widgets.dart';
import 'package:smart_pet_care/common/utils/app_locale.dart';

// search the marketplace by title / description , with the same filters as the Market tab
class MarketplaceSearchPage extends StatefulWidget {
  const MarketplaceSearchPage({super.key});

  @override
  State<MarketplaceSearchPage> createState() => _MarketplaceSearchPageState();
}

class _MarketplaceSearchPageState extends State<MarketplaceSearchPage> {
  final TextEditingController _input = TextEditingController();
  final ScrollController _scroll = ScrollController();
  Timer? _debounce;

  ListingFilter _filter = const ListingFilter();
  List<ListingCard> _items = [];
  bool _hasMore = false;
  int _page = 1;
  bool _loading = false;
  bool _loadingMore = false;
  bool _searched = false;
  String? _error;
  int _requestId = 0;

  @override
  void initState() {
    super.initState();
    _scroll.addListener(() {
      if (_scroll.position.extentAfter < 600) _loadMore();
    });
  }

  @override
  void dispose() {
    _debounce?.cancel();
    _input.dispose();
    _scroll.dispose();
    super.dispose();
  }

  // search while typing , after a short pause
  void _onChanged(String text) {
    // shows / hides the clear button
    setState(() {});
    _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 400), () => _search(text));
  }

  Future<void> _search(String text) async {
    _debounce?.cancel();
    String q = text.trim();
    if (q.isEmpty) {
      _requestId++;
      setState(() {
        _items = [];
        _searched = false;
        _loading = false;
        _error = null;
      });
      return;
    }
    int requestId = ++_requestId;
    _filter = _filter.copyWith(query: q);
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      var result = await MarketplaceRepo.browse(_filter);
      if (!mounted || requestId != _requestId) return;
      setState(() {
        _items = result.items;
        _hasMore = result.hasMore;
        _page = 1;
        _loading = false;
        _searched = true;
      });
    } catch (e) {
      if (!mounted || requestId != _requestId) return;
      setState(() {
        _loading = false;
        _error = marketErrorMessage(e);
      });
    }
  }

  Future<void> _loadMore() async {
    if (!_hasMore || _loading || _loadingMore) return;
    int requestId = _requestId;
    setState(() => _loadingMore = true);
    try {
      var result = await MarketplaceRepo.browse(_filter, page: _page + 1);
      if (!mounted || requestId != _requestId) return;
      var seen = _items.map((e) => e.id).toSet();
      setState(() {
        _page++;
        _items = [
          ..._items,
          ...result.items.where((e) => !seen.contains(e.id)),
        ];
        _hasMore = result.hasMore;
        _loadingMore = false;
      });
    } catch (_) {
      if (mounted) setState(() => _loadingMore = false);
    }
  }

  Future<void> _openFilter() async {
    var result = await showFilterSheet(context, _filter);
    if (result == null) return;
    _filter = result;
    if (_input.text.trim().isNotEmpty) _search(_input.text);
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primaryBackground,
      appBar: AppBar(
        backgroundColor: AppColors.primaryBackground,
        surfaceTintColor: Colors.transparent,
        titleSpacing: 0,
        title: TextField(
          controller: _input,
          autofocus: true,
          textInputAction: TextInputAction.search,
          onChanged: _onChanged,
          onSubmitted: _search,
          decoration: InputDecoration(
            hintText: tr.searchMarketplace,
            filled: true,
            fillColor: AppColors.primarySecondaryBackground,
            isDense: true,
            prefixIcon: const Icon(Icons.search),
            suffixIcon: _input.text.isEmpty
                ? null
                : IconButton(
                    icon: const Icon(Icons.close),
                    onPressed: () {
                      _input.clear();
                      _search("");
                    },
                  ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(22.r),
              borderSide: BorderSide.none,
            ),
          ),
        ),
        actions: [
          IconButton(
            tooltip: tr.filter,
            onPressed: _openFilter,
            icon: Badge(
              isLabelVisible: _filter.sheetCount > 0,
              label: Text("${_filter.sheetCount}"),
              backgroundColor: AppColors.primaryElement,
              child: const Icon(Icons.tune),
            ),
          ),
        ],
      ),
      body: _body(),
    );
  }

  Widget _body() {
    if (_loading && _items.isEmpty) {
      return Center(
        child: CircularProgressIndicator(color: AppColors.primaryElement),
      );
    }
    if (_error != null) {
      return marketEmptyState(
        icon: Icons.wifi_off_rounded,
        title: tr.searchFailed,
        message: _error,
        actionText: tr.tryAgain,
        onAction: () => _search(_input.text),
      );
    }
    if (!_searched) {
      return marketEmptyState(
        icon: Icons.search,
        title: tr.findPetItems,
        message: tr.searchExamples,
      );
    }
    if (_items.isEmpty) {
      return marketEmptyState(
        icon: Icons.search_off_rounded,
        title: tr.noResultsFor(_input.text.trim()),
        message: _filter.sheetCount > 0
            ? tr.tryRemovingFilters
            : tr.tryDifferentWord,
      );
    }
    return CustomScrollView(
      controller: _scroll,
      keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
      slivers: [
        SliverPadding(
          padding: EdgeInsets.only(top: 8.h),
          sliver: listingSliverGrid(
            items: _items,
            onTap: (item) => Navigator.of(context)
                .pushNamed(AppRoutesNames.MARKET_LISTING, arguments: item.id),
          ),
        ),
        SliverToBoxAdapter(
          child: Padding(
            padding: EdgeInsets.all(16.w),
            child: _loadingMore
                ? Center(
                    child: CircularProgressIndicator(
                      color: AppColors.primaryElement,
                      strokeWidth: 2.5,
                    ),
                  )
                : SizedBox(height: 20.h),
          ),
        ),
      ],
    );
  }
}
