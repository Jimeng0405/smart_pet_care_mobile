import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:smart_pet_care/common/routes/app_routes_names.dart';
import 'package:smart_pet_care/common/services/reminder_notifications.dart';
import 'package:smart_pet_care/common/utils/app_colors.dart';
import 'package:smart_pet_care/common/utils/constants.dart';
import 'package:smart_pet_care/common/utils/image_res.dart';
import 'package:smart_pet_care/common/widgets/button_widgets.dart';
import 'package:smart_pet_care/common/widgets/image_widgets.dart';
import 'package:smart_pet_care/main.dart';
import 'package:smart_pet_care/pages/chatbot/provider/chatbot_notifier.dart';
import 'package:smart_pet_care/pages/chatbot/view/chatbot.dart';
import 'package:smart_pet_care/pages/global.dart';
import 'package:smart_pet_care/pages/home/view/home.dart';
import 'package:smart_pet_care/pages/sign_in/repo/sign_in_repo.dart';

var bottomTabs = <BottomNavigationBarItem>[
  BottomNavigationBarItem(
    // Home : outline when not selected , filled when selected
    icon: _bottomIcon(icon: Icons.home_outlined),
    activeIcon: _bottomIcon(
      icon: Icons.home_rounded,
      color: AppColors.primaryElement,
    ),
    label: "Home",
  ),
  BottomNavigationBarItem(
    icon: _bottomContainer(imagePath: ImageRes.defaultImg),
    // Search
    activeIcon: _bottomContainer(
      imagePath: ImageRes.defaultImg,
      color: AppColors.primaryElement,
    ),
    backgroundColor: AppColors.primaryBackground,
    label: "Search",
  ),
  BottomNavigationBarItem(
    // PetBot , the AI pet care assistant : outline when not selected , filled when selected
    icon: _bottomIcon(icon: Icons.smart_toy_outlined),
    activeIcon: _bottomIcon(
      icon: Icons.smart_toy,
      color: AppColors.primaryElement,
    ),
    label: "PetBot",
  ),
  BottomNavigationBarItem(
    icon: _bottomContainer(imagePath: ImageRes.defaultImg),
    // TODO : message
    activeIcon: _bottomContainer(
      imagePath: ImageRes.defaultImg,
      color: AppColors.primaryElement,
    ),
    backgroundColor: AppColors.primaryBackground,
    label: "Message",
  ),
  BottomNavigationBarItem(
    icon: _bottomContainer(imagePath: ImageRes.defaultImg),
    // TODO : Profile
    activeIcon: _bottomContainer(
      imagePath: ImageRes.defaultImg,
      color: AppColors.primaryElement,
    ),
    backgroundColor: AppColors.primaryBackground,
    label: "Profile",
  ),
];

Widget _bottomContainer({
  double width = 15,
  double height = 15,
  String imagePath = ImageRes.defaultImg,
  Color color = AppColors.primaryFourthElementText,
}) {
  return Container(
    width: width.w,
    height: height.h,
    child: appImageWithColor(imagePath: imagePath, color: color),
  );
}

// how long switching tabs animates (sliding background , label color , icon size)
const Duration navBarAnimationDuration = Duration(milliseconds: 300);

// light rounded background behind the selected tab , slides between tabs (see application.dart)
Widget navBarIndicator() {
  return Container(
    decoration: BoxDecoration(
      color: AppColors.primaryElement.withValues(alpha: 0.1),
      borderRadius: BorderRadius.circular(24.r),
    ),
  );
}

// one tab of the floating nav bar
// selected : primary color icon & label , icon slightly bigger
Widget navBarItem({
  required BottomNavigationBarItem item,
  required bool selected,
  required void Function() onTap,
}) {
  return GestureDetector(
    onTap: onTap,
    behavior: HitTestBehavior.opaque,
    child: Padding(
      padding: EdgeInsets.symmetric(vertical: 6.h),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // small pop when the tab becomes selected
          AnimatedScale(
            scale: selected ? 1.12 : 1.0,
            duration: navBarAnimationDuration,
            curve: Curves.easeInOut,
            child: selected ? item.activeIcon : item.icon,
          ),
          SizedBox(height: 3.h),
          // label color fades between grey and primary
          AnimatedDefaultTextStyle(
            duration: navBarAnimationDuration,
            curve: Curves.easeInOut,
            style: TextStyle(
              fontSize: 11.sp,
              fontWeight: selected ? FontWeight.w600 : FontWeight.normal,
              color: selected
                  ? AppColors.primaryElement
                  : AppColors.primaryThirdElementText,
            ),
            child: Text(
              item.label ?? "",
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    ),
  );
}

// material icon version of _bottomContainer , for tabs without an image asset
Widget _bottomIcon({
  required IconData icon,
  // same grey as the unselected label
  Color color = AppColors.primaryThirdElementText,
}) {
  return Icon(icon, size: 24.sp, color: color);
}

Widget appScreen(int index) {
  List<Widget> screens = [
    const Home(),
    Center(child: Text('Search')),
    const Chatbot(),
    Center(child: Text('Message')),
    Center(
      child: appButton(
        buttonName: "Logout",
        func: () {
          logout();
        },
      ),
    ),
  ];

  return screens[index];
}

Future<void> logout() async {
  // the next user on this phone must not get these reminders
  await ReminderNotifications.cancelAll();
  // and must not reopen this user's PetBot conversation
  ChatbotSession.clear();
  await FirebaseAuth.instance.signOut();
  await SignInRepo.googleSignOut();
  await Global.storageService.remove(AppConstants.STORAGE_USER_PROFILE_KEY);
  await Global.storageService.remove(AppConstants.STORAGE_USER_PROFILE_TOKEN);

  // keep sign in page under register so register can still go back
  navKey.currentState?.pushNamedAndRemoveUntil(
    AppRoutesNames.SIGN_IN,
    (route) => false,
  );
  navKey.currentState?.pushNamed(AppRoutesNames.REGISTER);
}
