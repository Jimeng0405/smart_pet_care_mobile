import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:latlong2/latlong.dart';
import 'package:smart_pet_care/common/services/location_service.dart';
import 'package:smart_pet_care/common/utils/app_colors.dart';
import 'package:smart_pet_care/common/widgets/popup_messages.dart';
import 'package:smart_pet_care/pages/community/view/widgets/community_widgets.dart';
import 'package:smart_pet_care/common/utils/app_locale.dart';

// what the location picker is opened with
class LocationPickerArgs {
  // where the pin starts , null = my location (or Kuala Lumpur)
  final LatLng? initial;
  final String title;
  final String hint;
  final String confirmText;
  final Color pinColor;

  // the default texts follow the app language , so this can't be const
  LocationPickerArgs({
    this.initial,
    String? title,
    String? hint,
    String? confirmText,
    this.pinColor = lostColor,
  }) : title = title ?? tr.chooseLocation,
       hint = hint ?? tr.moveMapPinSpot,
       confirmText = confirmText ?? tr.useThisLocation;
}

// opens the picker , returns the chosen point (null = cancelled)
Future<LatLng?> pickLocation(BuildContext context, LocationPickerArgs args) {
  return Navigator.of(context).push<LatLng>(
    MaterialPageRoute(builder: (_) => LocationPickerPage(args: args)),
  );
}

// full screen map with a pin fixed in the middle , the user moves the map under it
class LocationPickerPage extends StatefulWidget {
  final LocationPickerArgs args;
  const LocationPickerPage({super.key, required this.args});

  @override
  State<LocationPickerPage> createState() => _LocationPickerPageState();
}

class _LocationPickerPageState extends State<LocationPickerPage> {
  final MapController _map = MapController();
  late LatLng _center;
  LatLng? _me;
  bool _locating = false;

  @override
  void initState() {
    super.initState();
    _center =
        widget.args.initial ?? LocationService.last ?? LocationService.fallback;
    _me = LocationService.last;
    // no starting point : go to where I am once the phone knows
    if (widget.args.initial == null) _goToMe(quiet: true);
  }

  @override
  void dispose() {
    _map.dispose();
    super.dispose();
  }

  Future<void> _goToMe({bool quiet = false}) async {
    setState(() => _locating = true);
    LatLng? me = await LocationService.current();
    if (!mounted) return;
    setState(() {
      _locating = false;
      _me = me ?? _me;
    });
    if (me == null) {
      if (!quiet) {
        toastInfo(msg: tr.cannotGetLocation);
      }
      return;
    }
    try {
      _map.move(me, 16);
      setState(() => _center = me);
    } catch (_) {
      // the map is not on screen yet
    }
  }

  @override
  Widget build(BuildContext context) {
    var args = widget.args;
    return Scaffold(
      backgroundColor: AppColors.primaryBackground,
      appBar: AppBar(
        backgroundColor: AppColors.primaryBackground,
        surfaceTintColor: Colors.transparent,
        title: Text(args.title),
      ),
      body: Stack(
        children: [
          FlutterMap(
            mapController: _map,
            options: MapOptions(
              initialCenter: _center,
              initialZoom: 16,
              interactionOptions: const InteractionOptions(
                flags: InteractiveFlag.all & ~InteractiveFlag.rotate,
              ),
              onPositionChanged: (camera, hasGesture) {
                _center = camera.center;
              },
            ),
            children: [
              osmTiles(),
              if (_me != null) MarkerLayer(markers: [myLocationMarker(_me!)]),
            ],
          ),
          // the pin's tip sits on the middle of the map
          IgnorePointer(
            child: Center(
              child: Padding(
                padding: EdgeInsets.only(bottom: 44.w),
                child: Icon(
                  Icons.location_on,
                  size: 48.w,
                  color: args.pinColor,
                  shadows: const [Shadow(color: Colors.black38, blurRadius: 6)],
                ),
              ),
            ),
          ),
          Positioned(
            top: 12.h,
            left: 16.w,
            right: 16.w,
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 10.h),
              decoration: BoxDecoration(
                color: AppColors.primaryBackground,
                borderRadius: BorderRadius.circular(12.r),
                boxShadow: const [
                  BoxShadow(color: Colors.black26, blurRadius: 8),
                ],
              ),
              child: Row(
                children: [
                  Icon(
                    Icons.pan_tool_alt_outlined,
                    size: 18.sp,
                    color: AppColors.primaryElement,
                  ),
                  SizedBox(width: 8.w),
                  Expanded(
                    child: Text(args.hint, style: TextStyle(fontSize: 13.sp)),
                  ),
                ],
              ),
            ),
          ),
          Positioned(
            right: 16.w,
            bottom: 96.h,
            child: FloatingActionButton.small(
              heroTag: null,
              tooltip: tr.myLocation,
              backgroundColor: AppColors.primaryBackground,
              onPressed: _locating ? null : () => _goToMe(),
              child: _locating
                  ? SizedBox(
                      width: 18.w,
                      height: 18.w,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        color: AppColors.primaryElement,
                      ),
                    )
                  : Icon(Icons.my_location, color: AppColors.primaryElement),
            ),
          ),
          Positioned(
            left: 16.w,
            right: 16.w,
            bottom: 24.h,
            child: SafeArea(
              top: false,
              child: SizedBox(
                height: 50.h,
                child: FilledButton.icon(
                  onPressed: () => Navigator.of(context).pop(_center),
                  icon: const Icon(Icons.check),
                  label: Text(
                    args.confirmText,
                    style: TextStyle(
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  style: FilledButton.styleFrom(
                    backgroundColor: AppColors.primaryElement,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12.r),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
