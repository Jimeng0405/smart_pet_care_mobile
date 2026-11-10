import 'package:flutter/material.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:smart_pet_care/common/models/entities.dart';
import 'package:smart_pet_care/common/utils/app_colors.dart';
import 'package:smart_pet_care/common/utils/app_locale.dart';
import 'package:smart_pet_care/common/utils/date_format.dart';
import 'package:smart_pet_care/common/utils/expense_format.dart';
import 'package:smart_pet_care/common/utils/price_format.dart';
import 'package:smart_pet_care/common/widgets/app_shadow.dart';

// green + , red - , grey 0
Color moneyColor(double value) => value > 0
    ? AppColors.primaryElementStatus
    : value < 0
    ? AppColors.primaryElementError
    : AppColors.primaryThirdElementText;

Widget _card({required Widget child, EdgeInsetsGeometry? padding}) {
  return Container(
    margin: EdgeInsets.symmetric(horizontal: 20.w),
    padding: padding ?? EdgeInsets.all(16.w),
    decoration: appBoxShadow(color: AppColors.primaryBackground),
    child: child,
  );
}

// ----------------------------------------------------------------------------
// this month : income , spending , net
// ----------------------------------------------------------------------------

Widget monthSummary({required double income, required double spending}) {
  double net = income - spending;
  Widget cell(String label, String value, Color color) => Expanded(
    child: Column(
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: 12.sp,
            color: AppColors.primarySecondaryElementText,
          ),
        ),
        SizedBox(height: 4.h),
        FittedBox(
          fit: BoxFit.scaleDown,
          child: Text(
            value,
            style: TextStyle(
              fontSize: 16.sp,
              fontWeight: FontWeight.w700,
              color: color,
            ),
          ),
        ),
      ],
    ),
  );
  Widget divider() => Container(
    width: 1,
    height: 32.h,
    color: Colors.grey.withValues(alpha: 0.2),
  );

  return _card(
    padding: EdgeInsets.symmetric(vertical: 14.h, horizontal: 8.w),
    child: Row(
      children: [
        cell(tr.expIncome, formatRM(income), AppColors.primaryElementStatus),
        divider(),
        cell(tr.expSpending, formatRM(spending), AppColors.primaryElementError),
        divider(),
        cell(tr.expNet, formatSignedRM(net), moneyColor(net)),
      ],
    ),
  );
}

// ----------------------------------------------------------------------------
// calendar : the day's net under each date
// ----------------------------------------------------------------------------

