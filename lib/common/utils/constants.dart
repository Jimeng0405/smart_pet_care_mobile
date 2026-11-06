import 'dart:io';

class AppConstants {
  // the computer running the backend , as seen from a real phone on the same wifi
  // 127.0.0.1 on a real phone is the phone itself , so it needs the computer's wifi ip
  // find it on the mac with : ipconfig getifaddr en0 (it can change when the wifi changes)
  static const String DEV_COMPUTER_IP = '172.18.106.189';

  // optional override , exp : flutter run --dart-define=SERVER_URL=http://10.0.0.5:8000/
  static const String _SERVER_URL = String.fromEnvironment('SERVER_URL');

  // ios simulator reaches the computer at 127.0.0.1 , android emulator at 10.0.2.2
  // a real iphone uses DEV_COMPUTER_IP
  // (a real android phone : pass SERVER_URL , the emulator can't be told apart without a plugin)
  static String get SERVER_API_URI {
    if (_SERVER_URL.isNotEmpty) {
      return _SERVER_URL.endsWith('/') ? _SERVER_URL : '$_SERVER_URL/';
    }
    if (Platform.isAndroid) return 'http://10.0.2.2:8000/';
    // the simulator app runs from the mac's CoreSimulator folder , a real iphone never does
    // (Platform.environment does not reliably show SIMULATOR_DEVICE_NAME to the app)
    bool isSimulator =
        Platform.resolvedExecutable.contains('CoreSimulator') ||
        Platform.environment.containsKey('SIMULATOR_DEVICE_NAME');
    return isSimulator
        ? 'http://127.0.0.1:8000/'
        : 'http://$DEV_COMPUTER_IP:8000/';
  }

  // photos uploaded to the backend are saved as 'uploads/listings/x.jpg' ,
  // put this phone's server address in front , full urls stay as they are
  static String fileUrl(String path) {
    if (path.startsWith('http://') || path.startsWith('https://')) return path;
    return '$SERVER_API_URI${path.startsWith('/') ? path.substring(1) : path}';
  }

  static const String STORAGE_USER_PROFILE_TOKEN = 'user_profile';
  static const String STORAGE_USER_PROFILE_KEY = 'user_token';
  static const String STORAGE_DEVICE_OPEN_FIRST_KEY = 'first_time';
  static const String STORAGE_PERMISSION_ASKED_KEY = 'permission_asked';
  // en / zh / ms , saved on the phone so the language is right before signing in
  static const String STORAGE_LANGUAGE_KEY = 'language';
  static const String STORAGE_DARK_MODE_KEY = 'dark_mode';

  // OAuth client IDs from the Firebase project (google-services.json)
  // web client : Android needs it to get an idToken that Firebase accepts
  static const String GOOGLE_SERVER_CLIENT_ID =
      '117802678719-eeriq7iahl1on7hbhos44teu0pbpgtlb.apps.googleusercontent.com';
  // iOS client : GoogleService-Info.plist has no CLIENT_ID, so pass it here
  static const String GOOGLE_IOS_CLIENT_ID =
      '117802678719-686138uopnn4ceu4ca58b2ko7f64ia42.apps.googleusercontent.com';
}
