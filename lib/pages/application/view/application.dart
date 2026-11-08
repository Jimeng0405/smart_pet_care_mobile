import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:smart_pet_care/common/utils/app_colors.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:smart_pet_care/pages/application/provider/application_nav_notifier.dart';
import 'package:smart_pet_care/pages/application/view/widgets/widgets.dart';
import 'package:smart_pet_care/common/services/deep_links.dart';

class Application extends ConsumerStatefulWidget {
  const Application({super.key});

  @override
  ConsumerState<Application> createState() => _ApplicationState();
}

class _ApplicationState extends ConsumerState<Application> {
  // like facebook : scroll down hides the nav bar , scroll up shows it again
  bool _navBarVisible = true;

  @override
  void initState() {
    super.initState();
    // a shared listing link that opened the app (or came in before sign in)
    WidgetsBinding.instance.addPostFrameCallback((_) => DeepLinks.attach());
  }

  @override
  void dispose() {
    DeepLinks.detach();
    super.dispose();
  }

  void _setNavBarVisible(bool visible) {
    if (visible != _navBarVisible) setState(() => _navBarVisible = visible);
  }

  // UserScrollNotification only fires when the finger changes direction , not every pixel
  bool _onScroll(UserScrollNotification notification) {
    // ignore sideways lists , exp : the pet switcher on home
    if (notification.metrics.axis != Axis.vertical) return false;
    if (notification.direction == ScrollDirection.reverse) {
      // content moves up = the user scrolls down
      _setNavBarVisible(false);
    } else if (notification.direction == ScrollDirection.forward) {
      _setNavBarVisible(true);
    }
    // let the notification keep bubbling
    return false;
  }

  @override
  Widget build(BuildContext context) {
    int index = ref.watch(applicationNavIndexProvider);
    // a new tab always starts with the bar visible
    ref.listen(applicationNavIndexProvider, (previous, next) {
      _setNavBarVisible(true);
    });

    return Scaffold(
      backgroundColor: AppColors.primarySecondaryBackground,
      // let the page scroll behind the floating bar
      // (pages get the bar's height as MediaQuery bottom padding)
      extendBody: true,
      body: NotificationListener<UserScrollNotification>(
        onNotification: _onScroll,
        child: appScreen(index),
      ),
      // slides down past its own height (+ shadow) to hide , back up to show
      bottomNavigationBar: AnimatedSlide(
        offset: _navBarVisible ? Offset.zero : const Offset(0, 1.5),
        duration: navBarAnimationDuration,
        curve: Curves.easeInOut,
        child: SafeArea(
          child: Container(
            // floating pill : away from the screen edges , fully rounded
            margin: EdgeInsets.fromLTRB(16.w, 0, 16.w, 8.h),
            decoration: BoxDecoration(
              color: AppColors.primaryBackground,
              borderRadius: BorderRadius.circular(30.r),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(
                    alpha: AppColors.isDark ? 0.4 : 0.12,
                  ),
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
                // the selected tab is wider (icon + label) , the others only fit their icon
                int count = bottomTabs.length;
                // (+2 : the selected one gets about 3 icon widths , enough for "Community")
                double small = constraints.maxWidth / (count + 2);
                double big = constraints.maxWidth - small * (count - 1);
                return Stack(
                  children: [
                    // one pill that slides (and stretches) from the old tab to the new one ,
                    // same duration / curve as the tab widths so it stays under the selected tab
                    AnimatedPositioned(
                      duration: navBarAnimationDuration,
                      curve: Curves.easeInOut,
                      left: index * small,
                      top: 0,
                      bottom: 0,
                      width: big,
                      child: navBarIndicator(),
                    ),
                    Row(
                      children: [
                        for (int i = 0; i < count; i++)
                          AnimatedContainer(
                            duration: navBarAnimationDuration,
                            curve: Curves.easeInOut,
                            width: i == index ? big : small,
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
      ),
    );
  }
}
