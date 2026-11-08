import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:smart_pet_care/common/models/entities.dart';
import 'package:smart_pet_care/common/routes/app_routes_names.dart';
import 'package:smart_pet_care/common/utils/app_colors.dart';
import 'package:smart_pet_care/common/utils/community_format.dart';
import 'package:smart_pet_care/common/widgets/popup_messages.dart';
import 'package:smart_pet_care/pages/community/provider/adoption_notifier.dart';
import 'package:smart_pet_care/pages/community/view/widgets/community_widgets.dart';
import 'package:smart_pet_care/pages/marketplace/view/widgets/marketplace_widgets.dart';

// Community > Adoption : animals that need a home , 2-column grid
//   [+ Post animal] [Filter] | All  Dog  Cat ...
class AdoptionView extends ConsumerStatefulWidget {
  const AdoptionView({super.key});

  @override
  ConsumerState<AdoptionView> createState() => _AdoptionViewState();
}

class _AdoptionViewState extends ConsumerState<AdoptionView> {
  final ScrollController _scroll = ScrollController();

  AdoptionNotifier get _notifier => ref.read(adoptionProvider.notifier);

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _notifier.init());
    _scroll.addListener(() {
      if (_scroll.position.extentAfter < 600) _notifier.loadMore();
    });
  }

  @override
  void dispose() {
    _scroll.dispose();
    super.dispose();
  }

  Future<void> _open(AdoptionAnimal animal) async {
    await Navigator.of(context)
        .pushNamed(AppRoutesNames.ADOPTION_DETAIL, arguments: animal.id);
    if (mounted) _notifier.refresh();
  }

  Future<void> _post() async {
    var created = await Navigator.of(context)
        .pushNamed(AppRoutesNames.ADOPTION_FORM);
    if (created != null && mounted) _notifier.refresh();
  }

  Future<void> _filter(AdoptionState state) async {
    var result = await showAdoptionFilterSheet(
      context,
      state.filter,
      hasLocation: state.myLocation != null,
    );
    if (result != null) _notifier.applyFilter(result);
  }

  Future<void> _retryLocation() async {
    bool ok = await _notifier.retryLocation();
    if (!ok) {
      toastInfo(msg: "Couldn't get your location. Is location turned on?");
    }
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(adoptionProvider);
    double navBarSpace = MediaQuery.of(context).padding.bottom;

    return Column(
      children: [
        SizedBox(
          height: 52.h,
          child: ListView(
            scrollDirection: Axis.horizontal,
            padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
            children: [
              marketChip(label: "Post animal", icon: Icons.add, onTap: _post),
              SizedBox(width: 8.w),
              marketChip(
                label: "Filter",
                icon: Icons.tune,
                selected: state.filter.sheetCount > 0,
                badge: state.filter.sheetCount,
                onTap: () => _filter(state),
              ),
              Container(
                width: 1,
                margin: EdgeInsets.symmetric(horizontal: 10.w, vertical: 6.h),
                color: AppColors.primaryFourthElementText,
              ),
              ...speciesChips(
                selected: state.filter.species,
                onSelect: _notifier.setSpecies,
              ),
            ],
          ),
        ),
        if (state.locationChecked && state.myLocation == null)
          Container(
            margin: EdgeInsets.fromLTRB(12.w, 0, 12.w, 6.h),
            padding: EdgeInsets.fromLTRB(12.w, 4.h, 4.w, 4.h),
            decoration: BoxDecoration(
              color: AppColors.primaryElement.withValues(alpha: 0.08),
              borderRadius: BorderRadius.circular(10.r),
            ),
            child: Row(
              children: [
                Icon(
                  Icons.location_off_outlined,
                  size: 18.sp,
                  color: AppColors.primaryElement,
                ),
                SizedBox(width: 8.w),
                Expanded(
                  child: Text(
                    "Location is off, so distances aren't shown.",
                    style: TextStyle(fontSize: 12.sp),
                  ),
                ),
                TextButton(
                  onPressed: _retryLocation,
                  child: const Text("Turn on"),
                ),
              ],
            ),
          ),
        Expanded(
          child: RefreshIndicator(
            color: AppColors.primaryElement,
            onRefresh: _notifier.refresh,
            child: CustomScrollView(
              controller: _scroll,
              physics: const AlwaysScrollableScrollPhysics(),
              slivers: [
                ..._content(state),
                SliverToBoxAdapter(child: SizedBox(height: navBarSpace + 20.h)),
              ],
            ),
          ),
        ),
      ],
    );
  }

  List<Widget> _content(AdoptionState state) {
    if (state.isLoading && state.items.isEmpty) {
      return [
        SliverFillRemaining(
          hasScrollBody: false,
          child: Center(
            child: CircularProgressIndicator(color: AppColors.primaryElement),
          ),
        ),
      ];
    }
    if (state.error != null && state.items.isEmpty) {
      return [
        SliverFillRemaining(
          hasScrollBody: false,
          child: marketEmptyState(
            icon: Icons.wifi_off_rounded,
            title: "Couldn't load animals",
            message: state.error,
            actionText: "Try again",
            onAction: _notifier.refresh,
          ),
        ),
      ];
    }
    if (state.items.isEmpty) {
      bool filtered = !state.filter.isEmpty;
      return [
        SliverFillRemaining(
          hasScrollBody: false,
          child: marketEmptyState(
            icon: Icons.volunteer_activism_outlined,
            title: filtered
                ? "No animals match your filters"
                : "No animals waiting for a home",
            message: filtered
                ? "Try another age, gender or a wider distance."
                : "Found a stray that needs a home? Post it here.",
            actionText: filtered ? "Clear filters" : "Post an animal",
            onAction: filtered
                ? () => _notifier.applyFilter(const AdoptionFilter())
                : _post,
          ),
        ),
      ];
    }
    var f = state.filter;
    var summary = [
      "${state.items.length}${state.hasMore ? '+' : ''} ${state.items.length == 1 ? 'animal' : 'animals'} looking for a home",
      if (f.withinKm != null && state.myLocation != null)
        "within ${kmChoiceLabel(f.withinKm!)}",
    ].join(" · ");
    return [
      SliverToBoxAdapter(
        child: Padding(
          padding: EdgeInsets.fromLTRB(16.w, 0, 16.w, 8.h),
          child: Text(
            summary,
            style: TextStyle(
              fontSize: 13.sp,
              color: AppColors.primarySecondaryElementText,
            ),
          ),
        ),
      ),
      SliverPadding(
        padding: EdgeInsets.symmetric(horizontal: 12.w),
        sliver: SliverGrid(
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 12.w,
            mainAxisSpacing: 14.h,
            // square photo + 3 text lines
            childAspectRatio: 0.7,
          ),
          delegate: SliverChildBuilderDelegate(
            (context, i) => AdoptionCard(
              animal: state.items[i],
              onTap: () => _open(state.items[i]),
            ),
            childCount: state.items.length,
          ),
        ),
      ),
      if (state.isLoadingMore)
        SliverToBoxAdapter(
          child: Padding(
            padding: EdgeInsets.all(16.w),
            child: Center(
              child: CircularProgressIndicator(
                color: AppColors.primaryElement,
                strokeWidth: 2.5,
              ),
            ),
          ),
        ),
    ];
  }
}
