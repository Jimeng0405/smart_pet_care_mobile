import 'package:flutter/material.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:smart_pet_care/common/routes/app_routes_names.dart';
import 'package:smart_pet_care/common/utils/app_colors.dart';
import 'package:smart_pet_care/common/utils/image_res.dart';

Widget thirdPartyLogin(BuildContext context, {void Function()? onGoogleTap}) {
  return Container(
    margin: EdgeInsets.only(left: 80.0, right: 80, top: 40, bottom: 30),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: [
        _loginbutton(ImageRes.google, func: onGoogleTap),
        _loginbutton(
          ImageRes.phone_login,
          func: () {
            Navigator.pushNamed(context, AppRoutesNames.PHONE_SIGN_IN);
          },
        ),
        _loginbutton(ImageRes.facebook),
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
      padding: EdgeInsets.all(10.w),
      decoration: BoxDecoration(
        color: AppColors.primaryBackground,
        borderRadius: BorderRadius.circular(12.w),
        border: Border.all(color: AppColors.primaryFourthElementText),
      ),
      child: Image.asset(imagePath),
    ),
  );
}
