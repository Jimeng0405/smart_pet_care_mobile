import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:smart_pet_care/common/app_settings/app_settings_notifier.dart';
import 'package:smart_pet_care/common/global_loader/global_loader.dart';
import 'package:smart_pet_care/common/models/entities.dart';
import 'package:smart_pet_care/common/utils/app_colors.dart';
import 'package:smart_pet_care/common/utils/app_locale.dart';
import 'package:smart_pet_care/common/widgets/app_bar.dart';
import 'package:smart_pet_care/pages/profile/provider/profile_notifier.dart';
import 'package:smart_pet_care/pages/profile/view/widgets/profile_widgets.dart';
import 'package:smart_pet_care/pages/settings/controller/settings_controller.dart';

// notifications , dark mode , language , password , delete account
class Settings extends ConsumerStatefulWidget {
  const Settings({super.key});

  @override
  ConsumerState<Settings> createState() => _SettingsState();
}

class _SettingsState extends ConsumerState<Settings> {
  late SettingsController _controller;

  @override
  void initState() {
    _controller = SettingsController();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final user = ref.watch(profileProvider).user;
    final appSettings = ref.watch(appSettingsProvider);
    final loader = ref.watch(appLoaderProvider);
    final notifications = user.notification_settings;

    Widget notificationSwitch(
      String key,
      IconData icon,
      String title,
      String subtitle,
    ) {
      return switchTile(
        icon: icon,
        title: title,
        subtitle: subtitle,
        value: notifications.valueOf(key),
        // the master switch off mutes all of them
        enabled: notifications.enabled,
        onChanged: (value) => _controller.setNotification(ref, key, value),
      );
    }

    return Scaffold(
      backgroundColor: AppColors.primarySecondaryBackground,
      appBar: buildAppBar(title: tr.settings),
      body: SafeArea(
        child: Stack(
          children: [
            ListView(
              padding: EdgeInsets.only(bottom: 32.h),
              children: [
                menuSection(
                  title: tr.notifications,
                  children: [
                    switchTile(
                      icon: Icons.notifications_outlined,
                      title: tr.allowNotifications,
                      subtitle: tr.allowNotificationsDesc,
                      value: notifications.enabled,
                      onChanged: (value) =>
                          _controller.setNotification(ref, "enabled", value),
                    ),
                    notificationSwitch(
                      "reminders",
                      Icons.alarm,
                      tr.notifReminders,
                      tr.notifRemindersDesc,
                    ),
                    notificationSwitch(
                      "chat",
                      Icons.chat_bubble_outline,
                      tr.notifChat,
                      tr.notifChatDesc,
                    ),
                  ],
                ),
                menuSection(
                  title: tr.appearance,
                  children: [
                    switchTile(
                      icon: Icons.dark_mode_outlined,
                      title: tr.darkMode,
                      value: appSettings.darkMode,
                      onChanged: (value) => _controller.setDarkMode(ref, value),
                    ),
                    menuTile(
                      icon: Icons.language,
                      title: tr.language,
                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            AppLocale.languages[appSettings.language] ?? "",
                            style: TextStyle(
                              fontSize: 14.sp,
                              color: AppColors.primarySecondaryElementText,
                            ),
                          ),
                          Icon(
                            Icons.chevron_right,
                            color: AppColors.primaryThirdElementText,
                          ),
                        ],
                      ),
                      onTap: () => _controller.chooseLanguage(ref),
                    ),
                  ],
                ),
                menuSection(
                  title: tr.sectionAccount,
                  children: [
                    // only email & password accounts have a password
                    if (user.type == UserProfile.typeEmail)
                      menuTile(
                        icon: Icons.lock_outline,
                        title: tr.changePassword,
                        onTap: _controller.goToChangePassword,
                      ),
                    menuTile(
                      icon: Icons.delete_forever_outlined,
                      title: tr.deleteAccount,
                      subtitle: tr.deleteAccountDesc,
                      color: AppColors.primaryElementError,
                      onTap: loader
                          ? null
                          : () => _controller.deleteAccount(ref),
                    ),
                  ],
                ),
              ],
            ),
            if (loader)
              Positioned.fill(
                child: ColoredBox(
                  color: AppColors.primaryBackground.withValues(alpha: 0.4),
                  child: Center(
                    child: CircularProgressIndicator(
                      color: AppColors.primaryElement,
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
