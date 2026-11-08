import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:smart_pet_care/common/models/entities.dart';
import 'package:smart_pet_care/common/services/notification_service.dart';
part 'notifications_provider.g.dart';

// my notifications , newest first , live (Notifications page + the badge on the Home bell)
// keyed by uid , so another account on this phone never sees the old ones
@riverpod
Stream<List<AppNotification>> myNotifications(Ref ref, String uid) =>
    NotificationService.watchMine(uid);

int unreadNotificationCount(List<AppNotification>? list) =>
    list?.where((n) => !n.read).length ?? 0;
