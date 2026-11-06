import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:latlong2/latlong.dart';
import 'package:smart_pet_care/common/models/entities.dart';
import 'package:smart_pet_care/common/routes/app_routes_names.dart';
import 'package:smart_pet_care/common/services/places_service.dart';
import 'package:smart_pet_care/common/utils/app_colors.dart';
import 'package:smart_pet_care/common/utils/booking_format.dart';
import 'package:smart_pet_care/common/widgets/app_bar.dart';
import 'package:smart_pet_care/common/widgets/text_widgets.dart';
import 'package:smart_pet_care/main.dart';
import 'package:smart_pet_care/pages/bookings/controller/booking_actions.dart';
import 'package:smart_pet_care/pages/bookings/provider/places_notifier.dart';
import 'package:smart_pet_care/pages/bookings/provider/places_state.dart';
import 'package:smart_pet_care/pages/bookings/view/widgets/booking_widgets.dart';
import 'package:smart_pet_care/pages/reminders/view/widgets/reminder_widgets.dart';

// vet clinics or pet hotels near me , on a map or as a list (OpenStreetMap data)
// route argument : "vet" or "hotel"
class PlacesPage extends ConsumerStatefulWidget {
  const PlacesPage({super.key});

  @override
  ConsumerState<PlacesPage> createState() => _PlacesPageState();
}

