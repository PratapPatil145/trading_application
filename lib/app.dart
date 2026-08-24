import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'core/theme/app_theme.dart';
import 'features/trading/presentation/portfolio/portfolio_bloc.dart';
import 'features/trading/presentation/shell/shell_cubit.dart';
import 'features/trading/presentation/shell/trading_shell.dart';
import 'features/trading/presentation/watchlist/watchlist_bloc.dart';

class TradingApp extends StatelessWidget {
  const TradingApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => ShellCubit()),
        BlocProvider(
          create: (_) => WatchlistBloc()..add(const WatchlistEvent.started()),
        ),
        BlocProvider(
          create: (_) => PortfolioBloc()..add(const PortfolioEvent.started()),
        ),
      ],
      child: MaterialApp(
        title: '021 Trade',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.dark(),
        home: const TradingShell(),
      ),
    );
  }
}
