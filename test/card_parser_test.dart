import 'package:flutter_test/flutter_test.dart';
import 'package:ocr_reader/features/card_scanner/parsers/card_parser.dart';

void main() {
  group('Card Parser', () {
    group('card number extraction', () {
      test('extracts space-separated 16-digit card number', () {
        const text = '''
SOME BANK
4111 1111 1111 1111
JOHN DOE
12/26
''';
        final result = parseCard(text);
        expect(result.cardNumber, equals('4111111111111111'));
        expect(result.isValid, isTrue);
      });

      test('extracts continuous 16-digit card number', () {
        const text = 'Card: 4111111111111111 valid thru 11/25';
        final result = parseCard(text);
        expect(result.cardNumber, equals('4111111111111111'));
      });

      test('extracts dash-separated card number', () {
        const text = '4111-1111-1111-1111';
        final result = parseCard(text);
        expect(result.cardNumber, equals('4111111111111111'));
      });

      test('returns empty string when no card number found', () {
        const text = 'No numbers here at all';
        final result = parseCard(text);
        expect(result.cardNumber, isEmpty);
        expect(result.isValid, isFalse);
      });

      test('ignores short random numbers', () {
        const text = 'Ref: 123456 Amount: 500';
        final result = parseCard(text);
        expect(result.cardNumber, isEmpty);
      });
    });

    group('expiry date extraction', () {
      test('parses MM/YY format', () {
        final result = parseCard('4111111111111111\n12/26');
        expect(result.expiryDate, equals('12/26'));
      });

      test('parses MM-YY format', () {
        final result = parseCard('4111111111111111\n12-26');
        expect(result.expiryDate, equals('12/26'));
      });

      test('parses MM/YYYY format', () {
        final result = parseCard('4111111111111111\n12/2026');
        expect(result.expiryDate, equals('12/2026'));
      });

      test('returns null when no expiry found', () {
        final result = parseCard('4111111111111111');
        expect(result.expiryDate, isNull);
      });
    });

    group('cardholder name extraction', () {
      test('extracts all-caps name', () {
        const text = '''
4111 1111 1111 1111
JOHN DOE
12/26
''';
        final result = parseCard(text);
        expect(result.holderName, equals('JOHN DOE'));
      });

      test('does not return blacklisted words as name', () {
        const text = '4111111111111111\nVISA CREDIT CARD\n12/26';
        final result = parseCard(text);
        expect(result.holderName, isNot(contains('VISA')));
      });
    });

    group('edge cases', () {
      test('handles empty string gracefully', () {
        final result = parseCard('');
        expect(result.cardNumber, isEmpty);
        expect(result.isValid, isFalse);
        expect(result.holderName, isNull);
        expect(result.expiryDate, isNull);
      });

      test('handles noisy OCR text', () {
        // OCR might misread 1 as I or l
        const text = '4lll llll llll llll\n12/26';
        final result = parseCard(text);
        // After normalization, should find the number
        expect(result.expiryDate, equals('12/26'));
      });
    });
  });
}