import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:smart_pet_care/common/utils/app_colors.dart';
import 'package:smart_pet_care/common/utils/app_locale.dart';
import 'package:smart_pet_care/common/widgets/app_textfields.dart';

// bottom sheet with the languages , returns the picked code or null
Future<String?> showLanguageSheet(
  BuildContext context, {
  required String selected,
}) {
  return showModalBottomSheet<String>(
    context: context,
    backgroundColor: AppColors.primaryBackground,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(20.r)),
    ),
    builder: (sheetContext) => SafeArea(
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: 8.h),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Padding(
              padding: EdgeInsets.symmetric(vertical: 8.h),
              child: Text(
                tr.language,
                style: TextStyle(
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w600,
                  color: AppColors.primaryText,
                ),
              ),
            ),
            for (var entry in AppLocale.languages.entries)
              ListTile(
                title: Text(
                  entry.value,
                  style: TextStyle(
                    fontSize: 15.sp,
                    color: AppColors.primaryText,
                  ),
                ),
                trailing: entry.key == selected
                    ? Icon(Icons.check, color: AppColors.primaryElement)
                    : null,
                onTap: () => Navigator.of(sheetContext).pop(entry.key),
              ),
          ],
        ),
      ),
    ),
  );
}

// one text field in a dialog (password , sms code) , returns the text or null when cancelled
// stateful so the text controller is disposed after the dialog closes
Future<String?> showInputDialog(
  BuildContext context, {
  required String title,
  required String message,
  required String hintText,
  required String confirmText,
  bool obscureText = false,
  bool digitsOnly = false,
  bool destructive = false,
}) {
  return showDialog<String>(
    context: context,
    barrierDismissible: false,
    builder: (dialogContext) => _InputDialog(
      title: title,
      message: message,
      hintText: hintText,
      confirmText: confirmText,
      obscureText: obscureText,
      digitsOnly: digitsOnly,
      destructive: destructive,
    ),
  );
}

class _InputDialog extends StatefulWidget {
  final String title;
  final String message;
  final String hintText;
  final String confirmText;
  final bool obscureText;
  final bool digitsOnly;
  final bool destructive;

  const _InputDialog({
    required this.title,
    required this.message,
    required this.hintText,
    required this.confirmText,
    required this.obscureText,
    required this.digitsOnly,
    required this.destructive,
  });

  @override
  State<_InputDialog> createState() => _InputDialogState();
}

class _InputDialogState extends State<_InputDialog> {
  final _input = TextEditingController();
  // confirm was tapped while empty -> show the red message
  bool _showError = false;

  @override
  void dispose() {
    _input.dispose();
    super.dispose();
  }

  void _submit() {
    if (_input.text.trim().isEmpty) {
      setState(() => _showError = true);
      return;
    }
    Navigator.of(context).pop(_input.text.trim());
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      backgroundColor: AppColors.primaryBackground,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15.r)),
      title: Text(
        widget.title,
        style: TextStyle(
          fontSize: 18.sp,
          fontWeight: FontWeight.w600,
          color: AppColors.primaryText,
        ),
      ),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            widget.message,
            style: TextStyle(
              fontSize: 14.sp,
              height: 1.4,
              color: AppColors.primarySecondaryElementText,
            ),
          ),
          SizedBox(height: 16.h),
          TextField(
            controller: _input,
            autofocus: true,
            obscureText: widget.obscureText,
            keyboardType: widget.digitsOnly ? TextInputType.number : null,
            inputFormatters: widget.digitsOnly
                ? [
                    FilteringTextInputFormatter.digitsOnly,
                    LengthLimitingTextInputFormatter(6),
                  ]
                : null,
            onChanged: (_) => setState(() => _showError = false),
            onSubmitted: (_) => _submit(),
            style: TextStyle(fontSize: 15.sp, color: AppColors.primaryText),
            decoration: InputDecoration(
              hintText: widget.hintText,
              hintStyle: TextStyle(color: AppColors.primaryThirdElementText),
              filled: true,
              fillColor: AppColors.primarySecondaryBackground,
              contentPadding: EdgeInsets.symmetric(
                horizontal: 14.w,
                vertical: 12.h,
              ),
              enabledBorder: _border(AppColors.primaryFourthElementText),
              focusedBorder: _border(AppColors.primaryElement),
            ),
          ),
          // the hint already says what to enter , exp : Enter your password
          if (_showError) fieldErrorText(widget.hintText),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text(
            tr.cancel,
            style: TextStyle(color: AppColors.primarySecondaryElementText),
          ),
        ),
        TextButton(
          onPressed: _submit,
          child: Text(
            widget.confirmText,
            style: TextStyle(
              fontWeight: FontWeight.w600,
              color: widget.destructive
                  ? AppColors.primaryElementError
                  : AppColors.primaryElement,
            ),
          ),
        ),
      ],
    );
  }

  OutlineInputBorder _border(Color color) {
    return OutlineInputBorder(
      borderRadius: BorderRadius.circular(12.r),
      borderSide: BorderSide(color: color),
    );
  }
}
