import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:smart_pet_care/common/services/http_util.dart';

// What the admin switched off on the admin website (Settings) :
//   maintenance : the whole app , MaintenanceGate covers every page
//   features    : one section , FeatureGate shows a full page notice instead of it
// names of the sections (same as the backend , services/settings.js)
class AppFeature {
  static const String marketplace = 'marketplace';
  // pet sitters + vet clinics / pet hotels + the bookings already made
  static const String bookings = 'bookings';
  static const String lostFound = 'lost_found';
  static const String adoption = 'adoption';
  static const String petbot = 'petbot';
  static const String expenses = 'expenses';
}

class FeatureStatus {
  final bool enabled;
  final String message;
  const FeatureStatus({required this.enabled, required this.message});
}

// one for the whole app , widgets listen with ListenableBuilder
// asked again : every 30 s , when the app comes back to the front ,
// and right away when any request answers 503 (= something was just switched off)
class AppStatus extends ChangeNotifier with WidgetsBindingObserver {
  AppStatus._();
  static final AppStatus instance = AppStatus._();

  bool maintenance = false;
  String maintenanceMessage = '';
  Map<String, FeatureStatus> _features = {};

  Timer? _timer;
  bool _loading = false;
  bool _started = false;

  // unknown (server not reached yet) = available
  bool isEnabled(String feature) => _features[feature]?.enabled ?? true;
  String messageOf(String feature) => _features[feature]?.message ?? '';

  void start() {
    if (_started) return;
    _started = true;
    WidgetsBinding.instance.addObserver(this);
    HttpUtil().dio.interceptors.add(
      InterceptorsWrapper(
        onError: (error, handler) {
          if (error.response?.statusCode == 503) refresh();
          handler.next(error);
        },
      ),
    );
    refresh();
    _timer = Timer.periodic(const Duration(seconds: 30), (_) => refresh());
  }

  // maintenance : the phone's back button / gesture does nothing either
  // (start() runs in main() before the app , so this is asked before the Navigator)
  @override
  Future<bool> didPopRoute() async => maintenance;

  @override
  bool handleStartBackGesture(PredictiveBackEvent backEvent) => maintenance;

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) refresh();
  }

  Future<void> refresh() async {
    if (_loading) return;
    _loading = true;
    try {
      final res = await HttpUtil().get('/app-status');
      final data = res is Map ? res['data'] : null;
      if (data is! Map) return;
      final m = data['maintenance'];
      final newMaintenance = m is Map && m['enabled'] == true;
      final newMessage = m is Map ? (m['message'] ?? '').toString() : '';
      final newFeatures = <String, FeatureStatus>{};
      final f = data['features'];
      if (f is Map) {
        f.forEach((key, value) {
          if (value is Map) {
            newFeatures[key.toString()] = FeatureStatus(
              enabled: value['enabled'] != false,
              message: (value['message'] ?? '').toString(),
            );
          }
        });
      }
      final changed =
          newMaintenance != maintenance ||
          newMessage != maintenanceMessage ||
          _signature(newFeatures) != _signature(_features);
      maintenance = newMaintenance;
      maintenanceMessage = newMessage;
      _features = newFeatures;
      if (changed) notifyListeners();
    } catch (_) {
      // server not reached : keep what we knew , the pages show their own error
    } finally {
      _loading = false;
    }
  }

  static String _signature(Map<String, FeatureStatus> features) {
    final keys = features.keys.toList()..sort();
    return keys
        .map((k) => '$k:${features[k]!.enabled}:${features[k]!.message}')
        .join('|');
  }

  @override
  void dispose() {
    _timer?.cancel();
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }
}
