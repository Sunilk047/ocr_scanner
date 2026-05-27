/// A line qualifies as a name if:
/// - At least 3 chars long
/// - Contains only uppercase letters and spaces (no digits, no symbols)
/// - At least 2 words (first + last name heuristic)
bool looksLikeName(String line) {
  final trimmed = line.trim();
  if (trimmed.length < 3) return false;
  // Must not contain digits
  if (RegExp(r'\d').hasMatch(trimmed)) return false;
  // Must match ALL_CAPS or Title Case name pattern
  if (!RegExp(r'^[A-Z][A-Za-z .]+$').hasMatch(trimmed)) return false;
  // Should have at least 2 word-like parts (first + last)
  final words = trimmed.split(RegExp(r'\s+')).where((w) => w.length >= 2).toList();
  return words.length >= 2;
}

/// Cleans a name string by collapsing extra whitespace.
String cleanName(String input) {
  return input.replaceAll(RegExp(r'\s+'), ' ').trim();
}

/// A set of keywords that should never be treated as a cardholder name.
/// These appear on cards/passbooks as labels.
const _nameBlacklist = {
  'VALID THRU',
  'VALID FROM',
  'EXPIRY DATE',
  'EXPIRY',
  'MEMBER SINCE',
  'CREDIT CARD',
  'DEBIT CARD',
  'BANK',
  'ACCOUNT',
  'BALANCE',
  'STATEMENT',
  'SAVINGS',
  'CURRENT',
  'VISA',
  'MASTERCARD',
  'RUPAY',
  'AMEX',
};

bool isBlacklisted(String name) {
  return _nameBlacklist.any((kw) => name.toUpperCase().contains(kw));
}
