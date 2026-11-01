import 'package:dots_indicator/dots_indicator.dart';
import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:smart_pet_care/pages/welcome/provider/welcome_notifier.dart';
import 'package:smart_pet_care/pages/welcome/view/widget/welcome_widgets.dart';

class Welcome extends ConsumerWidget {
  Welcome({super.key});
  final PageController _controller = PageController();
  // final indexProvider = StateProvider((ref) {
  //   return 0;
  // });
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final index = ref.watch(indexDotProvider);
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Stack(
          alignment: AlignmentGeometry.bottomCenter,
          children: [
            //show three welcome pages
            PageView(
              //PageView occupy the whole screen in general
              //PageView is in the same screen, and it feels like scrolling (swiping), but it does NOT change screens.
              controller: _controller,
              onPageChanged: (value) {
                ref.read(indexDotProvider.notifier).changeIndex(value);
              },
              scrollDirection: Axis.horizontal,
              children: [
                appOnBoardingPage(
                  _controller,
                  context,
                  imagePath: 'assets/images/WelcomeScreen_Image1.png',
                  title: 'Welcome to Smart Pet Care',
                  subtitle:
                      'Everything your pet needs, all in one place. Let\'s give them the best care together',
                  index: 1,
                ),
                appOnBoardingPage(
                  _controller,
                  context,
                  imagePath: 'assets/images/WelcomeScreen_Image2.png',
                  title: 'Trusted Vet Care',
                  subtitle:
                      'Find nearby vets, book appointments and keep track of your pet\'s health records',
                  index: 2,
                ),
                appOnBoardingPage(
                  _controller,
                  context,
                  imagePath: 'assets/images/WelcomeScreen_Image3.png',
                  title: 'Pet Marketplace',
                  subtitle:
                      'Shop food, toys and supplies for your pet anytime, anywhere',
                  index: 3,
                ),
              ],
            ),
            Positioned(
              bottom: 50,
              child: DotsIndicator(
                position: index.toDouble(),
                dotsCount: 3,
                decorator: DotsDecorator(
                  size: Size(9.0, 8.0),
                  activeSize: Size(24.0, 8.0),
                  activeShape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(5.r),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
