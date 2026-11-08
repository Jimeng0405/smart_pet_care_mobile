import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:smart_pet_care/pages/messages/provider/messages_provider.dart';
import 'package:smart_pet_care/pages/notifications/provider/notifications_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:smart_pet_care/common/services/reminder_notifications.dart';
import 'package:smart_pet_care/common/utils/app_colors.dart';
import 'package:smart_pet_care/common/widgets/button_widgets.dart';
import 'package:smart_pet_care/common/widgets/text_widgets.dart';
import 'package:smart_pet_care/pages/home/controller/home_controller.dart';
import 'package:smart_pet_care/pages/home/provider/home_notifier.dart';
import 'package:smart_pet_care/pages/home/view/widgets/home_widgets.dart';
import 'package:smart_pet_care/common/utils/app_locale.dart';

class Home extends ConsumerStatefulWidget {
  const Home({super.key});

  @override
  ConsumerState<Home> createState() => _HomeState();
}

class _HomeState extends ConsumerState<Home> {
  late HomeController _controller;

  @override
  void initState() {
    _controller = HomeController();
    super.initState();
    // a notification button (Done) changed a reminder
    ReminderNotifications.changes.addListener(_onRemindersChanged);
    // a provider cannot be changed while the widget tree is building , so wait for the first frame
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _controller.init(ref);
    });
  }

  @override
  void dispose() {
    ReminderNotifications.changes.removeListener(_onRemindersChanged);
    super.dispose();
  }

  void _onRemindersChanged() {
    ref.read(homeProvider.notifier).loadTasks();
  }

  // unread chat messages , the badge on the message button
  int _marketUnread() {
    String? uid = FirebaseAuth.instance.currentUser?.uid;
    if (uid == null) return 0;
    return unreadTotal(ref.watch(myChatsProvider(uid)).value, uid);
  }

  // unread notifications , the badge on the bell (live like the chats)
  int _notificationsUnread() {
    String? uid = FirebaseAuth.instance.currentUser?.uid;
    if (uid == null) return 0;
    return unreadNotificationCount(ref.watch(myNotificationsProvider(uid)).value);
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(homeProvider);

    Widget body;
    if (state.isLoading) {
      body = Center(
        child: CircularProgressIndicator(
          backgroundColor: Colors.blue,
          color: AppColors.primaryElement,
        ),
      );
    } else if (state.pets.isEmpty && state.errorMsg != null) {
      // could not even load the pets
      body = Center(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 25.w),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                Icons.cloud_off,
                size: 56.sp,
                color: AppColors.primaryThirdElementText,
              ),
              SizedBox(height: 12.h),
              text16Normal(text: state.errorMsg!),
              SizedBox(height: 24.h),
              appButton(
                buttonName: tr.tryAgain,
                func: () => _controller.init(ref),
              ),
            ],
          ),
        ),
      );
    } else {
      final selectedPet = state.selectedPet;
      body = RefreshIndicator(
        color: AppColors.primaryElement,
        onRefresh: () => _controller.refresh(ref),
        child: ListView(
          // so pull to refresh works even when the content is short
          physics: const AlwaysScrollableScrollPhysics(),
          // the floating nav bar covers the bottom , leave room so the last item can scroll above it
          padding: EdgeInsets.only(
            bottom: MediaQuery.of(context).padding.bottom + 24.h,
          ),
          children: [
            homeHeader(
              unreadMessages: _marketUnread(),
              unreadNotifications: _notificationsUnread(),
              onChat: _controller.goToChat,
              onNotifications: _controller.goToNotifications,
            ),
            if (state.pets.isEmpty)
              noPetCard(onAddPet: () => _controller.goToAddPet(ref))
            else ...[
              petSwitcher(
                pets: state.pets,
                selectedPetId: state.selectedPetId,
                onSelect: (petId) => _controller.selectPet(ref, petId),
                onAddPet: () => _controller.goToAddPet(ref),
              ),
              if (selectedPet != null)
                GestureDetector(
                  onTap: () => _controller.goToPet(ref, selectedPet.id!),
                  child: petCard(selectedPet),
                ),
            ],
            quickActions(onAddReminder: () => _controller.goToAddReminder(ref)),
            if (state.pets.isNotEmpty) ...[
              myRemindersSection(
                reminders: state.reminders,
                isLoading: state.isRemindersLoading,
                onEdit: (reminder) => _controller.editReminder(ref, reminder),
                onDelete: (reminder) =>
                    _controller.deleteReminder(ref, reminder),
                onSeeAll: () => _controller.goToReminders(ref),
              ),
              todayTasksSection(
                tasks: state.tasks,
                isLoading: state.isTasksLoading,
                errorMsg: state.errorMsg,
                onToggle: (task) => _controller.toggleTask(ref, task),
                onEdit: (task) => _controller.editTask(ref, task),
                onDelete: (task) => _controller.deleteTask(ref, task),
                onRetry: () => _controller.refresh(ref),
              ),
              appointmentsSection(
                appointments: state.appointments,
                isLoading: state.isTasksLoading,
                onEdit: (task) => _controller.editTask(ref, task),
                onDelete: (task) => _controller.deleteTask(ref, task),
              ),
            ],
          ],
        ),
      );
    }

    return Scaffold(
      backgroundColor: AppColors.primarySecondaryBackground,
      // bottom: false so the list scrolls behind the floating nav bar
      body: SafeArea(bottom: false, child: body),
    );
  }
}