class _PlacesPageState extends ConsumerState<PlacesPage> {
  final MapController _map = MapController();
  String _type = "vet";
  bool _started = false;
  // the map was dragged away from the search point -> "Search this area"
  bool _moved = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_started) return;
    _started = true;
    var args = ModalRoute.of(context)?.settings.arguments;
    _type = args == "hotel" ? "hotel" : "vet";
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      await ref.read(placesProvider(_type).notifier).init();
      if (mounted) _moveTo(ref.read(placesProvider(_type)).center);
    });
  }

  @override
  void dispose() {
    _map.dispose();
    super.dispose();
  }

  // the map is only there while the Map view is shown
  void _moveTo(LatLng point, {double? zoom}) {
    try {
      _map.move(point, zoom ?? _map.camera.zoom);
    } catch (_) {}
  }

  bool get _isVet => _type == "vet";

  void _openPlace(PlaceItem? place) {
    navKey.currentState?.pushNamed(
      AppRoutesNames.PLACE_DETAIL,
      arguments: PlaceArgs(type: _type, place: place),
    );
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(placesProvider(_type));
    final notifier = ref.read(placesProvider(_type).notifier);

    return Scaffold(
      backgroundColor: AppColors.primarySecondaryBackground,
      appBar: buildAppBar(title: _isVet ? "Vet clinics" : "Pet hotels"),
      body: SafeArea(
        child: Column(
          children: [
            SizedBox(height: 12.h),
            segmentedToggle(
              options: const [
                ("Map", Icons.map_outlined),
                ("List", Icons.view_list_outlined),
              ],
              selected: state.showMap ? 0 : 1,
              onChange: (index) => notifier.showMap(index == 0),
            ),
            SizedBox(height: 10.h),
            _filters(state, notifier),
            if (state.myLocation == null && !state.isLoading)
              _banner(
                "Location is off, so this is around Kuala Lumpur. Drag the map and tap Search this area.",
              ),
            SizedBox(height: 8.h),
            Expanded(
              child: state.showMap
                  ? _mapView(state, notifier)
                  : _listView(state, notifier),
            ),
          ],
        ),
      ),
    );
  }

  Widget _filters(PlacesState state, PlacesNotifier notifier) {
    return SizedBox(
      height: 38.h,
      child: ListView(
        scrollDirection: Axis.horizontal,
        padding: EdgeInsets.symmetric(horizontal: 20.w),
        children: [
          // distance : tap to choose
          PopupMenuButton<int>(
            initialValue: state.radius,
            onSelected: notifier.setRadius,
            itemBuilder: (context) => [
              for (var r in PlacesService.radii)
                PopupMenuItem(value: r, child: Text("Within ${r ~/ 1000} km")),
            ],
            child: IgnorePointer(
              child: selectChip(
                label: "Within ${state.radius ~/ 1000} km",
                icon: Icons.near_me_outlined,
                selected: true,
                onTap: () {},
              ),
            ),
          ),
          SizedBox(width: 8.w),
          selectChip(
            label: "Open now",
            icon: Icons.access_time,
            selected: state.openNowOnly,
            onTap: notifier.toggleOpenNow,
          ),
          if (_isVet)
            for (var (value, label) in vetServices) ...[
              SizedBox(width: 8.w),
              selectChip(
                label: label,
                selected: state.services.contains(value),
                onTap: () => notifier.toggleService(value),
              ),
            ],
        ],
      ),
    );
  }

  Widget _banner(String text) {
    return Container(
      margin: EdgeInsets.fromLTRB(20.w, 10.h, 20.w, 0),
      padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
      decoration: BoxDecoration(
        color: Colors.amber.withValues(alpha: 0.15),
        borderRadius: BorderRadius.circular(10.r),
      ),
      child: Row(
        children: [
          Icon(Icons.info_outline, size: 16.sp, color: Colors.orange.shade800),
          SizedBox(width: 8.w),
          Expanded(
            child: Text(
              text,
              style: TextStyle(fontSize: 12.sp, color: Colors.orange.shade900),
            ),
          ),
        ],
      ),
    );
  }

  Widget _mapView(PlacesState state, PlacesNotifier notifier) {
    var places = state.visible;
    var selected = state.selected;
    return Stack(
      children: [
        FlutterMap(
          mapController: _map,
          options: MapOptions(
            initialCenter: state.center,
            initialZoom: 13,
            onTap: (_, _) => notifier.select(null),
            onPositionChanged: (camera, hasGesture) {
              if (!hasGesture || _moved) return;
              var km = const Distance().as(
                LengthUnit.Kilometer,
                camera.center,
                state.center,
              );
              if (km > 1) setState(() => _moved = true);
            },
          ),
          children: [
            TileLayer(
              urlTemplate: "https://tile.openstreetmap.org/{z}/{x}/{y}.png",
              userAgentPackageName: "com.smartpetcare.app",
            ),
            MarkerLayer(
              markers: [
                if (state.myLocation != null)
                  Marker(
                    point: state.myLocation!,
                    width: 22.w,
                    height: 22.w,
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.blue,
                        shape: BoxShape.circle,
                        border: Border.all(color: Colors.white, width: 3),
                        boxShadow: const [
                          BoxShadow(color: Colors.black26, blurRadius: 4),
                        ],
                      ),
                    ),
                  ),
                for (var place in places)
                  Marker(
                    point: LatLng(place.lat, place.lng),
                    width: 40.w,
                    height: 40.w,
                    alignment: Alignment.topCenter,
                    child: GestureDetector(
                      onTap: () => notifier.select(place.ref),
                      child: Icon(
                        Icons.location_on,
                        size: place.ref == state.selectedRef ? 40.sp : 34.sp,
                        color: place.ref == state.selectedRef
                            ? AppColors.primaryElement
                            : (_isVet
                                  ? AppColors.primaryElementError
                                  : AppColors.primaryElementStatus),
                      ),
                    ),
                  ),
              ],
            ),
            const SimpleAttributionWidget(
              source: Text("OpenStreetMap contributors"),
            ),
          ],
        ),
        // search this area / loading
        Positioned(
          top: 10.h,
          left: 0,
          right: 0,
          child: Center(
            child: state.isLoading
                ? _pill(
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        SizedBox(
                          width: 14.w,
                          height: 14.w,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            color: AppColors.primaryElement,
                          ),
                        ),
                        SizedBox(width: 8.w),
                        Text(
                          "Searching the map...",
                          style: TextStyle(fontSize: 13.sp),
                        ),
                      ],
                    ),
                  )
                : _moved
                ? GestureDetector(
                    onTap: () {
                      setState(() => _moved = false);
                      notifier.search(center: _map.camera.center);
                    },
                    child: _pill(
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            Icons.search,
                            size: 16.sp,
                            color: AppColors.primaryElement,
                          ),
                          SizedBox(width: 6.w),
                          Text(
                            "Search this area",
                            style: TextStyle(
                              fontSize: 13.sp,
                              fontWeight: FontWeight.w600,
                              color: AppColors.primaryElement,
                            ),
                          ),
                        ],
                      ),
                    ),
                  )
                : state.errorMsg != null || places.isEmpty
                ? _pill(
                    child: Text(
                      state.errorMsg ?? "Nothing found here. Try a bigger distance or the list.",
                      style: TextStyle(fontSize: 12.sp),
                    ),
                  )
                : const SizedBox.shrink(),
          ),
        ),
        // back to me
        if (state.myLocation != null)
          Positioned(
            right: 16.w,
            bottom: (selected == null ? 20 : 150).h,
            child: FloatingActionButton.small(
              heroTag: "me",
              backgroundColor: AppColors.primaryBackground,
              onPressed: () => _moveTo(state.myLocation!, zoom: 14),
              child: Icon(Icons.my_location, color: AppColors.primaryElement),
            ),
          ),
        if (selected != null)
          Positioned(
            left: 16.w,
            right: 16.w,
            bottom: 16.h,
            child: placeCard(
              place: selected,
              type: _type,
              selected: true,
              onTap: () => _openPlace(selected),
            ),
          ),
      ],
    );
  }

  Widget _pill({required Widget child}) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 30.w),
      padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 8.h),
      decoration: BoxDecoration(
        color: AppColors.primaryBackground,
        borderRadius: BorderRadius.circular(20.r),
        boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 8)],
      ),
      child: child,
    );
  }

  Widget _listView(PlacesState state, PlacesNotifier notifier) {
    var places = state.visible;
    Widget content;
    if (state.isLoading) {
      content = reminderMessageBox(
        child: Column(
          children: [
            CircularProgressIndicator(color: AppColors.primaryElement),
            SizedBox(height: 12.h),
            text14Normal(
              text: "Searching the map... the first search of an area can take up to a minute.",
            ),
          ],
        ),
      );
    } else if (state.errorMsg != null) {
      content = reminderError(state.errorMsg!, () => notifier.search());
    } else if (places.isEmpty) {
      content = emptyState(
        _isVet ? Icons.local_hospital_outlined : Icons.hotel_outlined,
        state.places.isEmpty
            ? "Nothing found nearby"
            : "No place matches the filters",
        state.places.isEmpty
            ? "The free map may not list every place. Try a bigger distance, Google Maps, or add it yourself below."
            : "The map often has no opening hours or services, so filters hide a lot.",
      );
    } else {
      content = cardList([
        for (var place in places)
          placeCard(place: place, type: _type, onTap: () => _openPlace(place)),
      ]);
    }

    return RefreshIndicator(
      color: AppColors.primaryElement,
      onRefresh: () => notifier.search(),
      child: ListView(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: EdgeInsets.only(top: 4.h, bottom: 32.h),
        children: [
          content,
          SizedBox(height: 16.h),
          _notListed(state),
        ],
      ),
    );
  }

  // the free map misses places : Google Maps , or type it in
  Widget _notListed(PlacesState state) {
    String what = _isVet ? "vet clinic" : "pet hotel";
    return Column(
      children: [
        text14Normal(text: "Not on the list?"),
        SizedBox(height: 8.h),
        buttonRow([
          smallButton(
            label: "Google Maps",
            icon: Icons.travel_explore,
            onTap: () => BookingActions.searchOnMaps(
              what,
              lat: state.center.latitude,
              lng: state.center.longitude,
            ),
          ),
          smallButton(
            label: "Add it myself",
            icon: Icons.edit_outlined,
            onTap: () => _openSaveManually(),
          ),
        ]),
      ],
    );
  }

  void _openSaveManually() {
    navKey.currentState?.pushNamed(
      AppRoutesNames.SAVE_VISIT,
      arguments: PlaceArgs(type: _type),
    );
  }
}
