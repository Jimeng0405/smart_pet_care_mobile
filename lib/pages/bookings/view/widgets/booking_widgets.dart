import 'package:flutter/material.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:smart_pet_care/common/models/entities.dart';
import 'package:smart_pet_care/common/utils/app_colors.dart';
import 'package:smart_pet_care/common/utils/booking_format.dart';
import 'package:smart_pet_care/common/utils/date_format.dart';
import 'package:smart_pet_care/common/widgets/app_shadow.dart';
import 'package:smart_pet_care/common/widgets/text_widgets.dart';
import 'package:smart_pet_care/pages/reminders/view/widgets/reminder_widgets.dart';

// ----------------------------------------------------------------------------
// shared pieces
// (boxes , chips , form fields and pickers come from reminder_widgets.dart)
// ----------------------------------------------------------------------------

// bold section title with the screen padding , optional button on the right
Widget sectionTitle(String text, {Widget? trailing}) {
  return Padding(
    padding: EdgeInsets.fromLTRB(20.w, 20.h, 20.w, 10.h),
    child: Row(
      children: [
        Expanded(
          child: Text(
            text,
            style: TextStyle(
              fontSize: 16.sp,
              fontWeight: FontWeight.w600,
              color: AppColors.primaryText,
            ),
          ),
        ),
        ?trailing,
      ],
    ),
  );
}

// white rounded box with the screen padding , for the detail pages
Widget infoCard({required List<Widget> children, EdgeInsets? padding}) {
  return Container(
    margin: EdgeInsets.symmetric(horizontal: 20.w),
    padding: padding ?? EdgeInsets.all(16.w),
    width: double.infinity,
    decoration: appBoxShadow(color: AppColors.primaryBackground),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: children,
    ),
  );
}

// icon + label + value , exp : the date / pets / price rows of a booking
Widget infoRow(IconData icon, String label, String? value, {Widget? trailing}) {
  if (value == null || value.trim().isEmpty) return const SizedBox.shrink();
  return Padding(
    padding: EdgeInsets.symmetric(vertical: 6.h),
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, size: 20.sp, color: AppColors.primarySecondaryElementText),
        SizedBox(width: 12.w),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: TextStyle(
                  fontSize: 12.sp,
                  color: AppColors.primaryThirdElementText,
                ),
              ),
              SizedBox(height: 2.h),
              Text(
                value,
                style: TextStyle(fontSize: 14.sp, color: AppColors.primaryText),
              ),
            ],
          ),
        ),
        ?trailing,
      ],
    ),
  );
}

// round light icon , exp : the booking type on a card
Widget roundIcon(IconData icon, {Color? color, double size = 44}) {
  Color iconColor = color ?? AppColors.primaryElement;
  return Container(
    width: size.w,
    height: size.w,
    decoration: BoxDecoration(
      shape: BoxShape.circle,
      color: iconColor.withValues(alpha: 0.1),
    ),
    child: Icon(icon, size: (size * 0.5).sp, color: iconColor),
  );
}

// photo when there is one , else the first letters of the name
Widget personAvatar(String? name, String? url, {double size = 48}) {
  String initials = (name ?? "?")
      .trim()
      .split(RegExp(r'\s+'))
      .where((w) => w.isNotEmpty)
      .take(2)
      .map((w) => w[0].toUpperCase())
      .join();
  return CircleAvatar(
    radius: (size / 2).w,
    backgroundColor: AppColors.primaryElement.withValues(alpha: 0.12),
    foregroundImage: url == null || url.isEmpty ? null : NetworkImage(url),
    child: Text(
      initials.isEmpty ? "?" : initials,
      style: TextStyle(
        fontSize: (size * 0.36).sp,
        fontWeight: FontWeight.w600,
        color: AppColors.primaryElement,
      ),
    ),
  );
}

// ★ 4.7 (12) , "New" without reviews
Widget ratingLabel(double rating, int count, {double size = 13}) {
  return Row(
    mainAxisSize: MainAxisSize.min,
    children: [
      Icon(Icons.star_rounded, size: (size + 3).sp, color: Colors.amber),
      SizedBox(width: 2.w),
      Text(
        ratingText(rating, count),
        style: TextStyle(
          fontSize: size.sp,
          fontWeight: FontWeight.w600,
          color: AppColors.primaryText,
        ),
      ),
    ],
  );
}

