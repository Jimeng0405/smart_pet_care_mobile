import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:smart_pet_care/common/utils/app_colors.dart';
import 'package:smart_pet_care/common/utils/app_locale.dart';
import 'package:smart_pet_care/common/widgets/app_bar.dart';
import 'package:smart_pet_care/common/widgets/app_shadow.dart';
import 'package:smart_pet_care/common/widgets/button_widgets.dart';
import 'package:smart_pet_care/common/widgets/text_widgets.dart';
import 'package:smart_pet_care/pages/profile/controller/edit_profile_controller.dart';
import 'package:smart_pet_care/pages/profile/provider/edit_profile_notifier.dart';
import 'package:smart_pet_care/pages/profile/provider/edit_profile_state.dart';
import 'package:smart_pet_care/pages/profile/view/widgets/profile_widgets.dart';
import 'package:smart_pet_care/pages/reminders/view/widgets/reminder_widgets.dart';

// photo , name , phone , contact preferences
class EditProfile extends ConsumerStatefulWidget {
  const EditProfile({super.key});

  @override
  ConsumerState<EditProfile> createState() => _EditProfileState();
}

class _EditProfileState extends ConsumerState<EditProfile> {
  late EditProfileController _controller;
  final _name = TextEditingController();
  final _phone = TextEditingController();
  // Save was tapped -> the empty required fields show their red message
  bool _showErrors = false;

  @override
  void initState() {
    _controller = EditProfileController();
    super.initState();
    // the text fields start with the saved values
    final state = ref.read(editProfileProvider);
    _name.text = state.name;
    _phone.text = state.phone;
  }

  @override
  void dispose() {
    _name.dispose();
    _phone.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(editProfileProvider);
    final notifier = ref.read(editProfileProvider.notifier);
    final original = state.original;
    // call / whatsapp need a number , same rule as validate()
    bool phoneRequired =
        state.contactChannels.contains("call") ||
        state.contactChannels.contains("whatsapp");

    return Scaffold(
      backgroundColor: AppColors.primarySecondaryBackground,
      appBar: buildAppBar(title: tr.editProfile),
      body: SafeArea(
        child: Stack(
          children: [
            ListView(
              padding: EdgeInsets.only(bottom: 32.h),
              children: [
                SizedBox(height: 20.h),
                _photo(state),
                formLabel(tr.name),
                formTextField(
                  controller: _name,
                  icon: Icons.person_outline,
                  hintText: tr.nameHint,
                  maxLength: 100,
                  onChanged: notifier.onNameChange,
                  errorText: _showErrors && state.name.trim().isEmpty
                      ? tr.nameEmpty
                      : null,
                ),
                formLabel(tr.email),
                _readOnlyField(
                  icon: Icons.email_outlined,
                  text: (original.email ?? "").isEmpty
                      ? tr.notSet
                      : original.email!,
                  // phone accounts have no email at all , nothing to explain
                  note: (original.email ?? "").isEmpty
                      ? null
                      : tr.emailCannotChange,
                ),
                formLabel(tr.phone),
                if (state.phoneLocked)
                  _readOnlyField(
                    icon: Icons.phone_outlined,
                    text: original.phone ?? "",
                    note: tr.phoneManagedByLogin,
                  )
                else
                  formTextField(
                    controller: _phone,
                    icon: Icons.phone_outlined,
                    hintText: tr.phoneOptionalHint,
                    maxLength: 20,
                    keyboardType: TextInputType.phone,
                    onChanged: notifier.onPhoneChange,
                    errorText:
                        _showErrors &&
                            phoneRequired &&
                            state.phone.trim().isEmpty
                        ? tr.contactNeedsPhone
                        : null,
                  ),
                formLabel(tr.contactPreferences),
                Padding(
                  padding: EdgeInsets.fromLTRB(20.w, 0, 20.w, 10.h),
                  child: text14Normal(text: tr.contactPreferencesDesc),
                ),
                chipWrap([
                  for (var channel in contactChannelValues)
                    selectChip(
                      label: _channelLabel(channel),
                      icon: _channelIcon(channel),
                      selected: state.contactChannels.contains(channel),
                      onTap: () => notifier.toggleChannel(channel),
                    ),
                ]),
                SizedBox(height: 32.h),
                Center(
                  child: appButton(
                    buttonName: tr.saveChanges,
                    func: state.isSaving
                        ? null
                        : () {
                            setState(() => _showErrors = true);
                            _controller.save(ref);
                          },
                  ),
                ),
              ],
            ),
            if (state.isSaving)
              Positioned.fill(
                child: ColoredBox(
                  color: AppColors.primaryBackground.withValues(alpha: 0.2),
                  child: Center(
                    child: CircularProgressIndicator(
                      color: AppColors.primaryElement,
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }

  // big round photo with a camera badge , tap to change
  Widget _photo(EditProfileState state) {
    return Center(
      child: GestureDetector(
        onTap: state.isSaving ? null : () => _controller.changePhoto(ref),
        child: Column(
          children: [
            Stack(
              clipBehavior: Clip.none,
              children: [
                userAvatar(
                  url: state.removePhoto ? null : state.original.avatar,
                  file: state.newPhoto,
                  size: 96,
                ),
                Positioned(
                  right: -2.w,
                  bottom: -2.w,
                  child: Container(
                    padding: EdgeInsets.all(6.w),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: AppColors.primaryElement,
                      border: Border.all(
                        color: AppColors.primarySecondaryBackground,
                        width: 2,
                      ),
                    ),
                    child: Icon(
                      Icons.photo_camera,
                      size: 16.sp,
                      color: AppColors.primaryElementText,
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 8.h),
            Text(
              tr.changePhoto,
              style: TextStyle(
                fontSize: 14.sp,
                fontWeight: FontWeight.w500,
                color: AppColors.primaryElement,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // grey field that can't be typed in , with why under it
  Widget _readOnlyField({
    required IconData icon,
    required String text,
    String? note,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          margin: EdgeInsets.symmetric(horizontal: 20.w),
          padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 14.h),
          decoration: appBoxDecorationTextField(
            color: AppColors.primarySecondaryBackground,
          ),
          child: Row(
            children: [
              Icon(icon, size: 20.sp, color: AppColors.primaryThirdElementText),
              SizedBox(width: 10.w),
              Expanded(
                child: Text(
                  text,
                  style: TextStyle(
                    fontSize: 15.sp,
                    color: AppColors.primarySecondaryElementText,
                  ),
                ),
              ),
              Icon(
                Icons.lock_outline,
                size: 16.sp,
                color: AppColors.primaryThirdElementText,
              ),
            ],
          ),
        ),
        if (note != null)
          Padding(
            padding: EdgeInsets.fromLTRB(24.w, 6.h, 20.w, 0),
            child: Text(
              note,
              style: TextStyle(
                fontSize: 12.sp,
                color: AppColors.primaryThirdElementText,
              ),
            ),
          ),
      ],
    );
  }

  String _channelLabel(String channel) {
    switch (channel) {
      case "call":
        return tr.channelCall;
      case "whatsapp":
        return tr.channelWhatsapp;
      default:
        return tr.channelEmail;
    }
  }

  IconData _channelIcon(String channel) {
    switch (channel) {
      case "call":
        return Icons.call_outlined;
      case "whatsapp":
        return Icons.chat_outlined;
      default:
        return Icons.email_outlined;
    }
  }
}
