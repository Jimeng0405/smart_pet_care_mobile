import 'package:flutter/foundation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:smart_pet_care/common/models/entities.dart';
import 'package:smart_pet_care/pages/global.dart';
import 'package:smart_pet_care/pages/profile/provider/profile_state.dart';
import 'package:smart_pet_care/pages/profile/repo/profile_repo.dart';
part 'profile_notifier.g.dart';

// the signed in user , shared by the profile tab , edit profile and settings
// (they are pushed on top of the profile tab , so it stays alive while they are open)
@riverpod
class ProfileNotifier extends _$ProfileNotifier {
  @override
  ProfileState build() {
    return ProfileState(user: Global.storageService.getUserProfile());
  }

  // GET /me , a failure keeps the saved profile on screen
  Future<void> refresh() async {
    state = state.copyWith(isRefreshing: true);
    try {
      final result = await ProfileRepo.getMe();
      if (!ref.mounted) return;
      if (result.code != 200 || result.data == null) {
        throw Exception(result.msg);
      }
      await _save(result.data!);
    } catch (e) {
      if (kDebugMode) {
        print("Load profile failed: $e");
      }
    } finally {
      if (ref.mounted) state = state.copyWith(isRefreshing: false);
    }
  }

  // PUT /me , throws so the page can show the server's message
  Future<void> update(Map<String, dynamic> changes) async {
    final result = await ProfileRepo.updateMe(changes);
    if (result.code != 200 || result.data == null) {
      throw Exception(result.msg);
    }
    await _save(result.data!);
  }

  // a switch moves right away , it goes back if the server fails
  // returns false when it failed so the page can show a toast
  Future<bool> setNotification(String key, bool value) async {
    UserProfile old = state.user;
    _setUser(
      UserProfile.fromJson({
        ...old.toJson(),
        "notification_settings": old.notification_settings
            .copyWithKey(key, value)
            .toJson(),
      }),
    );
    try {
      await update({
        "notification_settings": {key: value},
      });
      return true;
    } catch (e) {
      if (kDebugMode) {
        print("Save notification setting failed: $e");
      }
      if (ref.mounted) await _save(old);
      return false;
    }
  }

  // the server's answer has no token fields , keep the ones from the sign in
  Future<void> _save(UserProfile user) async {
    user.access_token ??= state.user.access_token;
    user.token ??= state.user.token;
    await Global.storageService.saveUserProfile(user);
    _setUser(user);
  }

  void _setUser(UserProfile user) {
    if (ref.mounted) state = state.copyWith(user: user);
  }
}
