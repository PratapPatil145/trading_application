import 'dart:async';

import 'package:decimal/decimal.dart';
import 'package:flutter/material.dart';

import '../../../../core/money/money.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../data/market/market_data_service.dart';
import '../../../../data/market/stock_tick.dart';

/// Rebuilds only this leaf when [symbol] ticks. Skips frames if LTP is unchanged.
class LivePriceBinder extends StatefulWidget {
  const LivePriceBinder({
    super.key,
    required this.symbol,
    required this.builder,
  });

  final String symbol;
  final Widget Function(BuildContext context, StockTick tick) builder;

  @override
  State<LivePriceBinder> createState() => _LivePriceBinderState();
}

class _LivePriceBinderState extends State<LivePriceBinder> {
  StreamSubscription<StockTick>? _sub;
  late StockTick _tick;

  @override
  void initState() {
    super.initState();
    _tick = _resolve(widget.symbol);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final enabled = TickerMode.of(context);
    if (enabled && _sub == null) {
      _tick = _resolve(widget.symbol);
      _listen(widget.symbol);
    } else if (!enabled && _sub != null) {
      _sub?.cancel();
      _sub = null;
    }
  }

  @override
  void didUpdateWidget(LivePriceBinder oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.symbol != widget.symbol) {
      _sub?.cancel();
      _sub = null;
      _tick = _resolve(widget.symbol);
      if (TickerMode.of(context)) _listen(widget.symbol);
    }
  }

  StockTick _resolve(String symbol) {
    return MarketDataService.instance.latest(symbol) ??
        StockTick(
          symbol: symbol,
          ltp: Decimal.zero,
          prevClose: Decimal.zero,
          change: Decimal.zero,
          changePercent: Decimal.zero,
          direction: 0,
          ts: DateTime.now(),
        );
  }

  void _listen(String symbol) {
    _sub = MarketDataService.instance.streamFor(symbol).listen((tick) {
      if (!mounted) return;
      if (tick.ltp == _tick.ltp && tick.direction == 0) return;
      setState(() => _tick = tick);
    });
  }

  @override
  void dispose() {
    _sub?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) =>
      RepaintBoundary(child: widget.builder(context, _tick));
}

class FlashPriceText extends StatelessWidget {
  const FlashPriceText({
    super.key,
    required this.text,
    required this.direction,
    this.style,
    this.align = TextAlign.right,
  });

  final String text;
  final int direction;
  final TextStyle? style;
  final TextAlign align;

  @override
  Widget build(BuildContext context) {
    final base =
        style ??
        const TextStyle(
          fontWeight: FontWeight.w700,
          fontSize: 15,
          color: AppColors.text,
        );
    final flash = direction > 0
        ? AppColors.buy
        : direction < 0
        ? AppColors.sell
        : (base.color ?? AppColors.text);

    return TweenAnimationBuilder<Color?>(
      key: ValueKey('$text-$direction'),
      tween: ColorTween(begin: flash, end: base.color ?? AppColors.text),
      duration: const Duration(milliseconds: 300),
      builder: (context, color, _) {
        return Text(
          text,
          textAlign: align,
          maxLines: 1,
          style: base.copyWith(
            color: color,
            fontFeatures: const [FontFeature.tabularFigures()],
            fontFamilyFallback: const ['Roboto Mono', 'Menlo', 'Courier'],
          ),
        );
      },
    );
  }
}

class ChangeChip extends StatelessWidget {
  const ChangeChip({super.key, required this.tick});

  final StockTick tick;

  @override
  Widget build(BuildContext context) {
    final up = tick.change >= Decimal.zero;
    final color = up ? AppColors.buy : AppColors.sell;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        FlashPriceText(
          text: formatLtp(tick.ltp),
          direction: tick.direction,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w700,
            color: AppColors.text,
          ),
        ),
        const SizedBox(height: 2),
        Text(
          '${formatSignedInr(tick.change)}  ${formatPct(tick.changePercent)}',
          textAlign: TextAlign.right,
          style: TextStyle(
            fontSize: 11,
            fontWeight: FontWeight.w600,
            color: color,
            fontFeatures: const [FontFeature.tabularFigures()],
          ),
        ),
      ],
    );
  }
}
