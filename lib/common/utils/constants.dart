import 'dart:io';

class AppConstants {
  // android emulator reaches the computer at 10.0.2.2 , ios simulator at 127.0.0.1
  // real phone : use the computer's wifi ip , exp : http://192.168.1.10:8000/
  static String get SERVER_API_URI =>
      Platform.isAndroid ? 'http://10.0.2.2:8000/' : 'http://127.0.0.1:8000/';
  static const String STORAGE_USER_PROFILE_TOKEN = 'user_profile';
  static const String STORAGE_USER_PROFILE_KEY = 'user_token';
  static const String STORAGE_DEVICE_OPEN_FIRST_KEY = 'first_time';
  static const String STORAGE_PERMISSION_ASKED_KEY = 'permission_asked';

  // OAuth client IDs from the Firebase project (google-services.json)
  // web client : Android needs it to get an idToken that Firebase accepts
  static const String GOOGLE_SERVER_CLIENT_ID =
      '117802678719-eeriq7iahl1on7hbhos44teu0pbpgtlb.apps.googleusercontent.com';
  // iOS client : GoogleService-Info.plist has no CLIENT_ID, so pass it here
  static const String GOOGLE_IOS_CLIENT_ID =
      '117802678719-686138uopnn4ceu4ca58b2ko7f64ia42.apps.googleusercontent.com';
}
