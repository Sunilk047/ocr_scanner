/// Validates a card number using the Luhn algorithm.
/// Implemented manually as required by the assignment.
///
/// The Luhn algorithm:
/// 1. From right to left, double every second digit.
/// 2. If doubling produces a number > 9, subtract 9.
/// 3. Sum all digits. Valid if total % 10 == 0.
bool isValidCard(String cardNumber) {
  // Strip everything except digits
  final digits = cardNumber.replaceAll(RegExp(r'\D'), '');
  if (digits.length < 13 || digits.length > 19) return false;

  var sum = 0;
  var shouldDouble = false;

  // Traverse from right to left
  for (var i = digits.length - 1; i >= 0; i--) {
    var digit = int.parse(digits[i]);
    if (shouldDouble) {
      digit *= 2;
      if (digit > 9) digit -= 9;
    }
    sum += digit;
    shouldDouble = !shouldDouble;
  }

  return sum % 10 == 0;
}
