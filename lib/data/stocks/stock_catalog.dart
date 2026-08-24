import 'package:decimal/decimal.dart';

import '../../core/money/money.dart';

class StockInfo {
  const StockInfo({
    required this.symbol,
    required this.name,
    required this.basePrice,
  });

  final String symbol;
  final String name;
  final Decimal basePrice;
}

abstract final class StockCatalog {
  static final List<StockInfo> all = [
    StockInfo(
      symbol: 'RELIANCE',
      name: 'Reliance Industries',
      basePrice: dec('2950.00'),
    ),
    StockInfo(
      symbol: 'TCS',
      name: 'Tata Consultancy Services',
      basePrice: dec('4180.00'),
    ),
    StockInfo(symbol: 'INFY', name: 'Infosys', basePrice: dec('1850.00')),
    StockInfo(symbol: 'HDFCBANK', name: 'HDFC Bank', basePrice: dec('1680.00')),
    StockInfo(
      symbol: 'ICICIBANK',
      name: 'ICICI Bank',
      basePrice: dec('1280.00'),
    ),
    StockInfo(
      symbol: 'SBIN',
      name: 'State Bank of India',
      basePrice: dec('820.00'),
    ),
    StockInfo(symbol: 'ITC', name: 'ITC', basePrice: dec('475.00')),
    StockInfo(symbol: 'LT', name: 'Larsen & Toubro', basePrice: dec('3620.00')),
    StockInfo(
      symbol: 'BHARTIARTL',
      name: 'Bharti Airtel',
      basePrice: dec('1650.00'),
    ),
    StockInfo(symbol: 'AXISBANK', name: 'Axis Bank', basePrice: dec('1120.00')),
  ];

  static List<String> get symbols => all.map((s) => s.symbol).toList();

  static StockInfo bySymbol(String symbol) =>
      all.firstWhere((s) => s.symbol == symbol);

  static String nameOf(String symbol) => bySymbol(symbol).name;
}
