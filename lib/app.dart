import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'core/theme/app_theme.dart';
import 'data/market/market_data_service.dart';
import 'features/trading/presentation/portfolio/portfolio_bloc.dart';
import 'features/trading/presentation/shell/shell_cubit.dart';
import 'features/trading/presentation/shell/trading_shell.dart';
import 'features/trading/presentation/watchlist/watchlist_bloc.dart';

class TradingApp extends StatefulWidget {
  const TradingApp({super.key});

  @override
  State<TradingApp> createState() => _TradingAppState();
}

class _TradingAppState extends State<TradingApp> with WidgetsBindingObserver {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      MarketDataService.instance.start();
    } else if (state == AppLifecycleState.paused ||
        state == AppLifecycleState.detached) {
      MarketDataService.instance.stop();
    }
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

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
