import 'package:flutter/material.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:smart_pet_care/common/routes/app_routes_names.dart';
import 'package:smart_pet_care/common/utils/app_colors.dart';
import 'package:smart_pet_care/common/utils/image_res.dart';
import 'package:smart_pet_care/common/widgets/app_shadow.dart';
import 'package:smart_pet_care/common/widgets/button_widgets.dart';
import 'package:smart_pet_care/common/widgets/text_widgets.dart';
import 'package:smart_pet_care/common/utils/app_locale.dart';

Widget thirdPartyLogin(BuildContext context, {void Function()? onGoogleTap}) {
  return Container(
    margin: EdgeInsets.only(top: 40, bottom: 30),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        _loginbutton(ImageRes.google_login, func: onGoogleTap),
        SizedBox(width: 20.w),
        _loginbutton(
          ImageRes.phone_login,
          func: () {
            Navigator.pushNamed(context, AppRoutesNames.PHONE_SIGN_IN);
          },
        ),
      ],
    ),
  );
}

Widget _loginbutton(String imagePath, {void Function()? func}) {
  return GestureDetector(
    onTap: func,
    child: Container(
      width: 50.w,
      height: 50.w,
      padding: EdgeInsets.all(7.w),
      decoration: BoxDecoration(
        color: AppColors.primaryBackground,
        borderRadius: BorderRadius.circular(12.w),
        border: Border.all(color: AppColors.primaryFourthElementText),
      ),
      child: Image.asset(imagePath),
    ),
  );
}

// returns the email to send the reset link to , null when cancelled
Future<String?> showForgotPasswordDialog(
  BuildContext context, {
  String initialEmail = "",
}) {
  return showDialog<String>(
    context: context,
    builder: (context) => _ForgotPasswordDialog(initialEmail: initialEmail),
  );
}

// stateful so the text controller is disposed after the dialog closes
class _ForgotPasswordDialog extends StatefulWidget {
  final String initialEmail;
  const _ForgotPasswordDialog({required this.initialEmail});

  @override
  State<_ForgotPasswordDialog> createState() => _ForgotPasswordDialogState();
}

class _ForgotPasswordDialogState extends State<_ForgotPasswordDialog> {
  late final TextEditingController _emailController;
  String? _errorText;

  @override
  void initState() {
    super.initState();
    _emailController = TextEditingController(text: widget.initialEmail);
  }

  @override
  void dispose() {
    _emailController.dispose();
    super.dispose();
  }

  // check the email here so the user sees the problem under the field , not a toast
  void _submit() {
    final email = _emailController.text.trim();
    if (email.isEmpty) {
      setState(() => _errorText = tr.emailEmpty);
      return;
    }
    if (!RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$').hasMatch(email)) {
      setState(() => _errorText = tr.emailInvalid);
      return;
    }
    Navigator.of(context).pop(email);
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: AppColors.primaryBackground,
      insetPadding: EdgeInsets.symmetric(horizontal: 24.w),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20.r)),
      child: Padding(
        padding: EdgeInsets.fromLTRB(24.w, 28.h, 24.w, 20.h),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Center(
              child: Container(
                width: 64.w,
                height: 64.w,
                decoration: BoxDecoration(
                  color: AppColors.primaryElement.withValues(alpha: 0.1),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.lock_reset_rounded,
                  size: 32.w,
                  color: AppColors.primaryElement,
                ),
              ),
            ),
            SizedBox(height: 16.h),
            Text(
              tr.forgotPasswordTitle,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 22.sp,
                fontWeight: FontWeight.bold,
                color: AppColors.primaryText,
              ),
            ),
            SizedBox(height: 8.h),
            Text(
              tr.forgotPasswordBody,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 14.sp,
                height: 1.4,
                color: AppColors.primarySecondaryElementText,
              ),
            ),
            SizedBox(height: 24.h),
            text14Normal(text: tr.email),
            SizedBox(height: 6.h),
            TextField(
              controller: _emailController,
              keyboardType: TextInputType.emailAddress,
              textInputAction: TextInputAction.send,
              autocorrect: false,
              onChanged: (_) {
                if (_errorText != null) setState(() => _errorText = null);
              },
              onSubmitted: (_) => _submit(),
              style: TextStyle(fontSize: 14.sp, color: AppColors.primaryText),
              decoration: InputDecoration(
                hintText: tr.emailHint,
                hintStyle: TextStyle(
                  fontSize: 14.sp,
                  color: AppColors.primaryThirdElementText,
                ),
                errorText: _errorText,
                prefixIcon: Icon(
                  Icons.email_outlined,
                  size: 20.w,
                  color: AppColors.primarySecondaryElementText,
                ),
                filled: true,
                fillColor: AppColors.primarySecondaryBackground,
                contentPadding: EdgeInsets.symmetric(vertical: 14.h),
                enabledBorder: _fieldBorder(AppColors.primaryFourthElementText),
                focusedBorder: _fieldBorder(AppColors.primaryElement),
                errorBorder: _fieldBorder(AppColors.primaryElementBg),
                focusedErrorBorder: _fieldBorder(AppColors.primaryElementBg),
              ),
            ),
            SizedBox(height: 24.h),
            GestureDetector(
              onTap: _submit,
              child: Container(
                height: 50.h,
                decoration: appBoxShadow(),
                child: Center(
                  child: text16Normal(
                    text: tr.sendResetLink,
                    color: AppColors.primaryElementText,
                  ),
                ),
              ),
            ),
            SizedBox(height: 12.h),
            GestureDetector(
              onTap: () => Navigator.of(context).pop(),
              child: Container(
                height: 50.h,
                decoration: appBoxShadow(
                  color: AppColors.primaryBackground,
                  boxBorder: Border.all(
                    color: AppColors.primaryFourthElementText,
                  ),
                ),
                child: Center(
                  child: text16Normal(
                    text: tr.backToLogin,
                    color: AppColors.primaryText,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  OutlineInputBorder _fieldBorder(Color color) {
    return OutlineInputBorder(
      borderRadius: BorderRadius.circular(15.r),
      borderSide: BorderSide(color: color),
    );
  }
}

// returns true when the user taps "Resend email"
Future<bool> showVerifyEmailDialog(BuildContext context) async {
  final resend = await showDialog<bool>(
    context: context,
    builder: (context) => AlertDialog(
      backgroundColor: AppColors.primaryBackground,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15.r)),
      title: Center(child: text24Normal(text: tr.verifyEmailTitle)),
      content: text14Normal(text: tr.verifyEmailBody),
      actionsAlignment: MainAxisAlignment.center,
      actions: [
        Column(
          children: [
            appButton(
              width: 250,
              buttonName: tr.resendEmail,
              func: () => Navigator.of(context).pop(true),
            ),
            SizedBox(height: 10.h),
            appButton(
              width: 250,
              buttonName: tr.ok,
              isLogin: false,
              func: () => Navigator.of(context).pop(false),
            ),
          ],
        ),
      ],
    ),
  );
  return resend ?? false;
}
