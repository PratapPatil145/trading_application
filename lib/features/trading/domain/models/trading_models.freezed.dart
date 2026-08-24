// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'trading_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$Watchlist {

 String get id; String get name; List<String> get symbols;
/// Create a copy of Watchlist
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WatchlistCopyWith<Watchlist> get copyWith => _$WatchlistCopyWithImpl<Watchlist>(this as Watchlist, _$identity);

  /// Serializes this Watchlist to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Watchlist&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&const DeepCollectionEquality().equals(other.symbols, symbols));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,const DeepCollectionEquality().hash(symbols));

@override
String toString() {
  return 'Watchlist(id: $id, name: $name, symbols: $symbols)';
}


}

/// @nodoc
abstract mixin class $WatchlistCopyWith<$Res>  {
  factory $WatchlistCopyWith(Watchlist value, $Res Function(Watchlist) _then) = _$WatchlistCopyWithImpl;
@useResult
$Res call({
 String id, String name, List<String> symbols
});




}
/// @nodoc
class _$WatchlistCopyWithImpl<$Res>
    implements $WatchlistCopyWith<$Res> {
  _$WatchlistCopyWithImpl(this._self, this._then);

  final Watchlist _self;
  final $Res Function(Watchlist) _then;

/// Create a copy of Watchlist
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? symbols = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,symbols: null == symbols ? _self.symbols : symbols // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}

}


/// Adds pattern-matching-related methods to [Watchlist].
extension WatchlistPatterns on Watchlist {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Watchlist value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Watchlist() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Watchlist value)  $default,){
final _that = this;
switch (_that) {
case _Watchlist():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Watchlist value)?  $default,){
final _that = this;
switch (_that) {
case _Watchlist() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  List<String> symbols)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Watchlist() when $default != null:
return $default(_that.id,_that.name,_that.symbols);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  List<String> symbols)  $default,) {final _that = this;
switch (_that) {
case _Watchlist():
return $default(_that.id,_that.name,_that.symbols);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  List<String> symbols)?  $default,) {final _that = this;
switch (_that) {
case _Watchlist() when $default != null:
return $default(_that.id,_that.name,_that.symbols);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Watchlist implements Watchlist {
  const _Watchlist({required this.id, required this.name, required final  List<String> symbols}): _symbols = symbols;
  factory _Watchlist.fromJson(Map<String, dynamic> json) => _$WatchlistFromJson(json);

@override final  String id;
@override final  String name;
 final  List<String> _symbols;
@override List<String> get symbols {
  if (_symbols is EqualUnmodifiableListView) return _symbols;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_symbols);
}


/// Create a copy of Watchlist
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WatchlistCopyWith<_Watchlist> get copyWith => __$WatchlistCopyWithImpl<_Watchlist>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WatchlistToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Watchlist&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&const DeepCollectionEquality().equals(other._symbols, _symbols));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,const DeepCollectionEquality().hash(_symbols));

@override
String toString() {
  return 'Watchlist(id: $id, name: $name, symbols: $symbols)';
}


}

/// @nodoc
abstract mixin class _$WatchlistCopyWith<$Res> implements $WatchlistCopyWith<$Res> {
  factory _$WatchlistCopyWith(_Watchlist value, $Res Function(_Watchlist) _then) = __$WatchlistCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, List<String> symbols
});




}
/// @nodoc
class __$WatchlistCopyWithImpl<$Res>
    implements _$WatchlistCopyWith<$Res> {
  __$WatchlistCopyWithImpl(this._self, this._then);

  final _Watchlist _self;
  final $Res Function(_Watchlist) _then;

/// Create a copy of Watchlist
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? symbols = null,}) {
  return _then(_Watchlist(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,symbols: null == symbols ? _self._symbols : symbols // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}


}


/// @nodoc
mixin _$Holding {

 String get symbol; int get qty;@DecimalJsonConverter() Decimal get avgPrice;
/// Create a copy of Holding
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$HoldingCopyWith<Holding> get copyWith => _$HoldingCopyWithImpl<Holding>(this as Holding, _$identity);

  /// Serializes this Holding to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Holding&&(identical(other.symbol, symbol) || other.symbol == symbol)&&(identical(other.qty, qty) || other.qty == qty)&&(identical(other.avgPrice, avgPrice) || other.avgPrice == avgPrice));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,symbol,qty,avgPrice);

@override
String toString() {
  return 'Holding(symbol: $symbol, qty: $qty, avgPrice: $avgPrice)';
}


}

/// @nodoc
abstract mixin class $HoldingCopyWith<$Res>  {
  factory $HoldingCopyWith(Holding value, $Res Function(Holding) _then) = _$HoldingCopyWithImpl;
@useResult
$Res call({
 String symbol, int qty,@DecimalJsonConverter() Decimal avgPrice
});




}
/// @nodoc
class _$HoldingCopyWithImpl<$Res>
    implements $HoldingCopyWith<$Res> {
  _$HoldingCopyWithImpl(this._self, this._then);

  final Holding _self;
  final $Res Function(Holding) _then;

/// Create a copy of Holding
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? symbol = null,Object? qty = null,Object? avgPrice = null,}) {
  return _then(_self.copyWith(
symbol: null == symbol ? _self.symbol : symbol // ignore: cast_nullable_to_non_nullable
as String,qty: null == qty ? _self.qty : qty // ignore: cast_nullable_to_non_nullable
as int,avgPrice: null == avgPrice ? _self.avgPrice : avgPrice // ignore: cast_nullable_to_non_nullable
as Decimal,
  ));
}

}


