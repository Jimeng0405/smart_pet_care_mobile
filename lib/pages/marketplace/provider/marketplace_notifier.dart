import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:smart_pet_care/common/models/entities.dart';
import 'package:smart_pet_care/pages/marketplace/repo/marketplace_repo.dart';
part 'marketplace_notifier.g.dart';

class MarketplaceState {
  final List<ListingCategory> categories;
  final ListingFilter filter;
  final List<ListingCard> items;
  final bool hasMore;
  // first page (or a new filter)
  final bool isLoading;
  // next page at the bottom of the grid
  final bool isLoadingMore;
  final String? error;

  const MarketplaceState({
    this.categories = ListingCategory.defaults,
    this.filter = const ListingFilter(),
    this.items = const [],
    this.hasMore = false,
    this.isLoading = false,
    this.isLoadingMore = false,
    this.error,
  });

  MarketplaceState copyWith({
    List<ListingCategory>? categories,
    ListingFilter? filter,
    List<ListingCard>? items,
    bool? hasMore,
    bool? isLoading,
    bool? isLoadingMore,
    String? error,
    bool clearError = false,
  }) {
    return MarketplaceState(
      categories: categories ?? this.categories,
      filter: filter ?? this.filter,
      items: items ?? this.items,
      hasMore: hasMore ?? this.hasMore,
      isLoading: isLoading ?? this.isLoading,
      isLoadingMore: isLoadingMore ?? this.isLoadingMore,
      error: clearError ? null : (error ?? this.error),
    );
  }
}

// the Market tab's grid , kept while switching tabs
@Riverpod(keepAlive: true)
class MarketplaceNotifier extends _$MarketplaceNotifier {
  int _page = 1;
  // only the latest request may update the grid (filters tapped fast)
  int _requestId = 0;

  // the user the grid was loaded for , another user signing in starts fresh
  String? _uid;

  @override
  MarketplaceState build() => const MarketplaceState();

  Future<void> init() async {
    String? uid = FirebaseAuth.instance.currentUser?.uid;
    if (uid != _uid) {
      _uid = uid;
      _requestId++;
      state = const MarketplaceState();
    }
    if (state.items.isEmpty && !state.isLoading) refresh();
    try {
      var categories = await MarketplaceRepo.getCategories();
      if (ref.mounted && categories.isNotEmpty) {
        state = state.copyWith(categories: categories);
      }
    } catch (e) {
      // the built-in list is the same , nothing to show
      if (kDebugMode) print("Marketplace categories failed: $e");
    }
  }

  Future<void> refresh() async {
    int requestId = ++_requestId;
    _page = 1;
    state = state.copyWith(isLoading: true, clearError: true);
    try {
      var result = await MarketplaceRepo.browse(state.filter);
      if (!ref.mounted || requestId != _requestId) return;
      state = state.copyWith(
        items: result.items,
        hasMore: result.hasMore,
        isLoading: false,
      );
    } catch (e) {
      if (!ref.mounted || requestId != _requestId) return;
      state = state.copyWith(isLoading: false, error: marketErrorMessage(e));
    }
  }

  Future<void> loadMore() async {
    if (!state.hasMore || state.isLoading || state.isLoadingMore) return;
    int requestId = _requestId;
    state = state.copyWith(isLoadingMore: true);
    try {
      var result = await MarketplaceRepo.browse(state.filter, page: _page + 1);
      if (!ref.mounted || requestId != _requestId) return;
      _page++;
      // a listing can move between pages when new ones are added , skip duplicates
      var seen = state.items.map((e) => e.id).toSet();
      state = state.copyWith(
        items: [
          ...state.items,
          ...result.items.where((e) => !seen.contains(e.id)),
        ],
        hasMore: result.hasMore,
        isLoadingMore: false,
      );
    } catch (e) {
      if (!ref.mounted || requestId != _requestId) return;
      state = state.copyWith(isLoadingMore: false);
    }
  }

  void setCategory(String? slug) {
    if (slug == state.filter.category) return;
    state = state.copyWith(
      filter: state.filter.copyWith(
        category: slug,
        clearCategory: slug == null,
      ),
    );
    refresh();
  }

  void applyFilter(ListingFilter filter) {
    state = state.copyWith(filter: filter);
    refresh();
  }

  // the detail page changed the heart , keep the card the same
  void updateFavourite(int listingId, bool favourite) {
    state = state.copyWith(
      items: [
        for (var item in state.items)
          item.id == listingId ? item.copyWith(isFavourite: favourite) : item,
      ],
    );
  }
}