// 5 stars , tap one to rate (onChanged null = read only)
Widget starRow(int rating, {void Function(int)? onChanged, double size = 32}) {
  return Row(
    mainAxisSize: MainAxisSize.min,
    children: [
      for (int i = 1; i <= 5; i++)
        GestureDetector(
          onTap: onChanged == null ? null : () => onChanged(i),
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 2.w),
            child: Icon(
              i <= rating ? Icons.star_rounded : Icons.star_outline_rounded,
              size: size.sp,
              color: Colors.amber,
            ),
          ),
        ),
    ],
  );
}

// small rounded button , filled (primary) or outlined
Widget smallButton({
  required String label,
  required void Function()? onTap,
  IconData? icon,
  bool filled = false,
  Color? color,
}) {
  Color main = color ?? AppColors.primaryElement;
  Color text = filled ? AppColors.primaryElementText : main;
  return Material(
    color: filled ? main : AppColors.primaryBackground,
    borderRadius: BorderRadius.circular(12.r),
    child: InkWell(
      borderRadius: BorderRadius.circular(12.r),
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 11.h),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12.r),
          border: Border.all(
            color: onTap == null ? AppColors.primaryFourthElementText : main,
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (icon != null) ...[
              Icon(
                icon,
                size: 18.sp,
                color: onTap == null ? AppColors.primaryThirdElementText : text,
              ),
              SizedBox(width: 6.w),
            ],
            Flexible(
              child: Text(
                label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w600,
                  color: onTap == null
                      ? AppColors.primaryThirdElementText
                      : text,
                ),
              ),
            ),
          ],
        ),
      ),
    ),
  );
}

// a row of buttons that share the width
Widget buttonRow(List<Widget> buttons) {
  return Padding(
    padding: EdgeInsets.symmetric(horizontal: 20.w),
    child: Row(
      children: [
        for (int i = 0; i < buttons.length; i++) ...[
          if (i > 0) SizedBox(width: 10.w),
          Expanded(child: buttons[i]),
        ],
      ],
    ),
  );
}

// full width saving overlay over a form
Widget savingOverlay() {
  return Positioned.fill(
    child: ColoredBox(
      color: Color(0x33FFFFFF),
      child: Center(
        child: CircularProgressIndicator(color: AppColors.primaryElement),
      ),
    ),
  );
}

// ----------------------------------------------------------------------------
// My Bookings
// ----------------------------------------------------------------------------

