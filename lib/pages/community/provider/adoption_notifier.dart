import 'package:firebase_auth/firebase_auth.dart';
import 'package:latlong2/latlong.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:smart_pet_care/common/models/entities.dart';
import 'package:smart_pet_care/common/services/location_service.dart';
import 'package:smart_pet_care/pages/community/repo/community_repo.dart';
part 'adoption_notifier.g.dart';

class AdoptionState {
  final AdoptionFilter filter;
  final List<AdoptionAnimal> items;
  final bool hasMore;
  final bool isLoading;
  final bool isLoadingMore;
  final String? error;
  // null when location is off / denied
  final LatLng? myLocation;
  final bool locationChecked;

  const AdoptionState({
    this.filter = const AdoptionFilter(),
    this.items = const [],
    this.hasMore = false,
    this.isLoading = false,
    this.isLoadingMore = false,
    this.error,
    this.myLocation,
    this.locationChecked = false,
  });

  AdoptionState copyWith({
    AdoptionFilter? filter,
    List<AdoptionAnimal>? items,
    bool? hasMore,
    bool? isLoading,
    bool? isLoadingMore,
    String? error,
    bool clearError = false,
    LatLng? myLocation,
    bool? locationChecked,
  }) {
    return AdoptionState(
      filter: filter ?? this.filter,
      items: items ?? this.items,
      hasMore: hasMore ?? this.hasMore,
      isLoading: isLoading ?? this.isLoading,
      isLoadingMore: isLoadingMore ?? this.isLoadingMore,
      error: clearError ? null : (error ?? this.error),
      myLocation: myLocation ?? this.myLocation,
      locationChecked: locationChecked ?? this.locationChecked,
    );
  }
}

// Community > Adoption list , kept while switching tabs
@Riverpod(keepAlive: true)
class AdoptionNotifier extends _$AdoptionNotifier {
  int _page = 1;
  int _requestId = 0;
  String? _uid;

  @override
  AdoptionState build() => const AdoptionState();

  Future<void> init() async {
    String? uid = FirebaseAuth.instance.currentUser?.uid;
    if (uid != _uid) {
      _uid = uid;
      _requestId++;
      state = const AdoptionState();
    }
    if (state.items.isNotEmpty || state.isLoading) return;
    if (!state.locationChecked) {
      state = state.copyWith(isLoading: true);
      LatLng? me = await LocationService.current();
      if (!ref.mounted) return;
      state = state.copyWith(myLocation: me, locationChecked: true);
    }
    await refresh();
  }

  Future<void> refresh() async {
    int requestId = ++_requestId;
    _page = 1;
    state = state.copyWith(isLoading: true, clearError: true);
    try {
      var result = await CommunityRepo.browseAdoptions(
        state.filter,
        me: state.myLocation,
      );
      if (!ref.mounted || requestId != _requestId) return;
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
      var result = await CommunityRepo.browseAdoptions(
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

  void applyFilter(AdoptionFilter filter) {
    state = state.copyWith(filter: filter);
    refresh();
  }

  Future<bool> retryLocation() async {
    LatLng? me = await LocationService.current();
    if (!ref.mounted || me == null) return false;
    state = state.copyWith(myLocation: me);
    refresh();
    return true;
  }
}
