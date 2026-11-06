import 'package:flutter/material.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:smart_pet_care/common/models/entities.dart';
import 'package:smart_pet_care/common/routes/app_routes_names.dart';
import 'package:smart_pet_care/common/services/location_service.dart';
import 'package:smart_pet_care/common/utils/app_colors.dart';
import 'package:smart_pet_care/common/utils/booking_format.dart';
import 'package:smart_pet_care/common/utils/date_format.dart';
import 'package:smart_pet_care/common/widgets/app_bar.dart';
import 'package:smart_pet_care/common/widgets/button_widgets.dart';
import 'package:smart_pet_care/common/widgets/text_widgets.dart';
import 'package:smart_pet_care/main.dart';
import 'package:smart_pet_care/pages/bookings/controller/booking_actions.dart';
import 'package:smart_pet_care/pages/bookings/repo/bookings_repo.dart';
import 'package:smart_pet_care/pages/bookings/view/widgets/booking_widgets.dart';
import 'package:smart_pet_care/pages/reminders/view/widgets/reminder_widgets.dart';

// one sitter : photo , bio , experience , animals , services + prices , area ,
// rating , verified badge , the next two weeks , reviews , Book button
// route argument : the sitter id
class SitterProfile extends StatefulWidget {
  const SitterProfile({super.key});

  @override
  State<SitterProfile> createState() => _SitterProfileState();
}

