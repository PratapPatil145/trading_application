// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'portfolio_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$PortfolioEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PortfolioEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'PortfolioEvent()';
}


}

/// @nodoc
class $PortfolioEventCopyWith<$Res>  {
$PortfolioEventCopyWith(PortfolioEvent _, $Res Function(PortfolioEvent) __);
}


/// Adds pattern-matching-related methods to [PortfolioEvent].
extension PortfolioEventPatterns on PortfolioEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _Started value)?  started,TResult Function( _PlaceOrder value)?  placeOrder,TResult Function( _SetWallet value)?  setWallet,TResult Function( _ResetDemo value)?  resetDemo,TResult Function( _SetSort value)?  setSort,TResult Function( _ClearMessage value)?  clearMessage,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Started() when started != null:
return started(_that);case _PlaceOrder() when placeOrder != null:
return placeOrder(_that);case _SetWallet() when setWallet != null:
return setWallet(_that);case _ResetDemo() when resetDemo != null:
return resetDemo(_that);case _SetSort() when setSort != null:
return setSort(_that);case _ClearMessage() when clearMessage != null:
return clearMessage(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _Started value)  started,required TResult Function( _PlaceOrder value)  placeOrder,required TResult Function( _SetWallet value)  setWallet,required TResult Function( _ResetDemo value)  resetDemo,required TResult Function( _SetSort value)  setSort,required TResult Function( _ClearMessage value)  clearMessage,}){
final _that = this;
switch (_that) {
case _Started():
return started(_that);case _PlaceOrder():
return placeOrder(_that);case _SetWallet():
return setWallet(_that);case _ResetDemo():
return resetDemo(_that);case _SetSort():
return setSort(_that);case _ClearMessage():
return clearMessage(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _Started value)?  started,TResult? Function( _PlaceOrder value)?  placeOrder,TResult? Function( _SetWallet value)?  setWallet,TResult? Function( _ResetDemo value)?  resetDemo,TResult? Function( _SetSort value)?  setSort,TResult? Function( _ClearMessage value)?  clearMessage,}){
final _that = this;
switch (_that) {
case _Started() when started != null:
return started(_that);case _PlaceOrder() when placeOrder != null:
return placeOrder(_that);case _SetWallet() when setWallet != null:
return setWallet(_that);case _ResetDemo() when resetDemo != null:
return resetDemo(_that);case _SetSort() when setSort != null:
return setSort(_that);case _ClearMessage() when clearMessage != null:
return clearMessage(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  started,TResult Function( String symbol,  OrderSide side,  int qty,  Decimal ltp)?  placeOrder,TResult Function( Decimal amount)?  setWallet,TResult Function()?  resetDemo,TResult Function( HoldingsSort sort)?  setSort,TResult Function()?  clearMessage,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Started() when started != null:
return started();case _PlaceOrder() when placeOrder != null:
return placeOrder(_that.symbol,_that.side,_that.qty,_that.ltp);case _SetWallet() when setWallet != null:
return setWallet(_that.amount);case _ResetDemo() when resetDemo != null:
return resetDemo();case _SetSort() when setSort != null:
return setSort(_that.sort);case _ClearMessage() when clearMessage != null:
return clearMessage();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  started,required TResult Function( String symbol,  OrderSide side,  int qty,  Decimal ltp)  placeOrder,required TResult Function( Decimal amount)  setWallet,required TResult Function()  resetDemo,required TResult Function( HoldingsSort sort)  setSort,required TResult Function()  clearMessage,}) {final _that = this;
switch (_that) {
case _Started():
return started();case _PlaceOrder():
return placeOrder(_that.symbol,_that.side,_that.qty,_that.ltp);case _SetWallet():
return setWallet(_that.amount);case _ResetDemo():
return resetDemo();case _SetSort():
return setSort(_that.sort);case _ClearMessage():
return clearMessage();case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  started,TResult? Function( String symbol,  OrderSide side,  int qty,  Decimal ltp)?  placeOrder,TResult? Function( Decimal amount)?  setWallet,TResult? Function()?  resetDemo,TResult? Function( HoldingsSort sort)?  setSort,TResult? Function()?  clearMessage,}) {final _that = this;
switch (_that) {
case _Started() when started != null:
return started();case _PlaceOrder() when placeOrder != null:
return placeOrder(_that.symbol,_that.side,_that.qty,_that.ltp);case _SetWallet() when setWallet != null:
return setWallet(_that.amount);case _ResetDemo() when resetDemo != null:
return resetDemo();case _SetSort() when setSort != null:
return setSort(_that.sort);case _ClearMessage() when clearMessage != null:
return clearMessage();case _:
  return null;

}
}

}

