import 'package:decimal/decimal.dart';

import '../../../core/money/money.dart';
import '../../../data/market/market_data_service.dart';
import 'models/trading_models.dart';

class HoldingMetrics {
  const HoldingMetrics({
    required this.invested,
    required this.current,
    required this.pnl,
    required this.pnlPercent,
  });

  final Decimal invested;
  final Decimal current;
  final Decimal pnl;
  final Decimal pnlPercent;
}

class PortfolioMetrics {
  const PortfolioMetrics({
    required this.invested,
    required this.current,
    required this.pnl,
    required this.pnlPercent,
  });

  final Decimal invested;
  final Decimal current;
  final Decimal pnl;
  final Decimal pnlPercent;

  static HoldingMetrics forHolding(Holding holding, {Decimal? ltp}) {
    final live =
        ltp ??
        MarketDataService.instance.latest(holding.symbol)?.ltp ??
        holding.avgPrice;
    final qty = Decimal.fromInt(holding.qty);
    final invested = money2(holding.avgPrice * qty);
    final current = money2(live * qty);
    final pnl = money2(current - invested);
    return HoldingMetrics(
      invested: invested,
      current: current,
      pnl: pnl,
      pnlPercent: percentOf(pnl, invested),
    );
  }

  static PortfolioMetrics forHoldings(
    List<Holding> holdings, {
    Map<String, Decimal> prices = const {},
  }) {
    var invested = Decimal.zero;
    var current = Decimal.zero;
    for (final holding in holdings) {
      final metrics = forHolding(holding, ltp: prices[holding.symbol]);
      invested += metrics.invested;
      current += metrics.current;
    }
    invested = money2(invested);
    current = money2(current);
    final pnl = money2(current - invested);
    return PortfolioMetrics(
      invested: invested,
      current: current,
      pnl: pnl,
      pnlPercent: percentOf(pnl, invested),
    );
  }
}
