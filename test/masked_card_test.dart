import 'package:flutter_test/flutter_test.dart';
import 'package:ocr_reader/core/utils/masked_card.dart';

void main() {
  group('maskCardNumber', () {
    test('masks 16-digit Visa card', () {
      expect(maskCardNumber('4111111111111111'), equals('XXXX XXXX XXXX 1111'));
    });

    test('masks 15-digit Amex card', () {
      expect(maskCardNumber('371449635398431'), equals('XXXX XXXX XXX 8431'));
    });

    test('strips spaces before masking', () {
      expect(maskCardNumber('4111 1111 1111 1111'), equals('XXXX XXXX XXXX 1111'));
    });

    test('returns original for too-short input', () {
      expect(maskCardNumber('123'), equals('123'));
    });

    test('shows last 4 digits correctly', () {
      final result = maskCardNumber('5500005555555559');
      expect(result.endsWith('5559'), isTrue);
    });
  });
}