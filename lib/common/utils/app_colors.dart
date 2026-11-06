import 'dart:ui';

// Every color has a light and a dark value , isDark picks one.
// They are getters (not const) so the whole app follows the dark mode switch
// (AppSettings sets isDark and rebuilds every page , see app_settings_notifier.dart).
// Because they are not const : a widget / default parameter that uses them can't be const.
class AppColors {
  static bool isDark = false;

  static Color _pick(Color light, Color dark) => isDark ? dark : light;

  /// 主背景 白色 (cards , app bar , dialogs)
  static Color get primaryBackground => _pick(
    const Color.fromARGB(255, 255, 255, 255),
    const Color.fromARGB(255, 30, 31, 36),
  );

  /// 主背景 灰色 (page background)
  static Color get primarySecondaryBackground => _pick(
    const Color.fromARGB(255, 247, 247, 249),
    const Color.fromARGB(255, 18, 19, 23),
  );

  /// 主控件-背景
  static Color get primaryElement => _pick(
    const Color.fromARGB(255, 61, 61, 216),
    const Color.fromARGB(255, 108, 108, 245),
  );

  /// 主文本 黑
  static Color get primaryText => _pick(
    const Color.fromARGB(255, 0, 0, 0),
    const Color.fromARGB(255, 236, 236, 240),
  );
  // 视频通话背景
  static const Color primary_bg = Color.fromARGB(210, 32, 47, 62);

  /// 主控件-文本 白色 (text on primaryElement , the same in both modes)
  static const Color primaryElementText = Color.fromARGB(255, 255, 255, 255);
  // 主控件-文本 灰色
  static Color get primarySecondaryElementText => _pick(
    const Color.fromARGB(255, 102, 102, 102),
    const Color.fromARGB(255, 160, 160, 168),
  );
  // 主控件-文本 Three灰色
  static Color get primaryThirdElementText => _pick(
    const Color.fromARGB(255, 170, 170, 170),
    const Color.fromARGB(255, 122, 122, 130),
  );

  // borders , dividers
  static Color get primaryFourthElementText => _pick(
    const Color.fromARGB(255, 204, 204, 204),
    const Color.fromARGB(255, 58, 59, 66),
  );
  //状态
  static const Color primaryElementStatus = Color.fromARGB(255, 88, 174, 127);

  static const Color primaryElementBg = Color.fromARGB(255, 238, 121, 99);

  // overdue tasks , errors
  static Color get primaryElementError => _pick(
    const Color.fromARGB(255, 229, 57, 53),
    const Color.fromARGB(255, 239, 83, 80),
  );
}