class _SitterProfileState extends State<SitterProfile> {
  int? _id;
  SitterItem? _sitter;
  String? _error;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_id != null) return;
    var args = ModalRoute.of(context)?.settings.arguments;
    _id = args is int ? args : null;
    _load();
  }

  Future<void> _load() async {
    if (_id == null) return;
    try {
      var me = LocationService.last;
      var sitter = await BookingsRepo.getSitter(
        _id!,
        lat: me?.latitude,
        lng: me?.longitude,
      );
      if (!mounted) return;
      if (sitter == null) throw Exception("Sitter not found");
      setState(() {
        _sitter = sitter;
        _error = null;
      });
    } catch (e) {
      if (mounted) setState(() => _error = BookingActions.errorMessage(e));
    }
  }

  @override
  Widget build(BuildContext context) {
    var sitter = _sitter;
    Widget body;
    if (sitter == null && _error != null) {
      body = Center(child: reminderError(_error!, _load));
    } else if (sitter == null) {
      body = Center(
        child: CircularProgressIndicator(color: AppColors.primaryElement),
      );
    } else {
      body = ListView(
        padding: EdgeInsets.only(top: 16.h, bottom: 110.h),
        children: [
          _header(sitter),
          if (sitter.bio != null) ...[
            sectionTitle("About"),
            infoCard(children: [text14Normal(text: sitter.bio!)]),
          ],
          sectionTitle("Services"),
          infoCard(
            padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
            children: [
              for (var s in sitter.services)
                Padding(
                  padding: EdgeInsets.symmetric(vertical: 8.h),
                  child: Row(
                    children: [
                      Icon(
                        serviceIcon(s.service),
                        size: 20.sp,
                        color: AppColors.primaryElement,
                      ),
                      SizedBox(width: 12.w),
                      Expanded(
                        child: Text(
                          serviceLabel(s.service),
                          style: TextStyle(fontSize: 14.sp),
                        ),
                      ),
                      Text(
                        "${formatPrice(s.price)} ${unitLabel(s.unit)}",
                        style: TextStyle(
                          fontSize: 14.sp,
                          fontWeight: FontWeight.w600,
                          color: AppColors.primaryText,
                        ),
                      ),
                    ],
                  ),
                ),
            ],
          ),
          sectionTitle("Next 2 weeks"),
          _availability(sitter),
          sectionTitle("Reviews (${sitter.review_count})"),
          if (sitter.reviews.isEmpty)
            reminderMessageBox(child: text14Normal(text: "No reviews yet"))
          else
            cardList([
              for (var r in sitter.reviews)
                plainCard(
                  Padding(
                    padding: EdgeInsets.all(14.w),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            starRow(r.rating ?? 0, size: 16),
                            const Spacer(),
                            if (r.createdAtLocal != null)
                              Text(
                                formatFullDate(r.createdAtLocal!),
                                style: TextStyle(
                                  fontSize: 11.sp,
                                  color: AppColors.primaryThirdElementText,
                                ),
                              ),
                          ],
                        ),
                        if (r.comment != null) ...[
                          SizedBox(height: 6.h),
                          Text(r.comment!, style: TextStyle(fontSize: 14.sp)),
                        ],
                        SizedBox(height: 4.h),
                        Text(
                          r.user_name ?? "Pet owner",
                          style: TextStyle(
                            fontSize: 12.sp,
                            color: AppColors.primarySecondaryElementText,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
            ]),
        ],
      );
    }

    return Scaffold(
      backgroundColor: AppColors.primarySecondaryBackground,
      appBar: buildAppBar(title: "Sitter"),
      body: SafeArea(child: body),
      bottomNavigationBar: sitter == null || sitter.is_me
          ? null
          : SafeArea(
              child: Padding(
                padding: EdgeInsets.fromLTRB(0, 8.h, 0, 8.h),
                child: Center(
                  child: appButton(
                    buttonName:
                        "Book ${sitter.name?.split(" ").first ?? "sitter"}",
                    func: () => navKey.currentState?.pushNamed(
                      AppRoutesNames.SITTER_BOOKING,
                      arguments: sitter,
                    ),
                  ),
                ),
              ),
            ),
    );
  }

  Widget _header(SitterItem sitter) {
    return infoCard(
      children: [
        Row(
          children: [
            personAvatar(sitter.name, sitter.avatar, size: 72),
            SizedBox(width: 14.w),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Flexible(
                        child: Text(
                          sitter.name ?? "Sitter",
                          style: TextStyle(
                            fontSize: 18.sp,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                      if (sitter.approved) ...[
                        SizedBox(width: 6.w),
                        Icon(
                          Icons.verified,
                          size: 18.sp,
                          color: AppColors.primaryElement,
                        ),
                      ],
                    ],
                  ),
                  if (sitter.approved)
                    Text(
                      "Verified by Smart Pet Care",
                      style: TextStyle(
                        fontSize: 12.sp,
                        color: AppColors.primaryElement,
                      ),
                    ),
                  SizedBox(height: 4.h),
                  ratingLabel(sitter.rating, sitter.review_count, size: 14),
                ],
              ),
            ),
          ],
        ),
        SizedBox(height: 10.h),
        infoRow(
          Icons.location_on_outlined,
          "Service area",
          [
            ?sitter.service_area,
            if (sitter.distance_km != null)
              "${formatDistance(sitter.distance_km)} away",
          ].join(" · "),
        ),
        infoRow(
          Icons.workspace_premium_outlined,
          "Experience",
          "${sitter.experience_years} year${sitter.experience_years == 1 ? "" : "s"}",
        ),
        infoRow(
          Icons.pets,
          "Takes care of",
          sitter.animal_types.map(animalLabel).join(", "),
        ),
        if (sitter.is_me) ...[
          SizedBox(height: 6.h),
          statusBadge("This is your profile", AppColors.primaryElement),
        ],
      ],
    );
  }

  // 14 small day boxes , grey + crossed = not available
  Widget _availability(SitterItem sitter) {
    DateTime today = dateOnly(DateTime.now());
    Set<String> busy = sitter.unavailable_dates.toSet();
    return infoCard(
      children: [
        Wrap(
          spacing: 6.w,
          runSpacing: 6.h,
          children: [
            for (int i = 0; i < 14; i++)
              () {
                DateTime day = DateTime(today.year, today.month, today.day + i);
                bool free = !busy.contains(formatApiDate(day));
                return Container(
                  width: 38.w,
                  padding: EdgeInsets.symmetric(vertical: 6.h),
                  decoration: BoxDecoration(
                    color: free
                        ? AppColors.primaryElementStatus.withValues(alpha: 0.12)
                        : AppColors.primaryFourthElementText.withValues(
                            alpha: 0.4,
                          ),
                    borderRadius: BorderRadius.circular(8.r),
                  ),
                  child: Column(
                    children: [
                      Text(
                        formatShortDate(day).substring(0, 3),
                        style: TextStyle(
                          fontSize: 10.sp,
                          color: AppColors.primarySecondaryElementText,
                        ),
                      ),
                      Text(
                        "${day.day}",
                        style: TextStyle(
                          fontSize: 14.sp,
                          fontWeight: FontWeight.w600,
                          color: free
                              ? AppColors.primaryText
                              : AppColors.primaryThirdElementText,
                          decoration: free ? null : TextDecoration.lineThrough,
                        ),
                      ),
                    ],
                  ),
                );
              }(),
          ],
        ),
        SizedBox(height: 8.h),
        text14Normal(text: "Crossed out days are not available."),
      ],
    );
  }
}
