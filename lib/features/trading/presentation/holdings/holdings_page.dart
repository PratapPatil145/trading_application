import 'dart:async';

import 'package:decimal/decimal.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/money/money.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../data/market/market_data_service.dart';
import '../../../../data/stocks/stock_catalog.dart';
import '../../domain/models/trading_models.dart';
import '../portfolio/portfolio_bloc.dart';
import '../shell/shell_cubit.dart';
import '../ticket/order_ticket_sheet.dart';
import '../widgets/live_price.dart';

class HoldingsPage extends StatelessWidget {
  const HoldingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Holdings'),
        actions: [
          BlocBuilder<PortfolioBloc, PortfolioState>(
            buildWhen: (p, c) => p.sort != c.sort,
            builder: (context, state) {
              return PopupMenuButton<HoldingsSort>(
                tooltip: 'Sort',
                initialValue: state.sort,
                onSelected: (s) =>
                    context.read<PortfolioBloc>().add(PortfolioEvent.setSort(s)),
                itemBuilder: (_) => const [
                  PopupMenuItem(
                    value: HoldingsSort.pnlDesc,
                    child: Text('P&L: high to low'),
                  ),
                  PopupMenuItem(
                    value: HoldingsSort.pnlAsc,
                    child: Text('P&L: low to high'),
                  ),
                  PopupMenuItem(
                    value: HoldingsSort.symbol,
                    child: Text('Symbol A–Z'),
                  ),
                  PopupMenuItem(
                    value: HoldingsSort.valueDesc,
                    child: Text('Current value'),
                  ),
                ],
                icon: const Icon(Icons.sort_rounded),
              );
            },
          ),
        ],
      ),
      body: BlocBuilder<PortfolioBloc, PortfolioState>(
        buildWhen: (p, c) =>
            p.holdings != c.holdings || p.sort != c.sort || p.wallet != c.wallet,
        builder: (context, state) {
          if (state.holdings.isEmpty) {
            return const _EmptyHoldings();
          }
          final rows = _sorted(state.holdings, state.sort);
          return Column(
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
                child: _PortfolioSummary(holdings: state.holdings),
              ),
              Expanded(
                child: ListView.separated(
                  padding: const EdgeInsets.fromLTRB(12, 0, 12, 24),
                  itemCount: rows.length,
                  separatorBuilder: (context, index) => const SizedBox(height: 8),
                  itemBuilder: (context, i) {
                    final h = rows[i];
                    return _HoldingRow(
                      key: ValueKey(h.symbol),
                      holding: h,
                    );
                  },
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  List<Holding> _sorted(List<Holding> holdings, HoldingsSort sort) {
    final list = [...holdings];
    final feed = MarketDataService.instance;
    int pnl(Holding h) {
      final ltp = feed.latest(h.symbol)?.ltp ?? h.avgPrice;
      return toPaise(money2((ltp - h.avgPrice) * Decimal.fromInt(h.qty)));
    }

    int value(Holding h) {
      final ltp = feed.latest(h.symbol)?.ltp ?? h.avgPrice;
      return toPaise(money2(ltp * Decimal.fromInt(h.qty)));
    }

    list.sort((a, b) {
      switch (sort) {
        case HoldingsSort.pnlDesc:
          return pnl(b).compareTo(pnl(a));
        case HoldingsSort.pnlAsc:
          return pnl(a).compareTo(pnl(b));
        case HoldingsSort.symbol:
          return a.symbol.compareTo(b.symbol);
        case HoldingsSort.valueDesc:
          return value(b).compareTo(value(a));
      }
    });
    return list;
  }
}

class _EmptyHoldings extends StatelessWidget {
  const _EmptyHoldings();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.pie_chart_outline_rounded, size: 56, color: AppColors.secondary),
            const SizedBox(height: 12),
            const Text(
              'No holdings yet',
              style: TextStyle(fontWeight: FontWeight.w800, fontSize: 18),
            ),
            const SizedBox(height: 6),
            const Text(
              'Buy from your watchlist to start building a portfolio.',
              textAlign: TextAlign.center,
              style: TextStyle(color: AppColors.secondary),
            ),
            const SizedBox(height: 18),
            FilledButton(
              onPressed: () => context.read<ShellCubit>().setTab(0),
              style: FilledButton.styleFrom(backgroundColor: AppColors.buyDim),
              child: const Text('Explore Watchlist'),
            ),
          ],
        ),
      ),
    );
  }
}

class _PortfolioSummary extends StatefulWidget {
  const _PortfolioSummary({required this.holdings});
  final List<Holding> holdings;

  @override
  State<_PortfolioSummary> createState() => _PortfolioSummaryState();
}

