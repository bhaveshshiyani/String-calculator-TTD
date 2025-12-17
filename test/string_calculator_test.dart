
import 'package:flutter_test/flutter_test.dart';
import 'package:string_calculator/string_calculator.dart';

void main() {
  group('StringCalculator', () {
    final calculator = StringCalculator();

    test('returns 0 for empty string', () {
      expect(calculator.add(''), equals(0));
    });

    test('returns the number itself for a single number', () {
      expect(calculator.add('5'), equals(5));
    });

    test('returns sum of two numbers', () {
      expect(calculator.add('1,5'), equals(6));
    });

    test('returns sum of multiple numbers', () {
      expect(calculator.add('1,2,3,4'), equals(10));
    });

    test('handles new lines as separator', () {
      expect(calculator.add('1\n2,3'), equals(6));
    });

    test('supports single-character custom delimiter', () {
      expect(calculator.add('//;\n1;2'), equals(3));
      expect(calculator.add('//#\n4#5#6'), equals(15));
    });

    test('supports multi-character custom delimiter', () {
      expect(calculator.add('//[***]\n1***2***3'), equals(6));
    });

    test('supports multiple custom delimiters', () {
      expect(calculator.add('//[*][%]\n1*2%3'), equals(6));
      expect(calculator.add('//[**][%%]\n4**5%%6'), equals(15));
    });

    test('throws exception for single negative number', () {
      expect(
            () => calculator.add('1,-2,3'),
        throwsA(
          predicate(
                (e) => e is FormatException && e.message == 'negative numbers not allowed: -2',
          ),
        ),
      );
    });

    test('throws exception for multiple negative numbers', () {
      expect(
            () => calculator.add('-1,-2,3,-4'),
        throwsA(
          predicate(
                (e) => e is FormatException && e.message == 'negative numbers not allowed: -1,-2,-4',
          ),
        ),
      );
    });

    test('handles multiple numbers with custom delimiter and new lines', () {
      expect(calculator.add('//;\n1;2\n3'), equals(6));
    });
  });
}
