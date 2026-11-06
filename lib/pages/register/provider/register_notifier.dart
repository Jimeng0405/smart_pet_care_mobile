import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:smart_pet_care/pages/register/provider/register_state.dart';
part 'register_notifier.g.dart';

@riverpod
class RegisterNotifier extends _$RegisterNotifier {
  @override
  RegisterState build() {
    return RegisterState();
  }

  void clearState() {
    state = RegisterState();
  }

  void onUserNameChange(String name) {
    state = state.copyWith(username: name);
  }

  void onUserEmailChange(String email) {
    state = state.copyWith(email: email);
  }

  void onUserPhoneChange(String phone) {
    state = state.copyWith(phone: phone);
  }

  void onUserPasswordChange(String password) {
    state = state.copyWith(password: password);
  }

  void onUserRePasswordChange(String rePassword) {
    state = state.copyWith(rePassword: rePassword);
  }
}
