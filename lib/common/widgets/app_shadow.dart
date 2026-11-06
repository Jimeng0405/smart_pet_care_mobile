import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:smart_pet_care/common/utils/app_colors.dart';

BoxDecoration appBoxShadow({
  Color? color,
  double radius = 15,
  double sR = 1,
  double bR = 2,
  BoxBorder? boxBorder,
}) {
  return BoxDecoration(
    color: color ?? AppColors.primaryElement,
    borderRadius: BorderRadius.circular(radius.r),
    border: boxBorder,
    boxShadow: [
      BoxShadow(
        color: Colors.grey.withValues(alpha: 0.1),
        // spreadRadius : Controls how big the shadow area grows.
        spreadRadius: sR.r,
        // blurRadius : Controls how soft or blurry the shadow is.
        blurRadius: bR.r,
        offset: Offset(0, 1),
      ),
    ],
  );
}

BoxDecoration appBoxShadowWithRadius({
  Color? color,
  double radius = 15,
  double sR = 1,
  double bR = 2,
  BoxBorder? border,
}) {
  return BoxDecoration(
    color: color ?? AppColors.primaryElement,
    borderRadius: BorderRadius.only(
      topLeft: Radius.circular(20.h),
      topRight: Radius.circular(20.h),
    ),
    border: border,
    boxShadow: [
      BoxShadow(
        color: Colors.grey.withValues(alpha: 0.1),
        spreadRadius: sR.r,
        blurRadius: bR.r,
        offset: Offset(0, 1),
      ),
    ],
  );
}

BoxDecoration appBoxDecorationTextField({
  Color? color,
  double radius = 15,
  Color? borderColor,
}) {
  return BoxDecoration(
    color: color ?? AppColors.primaryBackground,
    borderRadius: BorderRadius.circular(radius.r),
    border: Border.all(
      color: borderColor ?? AppColors.primaryFourthElementText,
    ),
  );
}
