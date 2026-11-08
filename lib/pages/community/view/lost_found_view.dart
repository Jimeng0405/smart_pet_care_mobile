import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:latlong2/latlong.dart';
import 'package:smart_pet_care/common/models/entities.dart';
import 'package:smart_pet_care/common/routes/app_routes_names.dart';
import 'package:smart_pet_care/common/services/location_service.dart';
import 'package:smart_pet_care/common/utils/app_colors.dart';
import 'package:smart_pet_care/common/utils/community_format.dart';
import 'package:smart_pet_care/common/widgets/popup_messages.dart';
import 'package:smart_pet_care/pages/community/provider/lost_found_notifier.dart';
import 'package:smart_pet_care/pages/community/view/widgets/community_widgets.dart';
import 'package:smart_pet_care/pages/marketplace/view/widgets/marketplace_widgets.dart';

// Community > Lost & Found : lost pets as a list or as pins on a map
//   [+ Report lost] [Filter] | All  Dog  Cat ...
//   12 lost pets · within 5 km                 [List | Map]
class LostFoundView extends ConsumerStatefulWidget {
  const LostFoundView({super.key});

  @override
  ConsumerState<LostFoundView> createState() => _LostFoundViewState();
}

class _LostFoundViewState extends ConsumerState<LostFoundView> {
  final ScrollController _scroll = ScrollController();
  final MapController _map = MapController();
  // the pin tapped on the map , shown as a card at the bottom
  int? _selectedId;

