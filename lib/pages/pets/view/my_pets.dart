import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:smart_pet_care/common/routes/app_routes_names.dart';
import 'package:smart_pet_care/common/utils/app_colors.dart';
import 'package:smart_pet_care/common/utils/app_locale.dart';
import 'package:smart_pet_care/common/widgets/app_bar.dart';
import 'package:smart_pet_care/common/widgets/button_widgets.dart';
import 'package:smart_pet_care/common/widgets/text_widgets.dart';
import 'package:smart_pet_care/main.dart';
import 'package:smart_pet_care/pages/pets/provider/pets_notifier.dart';
import 'package:smart_pet_care/pages/pets/view/widgets/pet_widgets.dart';
import 'package:smart_pet_care/pages/reminders/view/widgets/reminder_widgets.dart';

// every pet of the user , tap one for its page , + adds one
class MyPets extends ConsumerStatefulWidget {
  const MyPets({super.key});

  @override
  ConsumerState<MyPets> createState() => _MyPetsState();
}

class _MyPetsState extends ConsumerState<MyPets> {
  @override
  void initState() {
    super.initState();
    // a provider cannot be changed while the widget tree is building , so wait for the first frame
    WidgetsBinding.instance.addPostFrameCallback((_) => _load());
  }

  Future<void> _load() => ref.read(petsProvider.notifier).load();

  // reload every time we come back : the pet page , its QR tag (lost mode) ,
  // edit or delete may all have changed a pet (the list stays on screen meanwhile)
  Future<void> _open(String route, {Object? arguments}) async {
    await navKey.currentState?.pushNamed(route, arguments: arguments);
    if (mounted) _load();
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(petsProvider);

    Widget body;
    if (state.isLoading) {
      body = Center(
        child: CircularProgressIndicator(color: AppColors.primaryElement),
      );
    } else if (state.pets.isEmpty && state.errorMsg != null) {
      body = Center(child: reminderError(state.errorMsg!, _load));
    } else if (state.pets.isEmpty) {
      body = Center(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 40.w),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.pets, size: 56.sp, color: AppColors.primaryElement),
              SizedBox(height: 12.h),
              text16Normal(text: tr.noPetsYet, color: AppColors.primaryText),
              SizedBox(height: 4.h),
              text14Normal(text: tr.addFirstPetHint),
              SizedBox(height: 24.h),
              appButton(
                width: 200,
                height: 44,
                buttonName: tr.addPet,
                func: () => _open(AppRoutesNames.ADD_PET),
              ),
            ],
          ),
        ),
      );
    } else {
      body = RefreshIndicator(
        color: AppColors.primaryElement,
        onRefresh: _load,
        child: ListView(
          physics: const AlwaysScrollableScrollPhysics(),
          // leave room for the add button
          padding: EdgeInsets.only(top: 16.h, bottom: 96.h),
          children: [
            for (var pet in state.pets)
              petListCard(
                pet: pet,
                onTap: () =>
                    _open(AppRoutesNames.PET_DETAIL, arguments: pet.id),
              ),
          ],
        ),
      );
    }

    return Scaffold(
      backgroundColor: AppColors.primarySecondaryBackground,
      appBar: buildAppBar(title: tr.myPets),
      floatingActionButton: state.pets.isEmpty
          ? null
          : FloatingActionButton.extended(
              onPressed: () => _open(AppRoutesNames.ADD_PET),
              backgroundColor: AppColors.primaryElement,
              foregroundColor: AppColors.primaryElementText,
              icon: const Icon(Icons.add),
              label: Text(tr.addPet),
            ),
      body: SafeArea(child: body),
    );
  }
}
