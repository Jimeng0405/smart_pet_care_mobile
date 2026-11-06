import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:smart_pet_care/common/routes/app_routes_names.dart';
import 'package:smart_pet_care/common/utils/app_colors.dart';
import 'package:smart_pet_care/common/utils/app_locale.dart';
import 'package:smart_pet_care/pages/profile/controller/profile_controller.dart';
import 'package:smart_pet_care/pages/profile/provider/profile_notifier.dart';
import 'package:smart_pet_care/pages/profile/view/widgets/profile_widgets.dart';

// the Profile tab : who I am + links to my pets , QR tag , sitter , expenses , settings
class Profile extends ConsumerStatefulWidget {
  const Profile({super.key});

  @override
  ConsumerState<Profile> createState() => _ProfileState();
}

class _ProfileState extends ConsumerState<Profile> {
  late ProfileController _controller;

  @override
  void initState() {
    _controller = ProfileController();
    super.initState();
    // a provider cannot be changed while the widget tree is building , so wait for the first frame
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _controller.init(ref);
    });
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(profileProvider);

    return Scaffold(
      backgroundColor: AppColors.primarySecondaryBackground,
      // bottom: false so the list scrolls behind the floating nav bar
      body: SafeArea(
        bottom: false,
        child: RefreshIndicator(
          color: AppColors.primaryElement,
          onRefresh: () => _controller.init(ref),
          child: ListView(
            physics: const AlwaysScrollableScrollPhysics(),
            // the floating nav bar covers the bottom , leave room so the last item can scroll above it
            padding: EdgeInsets.only(
              bottom: MediaQuery.of(context).padding.bottom + 24.h,
            ),
            children: [
              Padding(
                padding: EdgeInsets.fromLTRB(20.w, 16.h, 20.w, 8.h),
                child: Text(
                  tr.profile,
                  style: TextStyle(
                    fontSize: 24.sp,
                    fontWeight: FontWeight.w600,
                    color: AppColors.primaryText,
                  ),
                ),
              ),
              profileHeader(
                user: state.user,
                onEdit: () => _controller.goTo(AppRoutesNames.EDIT_PROFILE),
              ),
              menuSection(
                title: tr.sectionPetCare,
                children: [
                  menuTile(
                    icon: Icons.pets,
                    title: tr.myPets,
                    subtitle: tr.myPetsDesc,
                    onTap: () => _controller.goTo(AppRoutesNames.MY_PETS),
                  ),
                  menuTile(
                    icon: Icons.qr_code_2,
                    title: tr.petQrTag,
                    subtitle: tr.petQrTagDesc,
                    onTap: () => _controller.goTo(AppRoutesNames.PET_QR),
                  ),
                  menuTile(
                    icon: Icons.account_balance_wallet_outlined,
                    title: tr.expenses,
                    subtitle: tr.expensesDesc,
                    onTap: () => _controller.goTo(AppRoutesNames.EXPENSES),
                  ),
                ],
              ),
              menuSection(
                title: tr.sectionCommunity,
                children: [
                  menuTile(
                    icon: Icons.volunteer_activism_outlined,
                    title: tr.becomeSitter,
                    subtitle: tr.becomeSitterDesc,
                    onTap: () =>
                        _controller.goTo(AppRoutesNames.SITTER_APPLICATION),
                  ),
                ],
              ),
              menuSection(
                title: tr.sectionAccount,
                children: [
                  menuTile(
                    icon: Icons.settings_outlined,
                    title: tr.settings,
                    onTap: () => _controller.goTo(AppRoutesNames.SETTINGS),
                  ),
                  menuTile(
                    icon: Icons.logout,
                    title: tr.logout,
                    color: AppColors.primaryElementError,
                    trailing: const SizedBox.shrink(),
                    onTap: _controller.logout,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