  LostFoundNotifier get _notifier => ref.read(lostFoundProvider.notifier);

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _notifier.init());
    _scroll.addListener(() {
      if (_scroll.position.extentAfter < 600) _notifier.loadMore();
    });
  }

  @override
  void dispose() {
    _scroll.dispose();
    _map.dispose();
    super.dispose();
  }

  Future<void> _open(LostPost post) async {
    await Navigator.of(context)
        .pushNamed(AppRoutesNames.LOST_POST, arguments: post.id);
    // edited / reunited / deleted on the detail page
    if (mounted) _notifier.refresh();
  }

  Future<void> _report() async {
    var created = await Navigator.of(context)
        .pushNamed(AppRoutesNames.LOST_FORM);
    if (created != null && mounted) _notifier.refresh();
  }

  Future<void> _filter(LostFoundState state) async {
    var result = await showLostFilterSheet(
      context,
      state.filter,
      hasLocation: state.myLocation != null,
    );
    if (result != null) _notifier.applyFilter(result);
  }

  Future<void> _retryLocation() async {
    bool ok = await _notifier.retryLocation();
    if (!ok) {
      toastInfo(msg: "Couldn't get your location. Is location turned on?");
    }
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(lostFoundProvider);
    return Column(
      children: [
        _chipBar(state),
        _summaryRow(state),
        if (state.locationChecked && state.myLocation == null)
          _locationOffBanner(),
        Expanded(child: state.showMap ? _mapView(state) : _listView(state)),
      ],
    );
  }

  Widget _chipBar(LostFoundState state) {
    return SizedBox(
      height: 52.h,
      child: ListView(
        scrollDirection: Axis.horizontal,
        padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
        children: [
          marketChip(label: "Report lost", icon: Icons.add, onTap: _report),
          SizedBox(width: 8.w),
          marketChip(
            label: "Filter",
            icon: Icons.tune,
            selected: state.filter.sheetCount > 0,
            badge: state.filter.sheetCount,
            onTap: () => _filter(state),
          ),
          Container(
            width: 1,
            margin: EdgeInsets.symmetric(horizontal: 10.w, vertical: 6.h),
            color: AppColors.primaryFourthElementText,
          ),
          ...speciesChips(
            selected: state.filter.species,
            onSelect: _notifier.setSpecies,
          ),
        ],
      ),
    );
  }

  Widget _summaryRow(LostFoundState state) {
    var f = state.filter;
    var parts = [
      if (!state.isLoading)
        "${state.items.length}${state.hasMore ? '+' : ''} lost ${state.items.length == 1 ? 'pet' : 'pets'}",
      if (f.withinKm != null && state.myLocation != null)
        "within ${kmChoiceLabel(f.withinKm!)}",
      if (f.lastSeenDays != null)
        "seen in ${lastSeenChoiceLabel(f.lastSeenDays!)}",
    ];
    return Padding(
      padding: EdgeInsets.fromLTRB(16.w, 0, 12.w, 6.h),
      child: Row(
        children: [
          Expanded(
            child: Text(
              parts.join(" · "),
              style: TextStyle(
                fontSize: 13.sp,
                color: AppColors.primarySecondaryElementText,
              ),
            ),
          ),
          SegmentedButton<bool>(
            showSelectedIcon: false,
            style: SegmentedButton.styleFrom(
              visualDensity: VisualDensity.compact,
              tapTargetSize: MaterialTapTargetSize.shrinkWrap,
              padding: EdgeInsets.symmetric(horizontal: 10.w),
              selectedBackgroundColor: AppColors.primaryElement.withValues(
                alpha: 0.15,
              ),
              selectedForegroundColor: AppColors.primaryElement,
            ),
            segments: [
              ButtonSegment(
                value: false,
                tooltip: "List",
                icon: Icon(Icons.view_list_rounded, size: 18.sp),
              ),
              ButtonSegment(
                value: true,
                tooltip: "Map",
                icon: Icon(Icons.map_outlined, size: 18.sp),
              ),
            ],
            selected: {state.showMap},
            onSelectionChanged: (s) {
              setState(() => _selectedId = null);
              _notifier.setShowMap(s.first);
            },
          ),
        ],
      ),
    );
  }

  Widget _locationOffBanner() {
    return Container(
      margin: EdgeInsets.fromLTRB(12.w, 0, 12.w, 6.h),
      padding: EdgeInsets.fromLTRB(12.w, 4.h, 4.w, 4.h),
      decoration: BoxDecoration(
        color: AppColors.primaryElement.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(10.r),
      ),
      child: Row(
        children: [
          Icon(
            Icons.location_off_outlined,
            size: 18.sp,
            color: AppColors.primaryElement,
          ),
          SizedBox(width: 8.w),
          Expanded(
            child: Text(
              "Location is off, so distances aren't shown.",
              style: TextStyle(fontSize: 12.sp),
            ),
          ),
          TextButton(onPressed: _retryLocation, child: const Text("Turn on")),
        ],
      ),
    );
  }

  // --------------------------------------------------------------- list

  Widget _listView(LostFoundState state) {
    double navBarSpace = MediaQuery.of(context).padding.bottom;
    Widget body;
    if (state.isLoading && state.items.isEmpty) {
      body = ListView(
        children: [
          SizedBox(height: 120.h),
          Center(
            child: CircularProgressIndicator(color: AppColors.primaryElement),
          ),
        ],
      );
    } else if (state.error != null && state.items.isEmpty) {
      body = ListView(
        children: [
          marketEmptyState(
            icon: Icons.wifi_off_rounded,
            title: "Couldn't load lost pets",
            message: state.error,
            actionText: "Try again",
            onAction: _notifier.refresh,
          ),
        ],
      );
    } else if (state.items.isEmpty) {
      bool filtered = !state.filter.isEmpty;
      body = ListView(
        children: [
          marketEmptyState(
            icon: Icons.travel_explore,
            title: filtered
                ? "No lost pets match your filters"
                : "No lost pets right now",
            message: filtered ? "Try another species or a wider distance." : "Good news! If your pet is missing, report it so neighbours can help.",
            actionText: filtered ? "Clear filters" : "Report a lost pet",
            onAction: filtered
                ? () => _notifier.applyFilter(const LostFilter())
                : _report,
          ),
        ],
      );
    } else {
      body = ListView.separated(
        controller: _scroll,
        physics: const AlwaysScrollableScrollPhysics(),
        padding: EdgeInsets.only(bottom: navBarSpace + 20.h),
        itemCount: state.items.length + (state.isLoadingMore ? 1 : 0),
        separatorBuilder: (_, _) => Divider(
          height: 1,
          indent: 16.w,
          endIndent: 16.w,
          color: Colors.grey.withValues(alpha: 0.15),
        ),
        itemBuilder: (context, i) {
          if (i >= state.items.length) {
            return Padding(
              padding: EdgeInsets.all(16.w),
              child: Center(
                child: CircularProgressIndicator(
                  color: AppColors.primaryElement,
                  strokeWidth: 2.5,
                ),
              ),
            );
          }
          var post = state.items[i];
          return LostPostTile(post: post, onTap: () => _open(post));
        },
      );
    }
    return RefreshIndicator(
      color: AppColors.primaryElement,
      onRefresh: _notifier.refresh,
      child: body,
    );
  }

  // ---------------------------------------------------------------- map

  Widget _mapView(LostFoundState state) {
    LatLng center = state.myLocation ?? LocationService.fallback;
    double navBarSpace = MediaQuery.of(context).padding.bottom;
    LostPost? selected;
    for (var p in state.items) {
      if (p.id == _selectedId) selected = p;
    }
    // the radius of the distance filter , around me
    double? radiusKm = state.myLocation != null ? state.filter.withinKm : null;

    return Stack(
      children: [
        FlutterMap(
          mapController: _map,
          options: MapOptions(
            initialCenter: center,
            initialZoom: _zoomFor(radiusKm),
            interactionOptions: const InteractionOptions(
              flags: InteractiveFlag.all & ~InteractiveFlag.rotate,
            ),
            onTap: (_, _) => setState(() => _selectedId = null),
          ),
          children: [
            osmTiles(),
            if (radiusKm != null)
              CircleLayer(
                circles: [
                  CircleMarker(
                    point: state.myLocation!,
                    radius: radiusKm * 1000,
                    useRadiusInMeter: true,
                    color: AppColors.primaryElement.withValues(alpha: 0.06),
                    borderColor: AppColors.primaryElement.withValues(
                      alpha: 0.5,
                    ),
                    borderStrokeWidth: 1.5,
                  ),
                ],
              ),
            MarkerLayer(
              markers: [
                if (state.myLocation != null)
                  myLocationMarker(state.myLocation!),
                for (var post in state.items)
                  Marker(
                    point: post.point,
                    width: PhotoPin.width,
                    height: PhotoPin.height,
                    alignment: Alignment.topCenter,
                    child: GestureDetector(
                      onTap: () {
                        setState(() => _selectedId = post.id);
                        _moveTo(post.point);
                      },
                      child: PhotoPin(
                        photo: post.coverUrl,
                        selected: post.id == _selectedId,
                      ),
                    ),
                  ),
              ],
            ),
          ],
        ),
        if (state.isLoading)
          Positioned(
            top: 12.h,
            left: 0,
            right: 0,
            child: Center(
              child: Container(
                padding: EdgeInsets.all(8.w),
                decoration: BoxDecoration(
                  color: AppColors.primaryBackground,
                  shape: BoxShape.circle,
                  boxShadow: const [
                    BoxShadow(color: Colors.black26, blurRadius: 6),
                  ],
                ),
                child: SizedBox(
                  width: 20.w,
                  height: 20.w,
                  child: CircularProgressIndicator(
                    strokeWidth: 2.5,
                    color: AppColors.primaryElement,
                  ),
                ),
              ),
            ),
          ),
        if (!state.isLoading && state.items.isEmpty)
          Positioned(
            top: 12.h,
            left: 40.w,
            right: 40.w,
            child: _mapNote(
              state.filter.isEmpty
                  ? "No lost pets right now"
                  : "No lost pets match your filters",
            ),
          ),
        Positioned(
          right: 12.w,
          bottom: navBarSpace + (selected != null ? 140.h : 16.h),
          child: FloatingActionButton.small(
            heroTag: null,
            tooltip: "My location",
            backgroundColor: AppColors.primaryBackground,
            onPressed: () {
              if (state.myLocation == null) {
                _retryLocation();
              } else {
                _moveTo(state.myLocation!, zoom: _zoomFor(radiusKm));
              }
            },
            child: Icon(Icons.my_location, color: AppColors.primaryElement),
          ),
        ),
        if (selected != null)
          Positioned(
            left: 12.w,
            right: 12.w,
            bottom: navBarSpace + 12.h,
            child: _previewCard(selected),
          ),
      ],
    );
  }

  double _zoomFor(double? radiusKm) {
    if (radiusKm == null) return 12;
    if (radiusKm <= 1) return 15;
    if (radiusKm <= 5) return 13;
    if (radiusKm <= 10) return 12;
    if (radiusKm <= 25) return 10.5;
    return 9.5;
  }

  void _moveTo(LatLng point, {double? zoom}) {
    try {
      _map.move(point, zoom ?? _map.camera.zoom);
    } catch (_) {}
  }

  Widget _mapNote(String text) => Container(
    padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 8.h),
    decoration: BoxDecoration(
      color: AppColors.primaryBackground,
      borderRadius: BorderRadius.circular(20.r),
      boxShadow: const [BoxShadow(color: Colors.black26, blurRadius: 6)],
    ),
    child: Text(
      text,
      textAlign: TextAlign.center,
      style: TextStyle(fontSize: 13.sp, fontWeight: FontWeight.w500),
    ),
  );

  Widget _previewCard(LostPost post) {
    return Material(
      color: AppColors.primaryBackground,
      elevation: 6,
      borderRadius: BorderRadius.circular(16.r),
      clipBehavior: Clip.antiAlias,
      child: LostPostTile(post: post, onTap: () => _open(post)),
    );
  }
}