// the three ways to book : Vets / Sitters / Hotels
Widget bookingEntryCards({
  required void Function() onVets,
  required void Function() onSitters,
  required void Function() onHotels,
}) {
  Widget card(
    String title,
    String subtitle,
    IconData icon,
    Color color,
    void Function() onTap,
  ) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 14.h),
          decoration: appBoxShadow(color: AppColors.primaryBackground),
          child: Column(
            children: [
              roundIcon(icon, color: color, size: 46),
              SizedBox(height: 8.h),
              Text(
                title,
                style: TextStyle(
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w600,
                  color: AppColors.primaryText,
                ),
              ),
              SizedBox(height: 2.h),
              Text(
                subtitle,
                textAlign: TextAlign.center,
                maxLines: 2,
                style: TextStyle(
                  fontSize: 11.sp,
                  color: AppColors.primarySecondaryElementText,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  return Padding(
    padding: EdgeInsets.symmetric(horizontal: 20.w),
    child: Row(
      children: [
        card(
          "Vets",
          "Find a clinic",
          Icons.local_hospital_outlined,
          AppColors.primaryElementError,
          onVets,
        ),
        SizedBox(width: 10.w),
        card(
          "Sitters",
          "Book a sitter",
          Icons.person_outline,
          AppColors.primaryElement,
          onSitters,
        ),
        SizedBox(width: 10.w),
        card(
          "Hotels",
          "Pet boarding",
          Icons.hotel_outlined,
          AppColors.primaryElementStatus,
          onHotels,
        ),
      ],
    ),
  );
}

// banner for an approved sitter : open the sitter requests
Widget sitterModeBanner({
  required int pending,
  required void Function() onTap,
}) {
  return GestureDetector(
    onTap: onTap,
    child: Container(
      margin: EdgeInsets.symmetric(horizontal: 20.w),
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 14.h),
      decoration: BoxDecoration(
        color: AppColors.primaryElement,
        borderRadius: BorderRadius.circular(15.r),
      ),
      child: Row(
        children: [
          Icon(
            Icons.work_outline,
            color: AppColors.primaryElementText,
            size: 24.sp,
          ),
          SizedBox(width: 12.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Sitter mode",
                  style: TextStyle(
                    fontSize: 15.sp,
                    fontWeight: FontWeight.w600,
                    color: AppColors.primaryElementText,
                  ),
                ),
                Text(
                  pending == 0
                      ? "Your booking requests & availability"
                      : "$pending new request${pending == 1 ? "" : "s"} waiting",
                  style: TextStyle(
                    fontSize: 12.sp,
                    color: AppColors.primaryElementText.withValues(alpha: 0.85),
                  ),
                ),
              ],
            ),
          ),
          if (pending > 0)
            Container(
              padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 3.h),
              decoration: BoxDecoration(
                color: AppColors.primaryElementText,
                borderRadius: BorderRadius.circular(10.r),
              ),
              child: Text(
                "$pending",
                style: TextStyle(
                  fontSize: 12.sp,
                  fontWeight: FontWeight.w700,
                  color: AppColors.primaryElement,
                ),
              ),
            ),
          SizedBox(width: 6.w),
          Icon(
            Icons.chevron_right,
            color: AppColors.primaryElementText,
            size: 22.sp,
          ),
        ],
      ),
    ),
  );
}

// Upcoming | Pending | Completed | Cancelled with counts , scrolls sideways on small phones
Widget statusTabs({
  required List<(String value, String label)> tabs,
  required String selected,
  required int Function(String tab) count,
  required void Function(String tab) onSelect,
}) {
  return SizedBox(
    height: 40.h,
    child: ListView(
      scrollDirection: Axis.horizontal,
      padding: EdgeInsets.symmetric(horizontal: 20.w),
      children: [
        for (var (value, label) in tabs) ...[
          if (value != tabs.first.$1) SizedBox(width: 8.w),
          selectChip(
            label: count(value) > 0 ? "$label · ${count(value)}" : label,
            selected: selected == value,
            onTap: () => onSelect(value),
          ),
        ],
      ],
    ),
  );
}

// All | Vet | Sitter | Hotel
Widget typeFilterBar({
  required String? selected,
  required void Function(String? type) onSelect,
}) {
  Widget chip(String label, String? value, IconData? icon) {
    bool isSelected = selected == value;
    return GestureDetector(
      onTap: () => onSelect(value),
      child: Padding(
        padding: EdgeInsets.only(right: 16.w),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (icon != null) ...[
              Icon(
                icon,
                size: 16.sp,
                color: isSelected
                    ? AppColors.primaryElement
                    : AppColors.primaryThirdElementText,
              ),
              SizedBox(width: 4.w),
            ],
            Text(
              label,
              style: TextStyle(
                fontSize: 13.sp,
                fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
                color: isSelected
                    ? AppColors.primaryElement
                    : AppColors.primarySecondaryElementText,
                decoration: isSelected ? TextDecoration.underline : null,
                decorationColor: AppColors.primaryElement,
              ),
            ),
          ],
        ),
      ),
    );
  }

  return Padding(
    padding: EdgeInsets.symmetric(horizontal: 20.w),
    child: SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          chip("All types", null, null),
          for (var (value, label, icon) in bookingTypes)
            chip(label, value, icon),
        ],
      ),
    ),
  );
}

