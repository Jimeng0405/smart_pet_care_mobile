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
import 'package:smart_pet_care/common/utils/app_locale.dart';

class PhoneSignIn extends ConsumerStatefulWidget {
  const PhoneSignIn({super.key});

  @override
  ConsumerState<PhoneSignIn> createState() => _PhoneSignInState();
}

class _PhoneSignInState extends ConsumerState<PhoneSignIn> {
  late PhoneSignInController _controller;
  // the button of that step was tapped -> its empty field shows the red message
  bool _phoneTried = false;
  bool _codeTried = false;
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
      backgroundColor: AppColors.primaryBackground,
      appBar: buildAppBar(title: tr.phoneLogin),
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
                            ? tr.codeSentTo(state.fullPhoneNumber)
                            : tr.weWillSendCode,
                      ),
                    ),
                    SizedBox(height: 40.0),
                    // step 1 : phone number , step 2 : sms code
                    state.codeSent
                        ? appTextField(
                            controller: _controller.codeController,
                            text: tr.verificationCode,
                            icon: Icons.sms_outlined,
                            hintText: tr.codeHint,
                            errorText:
                                _codeTried && state.smsCode.trim().isEmpty
                                ? tr.enterSixDigitCode
                                : null,
                            keyboardType: TextInputType.number,
                            func: (value) {
                              ref
                                  .read(phoneSignInProvider.notifier)
                                  .onSmsCodeChange(value);
                            },
                          )
                        : appTextField(
                            controller: _controller.phoneController,
                            text: tr.phoneNumber,
                            icon: Icons.phone_outlined,
                            hintText: tr.phoneHint,
                            errorText:
                                _phoneTried && state.phoneNumber.trim().isEmpty
                                ? tr.mobileEmpty
                                : null,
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
                                setState(() => _codeTried = false);
                                ref
                                    .read(phoneSignInProvider.notifier)
                                    .onChangeNumber();
                              },
                              child: text14Normal(text: tr.changeNumber),
                            ),
                            GestureDetector(
                              onTap: () {
                                _controller.handleSendCode(isResend: true);
                              },
                              child: text14Normal(
                                text: tr.resendCode,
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
                        buttonName: state.codeSent ? tr.verify : tr.sendCode,
                        func: () {
                          setState(() {
                            if (state.codeSent) {
                              _codeTried = true;
                            } else {
                              _phoneTried = true;
                            }
                          });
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
