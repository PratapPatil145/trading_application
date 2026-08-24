import 'package:decimal/decimal.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../core/money/money.dart';

part 'trading_models.freezed.dart';
part 'trading_models.g.dart';

class DecimalJsonConverter implements JsonConverter<Decimal, String> {
  const DecimalJsonConverter();

  @override
  Decimal fromJson(String json) => money2(dec(json));

  @override
  String toJson(Decimal object) => money2(object).toStringAsFixed(2);
}

@freezed
abstract class Watchlist with _$Watchlist {
  const factory Watchlist({
    required String id,
    required String name,
    required List<String> symbols,
  }) = _Watchlist;

  factory Watchlist.fromJson(Map<String, dynamic> json) =>
      _$WatchlistFromJson(json);
}

@freezed
abstract class Holding with _$Holding {
  const factory Holding({
    required String symbol,
    required int qty,
    @DecimalJsonConverter() required Decimal avgPrice,
  }) = _Holding;

  factory Holding.fromJson(Map<String, dynamic> json) =>
      _$HoldingFromJson(json);
}

enum OrderSide { buy, sell }

@freezed
abstract class TradeOrder with _$TradeOrder {
  const factory TradeOrder({
    required String id,
    required String symbol,
    required OrderSide side,
    required int qty,
    @DecimalJsonConverter() required Decimal price,
    @DecimalJsonConverter() required Decimal value,
    required DateTime createdAt,
  }) = _TradeOrder;

  factory TradeOrder.fromJson(Map<String, dynamic> json) =>
      _$TradeOrderFromJson(json);
}

enum HoldingsSort { pnlDesc, pnlAsc, symbol, valueDesc }

@freezed
abstract class WatchlistsSnapshot with _$WatchlistsSnapshot {
  const factory WatchlistsSnapshot({
    required List<Watchlist> lists,
    @Default(0) int selectedIndex,
  }) = _WatchlistsSnapshot;

  factory WatchlistsSnapshot.fromJson(Map<String, dynamic> json) =>
      _$WatchlistsSnapshotFromJson(json);
}

@freezed
abstract class PortfolioSnapshot with _$PortfolioSnapshot {
  const factory PortfolioSnapshot({
    @DecimalJsonConverter() required Decimal wallet,
    required List<Holding> holdings,
    required List<TradeOrder> orders,
  }) = _PortfolioSnapshot;

  factory PortfolioSnapshot.fromJson(Map<String, dynamic> json) =>
      _$PortfolioSnapshotFromJson(json);
}
