import 'dart:async';
import 'dart:math';

import 'package:decimal/decimal.dart';

import '../../core/money/money.dart';
import '../stocks/stock_catalog.dart';
import 'stock_tick.dart';

/// Singleton mock market feed. Emits per-symbol ticks so UI can bind
/// only the visible price cells (no list-wide rebuilds).
class MarketDataService {
  MarketDataService._();

  static final MarketDataService instance = MarketDataService._();

  final _random = Random();
  final _latest = <String, StockTick>{};
  final _paise = <String, int>{};
  final _prevClosePaise = <String, int>{};
  final _controllers = <String, StreamController<StockTick>>{};
  final _all = StreamController<StockTick>.broadcast();
  final _portfolioFrames = StreamController<int>.broadcast();

  Timer? _timer;
  Duration _interval = const Duration(milliseconds: 750);
  bool _running = false;
  int _frame = 0;
  DateTime? _lastPortfolioFrame;

  Duration get interval => _interval;
  double get batchesPerSecond => 1000 / _interval.inMilliseconds;
  double get stockTicksPerSecond => batchesPerSecond * StockCatalog.all.length;

  Map<String, StockTick> get snapshot => Map.unmodifiable(_latest);

  StockTick? latest(String symbol) => _latest[symbol];

  Stream<StockTick> get allTicks => _all.stream;

  /// A throttled signal for calculations that depend on several symbols, such
  /// as portfolio totals and live sorting. Individual cells receive every tick.
  Stream<int> get portfolioFrames => _portfolioFrames.stream;

  Stream<StockTick> streamFor(String symbol) {
    return _controllers
        .putIfAbsent(symbol, () => StreamController<StockTick>.broadcast())
        .stream;
  }

  void start() {
    if (_paise.isEmpty) {
      for (final stock in StockCatalog.all) {
        final paise = toPaise(stock.basePrice);
        _paise[stock.symbol] = paise;
        _prevClosePaise[stock.symbol] = paise;
        final tick = _buildTick(stock.symbol, paise, 0);
        _latest[stock.symbol] = tick;
      }
    }
    if (_running) return;
    _running = true;
    _schedule();
  }

  void stop() {
    _running = false;
    _timer?.cancel();
    _timer = null;
  }

  void setInterval(Duration interval) {
    final ms = interval.inMilliseconds.clamp(50, 5000);
    _interval = Duration(milliseconds: ms);
    if (_running) {
      _timer?.cancel();
      _schedule();
    }
  }

  void _schedule() {
    _timer = Timer.periodic(_interval, (_) => _onTick());
  }

  void _onTick() {
    for (final symbol in StockCatalog.symbols) {
      final current = _paise[symbol]!;
      // ±0.05% to ±0.5% random walk, integer paise (no float drift).
      final magBps = 5 + _random.nextInt(46); // 5–50 bps = 0.05%–0.50%
      final signed = _random.nextBool() ? magBps : -magBps;
      var next = current + (current * signed / 10000).round();
      if (next < 1) next = 1;
      _paise[symbol] = next;

      final direction = next == current ? 0 : (next > current ? 1 : -1);
      if (direction == 0) continue;

      final tick = _buildTick(symbol, next, direction);
      _latest[symbol] = tick;
      final controller = _controllers[symbol];
      if (controller != null &&
          !controller.isClosed &&
          controller.hasListener) {
        controller.add(tick);
      }
      if (_all.hasListener) {
        _all.add(tick);
      }
    }

    final now = DateTime.now();
    if (_lastPortfolioFrame == null ||
        now.difference(_lastPortfolioFrame!).inMilliseconds >= 100) {
      _lastPortfolioFrame = now;
      if (_portfolioFrames.hasListener) {
        _portfolioFrames.add(++_frame);
      }
    }
  }

  StockTick _buildTick(String symbol, int paise, int direction) {
    final ltp = fromPaise(paise);
    final prevClosePaise = _prevClosePaise[symbol]!;
    final prev = fromPaise(prevClosePaise);
    final change = fromPaise(paise - prevClosePaise);
    final pctHundredths = prevClosePaise == 0
        ? 0
        : ((paise - prevClosePaise) * 10000 / prevClosePaise).round();
    final pct = Decimal.fromInt(pctHundredths).shift(-2);
    return StockTick(
      symbol: symbol,
      ltp: ltp,
      prevClose: prev,
      change: change,
      changePercent: pct,
      direction: direction,
      ts: DateTime.now(),
    );
  }
}
