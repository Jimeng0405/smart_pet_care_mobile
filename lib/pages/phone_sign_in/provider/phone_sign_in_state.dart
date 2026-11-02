class PhoneSignInState {
  String phoneNumber;
  String smsCode;
  String verificationId;
  int? resendToken;
  bool codeSent;

  PhoneSignInState({
    this.phoneNumber = '',
    this.smsCode = '',
    this.verificationId = '',
    this.resendToken,
    this.codeSent = false,
  });

  static const String countryCode = "+60";

  // Firebase needs E.164 format , exp : 0123456789 -> +60123456789
  String get fullPhoneNumber =>
      countryCode +
      phoneNumber
          .replaceAll(RegExp(r'[\s-]'), '')
          .replaceFirst(RegExp(r'^0'), '');

  PhoneSignInState copyWith({
    String? phoneNumber,
    String? smsCode,
    String? verificationId,
    int? resendToken,
    bool? codeSent,
  }) {
    return PhoneSignInState(
      phoneNumber: phoneNumber ?? this.phoneNumber,
      smsCode: smsCode ?? this.smsCode,
      verificationId: verificationId ?? this.verificationId,
      resendToken: resendToken ?? this.resendToken,
      codeSent: codeSent ?? this.codeSent,
    );
  }
}
