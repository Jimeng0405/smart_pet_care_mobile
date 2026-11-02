import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:geolocator/geolocator.dart';
import 'package:smart_pet_care/common/utils/app_colors.dart';
import 'package:smart_pet_care/common/utils/constants.dart';
import 'package:smart_pet_care/common/widgets/button_widgets.dart';
import 'package:smart_pet_care/common/widgets/text_widgets.dart';
import 'package:smart_pet_care/pages/global.dart';

// show the permission explanation dialog only once (first launch after the welcome slides)
Future<void> showPermissionDialogIfNeeded(BuildContext context) async {
  if (Global.storageService.getPermissionAsked()) return;

  // save first so the dialog will not show again even if the user closes the app
  await Global.storageService.setBool(
    AppConstants.STORAGE_PERMISSION_ASKED_KEY,
    true,
  );
  if (!context.mounted) return;

  // information only, the real Allow / Don't Allow choice is the system popup after "OK"
  await showDialog<void>(
    context: context,
    barrierDismissible: false,
    builder: (context) => _permissionDialog(context),
  );

  await _requestPermissions();
}

Widget _permissionDialog(BuildContext context) {
  return AlertDialog(
    backgroundColor: AppColors.primaryBackground,
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15.r)),
    title: Center(child: text24Normal(text: "Permissions")),
    content: Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        text14Normal(
          text: "Smart Pet Care needs a few permissions to work at its best:",
        ),
        SizedBox(height: 20.h),
        _permissionItem(
          icon: Icons.notifications_outlined,
          title: "Notifications",
          subtitle:
              "Get reminders for feeding, vaccinations and vet appointments",
        ),
        SizedBox(height: 15.h),
        _permissionItem(
          icon: Icons.location_on_outlined,
          title: "Location",
          subtitle: "Find nearby vets, clinics and pet shops",
        ),
        SizedBox(height: 15.h),
        text14Normal(text: "You can change this anytime in Settings."),
      ],
    ),
    actionsAlignment: MainAxisAlignment.center,
    actions: [
      appButton(
        width: 250,
        buttonName: "OK",
        func: () => Navigator.of(context).pop(),
      ),
    ],
  );
}

Widget _permissionItem({
  required IconData icon,
  required String title,
  required String subtitle,
}) {
  return Row(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Icon(icon, color: AppColors.primaryElement, size: 28.w),
      SizedBox(width: 12.w),
      Expanded(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            text16Normal(text: title, color: AppColors.primaryText),
            text14Normal(text: subtitle),
          ],
        ),
      ),
    ],
  );
}

// ask the system permission popups one after another
Future<void> _requestPermissions() async {
  try {
    // notification : iOS and Android 13+ show a system popup
    await FirebaseMessaging.instance.requestPermission();
  } catch (e) {
    debugPrint("Notification permission error: $e");
  }

  try {
    // location : only ask if the user has not decided yet
    LocationPermission permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      await Geolocator.requestPermission();
    }
  } catch (e) {
    debugPrint("Location permission error: $e");
  }
}
