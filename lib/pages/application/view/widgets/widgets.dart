import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:smart_pet_care/common/routes/app_routes_names.dart';
import 'package:smart_pet_care/common/services/reminder_notifications.dart';
import 'package:smart_pet_care/common/utils/app_colors.dart';
import 'package:smart_pet_care/common/utils/constants.dart';
import 'package:smart_pet_care/common/widgets/button_widgets.dart';
import 'package:smart_pet_care/main.dart';
import 'package:smart_pet_care/pages/chatbot/provider/chatbot_notifier.dart';
import 'package:smart_pet_care/pages/chatbot/view/chatbot.dart';
import 'package:smart_pet_care/pages/global.dart';
import 'package:smart_pet_care/pages/home/view/home.dart';
import 'package:smart_pet_care/pages/marketplace/view/marketplace.dart';
import 'package:smart_pet_care/pages/sign_in/repo/sign_in_repo.dart';

// 5 tabs : only the icon , the selected tab also shows its label (see navBarItem)
var bottomTabs = <BottomNavigationBarItem>[
  _tab(Icons.home_outlined, Icons.home_rounded, "Home"),
  _tab(Icons.search, Icons.search, "Search"),
  // PetBot , the AI pet care assistant
  _tab(Icons.smart_toy_outlined, Icons.smart_toy, "PetBot"),
  _tab(Icons.storefront_outlined, Icons.storefront, "Market"),
  _tab(Icons.person_outline, Icons.person, "Profile"),
];

// outline when not selected , filled when selected
BottomNavigationBarItem _tab(IconData icon, IconData activeIcon, String label) {
  return BottomNavigationBarItem(
    icon: _bottomIcon(icon: icon),
    activeIcon: _bottomIcon(icon: activeIcon, color: AppColors.primaryElement),
    label: label,
  );
}

// how long switching tabs animates (width , pill background , label)
const Duration navBarAnimationDuration = Duration(milliseconds: 300);

// light rounded pill behind the selected tab , slides between tabs (see application.dart)
Widget navBarIndicator() {
  return Container(
    margin: EdgeInsets.symmetric(horizontal: 2.w),
    decoration: BoxDecoration(
      color: AppColors.primaryElement.withValues(alpha: 0.1),
      borderRadius: BorderRadius.circular(24.r),
    ),
  );
}

// one tab of the floating nav bar
// not selected : the icon only , selected : icon + label (on the sliding navBarIndicator)
Widget navBarItem({
  required BottomNavigationBarItem item,
  required bool selected,
  required void Function() onTap,
  int badgeCount = 0,
}) {
  Widget icon = selected ? item.activeIcon : item.icon;
  if (badgeCount > 0) {
    icon = Badge(
      label: Text(badgeCount > 99 ? "99+" : "$badgeCount"),
      backgroundColor: AppColors.primaryElementError,
      child: icon,
    );
  }
  return Semantics(
    label: item.label,
    selected: selected,
    button: true,
    child: GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: AnimatedContainer(
        duration: navBarAnimationDuration,
        curve: Curves.easeInOut,
        margin: EdgeInsets.symmetric(horizontal: 2.w),
        // unselected tabs are only a little wider than the icon , so no side padding
        // (it animates in with the width , so the row never runs out of room)
        padding: EdgeInsets.symmetric(
          vertical: 10.h,
          horizontal: selected ? 8.w : 0,
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // small pop when the tab becomes selected
            AnimatedScale(
              scale: selected ? 1.08 : 1.0,
              duration: navBarAnimationDuration,
              curve: Curves.easeInOut,
              child: icon,
            ),
            if (selected)
              // the width is still animating when the label appears , so let it clip
              Flexible(
                child: Padding(
                  padding: EdgeInsets.only(left: 6.w),
                  child: Text(
                    item.label ?? "",
                    maxLines: 1,
                    softWrap: false,
                    overflow: TextOverflow.clip,
                    style: TextStyle(
                      fontSize: 13.sp,
                      fontWeight: FontWeight.w600,
                      color: AppColors.primaryElement,
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    ),
  );
}

// material icon for a tab
Widget _bottomIcon({
  required IconData icon,
  Color color = AppColors.primaryThirdElementText,
}) {
  return Icon(icon, size: 24.sp, color: color);
}

Widget appScreen(int index) {
  List<Widget> screens = [
    const Home(),
    Center(child: Text('Search')),
    const Chatbot(),
    const Marketplace(),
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