/// @nodoc


class _Started implements PortfolioEvent {
  const _Started();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Started);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'PortfolioEvent.started()';
}


}




/// @nodoc


class _PlaceOrder implements PortfolioEvent {
  const _PlaceOrder({required this.symbol, required this.side, required this.qty, required this.ltp});
  

 final  String symbol;
 final  OrderSide side;
 final  int qty;
 final  Decimal ltp;

/// Create a copy of PortfolioEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PlaceOrderCopyWith<_PlaceOrder> get copyWith => __$PlaceOrderCopyWithImpl<_PlaceOrder>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PlaceOrder&&(identical(other.symbol, symbol) || other.symbol == symbol)&&(identical(other.side, side) || other.side == side)&&(identical(other.qty, qty) || other.qty == qty)&&(identical(other.ltp, ltp) || other.ltp == ltp));
}


@override
int get hashCode => Object.hash(runtimeType,symbol,side,qty,ltp);

@override
String toString() {
  return 'PortfolioEvent.placeOrder(symbol: $symbol, side: $side, qty: $qty, ltp: $ltp)';
}


}

/// @nodoc
abstract mixin class _$PlaceOrderCopyWith<$Res> implements $PortfolioEventCopyWith<$Res> {
  factory _$PlaceOrderCopyWith(_PlaceOrder value, $Res Function(_PlaceOrder) _then) = __$PlaceOrderCopyWithImpl;
@useResult
$Res call({
 String symbol, OrderSide side, int qty, Decimal ltp
});




}
/// @nodoc
class __$PlaceOrderCopyWithImpl<$Res>
    implements _$PlaceOrderCopyWith<$Res> {
  __$PlaceOrderCopyWithImpl(this._self, this._then);

  final _PlaceOrder _self;
  final $Res Function(_PlaceOrder) _then;

/// Create a copy of PortfolioEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? symbol = null,Object? side = null,Object? qty = null,Object? ltp = null,}) {
  return _then(_PlaceOrder(
symbol: null == symbol ? _self.symbol : symbol // ignore: cast_nullable_to_non_nullable
as String,side: null == side ? _self.side : side // ignore: cast_nullable_to_non_nullable
as OrderSide,qty: null == qty ? _self.qty : qty // ignore: cast_nullable_to_non_nullable
as int,ltp: null == ltp ? _self.ltp : ltp // ignore: cast_nullable_to_non_nullable
as Decimal,
  ));
}


}

/// @nodoc


class _SetWallet implements PortfolioEvent {
  const _SetWallet(this.amount);
  

 final  Decimal amount;

/// Create a copy of PortfolioEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SetWalletCopyWith<_SetWallet> get copyWith => __$SetWalletCopyWithImpl<_SetWallet>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SetWallet&&(identical(other.amount, amount) || other.amount == amount));
}


@override
int get hashCode => Object.hash(runtimeType,amount);

@override
String toString() {
  return 'PortfolioEvent.setWallet(amount: $amount)';
}


}

/// @nodoc
abstract mixin class _$SetWalletCopyWith<$Res> implements $PortfolioEventCopyWith<$Res> {
  factory _$SetWalletCopyWith(_SetWallet value, $Res Function(_SetWallet) _then) = __$SetWalletCopyWithImpl;
@useResult
$Res call({
 Decimal amount
});




}
/// @nodoc
class __$SetWalletCopyWithImpl<$Res>
    implements _$SetWalletCopyWith<$Res> {
  __$SetWalletCopyWithImpl(this._self, this._then);

  final _SetWallet _self;
  final $Res Function(_SetWallet) _then;

/// Create a copy of PortfolioEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? amount = null,}) {
  return _then(_SetWallet(
null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as Decimal,
  ));
}


}

/// @nodoc


class _ResetDemo implements PortfolioEvent {
  const _ResetDemo();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ResetDemo);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'PortfolioEvent.resetDemo()';
}


}




/// @nodoc


class _SetSort implements PortfolioEvent {
  const _SetSort(this.sort);
  

 final  HoldingsSort sort;

/// Create a copy of PortfolioEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SetSortCopyWith<_SetSort> get copyWith => __$SetSortCopyWithImpl<_SetSort>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SetSort&&(identical(other.sort, sort) || other.sort == sort));
}


@override
int get hashCode => Object.hash(runtimeType,sort);

@override
String toString() {
  return 'PortfolioEvent.setSort(sort: $sort)';
}


}

