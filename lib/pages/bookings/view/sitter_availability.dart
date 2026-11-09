import 'package:flutter/material.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:smart_pet_care/common/utils/app_colors.dart';
import 'package:smart_pet_care/common/utils/date_format.dart';
import 'package:smart_pet_care/common/widgets/app_bar.dart';
import 'package:smart_pet_care/common/widgets/button_widgets.dart';
import 'package:smart_pet_care/common/widgets/page_loader.dart';
import 'package:smart_pet_care/common/widgets/popup_messages.dart';
import 'package:smart_pet_care/common/widgets/text_widgets.dart';
import 'package:smart_pet_care/main.dart';
import 'package:smart_pet_care/pages/bookings/controller/booking_actions.dart';
import 'package:smart_pet_care/pages/bookings/repo/bookings_repo.dart';
import 'package:smart_pet_care/pages/bookings/view/widgets/booking_widgets.dart';
import 'package:smart_pet_care/pages/reminders/view/widgets/reminder_widgets.dart';

// sitter mode : tap the days I can't take bookings (the next 3 months) , then Save
class SitterAvailability extends StatefulWidget {
  const SitterAvailability({super.key});

  @override
  State<SitterAvailability> createState() => _SitterAvailabilityState();
}

const _months = 3;
const _weekdayHeaders = ["M", "T", "W", "T", "F", "S", "S"];

class _SitterAvailabilityState extends State<SitterAvailability> {
  // 'YYYY-MM-DD'
  Set<String> _busy = {};
  bool _loading = true;
  bool _saving = false;
  String? _error;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    try {
      var profile = await BookingsRepo.getMySitterProfile();
      if (!mounted) return;
      setState(() {
        _busy = (profile?.unavailable_dates ?? []).toSet();
        _loading = false;
        _error = null;
      });
    } catch (e) {
      if (mounted) {
        setState(() {
          _loading = false;
          _error = BookingActions.errorMessage(e);
        });
      }
    }
  }

  Future<void> _save() async {
    setState(() => _saving = true);
    try {
      DateTime today = dateOnly(DateTime.now());
      var dates =
          _busy.map(DateTime.parse).where((d) => !d.isBefore(today)).toList()
            ..sort();
      await BookingsRepo.saveAvailability(dates);
      toastInfo(msg: "Availability saved");
      navKey.currentState?.pop();
    } catch (e) {
      toastInfo(msg: BookingActions.errorMessage(e));
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    Widget body;
    if (_loading) {
      body = Center(
        child: CircularProgressIndicator(color: AppColors.primaryElement),
      );
    } else if (_error != null) {
      body = Center(child: reminderError(_error!, _load));
    } else {
      DateTime today = dateOnly(DateTime.now());
      body = ListView(
        padding: EdgeInsets.only(top: 12.h, bottom: 110.h),
        children: [
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 20.w),
            child: text14Normal(
              text: "Tap the days you are NOT available. Owners can't book you on those days.",
            ),
          ),
          for (int m = 0; m < _months; m++)
            _month(DateTime(today.year, today.month + m), today),
        ],
      );
    }

    return PageLoader(
      loading: _saving,
      child: Scaffold(
        backgroundColor: AppColors.primarySecondaryBackground,
        appBar: buildAppBar(title: "My availability"),
        body: SafeArea(child: body),
        bottomNavigationBar: _loading || _error != null
            ? null
            : SafeArea(
                child: Padding(
                  padding: EdgeInsets.symmetric(vertical: 8.h),
                  child: Center(
                    child: appButton(
                      buttonName: "Save",
                      func: _saving ? null : _save,
                    ),
                  ),
                ),
              ),
      ),
    );
  }

  Widget _month(DateTime month, DateTime today) {
    int daysInMonth = DateTime(month.year, month.month + 1, 0).day;
    // blank boxes before the 1st , Monday first
    int lead = month.weekday - 1;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        sectionTitle(formatMonthYear(month)),
        infoCard(
          padding: EdgeInsets.all(10.w),
          children: [
            Row(
              children: [
                for (var h in _weekdayHeaders)
                  Expanded(
                    child: Center(
                      child: Text(
                        h,
                        style: TextStyle(
                          fontSize: 12.sp,
                          color: AppColors.primaryThirdElementText,
                        ),
                      ),
                    ),
                  ),
              ],
            ),
            SizedBox(height: 6.h),
            GridView.count(
              crossAxisCount: 7,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              mainAxisSpacing: 4.h,
              crossAxisSpacing: 4.w,
              children: [
                for (int i = 0; i < lead; i++) const SizedBox.shrink(),
                for (int d = 1; d <= daysInMonth; d++)
                  _day(DateTime(month.year, month.month, d), today),
              ],
            ),
          ],
        ),
      ],
    );
  }

  Widget _day(DateTime day, DateTime today) {
    bool past = day.isBefore(today);
    String key = formatApiDate(day);
    bool busy = _busy.contains(key);
    return GestureDetector(
      onTap: past
          ? null
          : () => setState(() {
              if (!_busy.remove(key)) _busy.add(key);
            }),
      child: Container(
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: busy
              ? AppColors.primaryElementError.withValues(alpha: 0.85)
              : Colors.transparent,
          border: isSameDay(day, today)
              ? Border.all(color: AppColors.primaryElement)
              : null,
        ),
        child: Center(
          child: Text(
            "${day.day}",
            style: TextStyle(
              fontSize: 13.sp,
              color: past
                  ? AppColors.primaryFourthElementText
                  : busy
                  ? AppColors.primaryElementText
                  : AppColors.primaryText,
              decoration: busy ? TextDecoration.lineThrough : null,
              decorationColor: AppColors.primaryElementText,
            ),
          ),
        ),
      ),
    );
  }
}
