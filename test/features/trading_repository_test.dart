import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:trading_application/core/money/money.dart';
import 'package:trading_application/core/persistence/trading_store.dart';
import 'package:trading_application/data/stocks/stock_catalog.dart';
import 'package:trading_application/features/trading/data/trading_repository.dart';
import 'package:trading_application/features/trading/domain/models/trading_models.dart';

void main() {
  late TradingRepository repository;

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    await TradingStore.init();
    repository = TradingRepository();
  });

  test('supplies the required default market and wallet state', () {
    final watchlists = repository.loadWatchlists();
    final portfolio = repository.loadPortfolio();

    expect(watchlists.lists.first.symbols, StockCatalog.symbols);
    expect(watchlists.selectedIndex, 0);
    expect(portfolio.wallet, dec('100000.00'));
    expect(portfolio.holdings, isEmpty);
    expect(portfolio.orders, isEmpty);
  });

  test('persists watchlists and selected tab', () async {
    final snapshot = WatchlistsSnapshot(
      lists: [
        const Watchlist(id: 'one', name: 'Swing', symbols: ['TCS', 'INFY']),
        const Watchlist(id: 'two', name: 'Long term', symbols: ['RELIANCE']),
      ],
      selectedIndex: 1,
    );

    await repository.saveWatchlists(snapshot);
    final restored = TradingRepository().loadWatchlists();

    expect(restored, snapshot);
  });

  test(
    'buy, weighted average, sell and persistence stay paise-precise',
    () async {
      var portfolio = repository.loadPortfolio();
      portfolio = await repository.placeOrder(
        current: portfolio,
        symbol: 'INFY',
        side: OrderSide.buy,
        qty: 3,
        ltp: dec('100.01'),
      );
      portfolio = await repository.placeOrder(
        current: portfolio,
        symbol: 'INFY',
        side: OrderSide.buy,
        qty: 2,
        ltp: dec('200.00'),
      );

      expect(portfolio.wallet, dec('99299.97'));
      expect(portfolio.holdings.single.qty, 5);
      expect(portfolio.holdings.single.avgPrice, dec('140.01'));
      expect(portfolio.orders, hasLength(2));

      portfolio = await repository.placeOrder(
        current: portfolio,
        symbol: 'INFY',
        side: OrderSide.sell,
        qty: 5,
        ltp: dec('150.25'),
      );

      expect(portfolio.holdings, isEmpty);
      expect(portfolio.wallet, dec('100051.22'));
      expect(TradingRepository().loadPortfolio(), portfolio);
    },
  );

  test('rejects insufficient funds and overselling without mutation', () async {
    final initial = repository.loadPortfolio();

    await expectLater(
      repository.placeOrder(
        current: initial,
        symbol: 'TCS',
        side: OrderSide.buy,
        qty: 100,
        ltp: dec('5000.00'),
      ),
      throwsA(
        isA<OrderRejected>().having(
          (error) => error.message,
          'message',
          contains('wallet balance'),
        ),
      ),
    );
    await expectLater(
      repository.placeOrder(
        current: initial,
        symbol: 'TCS',
        side: OrderSide.sell,
        qty: 1,
        ltp: dec('5000.00'),
      ),
      throwsA(isA<OrderRejected>()),
    );
    expect(repository.loadPortfolio(), initial);
  });

  test('clamps persisted tick frequency to safe supported limits', () async {
    await repository.saveTickMs(1);
    expect(repository.loadTickMs(), 50);
    await repository.saveTickMs(9000);
    expect(repository.loadTickMs(), 5000);
  });
}