/// Adds pattern-matching-related methods to [Holding].
extension HoldingPatterns on Holding {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Holding value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Holding() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Holding value)  $default,){
final _that = this;
switch (_that) {
case _Holding():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Holding value)?  $default,){
final _that = this;
switch (_that) {
case _Holding() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String symbol,  int qty, @DecimalJsonConverter()  Decimal avgPrice)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Holding() when $default != null:
return $default(_that.symbol,_that.qty,_that.avgPrice);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String symbol,  int qty, @DecimalJsonConverter()  Decimal avgPrice)  $default,) {final _that = this;
switch (_that) {
case _Holding():
return $default(_that.symbol,_that.qty,_that.avgPrice);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String symbol,  int qty, @DecimalJsonConverter()  Decimal avgPrice)?  $default,) {final _that = this;
switch (_that) {
case _Holding() when $default != null:
return $default(_that.symbol,_that.qty,_that.avgPrice);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Holding implements Holding {
  const _Holding({required this.symbol, required this.qty, @DecimalJsonConverter() required this.avgPrice});
  factory _Holding.fromJson(Map<String, dynamic> json) => _$HoldingFromJson(json);

@override final  String symbol;
@override final  int qty;
@override@DecimalJsonConverter() final  Decimal avgPrice;

/// Create a copy of Holding
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$HoldingCopyWith<_Holding> get copyWith => __$HoldingCopyWithImpl<_Holding>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$HoldingToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Holding&&(identical(other.symbol, symbol) || other.symbol == symbol)&&(identical(other.qty, qty) || other.qty == qty)&&(identical(other.avgPrice, avgPrice) || other.avgPrice == avgPrice));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,symbol,qty,avgPrice);

@override
String toString() {
  return 'Holding(symbol: $symbol, qty: $qty, avgPrice: $avgPrice)';
}


}

/// @nodoc
abstract mixin class _$HoldingCopyWith<$Res> implements $HoldingCopyWith<$Res> {
  factory _$HoldingCopyWith(_Holding value, $Res Function(_Holding) _then) = __$HoldingCopyWithImpl;
@override @useResult
$Res call({
 String symbol, int qty,@DecimalJsonConverter() Decimal avgPrice
});




}
/// @nodoc
class __$HoldingCopyWithImpl<$Res>
    implements _$HoldingCopyWith<$Res> {
  __$HoldingCopyWithImpl(this._self, this._then);

  final _Holding _self;
  final $Res Function(_Holding) _then;

/// Create a copy of Holding
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? symbol = null,Object? qty = null,Object? avgPrice = null,}) {
  return _then(_Holding(
symbol: null == symbol ? _self.symbol : symbol // ignore: cast_nullable_to_non_nullable
as String,qty: null == qty ? _self.qty : qty // ignore: cast_nullable_to_non_nullable
as int,avgPrice: null == avgPrice ? _self.avgPrice : avgPrice // ignore: cast_nullable_to_non_nullable
as Decimal,
  ));
}


}


