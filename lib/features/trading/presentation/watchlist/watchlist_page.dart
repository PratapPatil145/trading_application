import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../data/stocks/stock_catalog.dart';
import '../ticket/order_ticket_sheet.dart';
import '../widgets/live_price.dart';
import 'watchlist_bloc.dart';

class WatchlistPage extends StatefulWidget {
  const WatchlistPage({super.key});

  @override
  State<WatchlistPage> createState() => _WatchlistPageState();
}

class _WatchlistPageState extends State<WatchlistPage> {
  final _search = TextEditingController();
  String _query = '';

  @override
  void dispose() {
    _search.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<WatchlistBloc, WatchlistState>(
      builder: (context, state) {
        if (!state.loaded || state.lists.isEmpty) {
          return const Center(child: CircularProgressIndicator());
        }
        final current = state.current!;
        final q = _query.trim().toLowerCase();
        final symbols = current.symbols.where((s) {
          if (q.isEmpty) return true;
          final name = StockCatalog.nameOf(s).toLowerCase();
          return s.toLowerCase().contains(q) || name.contains(q);
        }).toList();

        return Scaffold(
          appBar: AppBar(
            title: const Text('Watchlist'),
            actions: [
              IconButton(
                tooltip: 'Watchlist options',
                onPressed: () =>
                    _showListMenu(context, current.id, current.name),
                icon: const Icon(Icons.more_vert_rounded),
              ),
            ],
          ),
          floatingActionButton: FloatingActionButton.extended(
            backgroundColor: AppColors.buyDim,
            foregroundColor: const Color(0xFF04140A),
            onPressed: () => _showAddSheet(context, current.symbols),
            icon: const Icon(Icons.add),
            label: const Text('Add stock'),
          ),
          body: Column(
            children: [
              SizedBox(
                height: 48,
                child: ListView.separated(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  scrollDirection: Axis.horizontal,
                  itemCount: state.lists.length,
                  separatorBuilder: (context, index) =>
                      const SizedBox(width: 8),
                  itemBuilder: (context, i) {
                    final selected = i == state.selectedIndex;
                    return ChoiceChip(
                      label: Text(state.lists[i].name),
                      selected: selected,
                      selectedColor: AppColors.buy.withValues(alpha: 0.18),
                      labelStyle: TextStyle(
                        fontWeight: FontWeight.w700,
                        color: selected ? AppColors.buy : AppColors.secondary,
                      ),
                      side: BorderSide(
                        color: selected ? AppColors.buy : AppColors.border,
                      ),
                      onSelected: (_) {
                        context.read<WatchlistBloc>().add(
                          WatchlistEvent.selectTab(i),
                        );
                      },
                    );
                  },
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
                child: TextField(
                  controller: _search,
                  onChanged: (v) => setState(() => _query = v),
                  decoration: const InputDecoration(
                    prefixIcon: Icon(
                      Icons.search_rounded,
                      color: AppColors.secondary,
                    ),
                    hintText: 'Search symbol or name',
                    isDense: true,
                  ),
                ),
              ),
              Expanded(
                child: symbols.isEmpty
                    ? const Center(
                        child: Text(
                          'No stocks in this watchlist',
                          style: TextStyle(color: AppColors.secondary),
                        ),
                      )
                    : ReorderableListView.builder(
                        padding: const EdgeInsets.fromLTRB(12, 0, 12, 88),
                        buildDefaultDragHandles: false,
                        itemCount: symbols.length,
                        onReorder: q.isEmpty
                            ? (oldIndex, newIndex) {
                                context.read<WatchlistBloc>().add(
                                  WatchlistEvent.reorder(
                                    oldIndex: oldIndex,
                                    newIndex: newIndex,
                                  ),
                                );
                              }
                            : (oldIndex, newIndex) {},
                        itemBuilder: (context, index) {
                          final symbol = symbols[index];
                          return _WatchlistRow(
                            key: ValueKey('${current.id}-$symbol'),
                            symbol: symbol,
                            index: index,
                            reorderEnabled: q.isEmpty,
                            onDismissed: () {
                              context.read<WatchlistBloc>().add(
                                WatchlistEvent.removeSymbol(symbol),
                              );
                            },
                            onTap: () =>
                                showOrderTicket(context, symbol: symbol),
                          );
                        },
                      ),
              ),
            ],
          ),
        );
      },
    );
  }

  Future<void> _showListMenu(
    BuildContext context,
    String id,
    String name,
  ) async {
    final action = await showModalBottomSheet<String>(
      context: context,
      backgroundColor: AppColors.surface,
      builder: (ctx) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: const Icon(Icons.add_rounded),
              title: const Text('Create watchlist'),
              onTap: () => Navigator.pop(ctx, 'create'),
            ),
            ListTile(
              leading: const Icon(Icons.edit_rounded),
              title: const Text('Rename'),
              onTap: () => Navigator.pop(ctx, 'rename'),
            ),
            ListTile(
              leading: const Icon(
                Icons.delete_outline_rounded,
                color: AppColors.sell,
              ),
              title: const Text(
                'Delete',
                style: TextStyle(color: AppColors.sell),
              ),
              onTap: () => Navigator.pop(ctx, 'delete'),
            ),
          ],
        ),
      ),
    );
    if (!context.mounted || action == null) return;
    if (action == 'create') {
      final n = await _prompt(context, title: 'New watchlist', initial: '');
      if (n != null && context.mounted) {
        context.read<WatchlistBloc>().add(WatchlistEvent.create(n));
      }
    } else if (action == 'rename') {
      final n = await _prompt(
        context,
        title: 'Rename watchlist',
        initial: name,
      );
      if (n != null && context.mounted) {
        context.read<WatchlistBloc>().add(
          WatchlistEvent.rename(id: id, name: n),
        );
      }
    } else if (action == 'delete') {
      context.read<WatchlistBloc>().add(WatchlistEvent.delete(id));
    }
  }

  Future<String?> _prompt(
    BuildContext context, {
    required String title,
    required String initial,
  }) async {
    final controller = TextEditingController(text: initial);
    return showDialog<String>(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: AppColors.surface,
        title: Text(title),
        content: TextField(
          controller: controller,
          autofocus: true,
          decoration: const InputDecoration(hintText: 'Name'),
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
  }

  Future<void> _showAddSheet(
    BuildContext context,
    List<String> existing,
  ) async {
    final remaining = StockCatalog.symbols
        .where((s) => !existing.contains(s))
        .toList();
    await showModalBottomSheet<void>(
      context: context,
      backgroundColor: AppColors.surface,
      builder: (ctx) {
        if (remaining.isEmpty) {
          return const Padding(
            padding: EdgeInsets.all(24),
            child: Text('All 10 stocks are already in this watchlist.'),
          );
        }
        return SafeArea(
          child: ListView(
            shrinkWrap: true,
            children: [
              const Padding(
                padding: EdgeInsets.fromLTRB(20, 16, 20, 8),
                child: Text(
                  'Add stock',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800),
                ),
              ),
              for (final symbol in remaining)
                ListTile(
                  title: Text(
                    symbol,
                    style: const TextStyle(fontWeight: FontWeight.w700),
                  ),
                  subtitle: Text(
                    StockCatalog.nameOf(symbol),
                    style: const TextStyle(color: AppColors.secondary),
                  ),
                  onTap: () {
                    context.read<WatchlistBloc>().add(
                      WatchlistEvent.addSymbol(symbol),
                    );
                    Navigator.pop(ctx);
                  },
                ),
            ],
          ),
        );
      },
    );
  }
}

