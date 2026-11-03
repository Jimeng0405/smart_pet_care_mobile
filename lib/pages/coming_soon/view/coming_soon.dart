import 'package:flutter/material.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:smart_pet_care/common/utils/app_colors.dart';
import 'package:smart_pet_care/common/widgets/app_bar.dart';
import 'package:smart_pet_care/common/widgets/text_widgets.dart';

// placeholder for features that are not built yet (add reminder , chat , notifications ...)
// replace the route's page in routes.dart once the real page exists
class ComingSoon extends StatelessWidget {
  final String title;
  final IconData icon;

  const ComingSoon({
    super.key,
    required this.title,
    this.icon = Icons.construction_outlined,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: buildAppBar(title: title),
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 40.w),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(icon, size: 64.sp, color: AppColors.primaryElement),
                SizedBox(height: 16.h),
                text24Normal(text: "Coming soon", fontweight: FontWeight.w600),
                SizedBox(height: 8.h),
                text16Normal(text: "$title is not available yet."),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
