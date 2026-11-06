import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:smart_pet_care/common/utils/app_colors.dart';

Widget text24Normal({
  String text = '',
  Color? color,
  FontWeight fontweight = FontWeight.normal,
}) {
  return Text(
    text,
    style: TextStyle(
      color: color ?? AppColors.primaryText,
      fontSize: 24.sp,
      fontWeight: fontweight,
    ),
  );
}

Widget text16Normal({String text = '', Color? color}) {
  return Text(
    text,
    textAlign: TextAlign.center,
    style: TextStyle(
      color: color ?? AppColors.primarySecondaryElementText,
      fontSize: 16.sp,
      fontWeight: FontWeight.normal,
    ),
  );
}

Widget text14Normal({String text = '', Color? color}) {
  return Text(
    text,
    textAlign: TextAlign.start,
    style: TextStyle(
      color: color ?? AppColors.primarySecondaryElementText,
      fontSize: 14.sp,
      fontWeight: FontWeight.normal,
    ),
  );
}

Widget textUnderline({String text = "", void Function()? func}) {
  return GestureDetector(
    onTap: func,
    // opaque + padding : easier to tap than the bare text
    behavior: HitTestBehavior.opaque,
    child: Padding(
      padding: EdgeInsets.symmetric(vertical: 8.h),
      child: Text(
        text,
        style: TextStyle(
          fontWeight: FontWeight.w500,
          fontSize: 13.sp,
          color: AppColors.primaryText,
          decoration: TextDecoration.underline,
          decorationColor: AppColors.primaryText,
        ),
      ),
    ),
  );
}
