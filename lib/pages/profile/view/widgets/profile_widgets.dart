import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:smart_pet_care/common/models/entities.dart';
import 'package:smart_pet_care/common/utils/app_colors.dart';
import 'package:smart_pet_care/common/utils/app_locale.dart';
import 'package:smart_pet_care/common/widgets/app_shadow.dart';
import 'package:smart_pet_care/common/utils/constants.dart';

// round user photo , a person icon when there is none or it fails to load
// file : a photo picked on the edit page that is not uploaded yet
Widget userAvatar({String? url, File? file, double size = 72}) {
  Widget fallback = Container(
    width: size.w,
    height: size.w,
    color: AppColors.primaryElement.withValues(alpha: 0.1),
    child: Icon(
      Icons.person,
      size: (size * 0.5).sp,
      color: AppColors.primaryElement,
    ),
  );

  Widget image;
  if (file != null) {
    image = Image.file(file, width: size.w, height: size.w, fit: BoxFit.cover);
  } else if (url == null || url.isEmpty) {
    image = fallback;
  } else {
    image = Image.network(
      AppConstants.fileUrl(url),
      width: size.w,
      height: size.w,
      fit: BoxFit.cover,
      errorBuilder: (context, error, stackTrace) => fallback,
    );
  }
  return ClipOval(child: image);
}

// photo , name , email / phone and the edit button
Widget profileHeader({
  required UserProfile user,
  required void Function() onEdit,
}) {
  // phone accounts have no email
  String contact = [
    user.email,
    user.phone,
  ].where((s) => s != null && s.isNotEmpty).join(" · ");

  return Container(
    margin: EdgeInsets.fromLTRB(20.w, 8.h, 20.w, 0),
    padding: EdgeInsets.all(16.w),
    decoration: appBoxShadow(color: AppColors.primaryBackground, radius: 20),
    child: Row(
      children: [
        userAvatar(url: user.avatar, size: 64),
        SizedBox(width: 14.w),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                user.name ?? "",
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: 20.sp,
                  fontWeight: FontWeight.w600,
                  color: AppColors.primaryText,
                ),
              ),
              if (contact.isNotEmpty) ...[
                SizedBox(height: 2.h),
                Text(
                  contact,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 13.sp,
                    color: AppColors.primarySecondaryElementText,
                  ),
                ),
              ],
              SizedBox(height: 10.h),
              GestureDetector(
                onTap: onEdit,
                child: Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: 12.w,
                    vertical: 6.h,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.primaryElement.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(20.r),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        Icons.edit_outlined,
                        size: 14.sp,
                        color: AppColors.primaryElement,
                      ),
                      SizedBox(width: 4.w),
                      Text(
                        tr.editProfile,
                        style: TextStyle(
                          fontSize: 13.sp,
                          fontWeight: FontWeight.w600,
                          color: AppColors.primaryElement,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    ),
  );
}

// grey title + one white card holding the rows , exp : Account
Widget menuSection({String? title, required List<Widget> children}) {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      if (title != null)
        Padding(
          padding: EdgeInsets.fromLTRB(28.w, 24.h, 20.w, 8.h),
          child: Text(
            title,
            style: TextStyle(
              fontSize: 13.sp,
              fontWeight: FontWeight.w600,
              color: AppColors.primarySecondaryElementText,
            ),
          ),
        )
      else
        SizedBox(height: 16.h),
      Container(
        margin: EdgeInsets.symmetric(horizontal: 20.w),
        decoration: appBoxShadow(color: AppColors.primaryBackground),
        clipBehavior: Clip.antiAlias,
        child: Column(
          children: [
            for (int i = 0; i < children.length; i++) ...[
              if (i > 0)
                Divider(
                  height: 1,
                  indent: 56.w,
                  color: AppColors.primaryFourthElementText.withValues(
                    alpha: 0.5,
                  ),
                ),
              children[i],
            ],
          ],
        ),
      ),
    ],
  );
}

