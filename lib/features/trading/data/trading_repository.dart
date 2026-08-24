import 'dart:convert';

import 'package:decimal/decimal.dart';
import 'package:uuid/uuid.dart';

import '../../../core/money/money.dart';
import '../../../core/persistence/trading_store.dart';
import '../../../data/stocks/stock_catalog.dart';
import '../domain/models/trading_models.dart';

class OrderRejected implements Exception {
  OrderRejected(this.message);
  final String message;

  @override
  String toString() => message;
}

class TradingRepository {
  TradingRepository({TradingStore? store})
    : _store = store ?? TradingStore.instance;

  final TradingStore _store;
  final _uuid = const Uuid();

  static final Decimal defaultWallet = dec('100000.00');

  static const _watchlistsKey = 'watchlists';
  static const _portfolioKey = 'portfolio';
  static const _tickMsKey = 'tick_ms';

  WatchlistsSnapshot loadWatchlists() {
    final raw = _store.getString(_watchlistsKey);
    if (raw == null || raw.isEmpty) return _defaultWatchlists();
    try {
      final parsed = WatchlistsSnapshot.fromJson(
        jsonDecode(raw) as Map<String, dynamic>,
      );
      final known = StockCatalog.symbols.toSet();
      final seenIds = <String>{};
      final lists = <Watchlist>[];
      for (final list in parsed.lists) {
        final name = list.name.trim();
        if (name.isEmpty) continue;
        var id = list.id.trim();
        if (id.isEmpty || seenIds.contains(id)) id = _uuid.v4();
        seenIds.add(id);
        lists.add(
          list.copyWith(
            id: id,
            name: name,
            symbols: list.symbols.where(known.contains).toSet().toList(),
          ),
        );
      }
      if (lists.isEmpty) return _defaultWatchlists();
      return WatchlistsSnapshot(
        lists: lists,
        selectedIndex: parsed.selectedIndex.clamp(0, lists.length - 1),
      );
    } catch (_) {
      return _defaultWatchlists();
    }
  }

  Future<void> saveWatchlists(WatchlistsSnapshot snapshot) {
    return _store.putString(_watchlistsKey, jsonEncode(snapshot.toJson()));
  }

  WatchlistsSnapshot _defaultWatchlists() {
    return WatchlistsSnapshot(
      lists: [
        Watchlist(
          id: 'nifty10',
          name: 'Nifty 10',
          symbols: StockCatalog.symbols,
        ),
        const Watchlist(
          id: 'favourites',
          name: 'Favourites',
          symbols: ['RELIANCE', 'TCS', 'INFY'],
        ),
      ],
      selectedIndex: 0,
    );
  }

  PortfolioSnapshot loadPortfolio() {
    final raw = _store.getString(_portfolioKey);
    if (raw == null || raw.isEmpty) return _emptyPortfolio();
    try {
      final parsed = PortfolioSnapshot.fromJson(
        jsonDecode(raw) as Map<String, dynamic>,
      );
      final known = StockCatalog.symbols.toSet();
      final holdings = parsed.holdings
          .where(
            (holding) =>
                known.contains(holding.symbol) &&
                holding.qty > 0 &&
                holding.avgPrice > Decimal.zero,
          )
          .toList();
      final orders = parsed.orders
          .where(
            (order) =>
                known.contains(order.symbol) &&
                order.qty > 0 &&
                order.price > Decimal.zero &&
                order.value > Decimal.zero,
          )
          .take(500)
          .toList();
      return PortfolioSnapshot(
        wallet: parsed.wallet < Decimal.zero ? defaultWallet : parsed.wallet,
        holdings: holdings,
        orders: orders,
      );
    } catch (_) {
      return _emptyPortfolio();
    }
  }

  Future<void> savePortfolio(PortfolioSnapshot snapshot) {
    return _store.putString(_portfolioKey, jsonEncode(snapshot.toJson()));
  }

  PortfolioSnapshot _emptyPortfolio() => PortfolioSnapshot(
    wallet: defaultWallet,
    holdings: const [],
    orders: const [],
  );

  int loadTickMs() => (_store.getInt(_tickMsKey) ?? 750).clamp(50, 5000);

  Future<void> saveTickMs(int ms) =>
      _store.putInt(_tickMsKey, ms.clamp(50, 5000));

  Future<PortfolioSnapshot> placeOrder({
    required PortfolioSnapshot current,
    required String symbol,
    required OrderSide side,
    required int qty,
    required Decimal ltp,
  }) async {
    if (qty <= 0) {
      throw OrderRejected('Quantity must be a positive integer.');
    }
    if (!StockCatalog.symbols.contains(symbol)) {
      throw OrderRejected('Unknown stock symbol.');
    }
    final price = money2(ltp);
    if (price <= Decimal.zero) {
      throw OrderRejected('A live market price is not available.');
    }
    final value = money2(price * Decimal.fromInt(qty));
    var wallet = current.wallet;
    final holdings = [...current.holdings];
    final index = holdings.indexWhere((h) => h.symbol == symbol);

    if (side == OrderSide.buy) {
      if (value > wallet) {
        throw OrderRejected('Order value exceeds available wallet balance.');
      }
      wallet = money2(wallet - value);
      if (index < 0) {
        holdings.add(Holding(symbol: symbol, qty: qty, avgPrice: price));
      } else {
        final old = holdings[index];
        final newQty = old.qty + qty;
        final investedPaise =
            (toPaise(old.avgPrice) * old.qty) + (toPaise(price) * qty);
        final newAvg = fromPaise((investedPaise / newQty).round());
        holdings[index] = old.copyWith(qty: newQty, avgPrice: newAvg);
      }
    } else {
      if (index < 0 || holdings[index].qty < qty) {
        throw OrderRejected('Quantity exceeds holdings.');
      }
      final old = holdings[index];
      wallet = money2(wallet + value);
      final remaining = old.qty - qty;
      if (remaining == 0) {
        holdings.removeAt(index);
      } else {
        holdings[index] = old.copyWith(qty: remaining);
      }
    }

    final order = TradeOrder(
      id: _uuid.v4(),
      symbol: symbol,
      side: side,
      qty: qty,
      price: price,
      value: value,
      createdAt: DateTime.now(),
    );

    final next = current.copyWith(
      wallet: wallet,
      holdings: holdings,
      orders: [order, ...current.orders].take(500).toList(),
    );
    await savePortfolio(next);
    return next;
  }

  Future<PortfolioSnapshot> setWallet(
    PortfolioSnapshot current,
    Decimal amount,
  ) async {
    if (amount < Decimal.zero) {
      throw OrderRejected('Wallet cannot be negative.');
    }
    final next = current.copyWith(wallet: money2(amount));
    await savePortfolio(next);
    return next;
  }

  Future<PortfolioSnapshot> resetDemo(PortfolioSnapshot current) async {
    final next = _emptyPortfolio();
    await savePortfolio(next);
    return next;
  }
}
