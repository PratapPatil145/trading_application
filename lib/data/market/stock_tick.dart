import 'package:decimal/decimal.dart';

class StockTick {
  const StockTick({
    required this.symbol,
    required this.ltp,
    required this.prevClose,
    required this.change,
    required this.changePercent,
    required this.direction,
    required this.ts,
  });

  final String symbol;
  final Decimal ltp;
  final Decimal prevClose;
  final Decimal change;
  final Decimal changePercent;

  /// 1 = up, -1 = down, 0 = unchanged vs last tick.
  final int direction;
  final DateTime ts;
}