// one booking : type icon , title , who , when , pets , status
Widget bookingCard({
  required BookingItem booking,
  required void Function() onTap,
}) {
  Color statusColor = bookingStatusColor(booking.status);
  return GestureDetector(
    onTap: onTap,
    child: plainCard(
      Padding(
        padding: EdgeInsets.all(14.w),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            booking.type == "sitter"
                ? personAvatar(
                    bookingCounterpart(booking),
                    booking.isSitterView ? null : booking.sitter_avatar,
                    size: 44,
                  )
                : roundIcon(bookingTypeIcon(booking.type)),
            SizedBox(width: 12.w),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          bookingTitle(booking),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: 15.sp,
                            fontWeight: FontWeight.w600,
                            color: AppColors.primaryText,
                          ),
                        ),
                      ),
                      SizedBox(width: 8.w),
                      statusBadge(
                        bookingStatusLabel(booking.status, type: booking.type),
                        statusColor,
                      ),
                    ],
                  ),
                  SizedBox(height: 3.h),
                  Text(
                    bookingCounterpart(booking),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 13.sp,
                      color: AppColors.primarySecondaryElementText,
                    ),
                  ),
                  SizedBox(height: 6.h),
                  _iconText(Icons.schedule, bookingWhen(booking)),
                  if (booking.pets.isNotEmpty) ...[
                    SizedBox(height: 3.h),
                    _iconText(Icons.pets, booking.petNames),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    ),
  );
}

Widget _iconText(IconData icon, String text) {
  return Row(
    children: [
      Icon(icon, size: 14.sp, color: AppColors.primaryThirdElementText),
      SizedBox(width: 5.w),
      Expanded(
        child: Text(
          text,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: TextStyle(
            fontSize: 12.sp,
            color: AppColors.primarySecondaryElementText,
          ),
        ),
      ),
    ],
  );
}

// empty list with an icon
Widget emptyState(IconData icon, String title, String subtitle) {
  return reminderMessageBox(
    child: Column(
      children: [
        Icon(icon, size: 40.sp, color: AppColors.primaryElement),
        SizedBox(height: 8.h),
        text16Normal(text: title, color: AppColors.primaryText),
        SizedBox(height: 4.h),
        Text(
          subtitle,
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 14.sp,
            color: AppColors.primarySecondaryElementText,
          ),
        ),
      ],
    ),
  );
}

// ----------------------------------------------------------------------------
// booking detail
// ----------------------------------------------------------------------------

