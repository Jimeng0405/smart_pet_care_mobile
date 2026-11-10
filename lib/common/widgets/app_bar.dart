import 'package:flutter/material.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:smart_pet_care/common/utils/app_colors.dart';

// Preferedsize widget gives you a height or space from the appbar downwards and we can put child in the given space
// actions : buttons on the right , exp : history on the reminders page
// bold : a main tab's header (My Bookings , PetBot , Profile) , heavy like "Marketplace"
AppBar buildAppBar({
  String title = "",
  List<Widget>? actions,
  bool bold = false,
}) {
  return AppBar(
    centerTitle: true,
    actions: actions,

    title: Text(
      title,
      style: bold
          ? TextStyle(
              fontSize: 22.sp,
              fontWeight: FontWeight.w800,
              color: AppColors.primaryText,
            )
          : null,
    ),
    bottom: PreferredSize(
      preferredSize: Size.fromHeight(1),
      child: Container(
        height: 1.0,
        color: AppColors.primaryFourthElementText.withValues(alpha: 0.5),
      ),
    ),
    elevation: 4,
    backgroundColor: AppColors.primaryBackground,
    foregroundColor: AppColors.primaryText,
    surfaceTintColor: Colors.transparent, // Prevents tint overlay
  );
}
