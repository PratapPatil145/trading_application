import 'package:decimal/decimal.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/money/money.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../data/stocks/stock_catalog.dart';
import '../../domain/models/trading_models.dart';
import '../portfolio/portfolio_bloc.dart';
import '../widgets/live_price.dart';

Future<void> showOrderTicket(
  BuildContext context, {
  required String symbol,
  OrderSide initialSide = OrderSide.buy,
}) async {
  final order = await showModalBottomSheet<TradeOrder>(
    context: context,
    isScrollControlled: true,
    backgroundColor: AppColors.surface,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
    ),
    builder: (_) {
      return BlocProvider.value(
        value: context.read<PortfolioBloc>(),
        child: OrderTicketSheet(symbol: symbol, initialSide: initialSide),
      );
    },
  );
  if (order == null || !context.mounted) return;
  await _showOrderConfirmation(context, order);
}

Future<void> _showOrderConfirmation(BuildContext context, TradeOrder order) {
  final buy = order.side == OrderSide.buy;
  final color = buy ? AppColors.buy : AppColors.sell;
  return showModalBottomSheet<void>(
    context: context,
    backgroundColor: AppColors.surface,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
    ),
    builder: (context) => SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(24, 24, 24, 20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Icon(Icons.check_circle_rounded, color: color, size: 52),
            const SizedBox(height: 12),
            const Text(
              'Order executed',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.w800),
            ),
            const SizedBox(height: 6),
            Text(
              '${buy ? 'Bought' : 'Sold'} ${order.qty} ${order.symbol} at ${formatInr(order.price)}',
              textAlign: TextAlign.center,
              style: const TextStyle(color: AppColors.secondary),
            ),
            const SizedBox(height: 18),
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: AppColors.surfaceHigh,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: AppColors.border),
              ),
              child: Row(
                children: [
                  const Text(
                    'Executed value',
                    style: TextStyle(color: AppColors.secondary),
                  ),
                  const Spacer(),
                  Text(
                    formatInr(order.value),
                    style: const TextStyle(fontWeight: FontWeight.w800),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 18),
            FilledButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Done'),
            ),
          ],
        ),
      ),
    ),
  );
}

class OrderTicketSheet extends StatefulWidget {
  const OrderTicketSheet({
    super.key,
    required this.symbol,
    this.initialSide = OrderSide.buy,
  });

  final String symbol;
  final OrderSide initialSide;

  @override
  State<OrderTicketSheet> createState() => _OrderTicketSheetState();
}

class _OrderTicketSheetState extends State<OrderTicketSheet> {
  late OrderSide _side;
  final _qtyController = TextEditingController();
  String _qtyText = '';
  bool _submitting = false;
  String? _executionError;
  String? _orderIdBeforeSubmit;

  @override
  void initState() {
    super.initState();
    _side = widget.initialSide;
    _qtyController.addListener(() {
      setState(() {
        _qtyText = _qtyController.text;
        _executionError = null;
      });
    });
  }

  @override
  void dispose() {
    _qtyController.dispose();
    super.dispose();
  }

  int? get _qty {
    if (_qtyText.isEmpty) return null;
    return int.tryParse(_qtyText);
  }

