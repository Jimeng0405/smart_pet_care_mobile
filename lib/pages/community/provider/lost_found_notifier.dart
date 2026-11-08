import 'package:firebase_auth/firebase_auth.dart';
import 'package:latlong2/latlong.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:smart_pet_care/common/models/entities.dart';
import 'package:smart_pet_care/common/services/location_service.dart';
import 'package:smart_pet_care/pages/community/repo/community_repo.dart';
part 'lost_found_notifier.g.dart';

class LostFoundState {
  final LostFilter filter;
  final List<LostPost> items;
  final bool hasMore;
  final bool isLoading;
  final bool isLoadingMore;
  final String? error;
  // false = list , true = map
  final bool showMap;
  // null when location is off / denied (no distances , no distance filter)
  final LatLng? myLocation;
  // the first location lookup has finished (the map waits for it to pick its centre)
  final bool locationChecked;

  const LostFoundState({
    this.filter = const LostFilter(),
    this.items = const [],
    this.hasMore = false,
    this.isLoading = false,
    this.isLoadingMore = false,
    this.error,
    this.showMap = false,
    this.myLocation,
    this.locationChecked = false,
  });

  LostFoundState copyWith({
    LostFilter? filter,
    List<LostPost>? items,
    bool? hasMore,
    bool? isLoading,
    bool? isLoadingMore,
    String? error,
    bool clearError = false,
    bool? showMap,
    LatLng? myLocation,
    bool? locationChecked,
  }) {
    return LostFoundState(
      filter: filter ?? this.filter,
      items: items ?? this.items,
      hasMore: hasMore ?? this.hasMore,
      isLoading: isLoading ?? this.isLoading,
      isLoadingMore: isLoadingMore ?? this.isLoadingMore,
      error: clearError ? null : (error ?? this.error),
      showMap: showMap ?? this.showMap,
      myLocation: myLocation ?? this.myLocation,
      locationChecked: locationChecked ?? this.locationChecked,
    );
  }
}

// Community > Lost & Found feed , kept while switching tabs
@Riverpod(keepAlive: true)
class LostFoundNotifier extends _$LostFoundNotifier {
  // pages of CommunityRepo.pageSize already loaded
  int _page = 1;
  // only the latest request may update the feed (filters tapped fast)
  int _requestId = 0;
  String? _uid;

  @override
  LostFoundState build() => const LostFoundState();

  Future<void> init() async {
    String? uid = FirebaseAuth.instance.currentUser?.uid;
    if (uid != _uid) {
      _uid = uid;
      _requestId++;
      state = const LostFoundState();
    }
    if (state.items.isNotEmpty || state.isLoading) return;
    // distances need my location , ask once before the first load
    if (!state.locationChecked) {
      state = state.copyWith(isLoading: true);
      LatLng? me = await LocationService.current();
      if (!ref.mounted) return;
      state = state.copyWith(myLocation: me, locationChecked: true);
    }
    await refresh();
  }

  // the map shows every pin at once , the list loads a page at a time
  int get _limit =>
      state.showMap ? CommunityRepo.mapSize : CommunityRepo.pageSize;

  Future<void> refresh() async {
    int requestId = ++_requestId;
    state = state.copyWith(isLoading: true, clearError: true);
    try {
      var result = await CommunityRepo.browseLost(
        state.filter,
        me: state.myLocation,
        limit: _limit,
      );
      if (!ref.mounted || requestId != _requestId) return;
      // a map load of 200 = 10 list pages , so "load more" carries on after them
      _page = _limit ~/ CommunityRepo.pageSize;
      state = state.copyWith(
        items: result.items,
        hasMore: result.hasMore,
        isLoading: false,
      );
    } catch (e) {
      if (!ref.mounted || requestId != _requestId) return;
      state = state.copyWith(isLoading: false, error: communityErrorMessage(e));
    }
  }

  Future<void> loadMore() async {
    if (!state.hasMore || state.isLoading || state.isLoadingMore) return;
    int requestId = _requestId;
    state = state.copyWith(isLoadingMore: true);
    try {
      var result = await CommunityRepo.browseLost(
        state.filter,
        me: state.myLocation,
        page: _page + 1,
      );
      if (!ref.mounted || requestId != _requestId) return;
      _page++;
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

  // list <-> map , the map loads the rest of the pins when the list only had a page
  void setShowMap(bool showMap) {
    if (showMap == state.showMap) return;
    state = state.copyWith(showMap: showMap);
    if (showMap && state.hasMore) refresh();
  }

  void setSpecies(String? species) {
    if (species == state.filter.species) return;
    state = state.copyWith(
      filter: state.filter.copyWith(
        species: species,
        clearSpecies: species == null,
      ),
    );
    refresh();
  }

  void applyFilter(LostFilter filter) {
    state = state.copyWith(filter: filter);
    refresh();
  }

  // "Use my location" when it was off at first
  Future<bool> retryLocation() async {
    LatLng? me = await LocationService.current();
    if (!ref.mounted || me == null) return false;
    state = state.copyWith(myLocation: me);
    refresh();
    return true;
  }
}
