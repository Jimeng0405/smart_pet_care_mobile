import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:smart_pet_care/common/global_loader/global_loader.dart';
import 'package:smart_pet_care/common/utils/app_colors.dart';
import 'package:smart_pet_care/common/widgets/app_bar.dart';
import 'package:smart_pet_care/common/widgets/app_textfields.dart';
import 'package:smart_pet_care/common/widgets/button_widgets.dart';
import 'package:smart_pet_care/common/widgets/text_widgets.dart';
import 'package:smart_pet_care/pages/register/provider/register_notifier.dart';
import 'package:smart_pet_care/pages/register/controller/register_controller.dart';
import 'package:smart_pet_care/common/utils/app_locale.dart';

class Register extends ConsumerStatefulWidget {
  const Register({super.key});

  @override
  ConsumerState<Register> createState() => _RegisterState();
}

class _RegisterState extends ConsumerState<Register> {
  late RegisterController _controller;
  // Register was tapped -> the empty fields show their red message
  bool _showErrors = false;
  @override
  void initState() {
    _controller = RegisterController(ref: ref);
    super.initState();
  }

  String? _error(bool isEmpty, String message) =>
      _showErrors && isEmpty ? message : null;

  @override
  Widget build(BuildContext context) {
    final regProvider = ref.watch(registerProvider);
    final loader = ref.watch(appLoaderProvider);
    return Scaffold(
      backgroundColor: AppColors.primaryBackground,
      appBar: buildAppBar(title: tr.register),
      body: SafeArea(
        // keep the form mounted under the loader so the typed values are not lost
        child: Stack(
          children: [
            SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: 30.0),
                  Center(child: text16Normal(text: tr.registerSubtitle)),
                  SizedBox(height: 45.h),
                  appTextField(
                    text: tr.username,
                    icon: Icons.person_outline,
                    hintText: tr.usernameHint,
                    errorText: _error(
                      regProvider.username.trim().isEmpty,
                      tr.nameEmpty,
                    ),
                    func: (value) {
                      ref
                          .read(registerProvider.notifier)
                          .onUserNameChange(value);
                    },
                  ),
                  SizedBox(height: 20.h),
                  appTextField(
                    text: tr.email,
                    icon: Icons.email_outlined,
                    hintText: tr.emailHint,
                    errorText: _error(
                      regProvider.email.trim().isEmpty,
                      tr.emailEmpty,
                    ),
                    func: (value) {
                      ref
                          .read(registerProvider.notifier)
                          .onUserEmailChange(value);
                    },
                  ),
                  SizedBox(height: 20.h),
                  appTextField(
                    text: tr.phoneNumber,
                    icon: Icons.phone_outlined,
                    hintText: tr.phoneOptionalHint,
                    errorText: _error(
                      regProvider.phone.trim().isEmpty,
                      tr.phoneEmpty,
                    ),
                    keyboardType: TextInputType.phone,
                    func: (value) {
                      ref
                          .read(registerProvider.notifier)
                          .onUserPhoneChange(value);
                    },
                  ),
                  SizedBox(height: 20.h),
                  appTextField(
                    text: tr.password,
                    icon: Icons.lock_outline,
                    hintText: tr.passwordHint,
                    errorText: _error(
                      regProvider.password.isEmpty,
                      tr.passwordEmpty,
                    ),
                    obsecureText: true,
                    func: (value) {
                      ref
                          .read(registerProvider.notifier)
                          .onUserPasswordChange(value);
                    },
                  ),
                  SizedBox(height: 20.h),
                  appTextField(
                    text: tr.confirmPassword,
                    icon: Icons.lock_outline,
                    hintText: tr.confirmPassword,
                    errorText: _error(
                      regProvider.rePassword.isEmpty,
                      tr.passwordEmpty,
                    ),
                    obsecureText: true,
                    func: (value) {
                      ref
                          .read(registerProvider.notifier)
                          .onUserRePasswordChange(value);
                    },
                  ),
                  SizedBox(height: 20.h),

                  SizedBox(height: 60.h),
                  Center(
                    child: appButton(
                      buttonName: tr.register,
                      func: () {
                        setState(() => _showErrors = true);
                        _controller.handleSingUp();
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
                    backgroundColor: Colors.blue,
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
