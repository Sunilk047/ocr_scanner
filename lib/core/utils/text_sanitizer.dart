/// Removes characters not useful for parsing, keeps alphanumeric + common punctuation.
String keepLettersAndDigits(String input) {
  return input.replaceAll(RegExp(r'[^A-Za-z0-9\s:/.\-]'), ' ');
}

String collapseSpaces(String input) {
  return input.replaceAll(RegExp(r'\s+'), ' ').trim();
}

/// General-purpose sanitiser for parsing pipelines.
String normalizeForParsing(String input) {
  return collapseSpaces(keepLettersAndDigits(input));
}
