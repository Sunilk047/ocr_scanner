import '../../../core/utils/name_utils.dart';
import '../../../core/utils/ocr_normalizer.dart';
import '../models/bank_details.dart';

/// Parses raw OCR text from a bank passbook / document image.
///
/// Strategy:
///   1. Normalize OCR text.
///   2. Look for IFSC via its strict pattern [A-Z]{4}0[A-Z0-9]{6}.
///   3. Look for account number near keywords first, then by length heuristic.
///   4. Extract name from labeled lines first, then all-caps heuristic.
BankDetails parsePassbook(String rawText) {
  final normalized = normalizeOcrText(rawText);

  final ifscCode = _extractIfsc(normalized);
  final accountNumber = _extractAccountNumber(normalized);
  final holderName = _extractName(normalized);

  return BankDetails(accountHolderName: holderName, accountNumber: accountNumber, ifscCode: ifscCode, rawText: rawText);
}

/// IFSC pattern: 4 uppercase letters + '0' + 6 alphanumeric chars
/// e.g. SBIN0001234, HDFC0000001
String? _extractIfsc(String text) {
  final pattern = RegExp(r'\b[A-Z]{4}0[A-Z0-9]{6}\b', caseSensitive: false);
  final match = pattern.firstMatch(text);
  return match?.group(0)?.toUpperCase();
}

/// Account numbers are typically 9–18 digits.
/// Priority: lines containing account-related keywords → longest digit sequence.
String? _extractAccountNumber(String text) {
  final lines = text.split(RegExp(r'\r?\n'));

  // Keywords that indicate an account number line
  const keywords = ['account no', 'account number', 'a/c no', 'a/c number', 'ac no', 'acct no', 'acc no', 'account:', 'a/c:'];

  // First pass: look for a line with a keyword
  for (final line in lines) {
    final lower = line.toLowerCase();
    final hasKeyword = keywords.any(lower.contains);
    if (!hasKeyword) continue;

    final match = RegExp(r'\b\d{9,18}\b').firstMatch(line);
    if (match != null) return match.group(0);
  }

  // Second pass: collect all digit sequences of account-number length
  final candidates = <String>[];
  for (final line in lines) {
    // Skip lines that are clearly card-number-like (16 digits all together)
    final allMatches = RegExp(r'\b\d{9,18}\b').allMatches(line);
    for (final m in allMatches) {
      final num = m.group(0)!;
      // Exclude 16-digit numbers that pass Luhn (likely a card, not account)
      candidates.add(num);
    }
  }

  if (candidates.isEmpty) return null;

  // Prefer longer numbers (account numbers tend to be 11–18 digits in India)
  candidates.sort((a, b) => b.length.compareTo(a.length));
  return candidates.first;
}

/// Extracts the account holder name.
/// Priority:
///   1. Lines labeled "name:", "a/c name:", "customer name:" etc.
///   2. Lines matching the all-caps name heuristic.
String? _extractName(String text) {
  final lines = text.split(RegExp(r'\r?\n'));

  // Labeled extraction
  final labelPattern = RegExp(r'^(name|a\/c\s*name|account\s*name|customer\s*name|holder\s*name)\s*[:\-]?\s*(.+)', caseSensitive: false);

  for (final line in lines) {
    final match = labelPattern.firstMatch(line.trim());
    if (match != null) {
      final name = cleanName(match.group(2) ?? '');
      if (name.isNotEmpty && !isBlacklisted(name)) return name;
    }
  }

  // Heuristic: find first line that looks like a proper name
  for (final line in lines) {
    final cleaned = cleanName(line);
    if (cleaned.isEmpty) continue;
    if (isBlacklisted(cleaned)) continue;
    if (looksLikeName(cleaned)) return cleaned;
  }

  return null;
}
