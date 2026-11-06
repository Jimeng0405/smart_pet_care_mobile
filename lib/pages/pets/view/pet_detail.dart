import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:smart_pet_care/common/models/entities.dart';
import 'package:smart_pet_care/common/utils/app_colors.dart';
import 'package:smart_pet_care/common/utils/app_locale.dart';
import 'package:smart_pet_care/common/utils/date_format.dart';
import 'package:smart_pet_care/common/utils/pet_format.dart';
import 'package:smart_pet_care/common/widgets/app_bar.dart';
import 'package:smart_pet_care/common/widgets/app_shadow.dart';
import 'package:smart_pet_care/common/widgets/text_widgets.dart';
import 'package:smart_pet_care/pages/pets/controller/pet_detail_controller.dart';
import 'package:smart_pet_care/pages/pets/provider/pets_notifier.dart';
import 'package:smart_pet_care/pages/pets/view/widgets/pet_widgets.dart';
import 'package:smart_pet_care/pages/profile/view/widgets/profile_widgets.dart';
import 'package:smart_pet_care/pages/reminders/view/widgets/reminder_widgets.dart';

// one pet : photo , details , QR tag , PDF , vaccination records
// route argument : the pet id , pops true when something changed
class PetDetail extends ConsumerStatefulWidget {
  const PetDetail({super.key});

  @override
  ConsumerState<PetDetail> createState() => _PetDetailState();
}

class _PetDetailState extends ConsumerState<PetDetail> {
  PetDetailController? _controller;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_controller != null) return;
    var args = ModalRoute.of(context)?.settings.arguments;
    _controller = PetDetailController(petId: args is int ? args : 0);
    // a provider cannot be changed while the widget tree is building , so wait for the first frame
    WidgetsBinding.instance.addPostFrameCallback((_) => _controller!.load(ref));
  }

  @override
  Widget build(BuildContext context) {
    final controller = _controller!;
    final state = ref.watch(petDetailProvider(controller.petId));
    PetItem? pet = state.pet;

    Widget body;
    if (state.isLoading) {
      body = Center(
        child: CircularProgressIndicator(color: AppColors.primaryElement),
      );
    } else if (pet == null) {
      body = Center(
        child: reminderError(
          state.errorMsg ?? tr.somethingWentWrong,
          () => controller.load(ref),
        ),
      );
    } else {
      body = RefreshIndicator(
        color: AppColors.primaryElement,
        onRefresh: () => controller.load(ref),
        child: ListView(
          physics: const AlwaysScrollableScrollPhysics(),
          padding: EdgeInsets.only(bottom: 32.h),
          children: [
            _header(pet),
            menuSection(
              children: [
                menuTile(
                  icon: Icons.qr_code_2,
                  title: tr.petQrTag,
                  subtitle: pet.lost ? tr.lostModeIsOn : tr.petQrTagDesc,
                  color: pet.lost ? AppColors.primaryElementError : null,
                  onTap: () => controller.openQr(ref),
                ),
                menuTile(
                  icon: Icons.picture_as_pdf_outlined,
                  title: tr.exportPdf,
                  subtitle: tr.exportPdfDesc,
                  onTap: () => controller.exportPdf(ref),
                ),
              ],
            ),
            Padding(
              padding: EdgeInsets.fromLTRB(20.w, 24.h, 12.w, 8.h),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      tr.vaccinationRecords,
                      style: TextStyle(
                        fontSize: 18.sp,
                        fontWeight: FontWeight.w600,
                        color: AppColors.primaryText,
                      ),
                    ),
                  ),
                  TextButton.icon(
                    onPressed: () => controller.openVaccination(ref, pet),
                    icon: Icon(
                      Icons.add,
                      size: 18.sp,
                      color: AppColors.primaryElement,
                    ),
                    label: Text(
                      tr.add,
                      style: TextStyle(color: AppColors.primaryElement),
                    ),
                  ),
                ],
              ),
            ),
            if (state.vaccinations.isEmpty)
              reminderMessageBox(child: text14Normal(text: tr.noVaccinations))
            else
              cardList([
                for (var vaccination in state.vaccinations)
                  GestureDetector(
                    onTap: () =>
                        controller.openVaccination(ref, pet, vaccination),
                    child: plainCard(vaccinationTile(vaccination)),
                  ),
              ]),
          ],
        ),
      );
    }

    return Scaffold(
      backgroundColor: AppColors.primarySecondaryBackground,
      appBar: buildAppBar(
        title: pet?.name ?? "",
        actions: [
          if (pet != null)
            IconButton(
              tooltip: tr.edit,
              icon: Icon(Icons.edit_outlined, color: AppColors.primaryText),
              onPressed: () => controller.edit(ref, pet),
            ),
        ],
      ),
      body: SafeArea(child: body),
    );
  }

  // photo , name , lost badge , details as chips
  Widget _header(PetItem pet) {
    return Container(
      margin: EdgeInsets.fromLTRB(20.w, 16.h, 20.w, 0),
      padding: EdgeInsets.all(16.w),
      decoration: appBoxShadow(color: AppColors.primaryBackground, radius: 20),
      child: Column(
        children: [
          petPhoto(url: pet.photo_url, species: pet.species, size: 96),
          SizedBox(height: 10.h),
          Text(
            pet.name ?? "",
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 22.sp,
              fontWeight: FontWeight.w600,
              color: AppColors.primaryText,
            ),
          ),
          SizedBox(height: 2.h),
          Text(
            [
              speciesLabel(pet.species),
              pet.breed,
            ].where((s) => s != null && s.isNotEmpty).join(" · "),
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 14.sp,
              color: AppColors.primarySecondaryElementText,
            ),
          ),
          if (pet.lost) ...[
            SizedBox(height: 8.h),
            statusBadge(tr.lostBadge, AppColors.primaryElementError),
          ],
          SizedBox(height: 14.h),
          Wrap(
            spacing: 8.w,
            runSpacing: 8.h,
            alignment: WrapAlignment.center,
            children: [
              petInfoChip(
                icon: genderIcon(pet.gender),
                label: tr.gender,
                value: genderLabel(pet.gender),
              ),
              petInfoChip(
                icon: Icons.cake_outlined,
                label: tr.age,
                value: pet.ageText,
              ),
              petInfoChip(
                icon: Icons.monitor_weight_outlined,
                label: tr.weight,
                value: pet.weight_kg == null ? "-" : weightText(pet.weight_kg!),
              ),
              if (pet.dobDate != null)
                petInfoChip(
                  icon: Icons.event_outlined,
                  label: tr.birthday,
                  value: formatFullDate(pet.dobDate!),
                ),
            ],
          ),
        ],
      ),
    );
  }
}
