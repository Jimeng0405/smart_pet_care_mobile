import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:smart_pet_care/pages/phone_sign_in/provider/phone_sign_in_state.dart';
part 'phone_sign_in_notifier.g.dart';

@riverpod
class PhoneSignInNotifier extends _$PhoneSignInNotifier {
  @override
  PhoneSignInState build() {
    return PhoneSignInState();
  }

  void clearState() {
    state = PhoneSignInState();
  }

  void onPhoneNumberChange(String phoneNumber) {
    state = state.copyWith(phoneNumber: phoneNumber);
  }

  void onSmsCodeChange(String smsCode) {
    state = state.copyWith(smsCode: smsCode);
  }

  void onCodeSent(String verificationId, int? resendToken) {
    state = state.copyWith(
      verificationId: verificationId,
      resendToken: resendToken,
      codeSent: true,
    );
  }

  // user wants to change the phone number, go back to step 1
  void onChangeNumber() {
    state = PhoneSignInState(phoneNumber: state.phoneNumber);
  }
}
