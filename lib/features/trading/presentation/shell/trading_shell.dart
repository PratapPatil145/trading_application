import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/theme/app_colors.dart';
import '../holdings/holdings_page.dart';
import '../orders/orders_page.dart';
import '../portfolio/portfolio_bloc.dart';
import '../watchlist/watchlist_page.dart';
import 'shell_cubit.dart';

class TradingShell extends StatelessWidget {
  const TradingShell({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocListener<PortfolioBloc, PortfolioState>(
      listenWhen: (p, c) =>
          p.flashMessage != c.flashMessage || p.errorMessage != c.errorMessage,
      listener: (context, state) {
        final msg = state.errorMessage ?? state.flashMessage;
        if (msg == null) return;
        final isError = state.errorMessage != null;
        ScaffoldMessenger.of(context).hideCurrentSnackBar();
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(msg),
            backgroundColor: isError ? AppColors.sell : AppColors.surfaceHigh,
          ),
        );
        context.read<PortfolioBloc>().add(const PortfolioEvent.clearMessage());
      },
      child: BlocBuilder<ShellCubit, int>(
        builder: (context, index) {
          return Scaffold(
            body: IndexedStack(
              index: index,
              children: [
                TickerMode(enabled: index == 0, child: const WatchlistPage()),
                TickerMode(enabled: index == 1, child: const HoldingsPage()),
                TickerMode(enabled: index == 2, child: const OrdersPage()),
              ],
            ),
            bottomNavigationBar: DecoratedBox(
              decoration: const BoxDecoration(
                color: AppColors.surface,
                border: Border(top: BorderSide(color: AppColors.border)),
              ),
              child: SafeArea(
                child: BottomNavigationBar(
                  currentIndex: index,
                  onTap: (i) => context.read<ShellCubit>().setTab(i),
                  items: const [
                    BottomNavigationBarItem(
                      icon: Icon(Icons.grid_view_rounded),
                      label: 'Watchlist',
                    ),
                    BottomNavigationBarItem(
                      icon: Icon(Icons.pie_chart_rounded),
                      label: 'Holdings',
                    ),
                    BottomNavigationBarItem(
                      icon: Icon(Icons.account_balance_wallet_rounded),
                      label: 'Orders',
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
