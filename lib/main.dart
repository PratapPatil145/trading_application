import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'app.dart';
import 'core/persistence/trading_store.dart';
import 'data/market/market_data_service.dart';
import 'features/trading/data/trading_repository.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
  SystemChrome.setSystemUIOverlayStyle(SystemUiOverlayStyle.light);
  await TradingStore.init();

  final tickMs = TradingRepository().loadTickMs();
  MarketDataService.instance.setInterval(Duration(milliseconds: tickMs));
  MarketDataService.instance.start();

  runApp(const TradingApp());
}
