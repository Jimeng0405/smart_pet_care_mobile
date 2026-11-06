import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:smart_pet_care/common/utils/app_colors.dart';
import 'package:smart_pet_care/common/utils/image_res.dart';

Widget appImage({
  String imagePath = ImageRes.defaultImg,
  double width = 16,
  double height = 16,
}) {
  //width height 16
  return Image.asset(
    imagePath.isEmpty ? ImageRes.defaultImg : imagePath,
    height: height.h,
    width: width.w,
  );
}

Widget appImageWithColor({
  String imagePath = ImageRes.defaultImg,
  double width = 16,
  double height = 16,
  Color? color,
}) {
  //width height 16
  return Image.asset(
    imagePath.isEmpty ? ImageRes.defaultImg : imagePath,
    height: height.h,
    width: width.w,
    color: color ?? AppColors.primaryElement,
  );
}