// one row : icon , title , optional subtitle , chevron (or a custom trailing widget)
// color : red for log out / delete account
Widget menuTile({
  required IconData icon,
  required String title,
  String? subtitle,
  Widget? trailing,
  Color? color,
  void Function()? onTap,
}) {
  Color mainColor = color ?? AppColors.primaryText;
  return InkWell(
    onTap: onTap,
    child: Padding(
      padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 12.h),
      child: Row(
        children: [
          Container(
            width: 30.w,
            height: 30.w,
            decoration: BoxDecoration(
              color: (color ?? AppColors.primaryElement).withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(8.r),
            ),
            child: Icon(
              icon,
              size: 18.sp,
              color: color ?? AppColors.primaryElement,
            ),
          ),
          SizedBox(width: 12.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 15.sp,
                    fontWeight: FontWeight.w500,
                    color: mainColor,
                  ),
                ),
                if (subtitle != null) ...[
                  SizedBox(height: 2.h),
                  Text(
                    subtitle,
                    style: TextStyle(
                      fontSize: 12.sp,
                      color: AppColors.primarySecondaryElementText,
                    ),
                  ),
                ],
              ],
            ),
          ),
          trailing ??
              Icon(
                Icons.chevron_right,
                color: AppColors.primaryThirdElementText,
              ),
        ],
      ),
    ),
  );
}

// menuTile with an on / off switch , enabled false : greyed out (exp : master switch is off)
Widget switchTile({
  required IconData icon,
  required String title,
  String? subtitle,
  required bool value,
  required void Function(bool value) onChanged,
  bool enabled = true,
}) {
  return Opacity(
    opacity: enabled ? 1 : 0.45,
    child: menuTile(
      icon: icon,
      title: title,
      subtitle: subtitle,
      onTap: enabled ? () => onChanged(!value) : null,
      trailing: Switch.adaptive(
        value: value,
        activeTrackColor: AppColors.primaryElement,
        onChanged: enabled ? onChanged : null,
      ),
    ),
  );
}

// bottom sheet : take photo / choose from gallery / remove photo
// returns "camera" , "gallery" , "remove" or null
Future<String?> showPhotoSourceSheet(
  BuildContext context, {
  required bool canRemove,
}) {
  Widget option(
    BuildContext sheetContext,
    IconData icon,
    String label,
    String value, {
    Color? color,
  }) {
    return ListTile(
      leading: Icon(icon, color: color ?? AppColors.primaryText),
      title: Text(
        label,
        style: TextStyle(
          fontSize: 15.sp,
          color: color ?? AppColors.primaryText,
        ),
      ),
      onTap: () => Navigator.of(sheetContext).pop(value),
    );
  }

  return showModalBottomSheet<String>(
    context: context,
    backgroundColor: AppColors.primaryBackground,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(20.r)),
    ),
    builder: (sheetContext) => SafeArea(
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: 8.h),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            option(
              sheetContext,
              Icons.photo_camera_outlined,
              tr.takePhoto,
              "camera",
            ),
            option(
              sheetContext,
              Icons.photo_library_outlined,
              tr.chooseFromGallery,
              "gallery",
            ),
            if (canRemove)
              option(
                sheetContext,
                Icons.delete_outline,
                tr.removePhoto,
                "remove",
                color: AppColors.primaryElementError,
              ),
          ],
        ),
      ),
    ),
  );
}

// OK / Cancel dialog , returns true on confirm
// destructive : the confirm button is red , exp : log out , delete account
Future<bool> showConfirmDialog(
  BuildContext context, {
  required String title,
  String? message,
  required String confirmText,
  bool destructive = false,
}) async {
  final result = await showDialog<bool>(
    context: context,
    builder: (dialogContext) => AlertDialog(
      backgroundColor: AppColors.primaryBackground,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15.r)),
      title: Text(
        title,
        style: TextStyle(
          fontSize: 18.sp,
          fontWeight: FontWeight.w600,
          color: AppColors.primaryText,
        ),
      ),
      content: message == null
          ? null
          : Text(
              message,
              style: TextStyle(
                fontSize: 14.sp,
                height: 1.4,
                color: AppColors.primarySecondaryElementText,
              ),
            ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(dialogContext).pop(false),
          child: Text(
            tr.cancel,
            style: TextStyle(color: AppColors.primarySecondaryElementText),
          ),
        ),
        TextButton(
          onPressed: () => Navigator.of(dialogContext).pop(true),
          child: Text(
            confirmText,
            style: TextStyle(
              fontWeight: FontWeight.w600,
              color: destructive
                  ? AppColors.primaryElementError
                  : AppColors.primaryElement,
            ),
          ),
        ),
      ],
    ),
  );
  return result ?? false;
}
