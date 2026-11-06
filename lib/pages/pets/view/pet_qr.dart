import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'package:smart_pet_care/common/models/entities.dart';
import 'package:smart_pet_care/common/routes/app_routes_names.dart';
import 'package:smart_pet_care/common/utils/app_colors.dart';
import 'package:smart_pet_care/common/utils/app_locale.dart';
import 'package:smart_pet_care/common/widgets/app_bar.dart';
import 'package:smart_pet_care/common/widgets/app_shadow.dart';
import 'package:smart_pet_care/common/widgets/button_widgets.dart';
import 'package:smart_pet_care/common/widgets/text_widgets.dart';
import 'package:smart_pet_care/main.dart';
import 'package:smart_pet_care/pages/pets/controller/pet_qr_controller.dart';
import 'package:smart_pet_care/pages/pets/provider/pet_qr_notifier.dart';
import 'package:smart_pet_care/pages/pets/view/widgets/pet_widgets.dart';
import 'package:smart_pet_care/pages/profile/view/widgets/profile_widgets.dart';
import 'package:smart_pet_care/pages/reminders/view/widgets/reminder_widgets.dart';

// the QR tag of a pet : save / share it , lost mode , what the public page shows
// route argument : a pet id to open on (none = the first pet)
class PetQr extends ConsumerStatefulWidget {
  const PetQr({super.key});

  @override
  ConsumerState<PetQr> createState() => _PetQrState();
}

class _PetQrState extends ConsumerState<PetQr> {
  late PetQrController _controller;
  final _message = TextEditingController();
  // the pet whose message is in the text field
  int? _messagePetId;
  // false : the saved message is shown with an Edit button
  bool _editingMessage = false;
  bool _started = false;

