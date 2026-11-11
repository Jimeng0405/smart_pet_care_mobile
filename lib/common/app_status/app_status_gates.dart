import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:smart_pet_care/common/app_status/app_status.dart';
import 'package:smart_pet_care/common/routes/app_routes_names.dart';
import 'package:smart_pet_care/common/utils/app_colors.dart';
import 'package:smart_pet_care/common/utils/app_locale.dart';
import 'package:smart_pet_care/common/widgets/app_bar.dart';
import 'package:smart_pet_care/main.dart';
import 'package:smart_pet_care/pages/community/provider/adoption_notifier.dart';
import 'package:smart_pet_care/pages/community/provider/lost_found_notifier.dart';
import 'package:smart_pet_care/pages/marketplace/provider/marketplace_notifier.dart';

// the backend's default maintenance message , shown in the app's language instead
const String _defaultMaintenanceMessage =
    'Smart Pet Care is under maintenance. Please try again later.';

// Maintenance mode : one page over EVERY page (sign in too) , nothing can be pressed ,
// not even the back button. It goes away by itself (checked every 30 s / app reopened).
// Used in MaterialApp.builder , so it sits above the Navigator.
// When maintenance ends the app starts again from the first page , so no page keeps
// the "under maintenance" error it got while it was on.
class MaintenanceGate extends ConsumerStatefulWidget {
  final Widget child;
  const MaintenanceGate({super.key, required this.child});

  @override
  ConsumerState<MaintenanceGate> createState() => _MaintenanceGateState();
}

class _MaintenanceGateState extends ConsumerState<MaintenanceGate> {
  final AppStatus _status = AppStatus.instance;
  late bool _maintenance;
  late Map<String, bool> _enabled;

  // sections whose data is kept for the whole app , reloaded when they are back
  void _reload(String feature) {
    switch (feature) {
      case AppFeature.marketplace:
        ref.invalidate(marketplaceProvider);
      case AppFeature.lostFound:
        ref.invalidate(lostFoundProvider);
      case AppFeature.adoption:
        ref.invalidate(adoptionProvider);
    }
  }

  static const List<String> _allFeatures = [
    AppFeature.marketplace,
    AppFeature.bookings,
    AppFeature.lostFound,
    AppFeature.adoption,
    AppFeature.petbot,
    AppFeature.expenses,
  ];

  Map<String, bool> _snapshot() => {
    for (final f in _allFeatures) f: _status.isEnabled(f),
  };

  @override
  void initState() {
    super.initState();
    _maintenance = _status.maintenance;
    _enabled = _snapshot();
    _status.addListener(_onChange);
    // already started in main() , this only covers a missed call
    _status.start();
  }

  @override
  void dispose() {
    _status.removeListener(_onChange);
    super.dispose();
  }

  void _onChange() {
    final now = _snapshot();
    // a section switched back on : drop the error it kept
    for (final f in _allFeatures) {
      if (_enabled[f] == false && now[f] == true) {
        _reload(f);
      }
    }

    if (!_maintenance && _status.maintenance) {
      // close the keyboard of the page behind
      FocusManager.instance.primaryFocus?.unfocus();
    }
    if (_maintenance && !_status.maintenance) {
      for (final f in _allFeatures) {
        _reload(f);
      }
      navKey.currentState?.pushNamedAndRemoveUntil(
        AppRoutesNames.WELCOME,
        (_) => false,
      );
    }

    setState(() {
      _maintenance = _status.maintenance;
      _enabled = now;
    });
  }

  @override
  Widget build(BuildContext context) {
    // a Stack (not a swap) keeps the Navigator alive , navKey keeps working
    return Stack(
      children: [
        widget.child,
        if (_maintenance)
          Positioned.fill(
            child: Material(
              color: AppColors.primaryBackground,
              child: SafeArea(
                child: StatusNotice(
                  showRetry: false,
                  icon: Icons.build_circle_outlined,
                  title: tr.maintenanceTitle,
                  message:
                      _status.maintenanceMessage.isEmpty ||
                          _status.maintenanceMessage ==
                              _defaultMaintenanceMessage
                      ? tr.maintenanceMessage
                      : _status.maintenanceMessage,
                ),
              ),
            ),
          ),
      ],
    );
  }
}

