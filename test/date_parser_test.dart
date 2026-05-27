import 'package:flutter_test/flutter_test.dart';
import 'package:ocr_reader/core/utils/date_parser.dart';

void main() {
  group('parseExpiryDate', () {
    test('parses MM/YY', () {
      expect(parseExpiryDate('12/26'), equals('12/26'));
    });

    test('parses MM-YY', () {
      expect(parseExpiryDate('12-26'), equals('12/26'));
    });

    test('parses MM/YYYY', () {
      expect(parseExpiryDate('12/2026'), equals('12/2026'));
    });

    test('parses MM-YYYY', () {
      expect(parseExpiryDate('12-2026'), equals('12/2026'));
    });

    test('parses MMYY no separator', () {
      expect(parseExpiryDate('1226'), equals('12/26'));
    });

    test('returns null for invalid month 13', () {
      expect(parseExpiryDate('13/26'), isNull);
    });

    test('returns null for text without date', () {
      expect(parseExpiryDate('Hello World'), isNull);
    });
  });

  group('extractExpiryFromText', () {
    test('finds expiry in multi-line text', () {
      const text = 'JOHN DOE\n4111111111111111\nVALID THRU 08/27';
      expect(extractExpiryFromText(text), equals('08/27'));
    });
  });
}