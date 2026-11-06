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
  @override
  void initState() {
    _controller = RegisterController(ref: ref);
    super.initState();
  }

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
