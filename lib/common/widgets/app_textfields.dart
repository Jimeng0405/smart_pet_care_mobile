import 'package:flutter/material.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:smart_pet_care/common/widgets/app_shadow.dart';
import 'package:smart_pet_care/common/widgets/image_widgets.dart';
import 'package:smart_pet_care/common/widgets/text_widgets.dart';

Widget appTextField({
  String text = "",
  String iconName = "",
  String hintText = "",
  bool obsecureText = false,
  void Function(String value)? func,
  TextEditingController? controller,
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
                child: appImage(imagePath: iconName),
              ),
              appTextFieldOnly(
                controller: controller,
                hintText: hintText,
                func: func,
                obsecureText: obsecureText,
              ),
            ],
          ),
        ),
      ],
    ),
  );
}

Widget appTextFieldOnly({
  TextEditingController? controller,
  bool obsecureText = false,
  double width = 280,
  double height = 50,
  String hintText = "",
  void Function(String value)? func,
}) {
  return Container(
    width: width.w,
    height: height.h,
    child: TextField(
      controller: controller,
      obscureText: obsecureText,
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
