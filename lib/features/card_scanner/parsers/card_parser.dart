import '../../../core/utils/date_parser.dart';
import '../../../core/utils/luhn.dart';
import '../../../core/utils/name_utils.dart';
import '../../../core/utils/ocr_normalizer.dart';
import '../models/card_details.dart';

/// Parses raw OCR text from a credit/debit card image.
///
/// Strategy:
///   1. Normalize OCR text (fix common OCR misreads in digit-heavy tokens).
///   2. Extract card number using regex, validate with Luhn.
///   3. Extract expiry date in various formats.
///   4. Extract cardholder name from all-caps lines.
CardDetails parseCard(String rawText) {
  // Step 1: normalise
  final normalized = normalizeOcrText(rawText);

  // Step 2: extract fields
  final cardNumber = _extractCardNumber(normalized) ?? '';
  final expiryDate = extractExpiryFromText(normalized);
  final holderName = _extractHolderName(normalized);

  return CardDetails(
    cardNumber: cardNumber,
    holderName: holderName,
    expiryDate: expiryDate,
    isValid: cardNumber.isNotEmpty && isValidCard(cardNumber),
    rawText: rawText,
  );
}

/// Tries to find a valid credit/debit card number in the text.
///
/// Handles:
///   - 4-digit groups separated by spaces: "4111 1111 1111 1111"
///   - 4-digit groups separated by dashes: "4111-1111-1111-1111"
///   - Continuous 13–19 digit string: "4111111111111111"
String? _extractCardNumber(String text) {
  final candidates = <String>[];

  // Pattern 1: Groups of 4 digits separated by spaces or dashes
  final groupedPattern = RegExp(r'\b\d{4}[\s\-]\d{4}[\s\-]\d{4}[\s\-]\d{4}\b');
  for (final match in groupedPattern.allMatches(text)) {
    final number = match.group(0)!.replaceAll(RegExp(r'[\s\-]'), '');
    candidates.add(number);
  }

  // Pattern 2: 13-19 continuous digits
  final continuousPattern = RegExp(r'\b\d{13,19}\b');
  for (final match in continuousPattern.allMatches(text)) {
    candidates.add(match.group(0)!);
  }

  // Pattern 3: Spaced digits that might be grouped (e.g. 4-digit groups with spaces)
  final flexPattern = RegExp(r'\b(?:\d[\s]?){13,19}\b');
  for (final match in flexPattern.allMatches(text)) {
    final candidate = match.group(0)!.replaceAll(RegExp(r'\s'), '');
    if (candidate.length >= 13 && candidate.length <= 19) {
      candidates.add(candidate);
    }
  }

  // Prefer Luhn-valid candidates
  for (final candidate in candidates) {
    if (isValidCard(candidate)) return candidate;
  }

  // Return the best non-validated candidate (longest one that looks like a card number)
  if (candidates.isNotEmpty) {
    candidates.sort((a, b) => b.length.compareTo(a.length));
    // Only return if it could plausibly be a card number
    final best = candidates.first;
    if (best.length >= 13 && best.length <= 19) return best;
  }

  return null;
}

/// Finds the cardholder name — typically an ALL-CAPS line near the bottom of the card.
String? _extractHolderName(String text) {
  final lines = text.split(RegExp(r'\r?\n'));

  for (final line in lines) {
    final cleaned = cleanName(line);
    if (cleaned.isEmpty) continue;
    if (isBlacklisted(cleaned)) continue;
    if (looksLikeName(cleaned)) return cleaned;
  }
  return null;
}
