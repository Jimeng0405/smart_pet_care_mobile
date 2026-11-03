import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:smart_pet_care/common/models/entities.dart';
import 'package:smart_pet_care/common/routes/app_routes_names.dart';
import 'package:smart_pet_care/common/widgets/popup_messages.dart';
import 'package:smart_pet_care/main.dart';
import 'package:smart_pet_care/pages/home/provider/home_notifier.dart';

class HomeController {
  HomeController();

  Future<void> init(WidgetRef ref) async {
    await ref.read(homeProvider.notifier).loadAll();
  }

  // pull to refresh
  Future<void> refresh(WidgetRef ref) async {
    await ref.read(homeProvider.notifier).loadAll();
  }

  void selectPet(WidgetRef ref, int petId) {
    ref.read(homeProvider.notifier).selectPet(petId);
  }

  Future<void> toggleTask(WidgetRef ref, TaskItem task) async {
    bool ok = await ref.read(homeProvider.notifier).toggleTask(task);
    if (!ok) {
      toastInfo(msg: "Could not update the task. Please try again");
    }
  }

  // quick actions , these pages are placeholders for now (see routes.dart)
  void goToAddPet() {
    navKey.currentState?.pushNamed(AppRoutesNames.ADD_PET);
  }

  void goToAddReminder() {
    navKey.currentState?.pushNamed(AppRoutesNames.ADD_REMINDER);
  }

  void goToChat() {
    navKey.currentState?.pushNamed(AppRoutesNames.CHAT);
  }

  void goToNotifications() {
    navKey.currentState?.pushNamed(AppRoutesNames.NOTIFICATIONS);
  }
}
