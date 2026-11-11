import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:smart_pet_care/common/app_status/app_status.dart';
import 'package:smart_pet_care/common/app_status/app_status_gates.dart';
import 'package:smart_pet_care/common/routes/app_routes_names.dart';
import 'package:smart_pet_care/common/utils/app_colors.dart';
import 'package:smart_pet_care/common/widgets/app_bar.dart';
import 'package:smart_pet_care/pages/community/provider/adoption_notifier.dart';
import 'package:smart_pet_care/pages/community/provider/community_segment_notifier.dart';
import 'package:smart_pet_care/pages/community/provider/lost_found_notifier.dart';
import 'package:smart_pet_care/pages/community/view/adoption_view.dart';
import 'package:smart_pet_care/pages/community/view/lost_found_view.dart';
import 'package:smart_pet_care/common/utils/app_locale.dart';

// Community tab :
//            Community (centered)               My posts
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
      appBar: buildAppBar(
        title: tr.community,
        bold: true,
        actions: [
          IconButton(
            tooltip: tr.myPosts,
            onPressed: () => _myPosts(context, ref),
            icon: const Icon(Icons.article_outlined),
          ),
        ],
      ),
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            Padding(
              padding: EdgeInsets.fromLTRB(16.w, 12.h, 16.w, 4.h),
              child: SizedBox(
                width: double.infinity,
                child: SegmentedButton<CommunitySegment>(
                  showSelectedIcon: false,
                  segments: [
                    ButtonSegment(
                      value: CommunitySegment.lostFound,
                      label: Text(tr.lostAndFound),
                      icon: const Icon(Icons.travel_explore),
                    ),
                    ButtonSegment(
                      value: CommunitySegment.adoption,
                      label: Text(tr.adoption),
                      icon: const Icon(Icons.volunteer_activism_outlined),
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
              // a part switched off on the admin website -> notice , the other part still works
              child: segment == CommunitySegment.lostFound
                  ? const FeatureGate(
                      feature: AppFeature.lostFound,
                      embedded: true,
                      child: LostFoundView(),
                    )
                  : const FeatureGate(
                      feature: AppFeature.adoption,
                      embedded: true,
                      child: AdoptionView(),
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
