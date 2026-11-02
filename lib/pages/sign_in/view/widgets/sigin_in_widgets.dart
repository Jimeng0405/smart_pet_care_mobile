import 'package:flutter/material.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:smart_pet_care/common/routes/app_routes_names.dart';
import 'package:smart_pet_care/common/utils/app_colors.dart';
import 'package:smart_pet_care/common/utils/image_res.dart';
import 'package:smart_pet_care/common/widgets/button_widgets.dart';
import 'package:smart_pet_care/common/widgets/text_widgets.dart';

Widget thirdPartyLogin(BuildContext context, {void Function()? onGoogleTap}) {
  return Container(
    margin: EdgeInsets.only(top: 40, bottom: 30),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        _loginbutton(ImageRes.google_login, func: onGoogleTap),
        SizedBox(width: 20.w),
        _loginbutton(
          ImageRes.phone_login,
          func: () {
            Navigator.pushNamed(context, AppRoutesNames.PHONE_SIGN_IN);
          },
        ),
      ],
    ),
  );
}

Widget _loginbutton(String imagePath, {void Function()? func}) {
  return GestureDetector(
    onTap: func,
    child: Container(
      width: 50.w,
      height: 50.w,
      padding: EdgeInsets.all(7.w),
      decoration: BoxDecoration(
        color: AppColors.primaryBackground,
        borderRadius: BorderRadius.circular(12.w),
        border: Border.all(color: AppColors.primaryFourthElementText),
      ),
      child: Image.asset(imagePath),
    ),
  );
}

// returns true when the user taps "Resend email"
Future<bool> showVerifyEmailDialog(BuildContext context) async {
  final resend = await showDialog<bool>(
    context: context,
    builder: (context) => AlertDialog(
      backgroundColor: AppColors.primaryBackground,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15.r)),
      title: Center(child: text24Normal(text: "Verify your email")),
      content: text14Normal(
        text: "Please open the verification email we sent you and confirm your account before signing in.",
      ),
      actionsAlignment: MainAxisAlignment.center,
      actions: [
        Column(
          children: [
            appButton(
              width: 250,
              buttonName: "Resend email",
              func: () => Navigator.of(context).pop(true),
            ),
            SizedBox(height: 10.h),
            appButton(
              width: 250,
              buttonName: "OK",
              isLogin: false,
              func: () => Navigator.of(context).pop(false),
            ),
          ],
        ),
      ],
    ),
  );
  return resend ?? false;
}
