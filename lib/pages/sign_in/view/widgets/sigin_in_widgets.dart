import 'package:flutter/material.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:smart_pet_care/common/utils/image_res.dart';

Widget thirdPartyLogin() {
  return Container(
    margin: EdgeInsets.only(left: 80.0, right: 80, top: 40, bottom: 30),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: [
        _loginbutton(ImageRes.google),
        _loginbutton(ImageRes.apple),
        _loginbutton(ImageRes.facebook),
      ],
    ),
  );
}

Widget _loginbutton(String imagePath) {
  return GestureDetector(
    child: SizedBox(width: 40.w, height: 40.h, child: Image.asset(imagePath)),
  );
}
