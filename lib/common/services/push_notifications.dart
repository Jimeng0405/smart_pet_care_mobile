import 'package:smart_pet_care/common/utils/app_locale.dart';

import 'dart:async';
import 'dart:io';

import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
import 'package:smart_pet_care/common/routes/app_routes_names.dart';
import 'package:smart_pet_care/common/services/http_util.dart';
import 'package:smart_pet_care/common/services/reminder_notifications.dart';
import 'package:smart_pet_care/main.dart';

// Push notifications (FCM) : booking changes , new messages in Messages ...
// The server sends them (see the backend utils/push.js) to the tokens saved with POST /devices.
// start() after signing in , stop() before signing out.
class PushNotifications {
  static bool _started = false;
  static final List<StreamSubscription> _subscriptions = [];

  // bumped for every booking push , so open booking pages reload
  static final ValueNotifier<int> bookingChanges = ValueNotifier(0);

  // the Messages chat open right now , its messages don't need a notification
  static String? openChatId;

  static Future<void> start() async {
    if (_started) return;
    _started = true;
    try {
      var messaging = FirebaseMessaging.instance;
      // iOS : show pushes while the app is open too
      await messaging.setForegroundNotificationPresentationOptions(
        alert: true,
        badge: true,
        sound: true,
      );

      _subscriptions.add(messaging.onTokenRefresh.listen(_saveToken));
      _subscriptions.add(FirebaseMessaging.onMessage.listen(_onForeground));
      // tapped a push while the app was in the background
      _subscriptions.add(
        FirebaseMessaging.onMessageOpenedApp.listen(
          (m) => openFromData(m.data),
        ),
      );
      // tapped a push while the app was closed
      var initial = await messaging.getInitialMessage();
      if (initial != null) openFromData(initial.data);

      // iOS simulator / no APNs key : no token , the rest of the app still works
      if (!await _hasApnsToken()) return;
      var token = await messaging.getToken();
      if (token != null) await _saveToken(token);
    } catch (e) {
      debugPrint("Push notifications start error: $e");
    }
  }

  // signing out : this phone must not get the next user's pushes
  static Future<void> stop() async {
    for (var s in _subscriptions) {
      await s.cancel();
    }
    _subscriptions.clear();
    _started = false;
    try {
      if (!await _hasApnsToken()) return;
      var token = await FirebaseMessaging.instance.getToken();
      if (token != null) {
        await HttpUtil().delete('devices', data: {"token": token});
      }
      await FirebaseMessaging.instance.deleteToken();
    } catch (e) {
      debugPrint("Push notifications stop error: $e");
    }
  }

  // iOS : getToken() throws "apns-token-not-set" until Apple has given the phone its push token
  // it can take a moment after launch , so wait a little ; the simulator often never gets one
  // Android has no APNs , always true
  static Future<bool> _hasApnsToken() async {
    if (!Platform.isIOS) return true;
    for (int i = 0; i < 3; i++) {
      if (await FirebaseMessaging.instance.getAPNSToken() != null) return true;
      await Future.delayed(const Duration(seconds: 2));
    }
    debugPrint(
      "Push notifications off : no APNs token (normal on the simulator)",
    );
    return false;
  }

  static Future<void> _saveToken(String token) async {
    try {
      await HttpUtil().post(
        'devices',
        data: {"token": token, "platform": Platform.isIOS ? "ios" : "android"},
      );
    } catch (e) {
      debugPrint("Save push token error: $e");
    }
  }

  static void _onForeground(RemoteMessage message) {
    bookingChanges.value++;
    var data = message.data;
    bool isOpenChat =
        data["type"] == "message" && data["chat_id"] == openChatId;
    // iOS already shows it (presentation options above)
    if (isOpenChat || !Platform.isAndroid || message.notification == null) {
      return;
    }
    ReminderNotifications.showBooking(
      title: message.notification!.title ?? tr.bookingUpdate,
      body: message.notification!.body ?? "",
      payload: Map<String, dynamic>.from(data),
    );
  }

  // open the booking (or the adoption listing) of a push
  static void openFromData(Map<String, dynamic> data) {
    // a new message : open that chat (unless it is already open)
    var chatId = data["chat_id"];
    if (data["type"] == "message" && chatId is String) {
      if (chatId != openChatId) {
        navKey.currentState?.pushNamed(
          AppRoutesNames.CHAT_ROOM,
          arguments: chatId,
        );
      }
      return;
    }
    // an adoption : someone applied to adopt my animal / I was approved
    int? animalId = int.tryParse("${data["animal_id"]}");
    if (animalId != null) {
      navKey.currentState?.pushNamed(
        AppRoutesNames.ADOPTION_DETAIL,
        arguments: animalId,
      );
      return;
    }
    int? id = int.tryParse("${data["booking_id"]}");
    if (id == null) return;
    bookingChanges.value++;
    navKey.currentState?.pushNamed(
      AppRoutesNames.BOOKING_DETAIL,
      arguments: id,
    );
  }
}
