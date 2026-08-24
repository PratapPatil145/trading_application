import 'package:decimal/decimal.dart';
import 'package:intl/intl.dart';

final _inr = NumberFormat.currency(
  locale: 'en_IN',
  symbol: '₹',
  decimalDigits: 2,
);

Decimal dec(String value) => Decimal.parse(value);

Decimal fromPaise(int paise) => Decimal.fromInt(paise).shift(-2);

int toPaise(Decimal value) =>
    int.parse(money2(value).shift(2).round(scale: 0).toString());

Decimal money2(Decimal value) => value.round(scale: 2);

/// Returns a percentage rounded to two decimal places using integer paise.
Decimal percentOf(Decimal change, Decimal base) {
  final basePaise = toPaise(base);
  if (basePaise == 0) return Decimal.zero;
  final hundredths = (toPaise(change) * 10000 / basePaise).round();
  return Decimal.fromInt(hundredths).shift(-2);
}

String formatInr(Decimal value) => _inr.format(money2(value).toDouble());

String formatSignedInr(Decimal value) {
  final formatted = formatInr(value.abs());
  if (value > Decimal.zero) return '+$formatted';
  if (value < Decimal.zero) return '-$formatted';
  return formatted;
}

String formatPct(Decimal value) {
  final rounded = money2(value);
  final sign = rounded > Decimal.zero ? '+' : '';
  return '$sign${rounded.toStringAsFixed(2)}%';
}

String formatLtp(Decimal value) => money2(value).toStringAsFixed(2);
