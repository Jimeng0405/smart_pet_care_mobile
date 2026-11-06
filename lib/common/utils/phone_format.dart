// Phone numbers as the server keeps them : + and digits , exp : +60123456789
// numbers typed without a country code are Malaysian (012-345 6789 -> +60123456789)
// same rule as the server (src/utils/phone.js)

// null when it is not a valid number
String? normalizePhone(String value) {
  String phone = value.replaceAll(RegExp(r'[\s-]'), '');
  if (phone.startsWith('00')) {
    phone = '+${phone.substring(2)}';
  } else if (phone.startsWith('0')) {
    phone = '+60${phone.substring(1)}';
  } else if (!phone.startsWith('+')) {
    phone = '+$phone';
  }
  return RegExp(r'^\+\d{8,15}$').hasMatch(phone) ? phone : null;
}
