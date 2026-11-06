import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:smart_pet_care/common/services/session.dart';
import 'package:smart_pet_care/common/utils/app_locale.dart';
import 'package:smart_pet_care/main.dart';
import 'package:smart_pet_care/pages/profile/provider/profile_notifier.dart';
import 'package:smart_pet_care/pages/profile/view/widgets/profile_widgets.dart';

class ProfileController {
  ProfileController();

  Future<void> init(WidgetRef ref) async {
    await ref.read(profileProvider.notifier).refresh();
  }

  // edit profile & settings change profileProvider themselves , the tab follows
  // 7.2 - 7.6 are placeholders for now (see routes.dart)
  void goTo(String route) {
    navKey.currentState?.pushNamed(route);
  }

  Future<void> logout() async {
    final context = navKey.currentContext;
    if (context == null) return;
    bool confirmed = await showConfirmDialog(
      context,
      title: tr.logoutConfirm,
      confirmText: tr.logout,
      destructive: true,
    );
    if (confirmed) await Session.logout();
  }
}
