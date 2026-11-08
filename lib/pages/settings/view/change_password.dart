import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:smart_pet_care/common/global_loader/global_loader.dart';
import 'package:smart_pet_care/common/utils/app_colors.dart';
import 'package:smart_pet_care/common/utils/app_locale.dart';
import 'package:smart_pet_care/common/widgets/app_bar.dart';
import 'package:smart_pet_care/common/widgets/app_textfields.dart';
import 'package:smart_pet_care/common/widgets/button_widgets.dart';
import 'package:smart_pet_care/common/widgets/text_widgets.dart';
import 'package:smart_pet_care/pages/settings/controller/change_password_controller.dart';

// email & password accounts only (settings hides it for phone / google)
class ChangePassword extends ConsumerStatefulWidget {
  const ChangePassword({super.key});

  @override
  ConsumerState<ChangePassword> createState() => _ChangePasswordState();
}

class _ChangePasswordState extends ConsumerState<ChangePassword> {
  late ChangePasswordController _controller;
  // Update was tapped -> the empty fields show their red message
  bool _showErrors = false;

  @override
  void initState() {
    _controller = ChangePasswordController();
    super.initState();
  }

  String? _error(TextEditingController field) =>
      _showErrors && field.text.isEmpty ? tr.passwordEmpty : null;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final loader = ref.watch(appLoaderProvider);
    return Scaffold(
      backgroundColor: AppColors.primaryBackground,
      appBar: buildAppBar(title: tr.changePassword),
      body: SafeArea(
        // keep the form mounted under the loader so the typed values are not lost
        child: Stack(
          children: [
            SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: 30.h),
                  appTextField(
                    controller: _controller.currentController,
                    text: tr.currentPassword,
                    icon: Icons.lock_outline,
                    hintText: tr.currentPasswordHint,
                    obsecureText: true,
                    errorText: _error(_controller.currentController),
                    func: (_) => setState(() {}),
                  ),
                  SizedBox(height: 20.h),
                  appTextField(
                    controller: _controller.newController,
                    text: tr.newPassword,
                    icon: Icons.lock_reset,
                    hintText: tr.newPasswordHint,
                    obsecureText: true,
                    errorText: _error(_controller.newController),
                    func: (_) => setState(() {}),
                  ),
                  Padding(
                    padding: EdgeInsets.fromLTRB(25.w, 6.h, 25.w, 0),
                    child: text14Normal(text: tr.passwordRule),
                  ),
                  SizedBox(height: 20.h),
                  appTextField(
                    controller: _controller.confirmController,
                    text: tr.confirmNewPassword,
                    icon: Icons.lock_reset,
                    hintText: tr.confirmNewPasswordHint,
                    obsecureText: true,
                    errorText: _error(_controller.confirmController),
                    func: (_) => setState(() {}),
                  ),
                  SizedBox(height: 60.h),
                  Center(
                    child: appButton(
                      buttonName: tr.updatePassword,
                      func: loader
                          ? null
                          : () {
                              setState(() => _showErrors = true);
                              _controller.handleChange(ref);
                            },
                    ),
                  ),
                ],
              ),
            ),
            if (loader)
              Container(
                color: AppColors.primaryBackground,
                child: Center(
                  child: CircularProgressIndicator(
                    color: AppColors.primaryElement,
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
