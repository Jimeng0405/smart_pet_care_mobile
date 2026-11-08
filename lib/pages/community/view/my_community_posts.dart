import 'package:flutter/material.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:smart_pet_care/common/models/entities.dart';
import 'package:smart_pet_care/common/routes/app_routes_names.dart';
import 'package:smart_pet_care/common/utils/app_colors.dart';
import 'package:smart_pet_care/common/utils/community_format.dart';
import 'package:smart_pet_care/pages/community/repo/community_repo.dart';
import 'package:smart_pet_care/pages/community/view/widgets/community_actions.dart';
import 'package:smart_pet_care/pages/community/view/widgets/community_widgets.dart';
import 'package:smart_pet_care/pages/marketplace/view/widgets/marketplace_widgets.dart';

// My posts : [ Lost pets | Adoption ] , every post of mine (open and closed)
// tap one -> its page (edit , reunited / adopted , delete live there)
class MyCommunityPostsPage extends StatefulWidget {
  const MyCommunityPostsPage({super.key});

  @override
  State<MyCommunityPostsPage> createState() => _MyCommunityPostsPageState();
}

class _MyCommunityPostsPageState extends State<MyCommunityPostsPage> {
  List<LostPost>? _lost;
  List<AdoptionAnimal>? _adoptions;
  String? _error;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    setState(() => _error = null);
    try {
      var results = await Future.wait([
        CommunityRepo.myLostPosts(),
        CommunityRepo.myAdoptions(),
      ]);
      if (!mounted) return;
      setState(() {
        _lost = results[0] as List<LostPost>;
        _adoptions = results[1] as List<AdoptionAnimal>;
      });
    } catch (e) {
      if (mounted) setState(() => _error = communityErrorMessage(e));
    }
  }

  Future<void> _push(String route, {Object? arguments}) async {
    await Navigator.of(context).pushNamed(route, arguments: arguments);
    if (mounted) _load();
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        backgroundColor: AppColors.primaryBackground,
        appBar: AppBar(
          backgroundColor: AppColors.primaryBackground,
          surfaceTintColor: Colors.transparent,
          centerTitle: true,
          title: const Text("My posts"),
          bottom: TabBar(
            labelColor: AppColors.primaryElement,
            indicatorColor: AppColors.primaryElement,
            unselectedLabelColor: AppColors.primarySecondaryElementText,
            tabs: [
              Tab(
                text: _lost == null
                    ? "Lost pets"
                    : "Lost pets (${_lost!.length})",
              ),
              Tab(
                text: _adoptions == null
                    ? "Adoption"
                    : "Adoption (${_adoptions!.length})",
              ),
            ],
          ),
        ),
        body: TabBarView(children: [_lostTab(), _adoptionTab()]),
      ),
    );
  }

  Widget _state<T>(
    List<T>? items, {
    required IconData icon,
    required String emptyTitle,
    required String emptyAction,
    required VoidCallback onEmptyAction,
    required Widget Function(List<T> items) builder,
  }) {
    if (items == null) {
      return _error != null
          ? marketEmptyState(
              icon: Icons.wifi_off_rounded,
              title: "Couldn't load your posts",
              message: _error,
              actionText: "Try again",
              onAction: _load,
            )
          : Center(
              child: CircularProgressIndicator(color: AppColors.primaryElement),
            );
    }
    if (items.isEmpty) {
      return marketEmptyState(
        icon: icon,
        title: emptyTitle,
        actionText: emptyAction,
        onAction: onEmptyAction,
      );
    }
    return RefreshIndicator(
      color: AppColors.primaryElement,
      onRefresh: _load,
      child: builder(items),
    );
  }

  Widget _lostTab() {
    return _state<LostPost>(
      _lost,
      icon: Icons.travel_explore,
      emptyTitle: "You haven't reported a lost pet",
      emptyAction: "Report a lost pet",
      onEmptyAction: () => _push(AppRoutesNames.LOST_FORM),
      builder: (items) => ListView.separated(
        padding: EdgeInsets.symmetric(vertical: 8.h),
        itemCount: items.length,
        separatorBuilder: (_, _) => Divider(
          height: 1,
          indent: 16.w,
          endIndent: 16.w,
          color: Colors.grey.withValues(alpha: 0.15),
        ),
        itemBuilder: (context, i) => LostPostTile(
          post: items[i],
          onTap: () => _push(AppRoutesNames.LOST_POST, arguments: items[i].id),
        ),
      ),
    );
  }

  Widget _adoptionTab() {
    return _state<AdoptionAnimal>(
      _adoptions,
      icon: Icons.volunteer_activism_outlined,
      emptyTitle: "You haven't posted an animal",
      emptyAction: "Post an animal",
      onEmptyAction: () => _push(AppRoutesNames.ADOPTION_FORM),
      builder: (items) => ListView.separated(
        padding: EdgeInsets.symmetric(vertical: 8.h),
        itemCount: items.length,
        separatorBuilder: (_, _) => Divider(
          height: 1,
          indent: 16.w,
          endIndent: 16.w,
          color: Colors.grey.withValues(alpha: 0.15),
        ),
        itemBuilder: (context, i) => _adoptionRow(items[i]),
      ),
    );
  }

  Widget _adoptionRow(AdoptionAnimal a) {
    return InkWell(
      onTap: () => _push(AppRoutesNames.ADOPTION_DETAIL, arguments: a.id),
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 10.h),
        child: Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(12.r),
              child: SizedBox(
                width: 72.w,
                height: 72.w,
                child: listingPhoto(a.coverUrl),
              ),
            ),
            SizedBox(width: 12.w),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Flexible(
                        child: Text(
                          a.name,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: 16.sp,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                      SizedBox(width: 8.w),
                      adoptionStatusBadge(a),
                    ],
                  ),
                  SizedBox(height: 3.h),
                  Text(
                    "${communitySpeciesLabel(a.species)} · ${estimatedAge(a.ageMonths)} · ${a.areaLabel}",
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(fontSize: 13.sp),
                  ),
                  SizedBox(height: 4.h),
                  iconLine(
                    Icons.people_outline,
                    a.applicationCount == 0
                        ? "No applicants yet"
                        : "${a.applicationCount} ${a.applicationCount == 1 ? 'applicant' : 'applicants'}",
                    size: 12,
                  ),
                ],
              ),
            ),
            Icon(Icons.chevron_right, color: AppColors.primaryThirdElementText),
          ],
        ),
      ),
    );
  }
}
