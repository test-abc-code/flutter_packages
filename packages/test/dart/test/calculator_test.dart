import 'package:test/test.dart';
import '../lib/calculator.dart';

void main() {
  group('Calculator Tests', () {
    late Calculator calculator;

    setUp(() {
      calculator = Calculator();
    });

    test('Addition test', () {
      expect(calculator.add(2, 3), equals(5));
      expect(calculator.add(-1, 1), equals(0));
    });

    test('Subtraction test', () {
      expect(calculator.subtract(5, 3), equals(2));
      expect(calculator.subtract(10, 15), equals(-5));
    });

    test('Division test', () {
      expect(calculator.divide(10, 2), equals(5.0));
      expect(() => calculator.divide(5, 0), throwsArgumentError);
    });

    test('Async multiplication test', () async {
      final result = await calculator.multiplyAsync(4, 5);
      expect(result, equals(20));
    });
  });
}