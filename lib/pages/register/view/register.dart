import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:smart_pet_care/common/global_loader/global_loader.dart';
import 'package:smart_pet_care/common/utils/app_colors.dart';
import 'package:smart_pet_care/common/utils/image_res.dart';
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
        child: loader == false
            ? SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(height: 30.0),
                    Center(
                      child: text14Normal(
                        text: "Enter your details below & free sign up",
                      ),
                    ),
                    SizedBox(height: 40.0),
                    appTextField(
                      text: "Username",
                      iconName: ImageRes.defualtImg,
                      // TODO : User
                      hintText: "Enter your user name",
                      func: (value) {
                        ref
                            .read(registerProvider.notifier)
                            .onUserNameChange(value);
                      },
                    ),
                    SizedBox(height: 20.0),
                    appTextField(
                      text: "Email",
                      iconName: ImageRes.defualtImg,
                      // TODO : User
                      hintText: "Enter your email address",
                      func: (value) {
                        ref
                            .read(registerProvider.notifier)
                            .onUserEmailChange(value);
                      },
                    ),
                    SizedBox(height: 20.0),
                    appTextField(
                      text: "Password",
                      iconName: ImageRes.defualtImg,
                      // TODO : lock
                      hintText: "Enter your password",
                      obsecureText: true,
                      func: (value) {
                        ref
                            .read(registerProvider.notifier)
                            .onUserPasswordChange(value);
                      },
                    ),
                    SizedBox(height: 20.0),
                    appTextField(
                      text: "Confirm your password",
                      iconName: ImageRes.defualtImg,
                      // TODO : Lock
                      hintText: "Confirm your password",
                      obsecureText: true,
                      func: (value) {
                        ref
                            .read(registerProvider.notifier)
                            .onUserRePasswordChange(value);
                      },
                    ),
                    SizedBox(height: 20.0),
                    Container(
                      margin: EdgeInsets.only(left: 25),
                      child: text14Normal(
                        text:
                            "By creating an account your are agreeing with our terms and conditions",
                      ),
                    ),
                    SizedBox(height: 60.0),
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
              )
            : Center(
                child: CircularProgressIndicator(
                  backgroundColor: Colors.blue,
                  color: AppColors.primaryElement,
                ),
              ),
      ),
    );
  }
}
