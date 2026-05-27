/// Normalises OCR text for digit-only fields (card numbers, account numbers).
/// WARNING: Only apply to strings that are EXPECTED to be numeric.
/// Do NOT apply to name fields.
String normalizeDigitString(String input) {
  return input
      .replaceAll('O', '0')
      .replaceAll('o', '0')
      .replaceAll('I', '1')
      .replaceAll('l', '1')
      .replaceAll('S', '5')
      .replaceAll('B', '8')
      .replaceAll('G', '6')
      .replaceAll('Z', '2')
      .replaceAll('q', '9');
}

/// Normalises a full OCR text block line-by-line, only substituting
/// characters in contexts where digits are expected (pure-numeric-looking tokens).
String normalizeOcrText(String input) {
  final lines = input.split(RegExp(r'\r?\n'));
  return lines.map(_normalizeLine).join('\n');
}

String _normalizeLine(String line) {
  // Split on whitespace, normalize each token, rejoin
  return line
      .split(RegExp(r'\s+'))
      .map((token) {
        // Only normalise tokens that look predominantly numeric
        final digitCount = token.replaceAll(RegExp(r'[^0-9OoIlSBGZq]'), '').length;
        if (token.isEmpty) return token;
        if (digitCount / token.length >= 0.5) {
          return normalizeDigitString(token);
        }
        return token;
      })
      .join(' ');
}
