import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:smart_pet_care/common/global_loader/global_loader.dart';
import 'package:smart_pet_care/common/utils/app_colors.dart';
import 'package:smart_pet_care/common/widgets/app_bar.dart';
import 'package:smart_pet_care/common/widgets/app_textfields.dart';
import 'package:smart_pet_care/common/widgets/button_widgets.dart';
import 'package:smart_pet_care/common/widgets/permission_dialog.dart';
import 'package:smart_pet_care/common/widgets/text_widgets.dart';
import 'package:smart_pet_care/pages/sign_in/provider/sign_in_notifier.dart';
import 'package:smart_pet_care/pages/sign_in/view/widgets/sigin_in_widgets.dart';
import 'package:smart_pet_care/pages/sign_in/controller/sign_in_controller.dart';
import 'package:smart_pet_care/common/utils/app_locale.dart';

class SignIn extends ConsumerStatefulWidget {
  const SignIn({super.key});

  @override
  ConsumerState<SignIn> createState() => _SignInState();
}

class _SignInState extends ConsumerState<SignIn> {
  late SignInController _controller;
  // Login was tapped -> the empty fields show their red message
  bool _showErrors = false;
  @override
  void initState() {
    // TODO: implement initState
    _controller = SignInController();
    super.initState();
    // wait for the first frame, then ask for notification & location permission (first launch only)
    WidgetsBinding.instance.addPostFrameCallback((_) {
      showPermissionDialogIfNeeded(context);
    });
  }

  @override
  Widget build(BuildContext context) {
    final signIn = ref.watch(signInProvider);
    final loader = ref.watch(appLoaderProvider);
    return Scaffold(
      backgroundColor: AppColors.primaryBackground,
      appBar: buildAppBar(title: tr.login),
      body: SafeArea(
        child: loader == false
            ? SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    thirdPartyLogin(
                      context,
                      onGoogleTap: () {
                        _controller.handleGoogleSignIn(ref);
                      },
                    ),
                    Center(child: text16Normal(text: tr.otherSignInOptions)),
                    SizedBox(height: 40.0),
                    appTextField(
                      controller: _controller.emailController,
                      text: tr.email,
                      icon: Icons.email_outlined,
                      hintText: tr.emailHint,
                      errorText: _showErrors && signIn.email.isEmpty
                          ? tr.emailEmpty
                          : null,
                      func: (value) {
                        ref
                            .read(signInProvider.notifier)
                            .onUserEmailChange(value);
                      },
                    ),
                    SizedBox(height: 20.0),
                    appTextField(
                      controller: _controller.passwordController,
                      text: tr.password,
                      icon: Icons.lock_outline,
                      hintText: tr.passwordHint,
                      obsecureText: true,
                      errorText: _showErrors && signIn.password.isEmpty
                          ? tr.passwordEmpty
                          : null,
                      func: (value) {
                        ref
                            .read(signInProvider.notifier)
                            .onUserPasswordChange(value);
                      },
                    ),
                    SizedBox(height: 8.0),
                    Container(
                      alignment: Alignment.centerRight,
                      margin: EdgeInsets.only(right: 25),
                      child: textUnderline(
                        text: tr.forgotPasswordLink,
                        func: () {
                          _controller.handleForgotPassword(ref);
                        },
                      ),
                    ),
                    SizedBox(height: 60.0),
                    Center(
                      child: appButton(
                        buttonName: tr.login,
                        func: () {
                          setState(() => _showErrors = true);
                          _controller.handleSignIn(ref);
                        },
                      ),
                    ),
                    SizedBox(height: 20.0),
                    Center(
                      child: appButton(
                        buttonName: tr.register,
                        isLogin: false,
                        context: context,
                        func: () {
                          Navigator.pushNamed(context, "/register");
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
