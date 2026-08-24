// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'trading_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Watchlist _$WatchlistFromJson(Map<String, dynamic> json) => _Watchlist(
  id: json['id'] as String,
  name: json['name'] as String,
  symbols: (json['symbols'] as List<dynamic>).map((e) => e as String).toList(),
);

Map<String, dynamic> _$WatchlistToJson(_Watchlist instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'symbols': instance.symbols,
    };

_Holding _$HoldingFromJson(Map<String, dynamic> json) => _Holding(
  symbol: json['symbol'] as String,
  qty: (json['qty'] as num).toInt(),
  avgPrice: const DecimalJsonConverter().fromJson(json['avgPrice'] as String),
);

Map<String, dynamic> _$HoldingToJson(_Holding instance) => <String, dynamic>{
  'symbol': instance.symbol,
  'qty': instance.qty,
  'avgPrice': const DecimalJsonConverter().toJson(instance.avgPrice),
};

_TradeOrder _$TradeOrderFromJson(Map<String, dynamic> json) => _TradeOrder(
  id: json['id'] as String,
  symbol: json['symbol'] as String,
  side: $enumDecode(_$OrderSideEnumMap, json['side']),
  qty: (json['qty'] as num).toInt(),
  price: const DecimalJsonConverter().fromJson(json['price'] as String),
  value: const DecimalJsonConverter().fromJson(json['value'] as String),
  createdAt: DateTime.parse(json['createdAt'] as String),
);

Map<String, dynamic> _$TradeOrderToJson(_TradeOrder instance) =>
    <String, dynamic>{
      'id': instance.id,
      'symbol': instance.symbol,
      'side': _$OrderSideEnumMap[instance.side]!,
      'qty': instance.qty,
      'price': const DecimalJsonConverter().toJson(instance.price),
      'value': const DecimalJsonConverter().toJson(instance.value),
      'createdAt': instance.createdAt.toIso8601String(),
    };

const _$OrderSideEnumMap = {OrderSide.buy: 'buy', OrderSide.sell: 'sell'};

_WatchlistsSnapshot _$WatchlistsSnapshotFromJson(Map<String, dynamic> json) =>
    _WatchlistsSnapshot(
      lists: (json['lists'] as List<dynamic>)
          .map((e) => Watchlist.fromJson(e as Map<String, dynamic>))
          .toList(),
      selectedIndex: (json['selectedIndex'] as num?)?.toInt() ?? 0,
    );

Map<String, dynamic> _$WatchlistsSnapshotToJson(_WatchlistsSnapshot instance) =>
    <String, dynamic>{
      'lists': instance.lists,
      'selectedIndex': instance.selectedIndex,
    };

_PortfolioSnapshot _$PortfolioSnapshotFromJson(Map<String, dynamic> json) =>
    _PortfolioSnapshot(
      wallet: const DecimalJsonConverter().fromJson(json['wallet'] as String),
      holdings: (json['holdings'] as List<dynamic>)
          .map((e) => Holding.fromJson(e as Map<String, dynamic>))
          .toList(),
      orders: (json['orders'] as List<dynamic>)
          .map((e) => TradeOrder.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$PortfolioSnapshotToJson(_PortfolioSnapshot instance) =>
    <String, dynamic>{
      'wallet': const DecimalJsonConverter().toJson(instance.wallet),
      'holdings': instance.holdings,
      'orders': instance.orders,
    };
