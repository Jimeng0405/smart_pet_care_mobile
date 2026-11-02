import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:smart_pet_care/common/global_loader/global_loader.dart';
import 'package:smart_pet_care/common/utils/app_colors.dart';
import 'package:smart_pet_care/common/widgets/app_bar.dart';
import 'package:smart_pet_care/common/widgets/app_textfields.dart';
import 'package:smart_pet_care/common/widgets/button_widgets.dart';
import 'package:smart_pet_care/common/widgets/text_widgets.dart';
import 'package:smart_pet_care/pages/phone_sign_in/controller/phone_sign_in_controller.dart';
import 'package:smart_pet_care/pages/phone_sign_in/provider/phone_sign_in_notifier.dart';
import 'package:smart_pet_care/pages/phone_sign_in/provider/phone_sign_in_state.dart';

class PhoneSignIn extends ConsumerStatefulWidget {
  const PhoneSignIn({super.key});

  @override
  ConsumerState<PhoneSignIn> createState() => _PhoneSignInState();
}

class _PhoneSignInState extends ConsumerState<PhoneSignIn> {
  late PhoneSignInController _controller;
  @override
  void initState() {
    _controller = PhoneSignInController(ref: ref);
    super.initState();
  }

  @override
  void dispose() {
    _controller.phoneController.dispose();
    _controller.codeController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(phoneSignInProvider);
    final loader = ref.watch(appLoaderProvider);
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: buildAppBar(title: "Phone Login"),
      body: SafeArea(
        child: loader == false
            ? SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(height: 30.0),
                    Center(
                      child: text14Normal(
                        text: state.codeSent
                            ? "Enter the 6 digit code sent to ${state.fullPhoneNumber}"
                            : "We will send a verification code to your phone",
                      ),
                    ),
                    SizedBox(height: 40.0),
                    // step 1 : phone number , step 2 : sms code
                    state.codeSent
                        ? appTextField(
                            controller: _controller.codeController,
                            text: "Verification Code",
                            icon: Icons.sms_outlined,
                            hintText: "Enter the 6 digit code",
                            keyboardType: TextInputType.number,
                            func: (value) {
                              ref
                                  .read(phoneSignInProvider.notifier)
                                  .onSmsCodeChange(value);
                            },
                          )
                        : appTextField(
                            controller: _controller.phoneController,
                            text: "Phone Number",
                            icon: Icons.phone_outlined,
                            hintText: "Enter your mobile number",
                            prefixText: PhoneSignInState.countryCode,
                            keyboardType: TextInputType.phone,
                            func: (value) {
                              ref
                                  .read(phoneSignInProvider.notifier)
                                  .onPhoneNumberChange(value);
                            },
                          ),
                    if (state.codeSent) ...[
                      SizedBox(height: 20.0),
                      Container(
                        margin: EdgeInsets.symmetric(horizontal: 25),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            GestureDetector(
                              onTap: () {
                                _controller.codeController.clear();
                                ref
                                    .read(phoneSignInProvider.notifier)
                                    .onChangeNumber();
                              },
                              child: text14Normal(text: "Change number"),
                            ),
                            GestureDetector(
                              onTap: () {
                                _controller.handleSendCode(isResend: true);
                              },
                              child: text14Normal(
                                text: "Resend code",
                                color: AppColors.primaryElement,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                    SizedBox(height: 60.0),
                    Center(
                      child: appButton(
                        buttonName: state.codeSent ? "Verify" : "Send Code",
                        func: () {
                          state.codeSent
                              ? _controller.handleVerifyCode()
                              : _controller.handleSendCode();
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