// vertical status timeline , newest at the bottom
Widget statusTimeline(List<BookingTimelineEntry> entries, {String? type}) {
  return Column(
    children: [
      for (int i = 0; i < entries.length; i++)
        IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              SizedBox(
                width: 28.w,
                child: Column(
                  children: [
                    Container(
                      width: 24.w,
                      height: 24.w,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: bookingStatusColor(entries[i].status)
                            .withValues(alpha: 0.12),
                      ),
                      child: Icon(
                        bookingStatusIcon(entries[i].status),
                        size: 14.sp,
                        color: bookingStatusColor(entries[i].status),
                      ),
                    ),
                    if (i < entries.length - 1)
                      Expanded(
                        child: Container(
                          width: 2,
                          margin: EdgeInsets.symmetric(vertical: 2.h),
                          color: AppColors.primaryFourthElementText,
                        ),
                      ),
                  ],
                ),
              ),
              SizedBox(width: 10.w),
              Expanded(
                child: Padding(
                  padding: EdgeInsets.only(
                    bottom: i < entries.length - 1 ? 14.h : 0,
                    top: 2.h,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        bookingStatusLabel(entries[i].status, type: type),
                        style: TextStyle(
                          fontSize: 14.sp,
                          fontWeight: FontWeight.w600,
                          color: AppColors.primaryText,
                        ),
                      ),
                      if (entries[i].createdAtLocal != null)
                        Text(
                          formatDayTime(entries[i].createdAtLocal!),
                          style: TextStyle(
                            fontSize: 12.sp,
                            color: AppColors.primaryThirdElementText,
                          ),
                        ),
                      if (entries[i].note != null &&
                          entries[i].note!.isNotEmpty) ...[
                        SizedBox(height: 2.h),
                        Text(
                          entries[i].note!,
                          style: TextStyle(
                            fontSize: 13.sp,
                            color: AppColors.primarySecondaryElementText,
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
    ],
  );
}

// ----------------------------------------------------------------------------
// sitters
// ----------------------------------------------------------------------------

// one sitter in the list : photo , name , badge , rating , area , services , price
Widget sitterCard({
  required SitterItem sitter,
  required void Function() onTap,
}) {
  return GestureDetector(
    onTap: onTap,
    child: plainCard(
      Padding(
        padding: EdgeInsets.all(14.w),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            personAvatar(sitter.name, sitter.avatar, size: 54),
            SizedBox(width: 12.w),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Flexible(
                        child: Text(
                          sitter.name ?? "Sitter",
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: 15.sp,
                            fontWeight: FontWeight.w600,
                            color: AppColors.primaryText,
                          ),
                        ),
                      ),
                      if (sitter.approved) ...[
                        SizedBox(width: 4.w),
                        Icon(
                          Icons.verified,
                          size: 16.sp,
                          color: AppColors.primaryElement,
                        ),
                      ],
                      const Spacer(),
                      ratingLabel(sitter.rating, sitter.review_count),
                    ],
                  ),
                  SizedBox(height: 3.h),
                  _iconText(
                    Icons.location_on_outlined,
                    [
                      if (sitter.distance_km != null)
                        formatDistance(sitter.distance_km),
                      ?sitter.service_area,
                    ].join(" · "),
                  ),
                  SizedBox(height: 3.h),
                  _iconText(
                    Icons.pets,
                    sitter.animal_types.map(animalLabel).join(", "),
                  ),
                  SizedBox(height: 8.h),
                  Row(
                    children: [
                      Expanded(
                        child: Wrap(
                          spacing: 4.w,
                          runSpacing: 4.h,
                          children: [
                            for (var s in sitter.services.take(3))
                              Icon(
                                serviceIcon(s.service),
                                size: 16.sp,
                                color: AppColors.primarySecondaryElementText,
                              ),
                          ],
                        ),
                      ),
                      if (sitter.min_price != null)
                        Text(
                          "from ${formatPrice(sitter.min_price)}",
                          style: TextStyle(
                            fontSize: 13.sp,
                            fontWeight: FontWeight.w600,
                            color: AppColors.primaryElement,
                          ),
                        ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    ),
  );
}

// ----------------------------------------------------------------------------
// vets & hotels
// ----------------------------------------------------------------------------

// open now / closed / no hours
Widget openBadge(bool? open) {
  if (open == null) return const SizedBox.shrink();
  return statusBadge(
    open ? "Open now" : "Closed",
    open ? AppColors.primaryElementStatus : AppColors.primaryElementError,
  );
}

// one clinic / hotel in the list
Widget placeCard({
  required PlaceItem place,
  required String type,
  required void Function() onTap,
  bool selected = false,
}) {
  return GestureDetector(
    onTap: onTap,
    child: Container(
      width: double.infinity,
      decoration: appBoxShadow(
        color: AppColors.primaryBackground,
        boxBorder: selected
            ? Border.all(color: AppColors.primaryElement, width: 1.5)
            : null,
      ),
      padding: EdgeInsets.all(14.w),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          roundIcon(
            bookingTypeIcon(type),
            color: type == "vet"
                ? AppColors.primaryElementError
                : AppColors.primaryElementStatus,
          ),
          SizedBox(width: 12.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  place.name,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 15.sp,
                    fontWeight: FontWeight.w600,
                    color: AppColors.primaryText,
                  ),
                ),
                SizedBox(height: 3.h),
                _iconText(
                  Icons.location_on_outlined,
                  [
                    if (place.distanceKm != null)
                      formatDistance(place.distanceKm),
                    place.address ?? "Address not on the map",
                  ].join(" · "),
                ),
                SizedBox(height: 6.h),
                Wrap(
                  spacing: 6.w,
                  runSpacing: 4.h,
                  children: [
                    openBadge(place.openNow),
                    for (var s in place.services)
                      statusBadge(
                        vetServiceLabel(s),
                        AppColors.primarySecondaryElementText,
                      ),
                    if (place.phone == null)
                      statusBadge(
                        "No phone on map",
                        AppColors.primaryThirdElementText,
                      ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    ),
  );
}
