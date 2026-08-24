import 'package:decimal/decimal.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/money/money.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../data/market/market_data_service.dart';
import '../../../../data/stocks/stock_catalog.dart';
import '../../domain/models/trading_models.dart';
import '../../domain/portfolio_metrics.dart';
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
                onSelected: (s) => context.read<PortfolioBloc>().add(
                  PortfolioEvent.setSort(s),
                ),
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
            p.holdings != c.holdings ||
            p.sort != c.sort ||
            p.wallet != c.wallet,
        builder: (context, state) {
          if (state.holdings.isEmpty) {
            return const _EmptyHoldings();
          }
          final liveFrames = TickerMode.of(context)
              ? MarketDataService.instance.portfolioFrames
              : const Stream<int>.empty();
          return Column(
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
                child: _PortfolioSummary(
                  holdings: state.holdings,
                  frames: liveFrames,
                ),
              ),
              Expanded(
                child: StreamBuilder<int>(
                  stream: liveFrames,
                  builder: (context, _) {
                    final rows = _sorted(state.holdings, state.sort);
                    return ListView.separated(
                      padding: const EdgeInsets.fromLTRB(12, 0, 12, 24),
                      itemCount: rows.length,
                      separatorBuilder: (context, index) =>
                          const SizedBox(height: 8),
                      itemBuilder: (context, i) {
                        final holding = rows[i];
                        return _HoldingRow(
                          key: ValueKey(holding.symbol),
                          holding: holding,
                        );
                      },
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
    int pnl(Holding h) {
      return toPaise(PortfolioMetrics.forHolding(h).pnl);
    }

    int value(Holding h) {
      return toPaise(PortfolioMetrics.forHolding(h).current);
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
            const Icon(
              Icons.pie_chart_outline_rounded,
              size: 56,
              color: AppColors.secondary,
            ),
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

class _PortfolioSummary extends StatelessWidget {
  const _PortfolioSummary({required this.holdings, required this.frames});
  final List<Holding> holdings;
  final Stream<int> frames;

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<int>(
      stream: frames,
      builder: (context, _) {
        final metrics = PortfolioMetrics.forHoldings(holdings);
        final color = metrics.pnl >= Decimal.zero
            ? AppColors.buy
            : AppColors.sell;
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
              const Text(
                'PORTFOLIO',
                style: TextStyle(
                  color: AppColors.secondary,
                  fontSize: 11,
                  letterSpacing: 1.2,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                formatInr(metrics.current),
                style: const TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.w800,
                  letterSpacing: -0.8,
                  fontFeatures: [FontFeature.tabularFigures()],
                ),
              ),
              const SizedBox(height: 4),
              Text(
                '${formatSignedInr(metrics.pnl)}  (${formatPct(metrics.pnlPercent)})',
                style: TextStyle(
                  color: color,
                  fontWeight: FontWeight.w700,
                  fontFeatures: const [FontFeature.tabularFigures()],
                ),
              ),
              const SizedBox(height: 14),
              Row(
                children: [
                  _stat('Invested', formatInr(metrics.invested)),
                  const SizedBox(width: 16),
                  _stat('Current', formatInr(metrics.current)),
                ],
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _stat(String label, String value) {
    return Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: const TextStyle(color: AppColors.secondary, fontSize: 12),
          ),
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
              final metrics = PortfolioMetrics.forHolding(
                holding,
                ltp: tick.ltp,
              );
              final color = metrics.pnl >= Decimal.zero
                  ? AppColors.buy
                  : AppColors.sell;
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
                            formatInr(metrics.current),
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
                        style: const TextStyle(
                          color: AppColors.secondary,
                          fontSize: 11,
                        ),
                      ),
                      const Spacer(),
                      Text(
                        '${formatSignedInr(metrics.pnl)}  ${formatPct(metrics.pnlPercent)}',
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