  @override
  Widget build(BuildContext context) {
    final info = StockCatalog.bySymbol(widget.symbol);
    final bottom = MediaQuery.viewInsetsOf(context).bottom;

    return BlocListener<PortfolioBloc, PortfolioState>(
      listenWhen: (previous, current) =>
          _submitting &&
          (previous.orders != current.orders ||
              previous.errorMessage != current.errorMessage),
      listener: (context, state) {
        if (!_submitting) return;
        if (state.orders.isNotEmpty &&
            state.orders.first.id != _orderIdBeforeSubmit) {
          Navigator.of(context).pop(state.orders.first);
        } else if (state.errorMessage != null) {
          setState(() {
            _submitting = false;
            _executionError = state.errorMessage;
          });
        }
      },
      child: Padding(
        padding: EdgeInsets.fromLTRB(20, 12, 20, 20 + bottom),
        child: SingleChildScrollView(
          child: BlocBuilder<PortfolioBloc, PortfolioState>(
            buildWhen: (p, c) =>
                p.wallet != c.wallet || p.holdings != c.holdings,
            builder: (context, portfolio) {
              final held = context.read<PortfolioBloc>().heldQty(widget.symbol);
              return LivePriceBinder(
                symbol: widget.symbol,
                builder: (context, tick) {
                  final qty = _qty;
                  final value = qty == null
                      ? null
                      : money2(tick.ltp * Decimal.fromInt(qty));
                  String? error = _executionError;
                  if (_qtyText.isNotEmpty && (qty == null || qty <= 0)) {
                    error = 'Enter a quantity greater than 0.';
                  } else if (qty != null &&
                      _side == OrderSide.buy &&
                      value! > portfolio.wallet) {
                    error =
                        'Order value exceeds wallet ${formatInr(portfolio.wallet)}.';
                  } else if (qty != null &&
                      _side == OrderSide.sell &&
                      qty > held) {
                    error = 'Quantity exceeds holdings ($held).';
                  }
                  final canSubmit = qty != null && qty > 0 && error == null;

                  return Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Center(
                        child: Container(
                          width: 40,
                          height: 4,
                          decoration: BoxDecoration(
                            color: AppColors.border,
                            borderRadius: BorderRadius.circular(99),
                          ),
                        ),
                      ),
                      const SizedBox(height: 16),
                      Text(
                        info.symbol,
                        style: const TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.w800,
                          letterSpacing: -0.4,
                        ),
                      ),
                      Text(
                        info.name,
                        style: const TextStyle(color: AppColors.secondary),
                      ),
                      const SizedBox(height: 16),
                      _SideToggle(
                        side: _side,
                        onChanged: _submitting
                            ? (_) {}
                            : (side) => setState(() {
                                _side = side;
                                _executionError = null;
                              }),
                      ),
                      const SizedBox(height: 16),
                      Row(
                        children: [
                          const Text(
                            'Live LTP',
                            style: TextStyle(color: AppColors.secondary),
                          ),
                          const Spacer(),
                          FlashPriceText(
                            text: formatInr(tick.ltp),
                            direction: tick.direction,
                            style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w800,
                              color: AppColors.text,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 6),
                      Text(
                        _side == OrderSide.buy
                            ? 'Wallet ${formatInr(portfolio.wallet)}'
                            : 'Holdings $held shares',
                        style: const TextStyle(
                          color: AppColors.secondary,
                          fontSize: 12,
                        ),
                      ),
                      const SizedBox(height: 16),
                      TextField(
                        controller: _qtyController,
                        keyboardType: TextInputType.number,
                        inputFormatters: [
                          FilteringTextInputFormatter.digitsOnly,
                        ],
                        style: const TextStyle(
                          fontWeight: FontWeight.w700,
                          fontSize: 18,
                        ),
                        decoration: const InputDecoration(
                          labelText: 'Quantity',
                          hintText: '0',
                        ),
                      ),
                      const SizedBox(height: 12),
                      Container(
                        padding: const EdgeInsets.all(14),
                        decoration: BoxDecoration(
                          color: AppColors.surfaceHigh,
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: AppColors.border),
                        ),
                        child: Row(
                          children: [
                            const Text(
                              'Estimated value',
                              style: TextStyle(color: AppColors.secondary),
                            ),
                            const Spacer(),
                            Text(
                              value == null ? '—' : formatInr(value),
                              style: const TextStyle(
                                fontWeight: FontWeight.w800,
                                fontSize: 16,
                              ),
                            ),
                          ],
                        ),
                      ),
                      if (error != null) ...[
                        const SizedBox(height: 10),
                        Text(
                          error,
                          style: const TextStyle(
                            color: AppColors.sell,
                            fontSize: 13,
                          ),
                        ),
                      ],
                      const SizedBox(height: 18),
                      FilledButton(
                        onPressed: canSubmit && !_submitting
                            ? () {
                                setState(() {
                                  _submitting = true;
                                  _executionError = null;
                                  final orders = context
                                      .read<PortfolioBloc>()
                                      .state
                                      .orders;
                                  _orderIdBeforeSubmit = orders.isEmpty
                                      ? null
                                      : orders.first.id;
                                });
                                context.read<PortfolioBloc>().add(
                                  PortfolioEvent.placeOrder(
                                    symbol: widget.symbol,
                                    side: _side,
                                    qty: qty,
                                  ),
                                );
                              }
                            : null,
                        style: FilledButton.styleFrom(
                          backgroundColor: _side == OrderSide.buy
                              ? AppColors.buyDim
                              : AppColors.sell,
                          foregroundColor: Colors.white,
                          disabledBackgroundColor: AppColors.border,
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        child: _submitting
                            ? const SizedBox.square(
                                dimension: 20,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                ),
                              )
                            : Text(
                                _side == OrderSide.buy
                                    ? 'Buy ${info.symbol}'
                                    : 'Sell ${info.symbol}',
                                style: const TextStyle(
                                  fontWeight: FontWeight.w800,
                                  fontSize: 16,
                                ),
                              ),
                      ),
                    ],
                  );
                },
              );
            },
          ),
        ),
      ),
    );
  }
}

class _SideToggle extends StatelessWidget {
  const _SideToggle({required this.side, required this.onChanged});

  final OrderSide side;
  final ValueChanged<OrderSide> onChanged;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.background,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.border),
      ),
      padding: const EdgeInsets.all(4),
      child: Row(
        children: [
          _seg('BUY', OrderSide.buy, AppColors.buy),
          _seg('SELL', OrderSide.sell, AppColors.sell),
        ],
      ),
    );
  }

  Widget _seg(String label, OrderSide value, Color color) {
    final selected = side == value;
    return Expanded(
      child: GestureDetector(
        onTap: () => onChanged(value),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 180),
          padding: const EdgeInsets.symmetric(vertical: 12),
          decoration: BoxDecoration(
            color: selected
                ? color.withValues(alpha: 0.18)
                : Colors.transparent,
            borderRadius: BorderRadius.circular(10),
          ),
          child: Text(
            label,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontWeight: FontWeight.w800,
              color: selected ? color : AppColors.secondary,
            ),
          ),
        ),
      ),
    );
  }
}