class _PortfolioSummaryState extends State<_PortfolioSummary> {
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(const Duration(milliseconds: 120), (_) {
      if (mounted) setState(() {});
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    var invested = Decimal.zero;
    var current = Decimal.zero;
    final feed = MarketDataService.instance;
    for (final h in widget.holdings) {
      invested += h.avgPrice * Decimal.fromInt(h.qty);
      final ltp = feed.latest(h.symbol)?.ltp ?? h.avgPrice;
      current += ltp * Decimal.fromInt(h.qty);
    }
    invested = money2(invested);
    current = money2(current);
    final pnl = money2(current - invested);
    final pct = invested == Decimal.zero
        ? Decimal.zero
        : Decimal.fromInt(
            ((toPaise(pnl) * 10000) / toPaise(invested)).round(),
          ).shift(-2);
    final up = pnl >= Decimal.zero;
    final color = up ? AppColors.buy : AppColors.sell;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('PORTFOLIO', style: TextStyle(color: AppColors.secondary, fontSize: 11, letterSpacing: 1.2)),
          const SizedBox(height: 8),
          Text(
            formatInr(current),
            style: const TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.w800,
              letterSpacing: -0.8,
              fontFeatures: [FontFeature.tabularFigures()],
            ),
          ),
          const SizedBox(height: 4),
          Text(
            '${formatSignedInr(pnl)}  (${formatPct(pct)})',
            style: TextStyle(
              color: color,
              fontWeight: FontWeight.w700,
              fontFeatures: const [FontFeature.tabularFigures()],
            ),
          ),
          const SizedBox(height: 14),
          Row(
            children: [
              _stat('Invested', formatInr(invested)),
              const SizedBox(width: 16),
              _stat('Current', formatInr(current)),
            ],
          ),
        ],
      ),
    );
  }

  Widget _stat(String label, String value) {
    return Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: const TextStyle(color: AppColors.secondary, fontSize: 12)),
          const SizedBox(height: 2),
          Text(
            value,
            style: const TextStyle(
              fontWeight: FontWeight.w700,
              fontFeatures: [FontFeature.tabularFigures()],
            ),
          ),
        ],
      ),
    );
  }
}

class _HoldingRow extends StatelessWidget {
  const _HoldingRow({super.key, required this.holding});
  final Holding holding;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.surface,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(14),
        side: const BorderSide(color: AppColors.border),
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(14),
        onTap: () => showOrderTicket(
          context,
          symbol: holding.symbol,
          initialSide: OrderSide.sell,
        ),
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: LivePriceBinder(
            symbol: holding.symbol,
            builder: (_, tick) {
              final qty = holding.qty;
              final invested = money2(holding.avgPrice * Decimal.fromInt(qty));
              final current = money2(tick.ltp * Decimal.fromInt(qty));
              final pnl = money2(current - invested);
              final pct = invested == Decimal.zero
                  ? Decimal.zero
                  : Decimal.fromInt(
                      ((toPaise(pnl) * 10000) / toPaise(invested)).round(),
                    ).shift(-2);
              final color = pnl >= Decimal.zero ? AppColors.buy : AppColors.sell;
              return Column(
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              holding.symbol,
                              style: const TextStyle(
                                fontWeight: FontWeight.w800,
                                fontSize: 15,
                              ),
                            ),
                            Text(
                              'Qty $qty  ·  Avg ${formatLtp(holding.avgPrice)}',
                              style: const TextStyle(
                                color: AppColors.secondary,
                                fontSize: 12,
                                fontFeatures: [FontFeature.tabularFigures()],
                              ),
                            ),
                          ],
                        ),
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          FlashPriceText(
                            text: formatLtp(tick.ltp),
                            direction: tick.direction,
                            style: const TextStyle(
                              fontWeight: FontWeight.w800,
                              fontSize: 16,
                              color: AppColors.text,
                            ),
                          ),
                          Text(
                            formatInr(current),
                            style: const TextStyle(
                              color: AppColors.secondary,
                              fontSize: 12,
                              fontFeatures: [FontFeature.tabularFigures()],
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      Text(
                        StockCatalog.nameOf(holding.symbol),
                        style: const TextStyle(color: AppColors.secondary, fontSize: 11),
                      ),
                      const Spacer(),
                      Text(
                        '${formatSignedInr(pnl)}  ${formatPct(pct)}',
                        style: TextStyle(
                          color: color,
                          fontWeight: FontWeight.w700,
                          fontSize: 13,
                          fontFeatures: const [FontFeature.tabularFigures()],
                        ),
                      ),
                    ],
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}
