import 'package:flutter_test/flutter_test.dart';
import 'package:trading_application/core/money/money.dart';
import 'package:trading_application/features/trading/domain/models/trading_models.dart';
import 'package:trading_application/features/trading/domain/portfolio_metrics.dart';

void main() {
  test('holding and aggregate metrics use the same exact price snapshot', () {
    final holdings = [
      Holding(symbol: 'RELIANCE', qty: 2, avgPrice: dec('100.00')),
      Holding(symbol: 'TCS', qty: 1, avgPrice: dec('200.00')),
    ];
    final prices = {'RELIANCE': dec('110.00'), 'TCS': dec('180.00')};

    final reliance = PortfolioMetrics.forHolding(
      holdings.first,
      ltp: prices['RELIANCE'],
    );
    final total = PortfolioMetrics.forHoldings(holdings, prices: prices);

    expect(reliance.invested, dec('200.00'));
    expect(reliance.current, dec('220.00'));
    expect(reliance.pnl, dec('20.00'));
    expect(reliance.pnlPercent, dec('10.00'));
    expect(total.invested, dec('400.00'));
    expect(total.current, dec('400.00'));
    expect(total.pnl, dec('0.00'));
    expect(total.pnlPercent, dec('0.00'));
  });
}