/// @nodoc
mixin _$TradeOrder {

 String get id; String get symbol; OrderSide get side; int get qty;@DecimalJsonConverter() Decimal get price;@DecimalJsonConverter() Decimal get value; DateTime get createdAt;
/// Create a copy of TradeOrder
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TradeOrderCopyWith<TradeOrder> get copyWith => _$TradeOrderCopyWithImpl<TradeOrder>(this as TradeOrder, _$identity);

  /// Serializes this TradeOrder to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TradeOrder&&(identical(other.id, id) || other.id == id)&&(identical(other.symbol, symbol) || other.symbol == symbol)&&(identical(other.side, side) || other.side == side)&&(identical(other.qty, qty) || other.qty == qty)&&(identical(other.price, price) || other.price == price)&&(identical(other.value, value) || other.value == value)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,symbol,side,qty,price,value,createdAt);

@override
String toString() {
  return 'TradeOrder(id: $id, symbol: $symbol, side: $side, qty: $qty, price: $price, value: $value, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class $TradeOrderCopyWith<$Res>  {
  factory $TradeOrderCopyWith(TradeOrder value, $Res Function(TradeOrder) _then) = _$TradeOrderCopyWithImpl;
@useResult
$Res call({
 String id, String symbol, OrderSide side, int qty,@DecimalJsonConverter() Decimal price,@DecimalJsonConverter() Decimal value, DateTime createdAt
});




}
/// @nodoc
class _$TradeOrderCopyWithImpl<$Res>
    implements $TradeOrderCopyWith<$Res> {
  _$TradeOrderCopyWithImpl(this._self, this._then);

  final TradeOrder _self;
  final $Res Function(TradeOrder) _then;

/// Create a copy of TradeOrder
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? symbol = null,Object? side = null,Object? qty = null,Object? price = null,Object? value = null,Object? createdAt = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,symbol: null == symbol ? _self.symbol : symbol // ignore: cast_nullable_to_non_nullable
as String,side: null == side ? _self.side : side // ignore: cast_nullable_to_non_nullable
as OrderSide,qty: null == qty ? _self.qty : qty // ignore: cast_nullable_to_non_nullable
as int,price: null == price ? _self.price : price // ignore: cast_nullable_to_non_nullable
as Decimal,value: null == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as Decimal,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

}


/// Adds pattern-matching-related methods to [TradeOrder].
extension TradeOrderPatterns on TradeOrder {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TradeOrder value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TradeOrder() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TradeOrder value)  $default,){
final _that = this;
switch (_that) {
case _TradeOrder():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TradeOrder value)?  $default,){
final _that = this;
switch (_that) {
case _TradeOrder() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String symbol,  OrderSide side,  int qty, @DecimalJsonConverter()  Decimal price, @DecimalJsonConverter()  Decimal value,  DateTime createdAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TradeOrder() when $default != null:
return $default(_that.id,_that.symbol,_that.side,_that.qty,_that.price,_that.value,_that.createdAt);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String symbol,  OrderSide side,  int qty, @DecimalJsonConverter()  Decimal price, @DecimalJsonConverter()  Decimal value,  DateTime createdAt)  $default,) {final _that = this;
switch (_that) {
case _TradeOrder():
return $default(_that.id,_that.symbol,_that.side,_that.qty,_that.price,_that.value,_that.createdAt);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String symbol,  OrderSide side,  int qty, @DecimalJsonConverter()  Decimal price, @DecimalJsonConverter()  Decimal value,  DateTime createdAt)?  $default,) {final _that = this;
switch (_that) {
case _TradeOrder() when $default != null:
return $default(_that.id,_that.symbol,_that.side,_that.qty,_that.price,_that.value,_that.createdAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _TradeOrder implements TradeOrder {
  const _TradeOrder({required this.id, required this.symbol, required this.side, required this.qty, @DecimalJsonConverter() required this.price, @DecimalJsonConverter() required this.value, required this.createdAt});
  factory _TradeOrder.fromJson(Map<String, dynamic> json) => _$TradeOrderFromJson(json);

@override final  String id;
@override final  String symbol;
@override final  OrderSide side;
@override final  int qty;
@override@DecimalJsonConverter() final  Decimal price;
@override@DecimalJsonConverter() final  Decimal value;
@override final  DateTime createdAt;

/// Create a copy of TradeOrder
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TradeOrderCopyWith<_TradeOrder> get copyWith => __$TradeOrderCopyWithImpl<_TradeOrder>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TradeOrderToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _TradeOrder&&(identical(other.id, id) || other.id == id)&&(identical(other.symbol, symbol) || other.symbol == symbol)&&(identical(other.side, side) || other.side == side)&&(identical(other.qty, qty) || other.qty == qty)&&(identical(other.price, price) || other.price == price)&&(identical(other.value, value) || other.value == value)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,symbol,side,qty,price,value,createdAt);

@override
String toString() {
  return 'TradeOrder(id: $id, symbol: $symbol, side: $side, qty: $qty, price: $price, value: $value, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class _$TradeOrderCopyWith<$Res> implements $TradeOrderCopyWith<$Res> {
  factory _$TradeOrderCopyWith(_TradeOrder value, $Res Function(_TradeOrder) _then) = __$TradeOrderCopyWithImpl;
@override @useResult
$Res call({
 String id, String symbol, OrderSide side, int qty,@DecimalJsonConverter() Decimal price,@DecimalJsonConverter() Decimal value, DateTime createdAt
});




}
/// @nodoc
class __$TradeOrderCopyWithImpl<$Res>
    implements _$TradeOrderCopyWith<$Res> {
  __$TradeOrderCopyWithImpl(this._self, this._then);

  final _TradeOrder _self;
  final $Res Function(_TradeOrder) _then;

/// Create a copy of TradeOrder
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? symbol = null,Object? side = null,Object? qty = null,Object? price = null,Object? value = null,Object? createdAt = null,}) {
  return _then(_TradeOrder(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,symbol: null == symbol ? _self.symbol : symbol // ignore: cast_nullable_to_non_nullable
as String,side: null == side ? _self.side : side // ignore: cast_nullable_to_non_nullable
as OrderSide,qty: null == qty ? _self.qty : qty // ignore: cast_nullable_to_non_nullable
as int,price: null == price ? _self.price : price // ignore: cast_nullable_to_non_nullable
as Decimal,value: null == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as Decimal,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}


/// @nodoc
mixin _$WatchlistsSnapshot {

 List<Watchlist> get lists; int get selectedIndex;
/// Create a copy of WatchlistsSnapshot
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WatchlistsSnapshotCopyWith<WatchlistsSnapshot> get copyWith => _$WatchlistsSnapshotCopyWithImpl<WatchlistsSnapshot>(this as WatchlistsSnapshot, _$identity);

  /// Serializes this WatchlistsSnapshot to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WatchlistsSnapshot&&const DeepCollectionEquality().equals(other.lists, lists)&&(identical(other.selectedIndex, selectedIndex) || other.selectedIndex == selectedIndex));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(lists),selectedIndex);

@override
String toString() {
  return 'WatchlistsSnapshot(lists: $lists, selectedIndex: $selectedIndex)';
}


}

/// @nodoc
abstract mixin class $WatchlistsSnapshotCopyWith<$Res>  {
  factory $WatchlistsSnapshotCopyWith(WatchlistsSnapshot value, $Res Function(WatchlistsSnapshot) _then) = _$WatchlistsSnapshotCopyWithImpl;
@useResult
$Res call({
 List<Watchlist> lists, int selectedIndex
});




}
/// @nodoc
class _$WatchlistsSnapshotCopyWithImpl<$Res>
    implements $WatchlistsSnapshotCopyWith<$Res> {
  _$WatchlistsSnapshotCopyWithImpl(this._self, this._then);

  final WatchlistsSnapshot _self;
  final $Res Function(WatchlistsSnapshot) _then;

/// Create a copy of WatchlistsSnapshot
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? lists = null,Object? selectedIndex = null,}) {
  return _then(_self.copyWith(
lists: null == lists ? _self.lists : lists // ignore: cast_nullable_to_non_nullable
as List<Watchlist>,selectedIndex: null == selectedIndex ? _self.selectedIndex : selectedIndex // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [WatchlistsSnapshot].
extension WatchlistsSnapshotPatterns on WatchlistsSnapshot {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WatchlistsSnapshot value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WatchlistsSnapshot() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WatchlistsSnapshot value)  $default,){
final _that = this;
switch (_that) {
case _WatchlistsSnapshot():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WatchlistsSnapshot value)?  $default,){
final _that = this;
switch (_that) {
case _WatchlistsSnapshot() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<Watchlist> lists,  int selectedIndex)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WatchlistsSnapshot() when $default != null:
return $default(_that.lists,_that.selectedIndex);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<Watchlist> lists,  int selectedIndex)  $default,) {final _that = this;
switch (_that) {
case _WatchlistsSnapshot():
return $default(_that.lists,_that.selectedIndex);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<Watchlist> lists,  int selectedIndex)?  $default,) {final _that = this;
switch (_that) {
case _WatchlistsSnapshot() when $default != null:
return $default(_that.lists,_that.selectedIndex);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _WatchlistsSnapshot implements WatchlistsSnapshot {
  const _WatchlistsSnapshot({required final  List<Watchlist> lists, this.selectedIndex = 0}): _lists = lists;
  factory _WatchlistsSnapshot.fromJson(Map<String, dynamic> json) => _$WatchlistsSnapshotFromJson(json);

 final  List<Watchlist> _lists;
@override List<Watchlist> get lists {
  if (_lists is EqualUnmodifiableListView) return _lists;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_lists);
}

@override@JsonKey() final  int selectedIndex;

/// Create a copy of WatchlistsSnapshot
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WatchlistsSnapshotCopyWith<_WatchlistsSnapshot> get copyWith => __$WatchlistsSnapshotCopyWithImpl<_WatchlistsSnapshot>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WatchlistsSnapshotToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _WatchlistsSnapshot&&const DeepCollectionEquality().equals(other._lists, _lists)&&(identical(other.selectedIndex, selectedIndex) || other.selectedIndex == selectedIndex));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_lists),selectedIndex);

@override
String toString() {
  return 'WatchlistsSnapshot(lists: $lists, selectedIndex: $selectedIndex)';
}


}

/// @nodoc
abstract mixin class _$WatchlistsSnapshotCopyWith<$Res> implements $WatchlistsSnapshotCopyWith<$Res> {
  factory _$WatchlistsSnapshotCopyWith(_WatchlistsSnapshot value, $Res Function(_WatchlistsSnapshot) _then) = __$WatchlistsSnapshotCopyWithImpl;
@override @useResult
$Res call({
 List<Watchlist> lists, int selectedIndex
});




}
/// @nodoc
class __$WatchlistsSnapshotCopyWithImpl<$Res>
    implements _$WatchlistsSnapshotCopyWith<$Res> {
  __$WatchlistsSnapshotCopyWithImpl(this._self, this._then);

  final _WatchlistsSnapshot _self;
  final $Res Function(_WatchlistsSnapshot) _then;

/// Create a copy of WatchlistsSnapshot
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? lists = null,Object? selectedIndex = null,}) {
  return _then(_WatchlistsSnapshot(
lists: null == lists ? _self._lists : lists // ignore: cast_nullable_to_non_nullable
as List<Watchlist>,selectedIndex: null == selectedIndex ? _self.selectedIndex : selectedIndex // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$PortfolioSnapshot {

@DecimalJsonConverter() Decimal get wallet; List<Holding> get holdings; List<TradeOrder> get orders;
/// Create a copy of PortfolioSnapshot
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PortfolioSnapshotCopyWith<PortfolioSnapshot> get copyWith => _$PortfolioSnapshotCopyWithImpl<PortfolioSnapshot>(this as PortfolioSnapshot, _$identity);

  /// Serializes this PortfolioSnapshot to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PortfolioSnapshot&&(identical(other.wallet, wallet) || other.wallet == wallet)&&const DeepCollectionEquality().equals(other.holdings, holdings)&&const DeepCollectionEquality().equals(other.orders, orders));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,wallet,const DeepCollectionEquality().hash(holdings),const DeepCollectionEquality().hash(orders));

@override
String toString() {
  return 'PortfolioSnapshot(wallet: $wallet, holdings: $holdings, orders: $orders)';
}


}

/// @nodoc
abstract mixin class $PortfolioSnapshotCopyWith<$Res>  {
  factory $PortfolioSnapshotCopyWith(PortfolioSnapshot value, $Res Function(PortfolioSnapshot) _then) = _$PortfolioSnapshotCopyWithImpl;
@useResult
$Res call({
@DecimalJsonConverter() Decimal wallet, List<Holding> holdings, List<TradeOrder> orders
});




}
/// @nodoc
class _$PortfolioSnapshotCopyWithImpl<$Res>
    implements $PortfolioSnapshotCopyWith<$Res> {
  _$PortfolioSnapshotCopyWithImpl(this._self, this._then);

  final PortfolioSnapshot _self;
  final $Res Function(PortfolioSnapshot) _then;

/// Create a copy of PortfolioSnapshot
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? wallet = null,Object? holdings = null,Object? orders = null,}) {
  return _then(_self.copyWith(
wallet: null == wallet ? _self.wallet : wallet // ignore: cast_nullable_to_non_nullable
as Decimal,holdings: null == holdings ? _self.holdings : holdings // ignore: cast_nullable_to_non_nullable
as List<Holding>,orders: null == orders ? _self.orders : orders // ignore: cast_nullable_to_non_nullable
as List<TradeOrder>,
  ));
}

}


/// Adds pattern-matching-related methods to [PortfolioSnapshot].
extension PortfolioSnapshotPatterns on PortfolioSnapshot {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PortfolioSnapshot value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PortfolioSnapshot() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PortfolioSnapshot value)  $default,){
final _that = this;
switch (_that) {
case _PortfolioSnapshot():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PortfolioSnapshot value)?  $default,){
final _that = this;
switch (_that) {
case _PortfolioSnapshot() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@DecimalJsonConverter()  Decimal wallet,  List<Holding> holdings,  List<TradeOrder> orders)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PortfolioSnapshot() when $default != null:
return $default(_that.wallet,_that.holdings,_that.orders);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@DecimalJsonConverter()  Decimal wallet,  List<Holding> holdings,  List<TradeOrder> orders)  $default,) {final _that = this;
switch (_that) {
case _PortfolioSnapshot():
return $default(_that.wallet,_that.holdings,_that.orders);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@DecimalJsonConverter()  Decimal wallet,  List<Holding> holdings,  List<TradeOrder> orders)?  $default,) {final _that = this;
switch (_that) {
case _PortfolioSnapshot() when $default != null:
return $default(_that.wallet,_that.holdings,_that.orders);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PortfolioSnapshot implements PortfolioSnapshot {
  const _PortfolioSnapshot({@DecimalJsonConverter() required this.wallet, required final  List<Holding> holdings, required final  List<TradeOrder> orders}): _holdings = holdings,_orders = orders;
  factory _PortfolioSnapshot.fromJson(Map<String, dynamic> json) => _$PortfolioSnapshotFromJson(json);

@override@DecimalJsonConverter() final  Decimal wallet;
 final  List<Holding> _holdings;
@override List<Holding> get holdings {
  if (_holdings is EqualUnmodifiableListView) return _holdings;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_holdings);
}

 final  List<TradeOrder> _orders;
@override List<TradeOrder> get orders {
  if (_orders is EqualUnmodifiableListView) return _orders;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_orders);
}


/// Create a copy of PortfolioSnapshot
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PortfolioSnapshotCopyWith<_PortfolioSnapshot> get copyWith => __$PortfolioSnapshotCopyWithImpl<_PortfolioSnapshot>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PortfolioSnapshotToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PortfolioSnapshot&&(identical(other.wallet, wallet) || other.wallet == wallet)&&const DeepCollectionEquality().equals(other._holdings, _holdings)&&const DeepCollectionEquality().equals(other._orders, _orders));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,wallet,const DeepCollectionEquality().hash(_holdings),const DeepCollectionEquality().hash(_orders));

