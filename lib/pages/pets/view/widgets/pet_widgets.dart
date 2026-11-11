import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:smart_pet_care/common/models/entities.dart';
import 'package:smart_pet_care/common/utils/app_colors.dart';
import 'package:smart_pet_care/common/utils/app_locale.dart';
import 'package:smart_pet_care/common/utils/date_format.dart';
import 'package:smart_pet_care/common/utils/pet_format.dart';
import 'package:smart_pet_care/common/widgets/app_shadow.dart';
import 'package:smart_pet_care/pages/reminders/view/widgets/reminder_widgets.dart';
import 'package:smart_pet_care/common/utils/constants.dart';

// round pet photo , the species icon when there is none or it fails to load
// file : a photo picked on the form that is not uploaded yet
Widget petPhoto({String? url, File? file, String? species, double size = 56}) {
  Widget fallback = Container(
    width: size.w,
    height: size.w,
    color: AppColors.primaryElement.withValues(alpha: 0.1),
    child: Icon(
      speciesIcon(species),
      size: (size * 0.45).sp,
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

// Dog · Corgi · 2 yrs 3 mos
String petSummary(PetItem pet) {
  return [
    speciesLabel(pet.species),
    pet.breed,
    if (pet.dob != null) pet.ageText,
  ].where((s) => s != null && s.isNotEmpty).join(" · ");
}

// one row on My pets : photo , name , summary , lost badge
Widget petListCard({required PetItem pet, required void Function() onTap}) {
  return GestureDetector(
    onTap: onTap,
    child: Container(
      margin: EdgeInsets.fromLTRB(20.w, 0, 20.w, 10.h),
      padding: EdgeInsets.all(12.w),
      decoration: appBoxShadow(color: AppColors.primaryBackground),
      child: Row(
        children: [
          petPhoto(url: pet.photo_url, species: pet.species, size: 56),
          SizedBox(width: 12.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Flexible(
                      child: Text(
                        pet.name ?? "",
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: 16.sp,
                          fontWeight: FontWeight.w600,
                          color: AppColors.primaryText,
                        ),
                      ),
                    ),
                    if (pet.gender != "unknown") ...[
                      SizedBox(width: 4.w),
                      Icon(
                        genderIcon(pet.gender),
                        size: 16.sp,
                        color: AppColors.primarySecondaryElementText,
                      ),
                    ],
                  ],
                ),
                SizedBox(height: 2.h),
                Text(
                  petSummary(pet),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 13.sp,
                    color: AppColors.primarySecondaryElementText,
                  ),
                ),
                if (pet.lost) ...[
                  SizedBox(height: 6.h),
                  statusBadge(tr.lostBadge, AppColors.primaryElementError),
                ],
              ],
            ),
          ),
          Icon(Icons.chevron_right, color: AppColors.primaryThirdElementText),
        ],
      ),
    ),
  );
}

// small labelled value on the pet page , exp : Weight / 4.5 kg
Widget petInfoChip({
  required IconData icon,
  required String label,
  required String value,
}) {
  return Container(
    padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 10.h),
    decoration: BoxDecoration(
      color: AppColors.primaryElement.withValues(alpha: 0.08),
      borderRadius: BorderRadius.circular(14.r),
    ),
    child: Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 18.sp, color: AppColors.primaryElement),
        SizedBox(width: 8.w),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              label,
              style: TextStyle(
                fontSize: 11.sp,
                color: AppColors.primarySecondaryElementText,
              ),
            ),
            Text(
              value,
              style: TextStyle(
                fontSize: 14.sp,
                fontWeight: FontWeight.w600,
                color: AppColors.primaryText,
              ),
            ),
          ],
        ),
      ],
    ),
  );
}

// one vaccination record : vaccine , date given , next due (red when due)
Widget vaccinationTile(VaccinationItem vaccination) {
  DateTime? given = vaccination.dateGiven;
  DateTime? due = vaccination.nextDue;
  return Padding(
    padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 12.h),
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        reminderTypeAvatar("vaccination"),
        SizedBox(width: 12.w),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                vaccination.vaccine ?? "",
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: 15.sp,
                  fontWeight: FontWeight.w500,
                  color: AppColors.primaryText,
                ),
              ),
              if (given != null) ...[
                SizedBox(height: 2.h),
                Text(
                  tr.givenOn(formatFullDate(given)),
                  style: TextStyle(
                    fontSize: 12.sp,
                    color: AppColors.primarySecondaryElementText,
                  ),
                ),
              ],
              if ((vaccination.notes ?? "").isNotEmpty) ...[
                SizedBox(height: 2.h),
                Text(
                  vaccination.notes!,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 12.sp,
                    color: AppColors.primaryThirdElementText,
                  ),
                ),
              ],
              if (due != null) ...[
                SizedBox(height: 6.h),
                Row(
                  children: [
                    statusBadge(
                      tr.nextDueOn(formatFullDate(due)),
                      vaccination.isDue
                          ? AppColors.primaryElementError
                          : AppColors.primaryElement,
                    ),
                  ],
                ),
              ],
            ],
          ),
        ),
      ],
    ),
  );
}
