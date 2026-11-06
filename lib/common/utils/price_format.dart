// RM prices for the marketplace , without the intl package

// 170 -> RM170 , 12.5 -> RM12.50 , 139000 -> RM139,000
String formatRM(double value) {
  bool whole = value == value.roundToDouble();
  String fixed = value.toStringAsFixed(whole ? 0 : 2);
  List<String> parts = fixed.split('.');
  String digits = parts[0];
  var buffer = StringBuffer();
  for (int i = 0; i < digits.length; i++) {
    if (i > 0 && (digits.length - i) % 3 == 0) buffer.write(',');
    buffer.write(digits[i]);
  }
  return 'RM$buffer${parts.length > 1 ? '.${parts[1]}' : ''}';
}