/// @nodoc
abstract mixin class _$SetSortCopyWith<$Res> implements $PortfolioEventCopyWith<$Res> {
  factory _$SetSortCopyWith(_SetSort value, $Res Function(_SetSort) _then) = __$SetSortCopyWithImpl;
@useResult
$Res call({
 HoldingsSort sort
});




}
/// @nodoc
class __$SetSortCopyWithImpl<$Res>
    implements _$SetSortCopyWith<$Res> {
  __$SetSortCopyWithImpl(this._self, this._then);

  final _SetSort _self;
  final $Res Function(_SetSort) _then;

/// Create a copy of PortfolioEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? sort = null,}) {
  return _then(_SetSort(
null == sort ? _self.sort : sort // ignore: cast_nullable_to_non_nullable
as HoldingsSort,
  ));
}


}

/// @nodoc


class _ClearMessage implements PortfolioEvent {
  const _ClearMessage();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ClearMessage);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'PortfolioEvent.clearMessage()';
}


}




/// @nodoc
mixin _$PortfolioState {

 Decimal get wallet; List<Holding> get holdings; List<TradeOrder> get orders; HoldingsSort get sort; bool get loaded; String? get flashMessage; String? get errorMessage;
/// Create a copy of PortfolioState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PortfolioStateCopyWith<PortfolioState> get copyWith => _$PortfolioStateCopyWithImpl<PortfolioState>(this as PortfolioState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PortfolioState&&(identical(other.wallet, wallet) || other.wallet == wallet)&&const DeepCollectionEquality().equals(other.holdings, holdings)&&const DeepCollectionEquality().equals(other.orders, orders)&&(identical(other.sort, sort) || other.sort == sort)&&(identical(other.loaded, loaded) || other.loaded == loaded)&&(identical(other.flashMessage, flashMessage) || other.flashMessage == flashMessage)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage));
}


@override
int get hashCode => Object.hash(runtimeType,wallet,const DeepCollectionEquality().hash(holdings),const DeepCollectionEquality().hash(orders),sort,loaded,flashMessage,errorMessage);

@override
String toString() {
  return 'PortfolioState(wallet: $wallet, holdings: $holdings, orders: $orders, sort: $sort, loaded: $loaded, flashMessage: $flashMessage, errorMessage: $errorMessage)';
}


}

/// @nodoc
abstract mixin class $PortfolioStateCopyWith<$Res>  {
  factory $PortfolioStateCopyWith(PortfolioState value, $Res Function(PortfolioState) _then) = _$PortfolioStateCopyWithImpl;
@useResult
$Res call({
 Decimal wallet, List<Holding> holdings, List<TradeOrder> orders, HoldingsSort sort, bool loaded, String? flashMessage, String? errorMessage
});




}
/// @nodoc
class _$PortfolioStateCopyWithImpl<$Res>
    implements $PortfolioStateCopyWith<$Res> {
  _$PortfolioStateCopyWithImpl(this._self, this._then);

  final PortfolioState _self;
  final $Res Function(PortfolioState) _then;

/// Create a copy of PortfolioState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? wallet = null,Object? holdings = null,Object? orders = null,Object? sort = null,Object? loaded = null,Object? flashMessage = freezed,Object? errorMessage = freezed,}) {
  return _then(_self.copyWith(
wallet: null == wallet ? _self.wallet : wallet // ignore: cast_nullable_to_non_nullable
as Decimal,holdings: null == holdings ? _self.holdings : holdings // ignore: cast_nullable_to_non_nullable
as List<Holding>,orders: null == orders ? _self.orders : orders // ignore: cast_nullable_to_non_nullable
as List<TradeOrder>,sort: null == sort ? _self.sort : sort // ignore: cast_nullable_to_non_nullable
as HoldingsSort,loaded: null == loaded ? _self.loaded : loaded // ignore: cast_nullable_to_non_nullable
as bool,flashMessage: freezed == flashMessage ? _self.flashMessage : flashMessage // ignore: cast_nullable_to_non_nullable
as String?,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [PortfolioState].
extension PortfolioStatePatterns on PortfolioState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PortfolioState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PortfolioState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PortfolioState value)  $default,){
final _that = this;
switch (_that) {
case _PortfolioState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PortfolioState value)?  $default,){
final _that = this;
switch (_that) {
case _PortfolioState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( Decimal wallet,  List<Holding> holdings,  List<TradeOrder> orders,  HoldingsSort sort,  bool loaded,  String? flashMessage,  String? errorMessage)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PortfolioState() when $default != null:
return $default(_that.wallet,_that.holdings,_that.orders,_that.sort,_that.loaded,_that.flashMessage,_that.errorMessage);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( Decimal wallet,  List<Holding> holdings,  List<TradeOrder> orders,  HoldingsSort sort,  bool loaded,  String? flashMessage,  String? errorMessage)  $default,) {final _that = this;
switch (_that) {
case _PortfolioState():
return $default(_that.wallet,_that.holdings,_that.orders,_that.sort,_that.loaded,_that.flashMessage,_that.errorMessage);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( Decimal wallet,  List<Holding> holdings,  List<TradeOrder> orders,  HoldingsSort sort,  bool loaded,  String? flashMessage,  String? errorMessage)?  $default,) {final _that = this;
switch (_that) {
case _PortfolioState() when $default != null:
return $default(_that.wallet,_that.holdings,_that.orders,_that.sort,_that.loaded,_that.flashMessage,_that.errorMessage);case _:
  return null;

}
}

}

/// @nodoc


class _PortfolioState implements PortfolioState {
  const _PortfolioState({required this.wallet, final  List<Holding> holdings = const [], final  List<TradeOrder> orders = const [], this.sort = HoldingsSort.pnlDesc, this.loaded = false, this.flashMessage, this.errorMessage}): _holdings = holdings,_orders = orders;
  

@override final  Decimal wallet;
 final  List<Holding> _holdings;
@override@JsonKey() List<Holding> get holdings {
  if (_holdings is EqualUnmodifiableListView) return _holdings;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_holdings);
}

 final  List<TradeOrder> _orders;
@override@JsonKey() List<TradeOrder> get orders {
  if (_orders is EqualUnmodifiableListView) return _orders;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_orders);
}

@override@JsonKey() final  HoldingsSort sort;
@override@JsonKey() final  bool loaded;
@override final  String? flashMessage;
@override final  String? errorMessage;

/// Create a copy of PortfolioState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PortfolioStateCopyWith<_PortfolioState> get copyWith => __$PortfolioStateCopyWithImpl<_PortfolioState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PortfolioState&&(identical(other.wallet, wallet) || other.wallet == wallet)&&const DeepCollectionEquality().equals(other._holdings, _holdings)&&const DeepCollectionEquality().equals(other._orders, _orders)&&(identical(other.sort, sort) || other.sort == sort)&&(identical(other.loaded, loaded) || other.loaded == loaded)&&(identical(other.flashMessage, flashMessage) || other.flashMessage == flashMessage)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage));
}


