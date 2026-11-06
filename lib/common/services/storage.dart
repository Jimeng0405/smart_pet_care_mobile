import 'dart:convert';

import 'package:smart_pet_care/common/models/user.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:smart_pet_care/common/utils/constants.dart';

class StorageService {
  // SharedPreferences is like small local storage on the user's phone.
  late final SharedPreferences _pref;

  Future<StorageService> init() async {
    _pref = await SharedPreferences.getInstance();
    return this;
  }

  Future<bool> setString(String key, String value) async {
    return await _pref.setString(key, value);
  }

  Future<bool> setBool(String key, bool value) async {
    return await _pref.setBool(key, value);
  }

  Future<bool> remove(String key) async {
    return await _pref.remove(key);
  }

  bool getDeviceOpenFirst() {
    return _pref.getBool(AppConstants.STORAGE_DEVICE_OPEN_FIRST_KEY) ?? false;
  }

  bool getPermissionAsked() {
    return _pref.getBool(AppConstants.STORAGE_PERMISSION_ASKED_KEY) ?? false;
  }

  // null on the first launch
  String? getLanguage() {
    return _pref.getString(AppConstants.STORAGE_LANGUAGE_KEY);
  }

  bool getDarkMode() {
    return _pref.getBool(AppConstants.STORAGE_DARK_MODE_KEY) ?? false;
  }

  bool isLoggedIn() {
    return _pref.getString(AppConstants.STORAGE_USER_PROFILE_KEY) != null
        ? true
        : false;
  }

  String getString(String key) {
    return _pref.getString(key) ?? "";
  }

  UserProfile getUserProfile() {
    var profile = _pref.getString(AppConstants.STORAGE_USER_PROFILE_KEY ?? '');
    var profileJson = jsonDecode(profile!);
    var userProfile = UserProfile.fromJson(profileJson);
    return userProfile;
  }

  // after GET / PUT /me , so the next app start shows the new name / photo / settings
  Future<bool> saveUserProfile(UserProfile profile) async {
    return await _pref.setString(
      AppConstants.STORAGE_USER_PROFILE_KEY,
      jsonEncode(profile.toJson()),
    );
  }

  String getUserToken() {
    return _pref.getString(AppConstants.STORAGE_USER_PROFILE_TOKEN) ?? "";
  }
}
