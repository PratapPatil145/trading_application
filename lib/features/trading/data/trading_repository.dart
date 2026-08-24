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
  TradingRepository({TradingStore? store}) : _store = store ?? TradingStore.instance;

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
      return WatchlistsSnapshot.fromJson(
        jsonDecode(raw) as Map<String, dynamic>,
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
      return PortfolioSnapshot.fromJson(
        jsonDecode(raw) as Map<String, dynamic>,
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

  int loadTickMs() => _store.getInt(_tickMsKey) ?? 750;

  Future<void> saveTickMs(int ms) => _store.putInt(_tickMsKey, ms);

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
    final price = money2(ltp);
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
      orders: [order, ...current.orders],
    );
    await savePortfolio(next);
    return next;
  }

  Future<PortfolioSnapshot> setWallet(PortfolioSnapshot current, Decimal amount) async {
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
