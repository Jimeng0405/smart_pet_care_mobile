import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:smart_pet_care/common/routes/app_routes_names.dart';
import 'package:smart_pet_care/common/utils/app_colors.dart';
import 'package:smart_pet_care/pages/community/provider/adoption_notifier.dart';
import 'package:smart_pet_care/pages/community/provider/community_segment_notifier.dart';
import 'package:smart_pet_care/pages/community/provider/lost_found_notifier.dart';
import 'package:smart_pet_care/pages/community/view/adoption_view.dart';
import 'package:smart_pet_care/pages/community/view/lost_found_view.dart';

// Community tab :
//   Community                                  ⋯ (My posts)
//   [ Lost & Found |  Adoption ]
//   the chosen part (its own chips , filters , + button)
class Community extends ConsumerWidget {
  const Community({super.key});

  Future<void> _myPosts(BuildContext context, WidgetRef ref) async {
    await Navigator.of(context).pushNamed(AppRoutesNames.MY_COMMUNITY_POSTS);
    // a post may have been edited , reunited , adopted or deleted there
    ref.read(lostFoundProvider.notifier).refresh();
    ref.read(adoptionProvider.notifier).refresh();
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    var segment = ref.watch(communitySegmentProvider);
    return Scaffold(
      backgroundColor: AppColors.primaryBackground,
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            Padding(
              padding: EdgeInsets.fromLTRB(16.w, 8.h, 4.w, 4.h),
              child: Row(
                children: [
                  Text(
                    "Community",
                    style: TextStyle(
                      fontSize: 28.sp,
                      fontWeight: FontWeight.w800,
                      color: AppColors.primaryText,
                    ),
                  ),
                  const Spacer(),
                  IconButton(
                    tooltip: "My posts",
                    onPressed: () => _myPosts(context, ref),
                    icon: Icon(Icons.article_outlined, size: 25.sp),
                  ),
                ],
              ),
            ),
            Padding(
              padding: EdgeInsets.fromLTRB(16.w, 4.h, 16.w, 4.h),
              child: SizedBox(
                width: double.infinity,
                child: SegmentedButton<CommunitySegment>(
                  showSelectedIcon: false,
                  segments: const [
                    ButtonSegment(
                      value: CommunitySegment.lostFound,
                      label: Text("Lost & Found"),
                      icon: Icon(Icons.travel_explore),
                    ),
                    ButtonSegment(
                      value: CommunitySegment.adoption,
                      label: Text("Adoption"),
                      icon: Icon(Icons.volunteer_activism_outlined),
                    ),
                  ],
                  selected: {segment},
                  onSelectionChanged: (s) =>
                      ref.read(communitySegmentProvider.notifier).set(s.first),
                  style: SegmentedButton.styleFrom(
                    selectedBackgroundColor: AppColors.primaryElement
                        .withValues(alpha: 0.15),
                    selectedForegroundColor: AppColors.primaryElement,
                    textStyle: TextStyle(
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
            ),
            Expanded(
              child: segment == CommunitySegment.lostFound
                  ? const LostFoundView()
                  : const AdoptionView(),
            ),
          ],
        ),
      ),
    );
  }
}