class _WatchlistRow extends StatelessWidget {
  const _WatchlistRow({
    super.key,
    required this.symbol,
    required this.index,
    required this.reorderEnabled,
    required this.onDismissed,
    required this.onTap,
  });

  final String symbol;
  final int index;
  final bool reorderEnabled;
  final VoidCallback onDismissed;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Dismissible(
      key: ValueKey('dismiss-$symbol'),
      direction: DismissDirection.endToStart,
      background: Container(
        alignment: Alignment.centerRight,
        padding: const EdgeInsets.only(right: 20),
        margin: const EdgeInsets.symmetric(vertical: 5),
        decoration: BoxDecoration(
          color: AppColors.sell.withValues(alpha: 0.2),
          borderRadius: BorderRadius.circular(14),
        ),
        child: const Icon(Icons.delete_outline, color: AppColors.sell),
      ),
      onDismissed: (_) => onDismissed(),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 5),
        child: Material(
          color: AppColors.surface,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
            side: const BorderSide(color: AppColors.border),
          ),
          child: InkWell(
            onTap: onTap,
            borderRadius: BorderRadius.circular(14),
            child: Padding(
              padding: const EdgeInsets.fromLTRB(14, 12, 4, 12),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          symbol,
                          style: const TextStyle(
                            fontWeight: FontWeight.w800,
                            fontSize: 15,
                            letterSpacing: -0.2,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          StockCatalog.nameOf(symbol),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            color: AppColors.secondary,
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                  ),
                  LivePriceBinder(
                    symbol: symbol,
                    builder: (_, tick) => ChangeChip(tick: tick),
                  ),
                  if (reorderEnabled)
                    ReorderableDragStartListener(
                      index: index,
                      child: const Padding(
                        padding: EdgeInsets.all(8),
                        child: Icon(
                          Icons.drag_handle_rounded,
                          color: AppColors.secondary,
                        ),
                      ),
                    )
                  else
                    const SizedBox(width: 12),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
