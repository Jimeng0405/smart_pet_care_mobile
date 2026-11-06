import 'package:flutter/widgets.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:smart_pet_care/common/utils/app_colors.dart';
import 'package:smart_pet_care/common/utils/app_locale.dart';
import 'package:smart_pet_care/common/utils/constants.dart';
import 'package:smart_pet_care/pages/global.dart';
part 'app_settings_notifier.g.dart';

class AppSettingsState {
  // en , zh , ms
  final String language;
  final bool darkMode;

  const AppSettingsState({required this.language, required this.darkMode});
}

// language + dark mode of this phone , MyApp watches it for the locale / theme
// keepAlive : one for the whole app , it is never thrown away
@Riverpod(keepAlive: true)
class AppSettings extends _$AppSettings {
  @override
  AppSettingsState build() {
    // Global.init already loaded the saved values into AppLocale / AppColors
    return AppSettingsState(
      language: AppLocale.code,
      darkMode: AppColors.isDark,
    );
  }

  Future<void> setLanguage(String code) async {
    if (code == state.language) return;
    await Global.storageService.setString(
      AppConstants.STORAGE_LANGUAGE_KEY,
      code,
    );
    AppLocale.set(code);
    state = AppSettingsState(language: code, darkMode: state.darkMode);
    _rebuildAllPages();
  }

  Future<void> setDarkMode(bool darkMode) async {
    if (darkMode == state.darkMode) return;
    await Global.storageService.setBool(
      AppConstants.STORAGE_DARK_MODE_KEY,
      darkMode,
    );
    AppColors.isDark = darkMode;
    state = AppSettingsState(language: state.language, darkMode: darkMode);
    _rebuildAllPages();
  }

  // the pages read `tr` and AppColors directly (not from an InheritedWidget) ,
  // so they don't rebuild by themselves , mark every widget dirty instead
  // (the pages below the current one too , and no state is lost)
  void _rebuildAllPages() {
    void rebuild(Element element) {
      element.markNeedsBuild();
      element.visitChildren(rebuild);
    }

    WidgetsBinding.instance.rootElement?.visitChildren(rebuild);
  }
}
