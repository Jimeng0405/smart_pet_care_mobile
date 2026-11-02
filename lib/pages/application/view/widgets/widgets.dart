import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:smart_pet_care/common/routes/app_routes_names.dart';
import 'package:smart_pet_care/common/utils/app_colors.dart';
import 'package:smart_pet_care/common/utils/constants.dart';
import 'package:smart_pet_care/common/utils/image_res.dart';
import 'package:smart_pet_care/common/widgets/button_widgets.dart';
import 'package:smart_pet_care/common/widgets/image_widgets.dart';
import 'package:smart_pet_care/main.dart';
import 'package:smart_pet_care/pages/global.dart';
import 'package:smart_pet_care/pages/sign_in/repo/sign_in_repo.dart';

var bottomTabs = <BottomNavigationBarItem>[
  BottomNavigationBarItem(
    icon: _bottomContainer(imagePath: ImageRes.defualtImg),
    // TODO : Home
    activeIcon: _bottomContainer(
      imagePath: ImageRes.defualtImg,
      color: AppColors.primaryElement,
    ),

    label: "Home",
  ),
  BottomNavigationBarItem(
    icon: _bottomContainer(imagePath: ImageRes.defualtImg),
    // Search
    activeIcon: _bottomContainer(
      imagePath: ImageRes.defualtImg,
      color: AppColors.primaryElement,
    ),
    backgroundColor: AppColors.primaryBackground,
    label: "Search",
  ),
  BottomNavigationBarItem(
    icon: _bottomContainer(imagePath: ImageRes.defualtImg),
    // TODO ; others
    activeIcon: _bottomContainer(
      imagePath: ImageRes.defualtImg,
      color: AppColors.primaryElement,
    ),
    backgroundColor: AppColors.primaryBackground,
    label: "Play",
  ),
  BottomNavigationBarItem(
    icon: _bottomContainer(imagePath: ImageRes.defualtImg),
    // TODO : message
    activeIcon: _bottomContainer(
      imagePath: ImageRes.defualtImg,
      color: AppColors.primaryElement,
    ),
    backgroundColor: AppColors.primaryBackground,
    label: "Message",
  ),
  BottomNavigationBarItem(
    icon: _bottomContainer(imagePath: ImageRes.defualtImg),
    // TODO : Profile
    activeIcon: _bottomContainer(
      imagePath: ImageRes.defualtImg,
      color: AppColors.primaryElement,
    ),
    backgroundColor: AppColors.primaryBackground,
    label: "Profile",
  ),
];

Widget _bottomContainer({
  double width = 15,
  double height = 15,
  String imagePath = ImageRes.defualtImg,
  Color color = AppColors.primaryFourthElementText,
}) {
  return Container(
    width: width.w,
    height: height.h,
    child: appImageWithColor(imagePath: imagePath, color: color),
  );
}

Widget appScreen(int index) {
  List<Widget> screens = [
    Center(child: Text('Home')),
    Center(child: Text('Search')),
    Center(child: Text('Play')),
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
