import 'package:flutter_test/flutter_test.dart';
import 'package:ocr_reader/features/passbook_scanner/parsers/passbook_parser.dart';

void main() {
  group('Passbook Parser', () {
    group('IFSC extraction', () {
      test('extracts standard IFSC code', () {
        const text = 'IFSC: SBIN0001234\nAccount: 123456789012';
        final result = parsePassbook(text);
        expect(result.ifscCode, equals('SBIN0001234'));
      });

      test('extracts IFSC with HDFC prefix', () {
        const text = 'Branch IFSC HDFC0000001';
        final result = parsePassbook(text);
        expect(result.ifscCode, equals('HDFC0000001'));
      });

      test('is case-insensitive for IFSC extraction', () {
        const text = 'ifsc sbin0001234';
        final result = parsePassbook(text);
        expect(result.ifscCode, equals('SBIN0001234'));
      });

      test('returns null when no IFSC found', () {
        const text = 'No bank details here';
        final result = parsePassbook(text);
        expect(result.ifscCode, isNull);
      });
    });

    group('account number extraction', () {
      test('extracts account number near keyword', () {
        const text = '''
Name: RAJESH KUMAR
Account No: 12345678901
IFSC: SBIN0001234
''';
        final result = parsePassbook(text);
        expect(result.accountNumber, equals('12345678901'));
      });

      test('extracts account number from a/c no label', () {
        const text = 'A/C No: 98765432101234';
        final result = parsePassbook(text);
        expect(result.accountNumber, equals('98765432101234'));
      });

      test('prefers keyword-adjacent number over others', () {
        const text = '''
Ref 12345
Account Number: 987654321012
Date: 20240101
''';
        final result = parsePassbook(text);
        expect(result.accountNumber, equals('987654321012'));
      });

      test('falls back to longest digit sequence', () {
        const text = 'Balance 500\n123456789012345';
        final result = parsePassbook(text);
        expect(result.accountNumber, equals('123456789012345'));
      });
    });

    group('account holder name extraction', () {
      test('extracts name from labeled line', () {
        const text = 'Name: PRIYA SHARMA\nAccount No: 123456789012';
        final result = parsePassbook(text);
        expect(result.accountHolderName, equals('PRIYA SHARMA'));
      });

      test('extracts name from a/c name label', () {
        const text = 'A/C Name: AMIT VERMA\nIFSC: ICIC0001234';
        final result = parsePassbook(text);
        expect(result.accountHolderName, equals('AMIT VERMA'));
      });

      test('extracts all-caps name heuristically', () {
        const text = '''
SOME BANK
SURESH PATEL
Acct: 123456789012
''';
        final result = parsePassbook(text);
        expect(result.accountHolderName, equals('SURESH PATEL'));
      });

      test('returns null when no name found', () {
        const text = 'account 123456789012 ifsc SBIN0001234';
        final result = parsePassbook(text);
        expect(result.accountHolderName, isNull);
      });
    });

    group('full passbook parse', () {
      test('parses a realistic passbook snippet', () {
        const text = '''
STATE BANK OF INDIA
Branch: Main Branch
Customer Name: RAMESH KUMAR SINGH
Account No: 20123456789
IFSC Code: SBIN0001234
MICR: 110002003
''';
        final result = parsePassbook(text);
        expect(result.accountHolderName, isNotNull);
        expect(result.accountNumber, equals('20123456789'));
        expect(result.ifscCode, equals('SBIN0001234'));
      });

      test('handles completely empty text', () {
        final result = parsePassbook('');
        expect(result.accountHolderName, isNull);
        expect(result.accountNumber, isNull);
        expect(result.ifscCode, isNull);
      });
    });
  });
}