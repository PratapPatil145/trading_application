import 'package:decimal/decimal.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';

import '../../../../core/money/money.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../data/market/market_data_service.dart';
import '../../data/trading_repository.dart';
import '../../domain/models/trading_models.dart';
import '../portfolio/portfolio_bloc.dart';

class OrdersPage extends StatefulWidget {
  const OrdersPage({super.key});

  @override
  State<OrdersPage> createState() => _OrdersPageState();
}

class _OrdersPageState extends State<OrdersPage> {
  late double _tickMs;

  @override
  void initState() {
    super.initState();
    _tickMs = MarketDataService.instance.interval.inMilliseconds.toDouble();
  }

  Future<void> _applyTick(double ms) async {
    setState(() => _tickMs = ms);
    final duration = Duration(milliseconds: ms.round());
    MarketDataService.instance.setInterval(duration);
    await TradingRepository().saveTickMs(ms.round());
  }

  @override
  Widget build(BuildContext context) {
    final dateFmt = DateFormat('dd MMM, HH:mm:ss');
    return Scaffold(
      appBar: AppBar(title: const Text('Orders & Wallet')),
      body: BlocBuilder<PortfolioBloc, PortfolioState>(
        builder: (context, state) {
          return ListView(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 32),
            children: [
              _WalletCard(balance: state.wallet),
              const SizedBox(height: 16),
              _TickCard(
                tickMs: _tickMs,
                onChanged: (v) => setState(() => _tickMs = v),
                onChangeEnd: _applyTick,
                onPreset: _applyTick,
              ),
              const SizedBox(height: 20),
              const Text(
                'Transaction history',
                style: TextStyle(fontWeight: FontWeight.w800, fontSize: 16),
              ),
              const SizedBox(height: 10),
              if (state.orders.isEmpty)
                const Padding(
                  padding: EdgeInsets.symmetric(vertical: 24),
                  child: Text(
                    'No orders yet. Place a buy from the watchlist.',
                    style: TextStyle(color: AppColors.secondary),
                  ),
                )
              else
                ...state.orders.map(
                  (o) => _OrderTile(order: o, dateFmt: dateFmt),
                ),
            ],
          );
        },
      ),
    );
  }
}

class _WalletCard extends StatelessWidget {
  const _WalletCard({required this.balance});
  final Decimal balance;

  @override
  Widget build(BuildContext context) {
    return Container(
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
            'AVAILABLE MARGIN',
            style: TextStyle(
              color: AppColors.secondary,
              fontSize: 11,
              letterSpacing: 1.1,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            formatInr(balance),
            style: const TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.w800,
              letterSpacing: -0.6,
            ),
          ),
          const SizedBox(height: 14),
          Row(
            children: [
              Expanded(
                child: OutlinedButton(
                  onPressed: () => _editWallet(context, balance),
                  child: const Text('Edit balance'),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: OutlinedButton(
                  onPressed: () {
                    context.read<PortfolioBloc>().add(
                      const PortfolioEvent.resetDemo(),
                    );
                  },
                  child: const Text('Reset demo'),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Future<void> _editWallet(BuildContext context, Decimal current) async {
    final controller = TextEditingController(
      text: money2(current).toStringAsFixed(2),
    );
    final value = await showDialog<String>(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: AppColors.surface,
        title: const Text('Set wallet balance'),
        content: TextField(
          controller: controller,
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
          inputFormatters: [
            FilteringTextInputFormatter.allow(RegExp(r'[0-9.]')),
          ],
          decoration: const InputDecoration(prefixText: '₹ '),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, controller.text),
            child: const Text('Save'),
          ),
        ],
      ),
    );
    if (value == null || !context.mounted) return;
    try {
      final parsed = money2(dec(value));
      context.read<PortfolioBloc>().add(PortfolioEvent.setWallet(parsed));
    } catch (_) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Enter a valid amount')));
    }
  }
}

class _TickCard extends StatelessWidget {
  const _TickCard({
    required this.tickMs,
    required this.onChanged,
    required this.onChangeEnd,
    required this.onPreset,
  });

  final double tickMs;
  final ValueChanged<double> onChanged;
  final ValueChanged<double> onChangeEnd;
  final ValueChanged<double> onPreset;

  @override
  Widget build(BuildContext context) {
    final perSymbol = tickMs <= 0 ? 0 : (1000 / tickMs);
    final total = perSymbol * 10;
    return Container(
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
            'DEBUG · MARKET TICK RATE',
            style: TextStyle(
              color: AppColors.secondary,
              fontSize: 11,
              letterSpacing: 1.1,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            '${tickMs.round()} ms  ·  ${perSymbol.toStringAsFixed(1)}/s per symbol  ·  ${total.toStringAsFixed(0)}/s total',
            style: const TextStyle(fontWeight: FontWeight.w700),
          ),
          Slider(
            value: tickMs.clamp(50, 2000),
            min: 50,
            max: 2000,
            activeColor: AppColors.buy,
            onChanged: onChanged,
            onChangeEnd: onChangeEnd,
          ),
          Wrap(
            spacing: 8,
            children: [
              _chip('Normal', 750, onPreset),
              _chip('50 ticks/s', 200, onPreset),
              _chip('Stress 200/s', 50, onPreset),
            ],
          ),
          const SizedBox(height: 6),
          const Text(
            'The feed updates all 10 symbols per batch. Price cells bind by symbol; inactive tabs unsubscribe, while portfolio aggregates are throttled to 10 frames/sec.',
            style: TextStyle(
              color: AppColors.secondary,
              fontSize: 11,
              height: 1.35,
            ),
          ),
        ],
      ),
    );
  }

  Widget _chip(String label, double ms, ValueChanged<double> onPreset) {
    final selected = tickMs.round() == ms.round();
    return ChoiceChip(
      label: Text(label),
      selected: selected,
      selectedColor: AppColors.buy.withValues(alpha: 0.2),
      onSelected: (_) => onPreset(ms),
    );
  }
}

class _OrderTile extends StatelessWidget {
  const _OrderTile({required this.order, required this.dateFmt});
  final TradeOrder order;
  final DateFormat dateFmt;

  @override
  Widget build(BuildContext context) {
    final buy = order.side == OrderSide.buy;
    final color = buy ? AppColors.buy : AppColors.sell;
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.border),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.15),
              borderRadius: BorderRadius.circular(6),
            ),
            child: Text(
              buy ? 'BUY' : 'SELL',
              style: TextStyle(
                color: color,
                fontWeight: FontWeight.w800,
                fontSize: 11,
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '${order.symbol}  ·  ${order.qty} qty',
                  style: const TextStyle(fontWeight: FontWeight.w700),
                ),
                Text(
                  '${dateFmt.format(order.createdAt)}  ·  ${formatInr(order.price)}',
                  style: const TextStyle(
                    color: AppColors.secondary,
                    fontSize: 11,
                  ),
                ),
              ],
            ),
          ),
          Text(
            formatInr(order.value),
            style: const TextStyle(fontWeight: FontWeight.w800),
          ),
        ],
      ),
    );
  }
}