Widget expenseCalendar({
  required DateTime month,
  required DateTime gridStart,
  required DateTime selectedDay,
  required Map<DateTime, double> dayTotals,
  required bool isLoading,
  required void Function(DateTime day) onTapDay,
  required void Function(int delta) onChangeMonth,
}) {
  DateTime today = dateOnly(DateTime.now());
  DateTime lastDay = DateTime(month.year, month.month + 1, 0);
  int weeks =
      ((lastDay.difference(gridStart).inHours / 24).round() + 1 + 6) ~/ 7;

  Widget dayCell(DateTime day) {
    bool inMonth = day.month == month.month;
    bool selected = isSameDay(day, selectedDay);
    bool isToday = isSameDay(day, today);
    // only this month's days are loaded
    double? total = inMonth ? dayTotals[day] : null;

    return Expanded(
      child: GestureDetector(
        onTap: () => onTapDay(day),
        behavior: HitTestBehavior.opaque,
        child: Column(
          children: [
            Container(
              width: 32.w,
              height: 32.w,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: selected ? AppColors.primaryElement : Colors.transparent,
                border: isToday && !selected
                    ? Border.all(color: AppColors.primaryElement)
                    : null,
              ),
              child: Text(
                "${day.day}",
                style: TextStyle(
                  fontSize: 14.sp,
                  fontWeight: selected || isToday
                      ? FontWeight.w600
                      : FontWeight.normal,
                  color: selected
                      ? AppColors.primaryElementText
                      : inMonth
                      ? AppColors.primaryText
                      : AppColors.primaryFourthElementText,
                ),
              ),
            ),
            SizedBox(height: 2.h),
            SizedBox(
              height: 14.h,
              child: total == null
                  ? null
                  : FittedBox(
                      fit: BoxFit.scaleDown,
                      child: Text(
                        formatCompact(total),
                        style: TextStyle(
                          fontSize: 10.sp,
                          fontWeight: FontWeight.w600,
                          color: moneyColor(total),
                        ),
                      ),
                    ),
            ),
            SizedBox(height: 4.h),
          ],
        ),
      ),
    );
  }

  return _card(
    padding: EdgeInsets.fromLTRB(8.w, 4.h, 8.w, 8.h),
    child: Column(
      children: [
        Row(
          children: [
            IconButton(
              onPressed: () => onChangeMonth(-1),
              icon: Icon(Icons.chevron_left, color: AppColors.primaryText),
            ),
            Expanded(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    formatMonthYear(month),
                    style: TextStyle(
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w600,
                      color: AppColors.primaryText,
                    ),
                  ),
                  if (isLoading) ...[
                    SizedBox(width: 8.w),
                    SizedBox(
                      width: 12.w,
                      height: 12.w,
                      child: CircularProgressIndicator(
                        strokeWidth: 1.5,
                        color: AppColors.primaryElement,
                      ),
                    ),
                  ],
                ],
              ),
            ),
            IconButton(
              onPressed: () => onChangeMonth(1),
              icon: Icon(Icons.chevron_right, color: AppColors.primaryText),
            ),
          ],
        ),
        Row(
          children: [
            for (int weekday = 1; weekday <= 7; weekday++)
              Expanded(
                child: Center(
                  child: Text(
                    weekdayLetter(weekday),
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
        for (int week = 0; week < weeks; week++)
          Row(
            children: [
              for (int d = 0; d < 7; d++)
                dayCell(
                  DateTime(
                    gridStart.year,
                    gridStart.month,
                    gridStart.day + week * 7 + d,
                  ),
                ),
            ],
          ),
      ],
    ),
  );
}

// ----------------------------------------------------------------------------
// spending by category : a bar per category , biggest first
// ----------------------------------------------------------------------------

Widget categoryBreakdown(List<(String category, double amount)> totals) {
  double sum = totals.fold(0, (s, t) => s + t.$2);

  return _card(
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          tr.expByCategory,
          style: TextStyle(
            fontSize: 15.sp,
            fontWeight: FontWeight.w600,
            color: AppColors.primaryText,
          ),
        ),
        SizedBox(height: 12.h),
        if (totals.isEmpty)
          Text(
            tr.expNoSpending,
            style: TextStyle(
              fontSize: 13.sp,
              color: AppColors.primarySecondaryElementText,
            ),
          ),
        for (var (category, amount) in totals)
          Padding(
            padding: EdgeInsets.only(bottom: 12.h),
            child: Row(
              children: [
                Icon(
                  categoryIcon(category),
                  size: 18.sp,
                  color: AppColors.primaryElementError,
                ),
                SizedBox(width: 10.w),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              categoryName(category),
                              style: TextStyle(
                                fontSize: 13.sp,
                                color: AppColors.primaryText,
                              ),
                            ),
                          ),
                          Text(
                            "${formatRM(amount)}  ·  ${(amount / sum * 100).round()}%",
                            style: TextStyle(
                              fontSize: 12.sp,
                              color: AppColors.primarySecondaryElementText,
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 5.h),
                      ClipRRect(
                        borderRadius: BorderRadius.circular(4.r),
                        child: LinearProgressIndicator(
                          value: amount / sum,
                          minHeight: 6.h,
                          backgroundColor: Colors.grey.withValues(alpha: 0.15),
                          color: AppColors.primaryElementError.withValues(
                            alpha: 0.8,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
      ],
    ),
  );
}

// ----------------------------------------------------------------------------
// one entry in the day sheet
// ----------------------------------------------------------------------------

Widget expenseTile(ExpenseItem item, {required void Function() onTap}) {
  Color color = moneyColor(item.signed);
  return InkWell(
    onTap: onTap,
    child: Padding(
      padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 10.h),
      child: Row(
        children: [
          Container(
            width: 40.w,
            height: 40.w,
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.12),
              shape: BoxShape.circle,
            ),
            child: Icon(categoryIcon(item.category), size: 20.sp, color: color),
          ),
          SizedBox(width: 12.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  categoryName(item.category),
                  style: TextStyle(
                    fontSize: 15.sp,
                    fontWeight: FontWeight.w600,
                    color: AppColors.primaryText,
                  ),
                ),
                if (item.note != null)
                  Text(
                    item.note!,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 13.sp,
                      color: AppColors.primarySecondaryElementText,
                    ),
                  ),
              ],
            ),
          ),
          SizedBox(width: 8.w),
          Text(
            formatSignedRM(item.signed),
            style: TextStyle(
              fontSize: 15.sp,
              fontWeight: FontWeight.w700,
              color: color,
            ),
          ),
        ],
      ),
    ),
  );
}