@override
String toString() {
  return 'PortfolioSnapshot(wallet: $wallet, holdings: $holdings, orders: $orders)';
}


}

/// @nodoc
abstract mixin class _$PortfolioSnapshotCopyWith<$Res> implements $PortfolioSnapshotCopyWith<$Res> {
  factory _$PortfolioSnapshotCopyWith(_PortfolioSnapshot value, $Res Function(_PortfolioSnapshot) _then) = __$PortfolioSnapshotCopyWithImpl;
@override @useResult
$Res call({
@DecimalJsonConverter() Decimal wallet, List<Holding> holdings, List<TradeOrder> orders
});




}
/// @nodoc
class __$PortfolioSnapshotCopyWithImpl<$Res>
    implements _$PortfolioSnapshotCopyWith<$Res> {
  __$PortfolioSnapshotCopyWithImpl(this._self, this._then);

  final _PortfolioSnapshot _self;
  final $Res Function(_PortfolioSnapshot) _then;

/// Create a copy of PortfolioSnapshot
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? wallet = null,Object? holdings = null,Object? orders = null,}) {
  return _then(_PortfolioSnapshot(
wallet: null == wallet ? _self.wallet : wallet // ignore: cast_nullable_to_non_nullable
as Decimal,holdings: null == holdings ? _self._holdings : holdings // ignore: cast_nullable_to_non_nullable
as List<Holding>,orders: null == orders ? _self._orders : orders // ignore: cast_nullable_to_non_nullable
as List<TradeOrder>,
  ));
}


}

// dart format on