  @override
  void initState() {
    _controller = PetQrController();
    super.initState();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_started) return;
    _started = true;
    var args = ModalRoute.of(context)?.settings.arguments;
    // a provider cannot be changed while the widget tree is building , so wait for the first frame
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _controller.init(ref, petId: args is int ? args : null);
    });
  }

  @override
  void dispose() {
    _message.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(petQrProvider);
    PetItem? pet = state.selectedPet;
    // another pet was picked : its own message in the field
    if (pet != null && pet.id != _messagePetId) {
      _messagePetId = pet.id;
      _message.text = pet.lost_message ?? "";
      _editingMessage = (pet.lost_message ?? "").isEmpty;
    }

    Widget body;
    if (state.isLoading) {
      body = Center(
        child: CircularProgressIndicator(color: AppColors.primaryElement),
      );
    } else if (state.pets.isEmpty && state.errorMsg != null) {
      body = Center(
        child: reminderError(state.errorMsg!, () => _controller.init(ref)),
      );
    } else if (pet == null) {
      body = Center(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 40.w),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                Icons.qr_code_2,
                size: 56.sp,
                color: AppColors.primaryElement,
              ),
              SizedBox(height: 12.h),
              text14Normal(text: tr.qrNoPets),
              SizedBox(height: 24.h),
              appButton(
                width: 200,
                height: 44,
                buttonName: tr.addPet,
                func: () async {
                  await navKey.currentState?.pushNamed(AppRoutesNames.ADD_PET);
                  if (mounted) _controller.init(ref);
                },
              ),
            ],
          ),
        ),
      );
    } else {
      body = ListView(
        padding: EdgeInsets.only(top: 12.h, bottom: 32.h),
        children: [
          if (state.pets.length > 1) ...[
            SizedBox(
              height: 40.h,
              child: ListView(
                scrollDirection: Axis.horizontal,
                padding: EdgeInsets.symmetric(horizontal: 20.w),
                children: [
                  for (var p in state.pets) ...[
                    selectChip(
                      label: p.name ?? "",
                      icon: p.lost ? Icons.warning_amber_rounded : null,
                      selected: p.id == pet.id,
                      onTap: () =>
                          ref.read(petQrProvider.notifier).selectPet(p.id!),
                    ),
                    SizedBox(width: 8.w),
                  ],
                ],
              ),
            ),
            SizedBox(height: 12.h),
          ],
          Center(child: _tag(pet)),
          SizedBox(height: 16.h),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 20.w),
            child: Row(
              children: [
                _actionButton(
                  Icons.download_outlined,
                  tr.saveImage,
                  () => _controller.saveImage(pet),
                ),
                SizedBox(width: 10.w),
                _actionButton(
                  Icons.ios_share,
                  tr.share,
                  () => _controller.shareImage(pet),
                ),
                SizedBox(width: 10.w),
                _actionButton(
                  Icons.link,
                  tr.copyLink,
                  () => _controller.copyLink(pet),
                ),
              ],
            ),
          ),
          menuSection(
            title: tr.lostMode,
            children: [
              switchTile(
                icon: Icons.warning_amber_rounded,
                title: tr.markAsLost,
                subtitle: tr.markAsLostDesc,
                value: pet.lost,
                enabled: !state.isSaving,
                onChanged: (value) => _controller.setLost(ref, value),
              ),
              if (pet.lost)
                Padding(
                  padding: EdgeInsets.fromLTRB(14.w, 4.h, 14.w, 14.h),
                  child: _editingMessage
                      ? _messageEditor(pet, state.isSaving)
                      : _savedMessage(pet),
                ),
            ],
          ),
        ],
      );
    }

    return Scaffold(
      backgroundColor: AppColors.primarySecondaryBackground,
      appBar: buildAppBar(title: tr.petQrTag),
      body: SafeArea(child: body),
    );
  }

  // the card that is saved / shared : always black on white so every scanner can read it
  Widget _tag(PetItem pet) {
    return RepaintBoundary(
      key: _controller.tagKey,
      child: Container(
        width: 260.w,
        padding: EdgeInsets.fromLTRB(20.w, 18.h, 20.w, 16.h),
        decoration: appBoxShadow(color: Colors.white, radius: 24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                petPhoto(url: pet.photo_url, species: pet.species, size: 32),
                SizedBox(width: 8.w),
                Flexible(
                  child: Text(
                    pet.name ?? "",
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 20.sp,
                      fontWeight: FontWeight.w700,
                      color: Colors.black,
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 12.h),
            QrImageView(
              data: pet.qr_url ?? "",
              size: 200.w,
              backgroundColor: Colors.white,
              // H : still scans with a scratch or dirt on the tag
              errorCorrectionLevel: QrErrorCorrectLevel.H,
              padding: EdgeInsets.zero,
            ),
            SizedBox(height: 10.h),
            Text(
              tr.appTitle,
              style: TextStyle(fontSize: 10.sp, color: Colors.black54),
            ),
          ],
        ),
      ),
    );
  }

  // typing the message : Save (and Cancel when there is a saved one to go back to)
  Widget _messageEditor(PetItem pet, bool isSaving) {
    bool hasSaved = (pet.lost_message ?? "").isNotEmpty;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        TextField(
          controller: _message,
          maxLines: 3,
          minLines: 2,
          maxLength: 300,
          style: TextStyle(color: AppColors.primaryText),
          decoration: InputDecoration(
            hintText: tr.lostMessageHint,
            hintStyle: TextStyle(color: AppColors.primaryThirdElementText),
            filled: true,
            fillColor: AppColors.primarySecondaryBackground,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12.r),
              borderSide: BorderSide.none,
            ),
          ),
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            if (hasSaved)
              TextButton(
                onPressed: isSaving
                    ? null
                    : () => setState(() {
                        _message.text = pet.lost_message ?? "";
                        _editingMessage = false;
                      }),
                child: Text(
                  tr.cancel,
                  style: TextStyle(
                    color: AppColors.primarySecondaryElementText,
                  ),
                ),
              ),
            TextButton(
              onPressed: isSaving
                  ? null
                  : () async {
                      bool saved = await _controller.saveMessage(
                        ref,
                        _message.text,
                      );
                      // an empty message stays in the editor
                      if (saved && mounted && _message.text.trim().isNotEmpty) {
                        setState(() => _editingMessage = false);
                      }
                    },
              child: Text(
                tr.saveMessage,
                style: TextStyle(
                  fontWeight: FontWeight.w600,
                  color: AppColors.primaryElement,
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }

  // the message finders see , with an Edit button
  Widget _savedMessage(PetItem pet) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.fromLTRB(14.w, 12.h, 4.w, 4.h),
      decoration: BoxDecoration(
        color: AppColors.primarySecondaryBackground,
        borderRadius: BorderRadius.circular(12.r),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            tr.lostMessageLabel,
            style: TextStyle(
              fontSize: 12.sp,
              color: AppColors.primarySecondaryElementText,
            ),
          ),
          SizedBox(height: 4.h),
          Padding(
            padding: EdgeInsets.only(right: 10.w),
            child: Text(
              pet.lost_message ?? "",
              style: TextStyle(fontSize: 14.sp, color: AppColors.primaryText),
            ),
          ),
          Align(
            alignment: Alignment.centerRight,
            child: TextButton.icon(
              onPressed: () => setState(() => _editingMessage = true),
              icon: Icon(
                Icons.edit_outlined,
                size: 16.sp,
                color: AppColors.primaryElement,
              ),
              label: Text(
                tr.editMessage,
                style: TextStyle(
                  fontWeight: FontWeight.w600,
                  color: AppColors.primaryElement,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _actionButton(IconData icon, String label, void Function() onTap) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          padding: EdgeInsets.symmetric(vertical: 12.h),
          decoration: appBoxShadow(color: AppColors.primaryBackground),
          child: Column(
            children: [
              Icon(icon, size: 22.sp, color: AppColors.primaryElement),
              SizedBox(height: 4.h),
              Text(
                label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: 12.sp,
                  fontWeight: FontWeight.w500,
                  color: AppColors.primaryText,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
