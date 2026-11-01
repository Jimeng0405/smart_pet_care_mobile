import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:smart_pet_care/common/utils/app_colors.dart';

dynamic toastInfo({
  String msg = "",
  Color backgroundColor = AppColors.primarySecondaryElementText,
  Color textColor = AppColors.primaryElementText,
}) {
  return Fluttertoast.showToast(
    msg: msg,
    backgroundColor: backgroundColor,
    textColor: textColor,
    timeInSecForIosWeb: 3,
  );
}
