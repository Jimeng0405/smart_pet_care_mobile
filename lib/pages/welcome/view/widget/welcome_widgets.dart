import 'package:flutter/material.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:smart_pet_care/common/utils/constants.dart';
import 'package:smart_pet_care/common/widgets/text_widgets.dart';
import 'package:smart_pet_care/common/widgets/app_shadow.dart';
import 'package:smart_pet_care/pages/global.dart';
import 'package:smart_pet_care/pages/sign_in/view/sign_in.dart';
import 'package:smart_pet_care/common/utils/app_locale.dart';
import 'package:smart_pet_care/common/utils/app_colors.dart';

Widget appOnBoardingPage(
  PageController controller,

  BuildContext context, {
  String imagePath = 'assets/images/reading.png',
  String title = '',
  String subtitle = '',
  int index = 0,
}) {
  return Column(
    children: [
      //fixed-size box so every image takes the same space regardless of its original size
      Container(
        margin: EdgeInsets.only(top: 30.h),
        width: 325.w,
        height: 325.w,
        child: Image.asset(imagePath, fit: BoxFit.contain),
      ),
      Container(
        margin: EdgeInsets.only(top: 15),
        child: text24Normal(text: title),
      ),
      //fixed height so the button stays in the same position on every page
      Container(
        //tall enough for 3 lines of 16sp text
        height: 100.h,
        alignment: Alignment.topCenter,
        margin: EdgeInsets.only(top: 15),
        padding: EdgeInsets.symmetric(horizontal: 30),
        child: text16Normal(text: subtitle),
      ),
      _nextButton(index, controller, context),
    ],
  );
}

Widget _nextButton(int index, PageController controller, BuildContext context) {
  return GestureDetector(
    onTap: () {
      if (index < 3) {
        controller.animateToPage(
          index,
          duration: Duration(milliseconds: 300),
          curve: Curves.easeInOut,
        );
      } else {
        Global.storageService.setBool(
          AppConstants.STORAGE_DEVICE_OPEN_FIRST_KEY,
          true,
        );
        Navigator.pushNamedAndRemoveUntil(
          context,
          "/SignIn",
          ((route) => false),
        );
      }
    },
    child: Container(
      alignment: Alignment.center,
      width: 325.w,
      height: 50.h,
      margin: EdgeInsets.only(top: 60.h, left: 25.w, right: 25.w),
      decoration: appBoxShadow(),
      child: text16Normal(
        text: index < 3 ? tr.next : tr.getStarted,
        color: AppColors.primaryElementText,
      ),
    ),
  );
}
