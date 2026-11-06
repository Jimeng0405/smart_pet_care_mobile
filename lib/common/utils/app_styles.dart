import 'package:flutter/material.dart';
import 'package:smart_pet_care/common/utils/app_colors.dart';

class AppTheme {
  // built from AppColors , so call it after AppColors.isDark is set
  static ThemeData themeData() {
    Brightness brightness = AppColors.isDark
        ? Brightness.dark
        : Brightness.light;
    return ThemeData(
      brightness: brightness,
      colorScheme: ColorScheme.fromSeed(
        seedColor: AppColors.primaryElement,
        brightness: brightness,
        primary: AppColors.primaryElement,
        surface: AppColors.primaryBackground,
        onSurface: AppColors.primaryText,
        error: AppColors.primaryElementError,
      ),
      scaffoldBackgroundColor: AppColors.primarySecondaryBackground,
      appBarTheme: AppBarTheme(
        elevation: 0,
        centerTitle: true,
        backgroundColor: AppColors.primaryBackground,
        foregroundColor: AppColors.primaryText,
      ),
      dialogTheme: DialogThemeData(
        backgroundColor: AppColors.primaryBackground,
      ),
      bottomSheetTheme: BottomSheetThemeData(
        backgroundColor: AppColors.primaryBackground,
      ),
      dividerColor: AppColors.primaryFourthElementText,
    );
  }
}
