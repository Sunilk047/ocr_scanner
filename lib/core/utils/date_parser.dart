/// Attempts to parse and normalise card expiry dates from raw OCR text.
///
/// Supported formats:
///   12/25, 12-25, 12/2025, 12-2025, 1225 (MMYY), 122025 (MMYYYY)
String? parseExpiryDate(String text) {
  final cleaned = text.replaceAll(RegExp(r'\s+'), '');

  // MM/YY, MM-YY, MM/YYYY, MM-YYYY
  final separatorPattern = RegExp(r'\b(0[1-9]|1[0-2])[/\-]((\d{4})|(\d{2}))\b');
  final sepMatch = separatorPattern.firstMatch(cleaned);
  if (sepMatch != null) {
    final month = sepMatch.group(1)!;
    final year = sepMatch.group(2)!;
    return '$month/$year';
  }

  // MMYY (4 digits) or MMYYYY (6 digits) — no separator
  final noSepPattern = RegExp(r'\b(0[1-9]|1[0-2])(\d{4}|\d{2})\b');
  final noSepMatch = noSepPattern.firstMatch(cleaned);
  if (noSepMatch != null) {
    final month = noSepMatch.group(1)!;
    final year = noSepMatch.group(2)!;
    return '$month/$year';
  }

  return null;
}

/// Searches all lines and returns the first valid expiry date found.
String? extractExpiryFromText(String rawText) {
  final lines = rawText.split(RegExp(r'\r?\n'));
  for (final line in lines) {
    final result = parseExpiryDate(line);
    if (result != null) return result;
  }
  return null;
}
