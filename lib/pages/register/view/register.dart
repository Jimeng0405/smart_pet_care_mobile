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
      backgroundColor: Colors.white,
      appBar: buildAppBar(title: "Register"),
      body: SafeArea(
        // keep the form mounted under the loader so the typed values are not lost
        child: Stack(
          children: [
            SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: 30.0),
                  Center(
                    child: text16Normal(
                      text: "Enter your details below & free sign up",
                    ),
                  ),
                  SizedBox(height: 45.h),
                  appTextField(
                    text: "Username",
                    icon: Icons.person_outline,
                    hintText: "Enter your user name",
                    func: (value) {
                      ref
                          .read(registerProvider.notifier)
                          .onUserNameChange(value);
                    },
                  ),
                  SizedBox(height: 20.h),
                  appTextField(
                    text: "Email",
                    icon: Icons.email_outlined,
                    hintText: "Enter your email address",
                    func: (value) {
                      ref
                          .read(registerProvider.notifier)
                          .onUserEmailChange(value);
                    },
                  ),
                  SizedBox(height: 20.h),
                  appTextField(
                    text: "Password",
                    icon: Icons.lock_outline,
                    hintText: "Enter your password",
                    obsecureText: true,
                    func: (value) {
                      ref
                          .read(registerProvider.notifier)
                          .onUserPasswordChange(value);
                    },
                  ),
                  SizedBox(height: 20.h),
                  appTextField(
                    text: "Confirm your password",
                    icon: Icons.lock_outline,
                    hintText: "Confirm your password",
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
                      buttonName: "Register",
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
                color: Colors.white,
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
