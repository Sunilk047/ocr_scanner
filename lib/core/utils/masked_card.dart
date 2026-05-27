/// Masks a card number to show only the last 4 digits.
/// e.g. "4111111111111111" → "XXXX XXXX XXXX 1111"
String maskCardNumber(String cardNumber) {
  final digits = cardNumber.replaceAll(RegExp(r'\D'), '');
  if (digits.length < 4) return cardNumber;

  final last4 = digits.substring(digits.length - 4);
  final maskedCount = digits.length - 4;
  final masked = 'X' * maskedCount;

  // Group into blocks of 4
  final buffer = StringBuffer();
  for (var i = 0; i < masked.length; i += 4) {
    if (buffer.isNotEmpty) buffer.write(' ');
    buffer.write(masked.substring(i, (i + 4).clamp(0, masked.length)));
  }
  if (buffer.isNotEmpty) buffer.write(' ');
  buffer.write(last4);

  return buffer.toString();
}
