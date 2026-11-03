import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:smart_pet_care/common/utils/app_colors.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:smart_pet_care/pages/application/provider/application_nav_notifier.dart';
import 'package:smart_pet_care/pages/application/view/widgets/widgets.dart';

class Application extends ConsumerWidget {
  const Application({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    int index = ref.watch(applicationNavIndexProvider);
    return Scaffold(
      backgroundColor: AppColors.primarySecondaryBackground,
      // let the page scroll behind the floating bar
      // (pages get the bar's height as MediaQuery bottom padding)
      extendBody: true,
      body: appScreen(index),
      bottomNavigationBar: SafeArea(
        child: Container(
          // floating pill : away from the screen edges , fully rounded
          margin: EdgeInsets.fromLTRB(16.w, 0, 16.w, 8.h),
          decoration: BoxDecoration(
            color: AppColors.primaryBackground,
            borderRadius: BorderRadius.circular(30.r),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.12),
                blurRadius: 20.r,
                offset: Offset(0, 6),
              ),
            ],
          ),
          padding: EdgeInsets.all(6.w),
          // custom bar instead of BottomNavigationBar , so the selected tab
          // can have a light rounded background behind its icon + label
          child: LayoutBuilder(
            builder: (context, constraints) {
              // every tab has the same width
              double itemWidth = constraints.maxWidth / bottomTabs.length;
              return Stack(
                children: [
                  // one background that slides to the selected tab
                  AnimatedPositioned(
                    duration: navBarAnimationDuration,
                    curve: Curves.easeInOut,
                    left: index * itemWidth,
                    top: 0,
                    bottom: 0,
                    width: itemWidth,
                    child: navBarIndicator(),
                  ),
                  Row(
                    children: [
                      for (int i = 0; i < bottomTabs.length; i++)
                        Expanded(
                          child: navBarItem(
                            item: bottomTabs[i],
                            selected: i == index,
                            onTap: () {
                              ref
                                  .read(applicationNavIndexProvider.notifier)
                                  .changeIndex(i);
                            },
                          ),
                        ),
                    ],
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}
