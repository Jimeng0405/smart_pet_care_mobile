import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:smart_pet_care/common/utils/app_colors.dart';
import 'package:smart_pet_care/common/widgets/app_shadow.dart';
import 'package:smart_pet_care/pages/application/provider/application_nav_notifier.dart';
import 'package:smart_pet_care/pages/application/view/widgets/widgets.dart';

class Application extends ConsumerWidget {
  const Application({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    int index = ref.watch(applicationNavIndexProvider);
    return Scaffold(
      body: appScreen(index),
      bottomNavigationBar: Container(
        decoration: appBoxShadowWithRadius(),
        child: BottomNavigationBar(
          currentIndex: index,
          onTap: (value) {
            ref.read(applicationNavIndexProvider.notifier).changeIndex(value);
          },
          items: bottomTabs,
          type: BottomNavigationBarType.fixed,
          selectedLabelStyle: TextStyle(color: AppColors.primaryElement),
          showSelectedLabels: true,
          showUnselectedLabels: true,
        ),
      ),
    );
  }
}