@override
int get hashCode => Object.hash(runtimeType,wallet,const DeepCollectionEquality().hash(_holdings),const DeepCollectionEquality().hash(_orders),sort,loaded,flashMessage,errorMessage);

@override
String toString() {
  return 'PortfolioState(wallet: $wallet, holdings: $holdings, orders: $orders, sort: $sort, loaded: $loaded, flashMessage: $flashMessage, errorMessage: $errorMessage)';
}


}

/// @nodoc
abstract mixin class _$PortfolioStateCopyWith<$Res> implements $PortfolioStateCopyWith<$Res> {
  factory _$PortfolioStateCopyWith(_PortfolioState value, $Res Function(_PortfolioState) _then) = __$PortfolioStateCopyWithImpl;
@override @useResult
$Res call({
 Decimal wallet, List<Holding> holdings, List<TradeOrder> orders, HoldingsSort sort, bool loaded, String? flashMessage, String? errorMessage
});




}
/// @nodoc
class __$PortfolioStateCopyWithImpl<$Res>
    implements _$PortfolioStateCopyWith<$Res> {
  __$PortfolioStateCopyWithImpl(this._self, this._then);

  final _PortfolioState _self;
  final $Res Function(_PortfolioState) _then;

/// Create a copy of PortfolioState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? wallet = null,Object? holdings = null,Object? orders = null,Object? sort = null,Object? loaded = null,Object? flashMessage = freezed,Object? errorMessage = freezed,}) {
  return _then(_PortfolioState(
wallet: null == wallet ? _self.wallet : wallet // ignore: cast_nullable_to_non_nullable
as Decimal,holdings: null == holdings ? _self._holdings : holdings // ignore: cast_nullable_to_non_nullable
as List<Holding>,orders: null == orders ? _self._orders : orders // ignore: cast_nullable_to_non_nullable
as List<TradeOrder>,sort: null == sort ? _self.sort : sort // ignore: cast_nullable_to_non_nullable
as HoldingsSort,loaded: null == loaded ? _self.loaded : loaded // ignore: cast_nullable_to_non_nullable
as bool,flashMessage: freezed == flashMessage ? _self.flashMessage : flashMessage // ignore: cast_nullable_to_non_nullable
as String?,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
