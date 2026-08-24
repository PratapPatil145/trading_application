import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:trading_application/app.dart';
import 'package:trading_application/core/persistence/trading_store.dart';
import 'package:trading_application/data/market/market_data_service.dart';

void main() {
  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    await TradingStore.init();
    MarketDataService.instance.setInterval(const Duration(seconds: 5));
    MarketDataService.instance.start();
  });

  tearDown(() {
    MarketDataService.instance.stop();
  });

  testWidgets('executes a buy from watchlist and shows the holding', (
    tester,
  ) async {
    await tester.pumpWidget(const TradingApp());
    await tester.pumpAndSettle();

    expect(find.text('Watchlist'), findsWidgets);
    expect(find.text('RELIANCE'), findsOneWidget);

    await tester.tap(find.text('RELIANCE'));
    await tester.pumpAndSettle();
    expect(find.text('Live LTP'), findsOneWidget);

    await tester.enterText(find.byType(TextField).last, '1');
    await tester.pump();
    await tester.tap(find.text('Buy RELIANCE'));
    await tester.pumpAndSettle();

    expect(find.text('Order executed'), findsOneWidget);
    expect(find.textContaining('Bought 1 RELIANCE'), findsWidgets);
    await tester.tap(find.text('Done'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Holdings').last);
    await tester.pumpAndSettle();

    expect(find.text('Qty 1  ·  Avg 2950.00'), findsOneWidget);
    expect(find.text('PORTFOLIO'), findsOneWidget);
  });
}
