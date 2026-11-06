import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:smart_pet_care/common/services/reminder_notifications.dart';
import 'package:smart_pet_care/common/services/storage.dart';
import 'package:smart_pet_care/common/utils/app_colors.dart';
import 'package:smart_pet_care/common/utils/app_locale.dart';

class Global {
  static late StorageService storageService;

  static Future init() async {
    WidgetsFlutterBinding.ensureInitialized();
    await Firebase.initializeApp();
    // first event = the saved firebase session restored from the phone (or null)
    // so currentUser is ready before the first route is built
    await FirebaseAuth.instance.authStateChanges().first;
    storageService = await StorageService().init();
    // language + dark mode before the first page is built
    AppLocale.set(storageService.getLanguage() ?? AppLocale.deviceLanguage());
    AppColors.isDark = storageService.getDarkMode();
    // month / weekday names of every language for DateFormat (see date_format.dart)
    await initializeDateFormatting();
    // local reminder notifications (they work offline)
    await ReminderNotifications.init();
  }
}
