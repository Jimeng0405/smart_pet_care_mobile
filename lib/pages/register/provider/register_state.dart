class RegisterState {
  String username;
  String email;
  String phone;
  String password;
  String rePassword;

  RegisterState({
    this.username = '',
    this.email = '',
    this.phone = '',
    this.password = '',
    this.rePassword = '',
  });

  RegisterState copyWith({
    String? username,
    String? email,
    String? phone,
    String? password,
    String? rePassword,
  }) {
    return RegisterState(
      username: username ?? this.username,
      email: email ?? this.email,
      phone: phone ?? this.phone,
      password: password ?? this.password,
      rePassword: rePassword ?? this.rePassword,
    );
  }
}
