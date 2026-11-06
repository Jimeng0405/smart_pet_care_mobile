import 'dart:convert';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_timezone/flutter_timezone.dart';
import 'package:smart_pet_care/common/models/entities.dart';
import 'package:smart_pet_care/common/routes/app_routes_names.dart';
import 'package:smart_pet_care/common/services/push_notifications.dart';
import 'package:smart_pet_care/common/utils/date_format.dart';
import 'package:smart_pet_care/common/utils/reminder_format.dart';
import 'package:smart_pet_care/common/widgets/popup_messages.dart';
import 'package:smart_pet_care/main.dart';
import 'package:smart_pet_care/pages/global.dart';
import 'package:smart_pet_care/pages/reminders/repo/reminders_repo.dart';
import 'package:timezone/data/latest_all.dart' as tz_data;
import 'package:timezone/timezone.dart' as tz;
import 'package:smart_pet_care/common/utils/app_locale.dart';

// Local notifications for reminders.
// The next 14 days of occurrences are scheduled on the phone itself ,
// so they still fire at the right time when the phone is offline.
// Call sync() after anything changes (add , edit , delete , done).
class ReminderNotifications {
  static final FlutterLocalNotificationsPlugin _plugin =
      FlutterLocalNotificationsPlugin();

  static const String _channelId = "reminders";
  // booking pushes (also set as channelId by the server for background pushes)
  static const String _bookingChannelId = "bookings";
  static const String _categoryId = "reminder";
  static const String _actionDone = "done";

  // how far ahead to schedule , and at most how many
  // (iOS only keeps 64 pending notifications)
  static const int _scheduleDays = 14;
  static const int _maxScheduled = 50;

  static bool _ready = false;
  // the notification that opened the app , handled once the first page is shown
  static NotificationResponse? _launchResponse;
  static Future<void>? _syncing;
  static bool _syncAgain = false;

  // bumped when a notification button changed a reminder , so open pages can reload
  static final ValueNotifier<int> changes = ValueNotifier(0);

  static Future<void> init() async {
    try {
      tz_data.initializeTimeZones();
      try {
        final timezone = await FlutterTimezone.getLocalTimezone();
        tz.setLocalLocation(tz.getLocation(timezone.identifier));
      } catch (e) {
        // the exact instant is still right without it , only the zone name is missing
        debugPrint("Local timezone error: $e");
      }

      final settings = InitializationSettings(
        android: const AndroidInitializationSettings("@mipmap/ic_launcher"),
        iOS: DarwinInitializationSettings(
          // the permission dialog asks for it (see permission_dialog.dart)
          requestAlertPermission: false,
          requestBadgePermission: false,
          requestSoundPermission: false,
          notificationCategories: [
            DarwinNotificationCategory(
              _categoryId,
              actions: [
                DarwinNotificationAction.plain(
                  _actionDone,
                  tr.done,
                  options: {DarwinNotificationActionOption.foreground},
                ),
              ],
            ),
          ],
        ),
      );
      await _plugin.initialize(
        settings: settings,
        onDidReceiveNotificationResponse: _onResponse,
      );

      // Android shows background pushes in this channel , it must exist before the first one
      await _plugin
          .resolvePlatformSpecificImplementation<
            AndroidFlutterLocalNotificationsPlugin
          >()
          ?.createNotificationChannel(
            const AndroidNotificationChannel(
              _bookingChannelId,
              "Bookings",
              description: "Sitter requests, booking updates and chat messages",
              importance: Importance.high,
            ),
          );

      final launch = await _plugin.getNotificationAppLaunchDetails();
      if (launch?.didNotificationLaunchApp ?? false) {
        _launchResponse = launch!.notificationResponse;
      }
      _ready = true;
    } catch (e) {
      debugPrint("Reminder notifications init error: $e");
    }
  }

  // call when the first signed in page is shown
  static void handleLaunch() {
    final response = _launchResponse;
    _launchResponse = null;
    if (response != null) _onResponse(response);
  }

  // schedule the next 14 days again , one sync at a time
  static Future<void> sync() async {
    if (!_ready) return;
    if (_syncing != null) {
      // something changed while syncing , run once more afterwards
      _syncAgain = true;
      return _syncing;
    }
    _syncing = _sync();
    try {
      await _syncing;
    } finally {
      _syncing = null;
    }
    if (_syncAgain) {
      _syncAgain = false;
      await sync();
    }
  }

  static Future<void> _sync() async {
    if (FirebaseAuth.instance.currentUser == null) return;

    // turned off in settings (all notifications or only reminders) : nothing may ring
    if (!_allowedInSettings()) {
      try {
        await _cancelReminders();
      } catch (e) {
        debugPrint("Reminder notifications cancel error: $e");
      }
      return;
    }

    DateTime today = dateOnly(DateTime.now());
    List<TaskItem> occurrences;
    try {
      final result = await RemindersRepo.getOccurrences(
        from: today,
        to: today.add(const Duration(days: _scheduleDays - 1)),
      );
      if (result.code != 200 || result.data == null) return;
      occurrences = result.data!;
    } catch (e) {
      // offline : keep what is already scheduled
      debugPrint("Reminder notifications sync skipped: $e");
      return;
    }

    try {
      // drop the old schedule (also old snoozes , snooze was removed)
      await _cancelReminders();

      AndroidScheduleMode mode = await _scheduleMode();
      DateTime now = DateTime.now();
      var upcoming = occurrences
          .where((t) => !t.isClosed && (t.dueAtLocal?.isAfter(now) ?? false))
          .take(_maxScheduled);
      for (var task in upcoming) {
        await _schedule(task, task.dueAtLocal!, mode);
      }
    } catch (e) {
      debugPrint("Reminder notifications sync error: $e");
    }
  }

