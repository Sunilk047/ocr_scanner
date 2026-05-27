import 'package:flutter_test/flutter_test.dart';
import 'package:ocr_reader/core/utils/luhn.dart';

void main() {
  group('Luhn Algorithm', () {
    group('valid card numbers', () {
      test('standard Visa 16-digit', () {
        expect(isValidCard('4111111111111111'), isTrue);
      });

      test('Mastercard', () {
        expect(isValidCard('5500005555555559'), isTrue);
      });

      test('Amex 15-digit', () {
        expect(isValidCard('371449635398431'), isTrue);
      });

      test('valid number with spaces', () {
        expect(isValidCard('4111 1111 1111 1111'), isTrue);
      });

      test('valid number with dashes', () {
        expect(isValidCard('4111-1111-1111-1111'), isTrue);
      });
    });

    group('invalid card numbers', () {
      test('wrong check digit', () {
        expect(isValidCard('4111111111111112'), isFalse);
      });

      test('too short', () {
        expect(isValidCard('41111111111'), isFalse);
      });

      test('too long', () {
        expect(isValidCard('41111111111111111111'), isFalse);
      });

      test('all zeros', () {
        expect(isValidCard('0000000000000000'), isFalse);
      });

      test('empty string', () {
        expect(isValidCard(''), isFalse);
      });
    });
  });
}