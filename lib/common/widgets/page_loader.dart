import 'package:flutter/material.dart';
import 'package:smart_pet_care/common/utils/app_colors.dart';

// a page that can't be used while [loading] : the spinner covers all of it (app bar too)
// and going back (app bar , system back , swipe) does nothing until the work is done
class PageLoader extends StatelessWidget {
  final bool loading;
  final Widget child;

  const PageLoader({super.key, required this.loading, required this.child});

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: !loading,
      child: Stack(
        fit: StackFit.expand,
        children: [
          child,
          if (loading)
            Positioned.fill(
              child: ColoredBox(
                color: AppColors.primaryBackground.withValues(alpha: 0.4),
                child: Center(
                  child: CircularProgressIndicator(
                    color: AppColors.primaryElement,
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