  // the reminder notifications only (they carry a payload)
  static Future<void> _cancelReminders() async {
    for (var pending in await _plugin.pendingNotificationRequests()) {
      if (_decode(pending.payload) == null) continue;
      await _plugin.cancel(id: pending.id);
    }
  }

  // the saved profile has the settings , so it also works offline
  static bool _allowedInSettings() {
    if (!Global.storageService.isLoggedIn()) return false;
    return Global.storageService
        .getUserProfile()
        .notification_settings
        .remindersOn;
  }

  // a push that came while the app is open (Android doesn't show those by itself)
  // payload : the push data , tapping it opens the booking
  static Future<void> showBooking({
    required String title,
    required String body,
    required Map<String, dynamic> payload,
  }) async {
    if (!_ready) return;
    try {
      await _plugin.show(
        id: _notificationId("booking-${DateTime.now().microsecondsSinceEpoch}"),
        title: title,
        body: body,
        notificationDetails: const NotificationDetails(
          android: AndroidNotificationDetails(
            _bookingChannelId,
            "Bookings",
            channelDescription:
                "Sitter requests, booking updates and chat messages",
            importance: Importance.high,
            priority: Priority.high,
          ),
          iOS: DarwinNotificationDetails(),
        ),
        payload: jsonEncode(payload),
      );
    } catch (e) {
      debugPrint("Show booking notification error: $e");
    }
  }

  // logout : the next user must not get these
  static Future<void> cancelAll() async {
    if (!_ready) return;
    try {
      await _plugin.cancelAll();
    } catch (e) {
      debugPrint("Cancel notifications error: $e");
    }
  }

  static Future<void> _schedule(
    TaskItem task,
    DateTime when,
    AndroidScheduleMode mode,
  ) async {
    String key = _key(task);
    String? detail = reminderDetail(
      type: task.type,
      portion: task.portion,
      dose: task.dose,
      notes: task.notes,
    );

    await _plugin.zonedSchedule(
      id: _notificationId(key),
      scheduledDate: tz.TZDateTime.from(when, tz.local),
      notificationDetails: _details(),
      androidScheduleMode: mode,
      title: task.title ?? reminderType(task.type).label,
      // exp : Milo · 1 cup dry food
      body: [task.pet_name, detail].whereType<String>().join(" · "),
      payload: jsonEncode({
        "key": key,
        "reminder_id": task.reminder_id,
        "scheduled_for": task.logScheduledFor,
        "due_at": task.due_at,
        "title": task.title,
        "type": task.type,
        "pet_name": task.pet_name,
        "portion": task.portion,
        "dose": task.dose,
        "notes": task.notes,
      }),
    );
  }

  static NotificationDetails _details() {
    return NotificationDetails(
      android: AndroidNotificationDetails(
        _channelId,
        tr.notifReminders,
        channelDescription: tr.notifRemindersDesc,
        importance: Importance.high,
        priority: Priority.high,
        category: AndroidNotificationCategory.reminder,
        // showsUserInterface : open the app so the button can reach the server
        actions: [
          AndroidNotificationAction(
            _actionDone,
            tr.done,
            showsUserInterface: true,
          ),
        ],
      ),
      iOS: DarwinNotificationDetails(categoryIdentifier: _categoryId),
    );
  }

  // exact time when Android allows it , otherwise a few minutes late is still fine
  static Future<AndroidScheduleMode> _scheduleMode() async {
    final android = _plugin
        .resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin
        >();
    bool exact = await android?.canScheduleExactNotifications() ?? true;
    return exact
        ? AndroidScheduleMode.exactAllowWhileIdle
        : AndroidScheduleMode.inexactAllowWhileIdle;
  }

  // tapped the notification or one of its buttons
  static Future<void> _onResponse(NotificationResponse response) async {
    Map<String, dynamic>? payload = _decode(response.payload);
    if (payload == null) return;
    // a booking push shown by showBooking
    if (payload["booking_id"] != null) {
      PushNotifications.openFromData(payload);
      return;
    }
    TaskItem task = TaskItem(
      reminder_id: payload["reminder_id"],
      scheduled_for: payload["scheduled_for"],
      due_at: payload["due_at"],
      title: payload["title"],
      type: payload["type"],
      pet_name: payload["pet_name"],
      portion: payload["portion"],
      dose: payload["dose"],
      notes: payload["notes"],
    );

    switch (response.actionId) {
      case _actionDone:
        try {
          await RemindersRepo.logOccurrence(task, "done");
          toastInfo(
            msg: tr.reminderMarkedDone(task.title ?? tr.reminderFallback),
          );
          changes.value++;
          sync();
        } catch (e) {
          toastInfo(msg: tr.couldNotUpdateReminder);
        }
        break;
      default:
        navKey.currentState?.pushNamed(AppRoutesNames.REMINDERS);
    }
  }

  static String _key(TaskItem task) =>
      "${task.reminder_id}-${task.logScheduledFor}";

  static Map<String, dynamic>? _decode(String? payload) {
    if (payload == null || payload.isEmpty) return null;
    try {
      return jsonDecode(payload) as Map<String, dynamic>;
    } catch (e) {
      return null;
    }
  }

  // String.hashCode changes between app runs , so use FNV-1a for an id that stays the same
  static int _notificationId(String key) {
    int hash = 0x811c9dc5;
    for (int unit in utf8.encode(key)) {
      hash ^= unit;
      hash = (hash * 0x01000193) & 0xffffffff;
    }
    // notification ids are 32 bit signed ints
    return hash & 0x7fffffff;
  }
}
