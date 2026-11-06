import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:smart_pet_care/common/routes/app_routes_names.dart';
import 'package:smart_pet_care/common/utils/app_colors.dart';
import 'package:smart_pet_care/common/utils/booking_format.dart';
import 'package:smart_pet_care/common/utils/date_format.dart';
import 'package:smart_pet_care/common/widgets/app_bar.dart';
import 'package:smart_pet_care/common/widgets/app_shadow.dart';
import 'package:smart_pet_care/main.dart';
import 'package:smart_pet_care/pages/bookings/provider/sitters_notifier.dart';
import 'package:smart_pet_care/pages/bookings/provider/sitters_state.dart';
import 'package:smart_pet_care/pages/bookings/view/widgets/booking_widgets.dart';
import 'package:smart_pet_care/pages/reminders/view/widgets/reminder_widgets.dart';

// admin-approved sitters : search by area / name , filter by service , animal , price , rating , date
class SitterList extends ConsumerStatefulWidget {
  const SitterList({super.key});

  @override
  ConsumerState<SitterList> createState() => _SitterListState();
}

const _priceOptions = [20.0, 40.0, 60.0, 100.0];
const _ratingOptions = [4.0, 4.5];

class _SitterListState extends ConsumerState<SitterList> {
  final _search = TextEditingController();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(sittersProvider.notifier).init();
    });
  }

  @override
  void dispose() {
    _search.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(sittersProvider);
    final notifier = ref.read(sittersProvider.notifier);

    Widget content;
    if (state.isLoading && state.sitters.isEmpty) {
      content = reminderLoader();
    } else if (state.errorMsg != null) {
      content = reminderError(state.errorMsg!, notifier.load);
    } else if (state.sitters.isEmpty) {
      content = emptyState(
        Icons.person_search_outlined,
        "No sitters found",
        "Try another area or fewer filters.",
      );
    } else {
      content = cardList([
        for (var sitter in state.sitters)
          sitterCard(
            sitter: sitter,
            onTap: () => navKey.currentState?.pushNamed(
              AppRoutesNames.SITTER_PROFILE,
              arguments: sitter.id,
            ),
          ),
      ]);
    }

    return Scaffold(
      backgroundColor: AppColors.primarySecondaryBackground,
      appBar: buildAppBar(title: "Pet sitters"),
      body: SafeArea(
        child: RefreshIndicator(
          color: AppColors.primaryElement,
          onRefresh: notifier.load,
          child: ListView(
            physics: const AlwaysScrollableScrollPhysics(),
            padding: EdgeInsets.only(top: 12.h, bottom: 32.h),
            children: [
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 20.w),
                child: Row(
                  children: [
                    Expanded(
                      child: Container(
                        decoration: appBoxShadow(
                          color: AppColors.primaryBackground,
                        ),
                        child: TextField(
                          controller: _search,
                          onChanged: notifier.onQueryChange,
                          textInputAction: TextInputAction.search,
                          decoration: InputDecoration(
                            hintText: "Area or name, e.g. Bangsar",
                            prefixIcon: Icon(Icons.search, size: 20.sp),
                            border: InputBorder.none,
                            contentPadding: EdgeInsets.symmetric(
                              vertical: 14.h,
                            ),
                          ),
                        ),
                      ),
                    ),
                    SizedBox(width: 10.w),
                    Badge(
                      isLabelVisible: state.filterCount > 0,
                      label: Text("${state.filterCount}"),
                      backgroundColor: AppColors.primaryElement,
                      child: Material(
                        color: AppColors.primaryBackground,
                        borderRadius: BorderRadius.circular(15.r),
                        child: IconButton(
                          tooltip: "Filters",
                          icon: const Icon(Icons.tune),
                          onPressed: () => _openFilters(state),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 12.h),
              // quick service filter
              SizedBox(
                height: 38.h,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  padding: EdgeInsets.symmetric(horizontal: 20.w),
                  children: [
                    for (var (value, label, icon) in sitterServices) ...[
                      selectChip(
                        label: label,
                        icon: icon,
                        selected: state.service == value,
                        onTap: () => notifier.setFilters(
                          service: state.service == value ? null : value,
                          animal: state.animal,
                          maxPrice: state.maxPrice,
                          minRating: state.minRating,
                          date: state.date,
                        ),
                      ),
                      SizedBox(width: 8.w),
                    ],
                  ],
                ),
              ),
              if (state.date != null)
                Padding(
                  padding: EdgeInsets.fromLTRB(20.w, 10.h, 20.w, 0),
                  child: Text(
                    "Free on ${formatFullDate(state.date!)}",
                    style: TextStyle(
                      fontSize: 13.sp,
                      color: AppColors.primaryElement,
                    ),
                  ),
                ),
              SizedBox(height: 12.h),
              content,
            ],
          ),
        ),
      ),
    );
  }

  // bottom sheet with every filter , Apply sends them all at once
  Future<void> _openFilters(SittersState state) async {
    String? service = state.service;
    String? animal = state.animal;
    double? maxPrice = state.maxPrice;
    double? minRating = state.minRating;
    DateTime? date = state.date;

    var apply = await showModalBottomSheet<bool>(
      context: context,
      isScrollControlled: true,
      backgroundColor: AppColors.primaryBackground,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20.r)),
      ),
      builder: (sheetContext) => StatefulBuilder(
        builder: (sheetContext, setSheet) => SafeArea(
          child: SingleChildScrollView(
            padding: EdgeInsets.only(bottom: 16.h),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: EdgeInsets.fromLTRB(20.w, 16.h, 8.w, 0),
                  child: Row(
                    children: [
                      Expanded(
                        child: Text(
                          "Filters",
                          style: TextStyle(
                            fontSize: 18.sp,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                      TextButton(
                        onPressed: () => setSheet(() {
                          service = animal = null;
                          maxPrice = minRating = null;
                          date = null;
                        }),
                        child: const Text("Clear"),
                      ),
                    ],
                  ),
                ),
                formLabel("Service"),
                chipWrap([
                  for (var (value, label, _) in sitterServices)
                    selectChip(
                      label: label,
                      selected: service == value,
                      onTap: () => setSheet(
                        () => service = service == value ? null : value,
                      ),
                    ),
                ]),
                formLabel("Animal"),
                chipWrap([
                  for (var (value, label) in animalTypes)
                    selectChip(
                      label: label,
                      selected: animal == value,
                      onTap: () => setSheet(
                        () => animal = animal == value ? null : value,
                      ),
                    ),
                ]),
                formLabel(
                  service == null
                      ? "Price (any service)"
                      : "Price (${serviceLabel(service)})",
                ),
                chipWrap([
                  for (var p in _priceOptions)
                    selectChip(
                      label: "Up to ${formatPrice(p)}",
                      selected: maxPrice == p,
                      onTap: () =>
                          setSheet(() => maxPrice = maxPrice == p ? null : p),
                    ),
                ]),
                formLabel("Rating"),
                chipWrap([
                  for (var r in _ratingOptions)
                    selectChip(
                      label: "${r.toStringAsFixed(1)}+",
                      icon: Icons.star_rounded,
                      selected: minRating == r,
                      onTap: () =>
                          setSheet(() => minRating = minRating == r ? null : r),
                    ),
                ]),
                formLabel("Available on"),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 20.w),
                  child: pickerField(
                    icon: Icons.event_available_outlined,
                    text: date == null ? "Any day" : formatFullDate(date!),
                    onClear: date == null
                        ? null
                        : () => setSheet(() => date = null),
                    onTap: () async {
                      DateTime today = dateOnly(DateTime.now());
                      var picked = await showDateCalendar(
                        sheetContext,
                        initial: date ?? today,
                        firstDate: today,
                        lastDate: today.add(const Duration(days: 120)),
                      );
                      if (picked != null) setSheet(() => date = picked);
                    },
                  ),
                ),
                SizedBox(height: 20.h),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 20.w),
                  child: SizedBox(
                    width: double.infinity,
                    child: smallButton(
                      label: "Show sitters",
                      filled: true,
                      onTap: () => Navigator.of(sheetContext).pop(true),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );

    if (apply == true) {
      ref
          .read(sittersProvider.notifier)
          .setFilters(
            service: service,
            animal: animal,
            maxPrice: maxPrice,
            minRating: minRating,
            date: date,
          );
    }
  }
}
