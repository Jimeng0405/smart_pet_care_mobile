import 'package:flutter/material.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:smart_pet_care/common/widgets/app_shadow.dart';
import 'package:smart_pet_care/common/widgets/text_widgets.dart';
import 'package:smart_pet_care/common/utils/app_colors.dart';

Widget appTextField({
  String text = "",
  IconData? icon,
  String hintText = "",
  bool obsecureText = false,
  void Function(String value)? func,
  TextEditingController? controller,
  TextInputType? keyboardType,
  String? prefixText,
  String? errorText,
}) {
  return Container(
    padding: EdgeInsets.symmetric(horizontal: 25.0),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        text14Normal(text: text),
        SizedBox(height: 5),
        Container(
          height: 50.h,
          width: 325.w,
          decoration: appBoxDecorationTextField(),
          child: Row(
            children: [
              Container(
                margin: EdgeInsets.only(left: 17.0),
                child: Icon(
                  icon,
                  size: 20.w,
                  color: AppColors.primarySecondaryElementText,
                ),
              ),
              // fixed text in front of the input , exp : country code +60
              if (prefixText != null)
                Container(
                  margin: EdgeInsets.only(left: 10.0),
                  child: Text(
                    prefixText,
                    style: TextStyle(
                      fontSize: 16.sp,
                      color: AppColors.primaryText,
                    ),
                  ),
                ),
              appTextFieldOnly(
                controller: controller,
                width: prefixText == null ? 280 : 245,
                hintText: hintText,
                func: func,
                obsecureText: obsecureText,
                keyboardType: keyboardType,
              ),
            ],
          ),
        ),
        if (errorText != null) fieldErrorText(errorText),
      ],
    ),
  );
}

// red message under a field
Widget fieldErrorText(String text) => Padding(
  padding: EdgeInsets.only(top: 6.h),
  child: Text(
    text,
    style: TextStyle(color: AppColors.primaryElementError, fontSize: 12.sp),
  ),
);

Widget appTextFieldOnly({
  TextEditingController? controller,
  bool obsecureText = false,
  double width = 280,
  double height = 50,
  String hintText = "",
  void Function(String value)? func,
  TextInputType? keyboardType,
}) {
  return Container(
    width: width.w,
    height: height.h,
    child: TextField(
      controller: controller,
      obscureText: obsecureText,
      keyboardType: keyboardType,
      onChanged: func,
      decoration: InputDecoration(
        contentPadding: EdgeInsets.only(top: 7.0.h, left: 10.0.w),
        hintText: hintText,
        enabledBorder: OutlineInputBorder(
          borderSide: BorderSide(color: Colors.transparent),
        ),
        focusedBorder: OutlineInputBorder(
          borderSide: BorderSide(color: Colors.transparent),
        ),
      ),
    ),
  );
}
