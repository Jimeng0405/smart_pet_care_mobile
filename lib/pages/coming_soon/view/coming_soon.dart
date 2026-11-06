import 'package:flutter/material.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:smart_pet_care/common/utils/app_colors.dart';
import 'package:smart_pet_care/common/widgets/app_bar.dart';
import 'package:smart_pet_care/common/widgets/text_widgets.dart';
import 'package:smart_pet_care/common/utils/app_locale.dart';

// placeholder for features that are not built yet (add pet , chat , notifications ...)
// title : a function so it follows the language when it changes , exp : () => tr.chat
// replace the route's page in routes.dart once the real page exists
class ComingSoon extends StatelessWidget {
  final String Function() titleOf;
  final IconData icon;

  const ComingSoon({
    super.key,
    required this.titleOf,
    this.icon = Icons.construction_outlined,
  });

  @override
  Widget build(BuildContext context) {
    String title = titleOf();
    return Scaffold(
      backgroundColor: AppColors.primaryBackground,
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
                text24Normal(text: tr.comingSoon, fontweight: FontWeight.w600),
                SizedBox(height: 8.h),
                text16Normal(text: tr.notAvailableYet(title)),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
