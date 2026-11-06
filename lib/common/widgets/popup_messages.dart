import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:smart_pet_care/common/utils/app_colors.dart';

dynamic toastInfo({
  String msg = "",
  Color? backgroundColor,
  Color textColor = AppColors.primaryElementText,
}) {
  return Fluttertoast.showToast(
    msg: msg,
    backgroundColor: backgroundColor ?? AppColors.primarySecondaryElementText,
    textColor: textColor,
    timeInSecForIosWeb: 3,
  );
}
