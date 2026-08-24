import 'package:flutter_test/flutter_test.dart';
import 'package:trading_application/core/money/money.dart';

void main() {
  group('money helpers', () {
    test('rounds and formats decimal money without visible float drift', () {
      expect(money2(dec('0.1') + dec('0.2')), dec('0.30'));
      expect(toPaise(dec('1234.567')), 123457);
      expect(fromPaise(123457), dec('1234.57'));
      expect(formatLtp(dec('99.999')), '100.00');
    });

    test('calculates two-decimal percentages from paise', () {
      expect(percentOf(dec('25.00'), dec('200.00')), dec('12.50'));
      expect(percentOf(dec('-1.00'), dec('3.00')), dec('-33.33'));
      expect(percentOf(dec('10.00'), dec('0.00')), dec('0.00'));
    });
  });
}