// One section switched off : its page becomes a full page notice ,
// the rest of the app (bottom bar , other sections) still works.
//   embedded : inside another page (exp : a Community segment) , no Scaffold
//   title    : app bar title (a pushed page also gets the back button)
class FeatureGate extends StatelessWidget {
  final String feature;
  final Widget child;
  final String title;
  final bool embedded;

  const FeatureGate({
    super.key,
    required this.feature,
    required this.child,
    this.title = '',
    this.embedded = false,
  });

  @override
  Widget build(BuildContext context) {
    final status = AppStatus.instance;
    return ListenableBuilder(
      listenable: status,
      child: child,
      builder: (context, child) {
        if (status.isEnabled(feature)) return child!;
        final message = status.messageOf(feature);
        final notice = StatusNotice(
          icon: Icons.construction_rounded,
          title: tr.sectionOffTitle,
          message: message.isEmpty ? tr.sectionOffMessage : message,
        );
        if (embedded) return notice;
        return Scaffold(
          backgroundColor: AppColors.primaryBackground,
          appBar: buildAppBar(title: title, bold: true),
          body: notice,
        );
      },
    );
  }
}

// icon + title + message + try again , in the middle of the space it gets
class StatusNotice extends StatelessWidget {
  final IconData icon;
  final String title;
  final String message;
  // false : nothing to press (maintenance) , only pull down to refresh
  final bool showRetry;

  const StatusNotice({
    super.key,
    required this.icon,
    required this.title,
    required this.message,
    this.showRetry = true,
  });

  @override
  Widget build(BuildContext context) {
    final padding = EdgeInsets.symmetric(horizontal: 32.w, vertical: 24.h);
    // pull down to ask the server again : maintenance over / section back -> this page goes away
    return RefreshIndicator(
      onRefresh: AppStatus.instance.refresh,
      color: AppColors.primaryElement,
      child: LayoutBuilder(
        builder: (context, box) => SingleChildScrollView(
          // scrollable even when it all fits , else the pull does nothing
          physics: const AlwaysScrollableScrollPhysics(),
          padding: padding,
          child: ConstrainedBox(
            constraints: BoxConstraints(
              minHeight: box.maxHeight - padding.vertical,
            ),
            child: Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(icon, size: 80.sp, color: AppColors.primaryElement),
                  SizedBox(height: 20.h),
                  Text(
                    title,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 22.sp,
                      fontWeight: FontWeight.w800,
                      color: AppColors.primaryText,
                    ),
                  ),
                  SizedBox(height: 10.h),
                  Text(
                    message,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 15.sp,
                      height: 1.4,
                      color: AppColors.primaryThirdElementText,
                    ),
                  ),
                  if (showRetry) SizedBox(height: 28.h),
                  if (showRetry)
                    FilledButton.icon(
                      onPressed: AppStatus.instance.refresh,
                      icon: const Icon(Icons.refresh),
                      label: Text(tr.tryAgain),
                      style: FilledButton.styleFrom(
                        backgroundColor: AppColors.primaryElement,
                        padding: EdgeInsets.symmetric(
                          horizontal: 24.w,
                          vertical: 12.h,
                        ),
                      ),
                    ),
                  if (!showRetry) SizedBox(height: 28.h),
                  if (!showRetry)
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          Icons.arrow_downward_rounded,
                          size: 16.sp,
                          color: AppColors.primaryThirdElementText,
                        ),
                        SizedBox(width: 6.w),
                        Text(
                          tr.pullDownToRefresh,
                          style: TextStyle(
                            fontSize: 13.sp,
                            color: AppColors.primaryThirdElementText,
                          ),
                        ),
                      ],
                    ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
