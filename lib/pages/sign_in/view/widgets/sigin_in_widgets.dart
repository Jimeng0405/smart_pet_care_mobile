import 'package:flutter/material.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:smart_pet_care/common/routes/app_routes_names.dart';
import 'package:smart_pet_care/common/utils/app_colors.dart';
import 'package:smart_pet_care/common/utils/image_res.dart';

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
