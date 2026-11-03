import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:smart_pet_care/common/services/reminder_notifications.dart';
import 'package:smart_pet_care/common/services/storage.dart';

class Global {
  static late StorageService storageService;

  static Future init() async {
    WidgetsFlutterBinding.ensureInitialized();
    await Firebase.initializeApp();
    // first event = the saved firebase session restored from the phone (or null)
    // so currentUser is ready before the first route is built
    await FirebaseAuth.instance.authStateChanges().first;
    storageService = await StorageService().init();
    // local reminder notifications (they work offline)
    await ReminderNotifications.init();
  }
}
