// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'watchlist_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$WatchlistEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WatchlistEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'WatchlistEvent()';
}


}

/// @nodoc
class $WatchlistEventCopyWith<$Res>  {
$WatchlistEventCopyWith(WatchlistEvent _, $Res Function(WatchlistEvent) __);
}


/// Adds pattern-matching-related methods to [WatchlistEvent].
extension WatchlistEventPatterns on WatchlistEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _Started value)?  started,TResult Function( _SelectTab value)?  selectTab,TResult Function( _Create value)?  create,TResult Function( _Rename value)?  rename,TResult Function( _Delete value)?  delete,TResult Function( _AddSymbol value)?  addSymbol,TResult Function( _RemoveSymbol value)?  removeSymbol,TResult Function( _Reorder value)?  reorder,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Started() when started != null:
return started(_that);case _SelectTab() when selectTab != null:
return selectTab(_that);case _Create() when create != null:
return create(_that);case _Rename() when rename != null:
return rename(_that);case _Delete() when delete != null:
return delete(_that);case _AddSymbol() when addSymbol != null:
return addSymbol(_that);case _RemoveSymbol() when removeSymbol != null:
return removeSymbol(_that);case _Reorder() when reorder != null:
return reorder(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _Started value)  started,required TResult Function( _SelectTab value)  selectTab,required TResult Function( _Create value)  create,required TResult Function( _Rename value)  rename,required TResult Function( _Delete value)  delete,required TResult Function( _AddSymbol value)  addSymbol,required TResult Function( _RemoveSymbol value)  removeSymbol,required TResult Function( _Reorder value)  reorder,}){
final _that = this;
switch (_that) {
case _Started():
return started(_that);case _SelectTab():
return selectTab(_that);case _Create():
return create(_that);case _Rename():
return rename(_that);case _Delete():
return delete(_that);case _AddSymbol():
return addSymbol(_that);case _RemoveSymbol():
return removeSymbol(_that);case _Reorder():
return reorder(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _Started value)?  started,TResult? Function( _SelectTab value)?  selectTab,TResult? Function( _Create value)?  create,TResult? Function( _Rename value)?  rename,TResult? Function( _Delete value)?  delete,TResult? Function( _AddSymbol value)?  addSymbol,TResult? Function( _RemoveSymbol value)?  removeSymbol,TResult? Function( _Reorder value)?  reorder,}){
final _that = this;
switch (_that) {
case _Started() when started != null:
return started(_that);case _SelectTab() when selectTab != null:
return selectTab(_that);case _Create() when create != null:
return create(_that);case _Rename() when rename != null:
return rename(_that);case _Delete() when delete != null:
return delete(_that);case _AddSymbol() when addSymbol != null:
return addSymbol(_that);case _RemoveSymbol() when removeSymbol != null:
return removeSymbol(_that);case _Reorder() when reorder != null:
return reorder(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  started,TResult Function( int index)?  selectTab,TResult Function( String name)?  create,TResult Function( String id,  String name)?  rename,TResult Function( String id)?  delete,TResult Function( String symbol)?  addSymbol,TResult Function( String symbol)?  removeSymbol,TResult Function( int oldIndex,  int newIndex)?  reorder,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Started() when started != null:
return started();case _SelectTab() when selectTab != null:
return selectTab(_that.index);case _Create() when create != null:
return create(_that.name);case _Rename() when rename != null:
return rename(_that.id,_that.name);case _Delete() when delete != null:
return delete(_that.id);case _AddSymbol() when addSymbol != null:
return addSymbol(_that.symbol);case _RemoveSymbol() when removeSymbol != null:
return removeSymbol(_that.symbol);case _Reorder() when reorder != null:
return reorder(_that.oldIndex,_that.newIndex);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  started,required TResult Function( int index)  selectTab,required TResult Function( String name)  create,required TResult Function( String id,  String name)  rename,required TResult Function( String id)  delete,required TResult Function( String symbol)  addSymbol,required TResult Function( String symbol)  removeSymbol,required TResult Function( int oldIndex,  int newIndex)  reorder,}) {final _that = this;
switch (_that) {
case _Started():
return started();case _SelectTab():
return selectTab(_that.index);case _Create():
return create(_that.name);case _Rename():
return rename(_that.id,_that.name);case _Delete():
return delete(_that.id);case _AddSymbol():
return addSymbol(_that.symbol);case _RemoveSymbol():
return removeSymbol(_that.symbol);case _Reorder():
return reorder(_that.oldIndex,_that.newIndex);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  started,TResult? Function( int index)?  selectTab,TResult? Function( String name)?  create,TResult? Function( String id,  String name)?  rename,TResult? Function( String id)?  delete,TResult? Function( String symbol)?  addSymbol,TResult? Function( String symbol)?  removeSymbol,TResult? Function( int oldIndex,  int newIndex)?  reorder,}) {final _that = this;
switch (_that) {
case _Started() when started != null:
return started();case _SelectTab() when selectTab != null:
return selectTab(_that.index);case _Create() when create != null:
return create(_that.name);case _Rename() when rename != null:
return rename(_that.id,_that.name);case _Delete() when delete != null:
return delete(_that.id);case _AddSymbol() when addSymbol != null:
return addSymbol(_that.symbol);case _RemoveSymbol() when removeSymbol != null:
return removeSymbol(_that.symbol);case _Reorder() when reorder != null:
return reorder(_that.oldIndex,_that.newIndex);case _:
  return null;

}
}

}

/// @nodoc


class _Started implements WatchlistEvent {
  const _Started();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Started);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'WatchlistEvent.started()';
}


}




/// @nodoc


class _SelectTab implements WatchlistEvent {
  const _SelectTab(this.index);
  

 final  int index;

/// Create a copy of WatchlistEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SelectTabCopyWith<_SelectTab> get copyWith => __$SelectTabCopyWithImpl<_SelectTab>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SelectTab&&(identical(other.index, index) || other.index == index));
}


@override
int get hashCode => Object.hash(runtimeType,index);

@override
String toString() {
  return 'WatchlistEvent.selectTab(index: $index)';
}


}

/// @nodoc
abstract mixin class _$SelectTabCopyWith<$Res> implements $WatchlistEventCopyWith<$Res> {
  factory _$SelectTabCopyWith(_SelectTab value, $Res Function(_SelectTab) _then) = __$SelectTabCopyWithImpl;
@useResult
$Res call({
 int index
});




}
/// @nodoc
class __$SelectTabCopyWithImpl<$Res>
    implements _$SelectTabCopyWith<$Res> {
  __$SelectTabCopyWithImpl(this._self, this._then);

  final _SelectTab _self;
  final $Res Function(_SelectTab) _then;

/// Create a copy of WatchlistEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? index = null,}) {
  return _then(_SelectTab(
null == index ? _self.index : index // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc


class _Create implements WatchlistEvent {
  const _Create(this.name);
  

 final  String name;

/// Create a copy of WatchlistEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CreateCopyWith<_Create> get copyWith => __$CreateCopyWithImpl<_Create>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Create&&(identical(other.name, name) || other.name == name));
}


@override
int get hashCode => Object.hash(runtimeType,name);

@override
String toString() {
  return 'WatchlistEvent.create(name: $name)';
}


}

/// @nodoc
abstract mixin class _$CreateCopyWith<$Res> implements $WatchlistEventCopyWith<$Res> {
  factory _$CreateCopyWith(_Create value, $Res Function(_Create) _then) = __$CreateCopyWithImpl;
@useResult
$Res call({
 String name
});




}
/// @nodoc
class __$CreateCopyWithImpl<$Res>
    implements _$CreateCopyWith<$Res> {
  __$CreateCopyWithImpl(this._self, this._then);

  final _Create _self;
  final $Res Function(_Create) _then;

/// Create a copy of WatchlistEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? name = null,}) {
  return _then(_Create(
null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _Rename implements WatchlistEvent {
  const _Rename({required this.id, required this.name});
  

 final  String id;
 final  String name;

/// Create a copy of WatchlistEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RenameCopyWith<_Rename> get copyWith => __$RenameCopyWithImpl<_Rename>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Rename&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name));
}


@override
int get hashCode => Object.hash(runtimeType,id,name);

@override
String toString() {
  return 'WatchlistEvent.rename(id: $id, name: $name)';
}


}

/// @nodoc
abstract mixin class _$RenameCopyWith<$Res> implements $WatchlistEventCopyWith<$Res> {
  factory _$RenameCopyWith(_Rename value, $Res Function(_Rename) _then) = __$RenameCopyWithImpl;
@useResult
$Res call({
 String id, String name
});




}
/// @nodoc
class __$RenameCopyWithImpl<$Res>
    implements _$RenameCopyWith<$Res> {
  __$RenameCopyWithImpl(this._self, this._then);

  final _Rename _self;
  final $Res Function(_Rename) _then;

/// Create a copy of WatchlistEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,}) {
  return _then(_Rename(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _Delete implements WatchlistEvent {
  const _Delete(this.id);
  

 final  String id;

/// Create a copy of WatchlistEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DeleteCopyWith<_Delete> get copyWith => __$DeleteCopyWithImpl<_Delete>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Delete&&(identical(other.id, id) || other.id == id));
}


@override
int get hashCode => Object.hash(runtimeType,id);

@override
String toString() {
  return 'WatchlistEvent.delete(id: $id)';
}


}

/// @nodoc
abstract mixin class _$DeleteCopyWith<$Res> implements $WatchlistEventCopyWith<$Res> {
  factory _$DeleteCopyWith(_Delete value, $Res Function(_Delete) _then) = __$DeleteCopyWithImpl;
@useResult
$Res call({
 String id
});




}
/// @nodoc
class __$DeleteCopyWithImpl<$Res>
    implements _$DeleteCopyWith<$Res> {
  __$DeleteCopyWithImpl(this._self, this._then);

  final _Delete _self;
  final $Res Function(_Delete) _then;

/// Create a copy of WatchlistEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? id = null,}) {
  return _then(_Delete(
null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _AddSymbol implements WatchlistEvent {
  const _AddSymbol(this.symbol);
  

 final  String symbol;

/// Create a copy of WatchlistEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AddSymbolCopyWith<_AddSymbol> get copyWith => __$AddSymbolCopyWithImpl<_AddSymbol>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AddSymbol&&(identical(other.symbol, symbol) || other.symbol == symbol));
}


@override
int get hashCode => Object.hash(runtimeType,symbol);

@override
String toString() {
  return 'WatchlistEvent.addSymbol(symbol: $symbol)';
}


}

/// @nodoc
abstract mixin class _$AddSymbolCopyWith<$Res> implements $WatchlistEventCopyWith<$Res> {
  factory _$AddSymbolCopyWith(_AddSymbol value, $Res Function(_AddSymbol) _then) = __$AddSymbolCopyWithImpl;
@useResult
$Res call({
 String symbol
});




}
/// @nodoc
class __$AddSymbolCopyWithImpl<$Res>
    implements _$AddSymbolCopyWith<$Res> {
  __$AddSymbolCopyWithImpl(this._self, this._then);

  final _AddSymbol _self;
  final $Res Function(_AddSymbol) _then;

/// Create a copy of WatchlistEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? symbol = null,}) {
  return _then(_AddSymbol(
null == symbol ? _self.symbol : symbol // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _RemoveSymbol implements WatchlistEvent {
  const _RemoveSymbol(this.symbol);
  

 final  String symbol;

/// Create a copy of WatchlistEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RemoveSymbolCopyWith<_RemoveSymbol> get copyWith => __$RemoveSymbolCopyWithImpl<_RemoveSymbol>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _RemoveSymbol&&(identical(other.symbol, symbol) || other.symbol == symbol));
}


@override
int get hashCode => Object.hash(runtimeType,symbol);

@override
String toString() {
  return 'WatchlistEvent.removeSymbol(symbol: $symbol)';
}


}

/// @nodoc
abstract mixin class _$RemoveSymbolCopyWith<$Res> implements $WatchlistEventCopyWith<$Res> {
  factory _$RemoveSymbolCopyWith(_RemoveSymbol value, $Res Function(_RemoveSymbol) _then) = __$RemoveSymbolCopyWithImpl;
@useResult
$Res call({
 String symbol
});




}
/// @nodoc
class __$RemoveSymbolCopyWithImpl<$Res>
    implements _$RemoveSymbolCopyWith<$Res> {
  __$RemoveSymbolCopyWithImpl(this._self, this._then);

  final _RemoveSymbol _self;
  final $Res Function(_RemoveSymbol) _then;

/// Create a copy of WatchlistEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? symbol = null,}) {
  return _then(_RemoveSymbol(
null == symbol ? _self.symbol : symbol // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _Reorder implements WatchlistEvent {
  const _Reorder({required this.oldIndex, required this.newIndex});
  

 final  int oldIndex;
 final  int newIndex;

/// Create a copy of WatchlistEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ReorderCopyWith<_Reorder> get copyWith => __$ReorderCopyWithImpl<_Reorder>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Reorder&&(identical(other.oldIndex, oldIndex) || other.oldIndex == oldIndex)&&(identical(other.newIndex, newIndex) || other.newIndex == newIndex));
}


@override
int get hashCode => Object.hash(runtimeType,oldIndex,newIndex);

@override
String toString() {
  return 'WatchlistEvent.reorder(oldIndex: $oldIndex, newIndex: $newIndex)';
}


}

/// @nodoc
abstract mixin class _$ReorderCopyWith<$Res> implements $WatchlistEventCopyWith<$Res> {
  factory _$ReorderCopyWith(_Reorder value, $Res Function(_Reorder) _then) = __$ReorderCopyWithImpl;
@useResult
$Res call({
 int oldIndex, int newIndex
});




}
/// @nodoc
class __$ReorderCopyWithImpl<$Res>
    implements _$ReorderCopyWith<$Res> {
  __$ReorderCopyWithImpl(this._self, this._then);

  final _Reorder _self;
  final $Res Function(_Reorder) _then;

/// Create a copy of WatchlistEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? oldIndex = null,Object? newIndex = null,}) {
  return _then(_Reorder(
oldIndex: null == oldIndex ? _self.oldIndex : oldIndex // ignore: cast_nullable_to_non_nullable
as int,newIndex: null == newIndex ? _self.newIndex : newIndex // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc
mixin _$WatchlistState {

 List<Watchlist> get lists; int get selectedIndex; bool get loaded;
/// Create a copy of WatchlistState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WatchlistStateCopyWith<WatchlistState> get copyWith => _$WatchlistStateCopyWithImpl<WatchlistState>(this as WatchlistState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WatchlistState&&const DeepCollectionEquality().equals(other.lists, lists)&&(identical(other.selectedIndex, selectedIndex) || other.selectedIndex == selectedIndex)&&(identical(other.loaded, loaded) || other.loaded == loaded));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(lists),selectedIndex,loaded);

@override
String toString() {
  return 'WatchlistState(lists: $lists, selectedIndex: $selectedIndex, loaded: $loaded)';
}


}

/// @nodoc
abstract mixin class $WatchlistStateCopyWith<$Res>  {
  factory $WatchlistStateCopyWith(WatchlistState value, $Res Function(WatchlistState) _then) = _$WatchlistStateCopyWithImpl;
@useResult
$Res call({
 List<Watchlist> lists, int selectedIndex, bool loaded
});




}
/// @nodoc
class _$WatchlistStateCopyWithImpl<$Res>
    implements $WatchlistStateCopyWith<$Res> {
  _$WatchlistStateCopyWithImpl(this._self, this._then);

  final WatchlistState _self;
  final $Res Function(WatchlistState) _then;

/// Create a copy of WatchlistState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? lists = null,Object? selectedIndex = null,Object? loaded = null,}) {
  return _then(_self.copyWith(
lists: null == lists ? _self.lists : lists // ignore: cast_nullable_to_non_nullable
as List<Watchlist>,selectedIndex: null == selectedIndex ? _self.selectedIndex : selectedIndex // ignore: cast_nullable_to_non_nullable
as int,loaded: null == loaded ? _self.loaded : loaded // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [WatchlistState].
extension WatchlistStatePatterns on WatchlistState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WatchlistState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WatchlistState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WatchlistState value)  $default,){
final _that = this;
switch (_that) {
case _WatchlistState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WatchlistState value)?  $default,){
final _that = this;
switch (_that) {
case _WatchlistState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<Watchlist> lists,  int selectedIndex,  bool loaded)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WatchlistState() when $default != null:
return $default(_that.lists,_that.selectedIndex,_that.loaded);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<Watchlist> lists,  int selectedIndex,  bool loaded)  $default,) {final _that = this;
switch (_that) {
case _WatchlistState():
return $default(_that.lists,_that.selectedIndex,_that.loaded);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<Watchlist> lists,  int selectedIndex,  bool loaded)?  $default,) {final _that = this;
switch (_that) {
case _WatchlistState() when $default != null:
return $default(_that.lists,_that.selectedIndex,_that.loaded);case _:
  return null;

}
}

}

/// @nodoc


class _WatchlistState extends WatchlistState {
  const _WatchlistState({final  List<Watchlist> lists = const [], this.selectedIndex = 0, this.loaded = false}): _lists = lists,super._();
  

 final  List<Watchlist> _lists;
@override@JsonKey() List<Watchlist> get lists {
  if (_lists is EqualUnmodifiableListView) return _lists;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_lists);
}

@override@JsonKey() final  int selectedIndex;
@override@JsonKey() final  bool loaded;

/// Create a copy of WatchlistState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WatchlistStateCopyWith<_WatchlistState> get copyWith => __$WatchlistStateCopyWithImpl<_WatchlistState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _WatchlistState&&const DeepCollectionEquality().equals(other._lists, _lists)&&(identical(other.selectedIndex, selectedIndex) || other.selectedIndex == selectedIndex)&&(identical(other.loaded, loaded) || other.loaded == loaded));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_lists),selectedIndex,loaded);

@override
String toString() {
  return 'WatchlistState(lists: $lists, selectedIndex: $selectedIndex, loaded: $loaded)';
}


}

/// @nodoc
abstract mixin class _$WatchlistStateCopyWith<$Res> implements $WatchlistStateCopyWith<$Res> {
  factory _$WatchlistStateCopyWith(_WatchlistState value, $Res Function(_WatchlistState) _then) = __$WatchlistStateCopyWithImpl;
@override @useResult
$Res call({
 List<Watchlist> lists, int selectedIndex, bool loaded
});




}
/// @nodoc
class __$WatchlistStateCopyWithImpl<$Res>
    implements _$WatchlistStateCopyWith<$Res> {
  __$WatchlistStateCopyWithImpl(this._self, this._then);

  final _WatchlistState _self;
  final $Res Function(_WatchlistState) _then;

/// Create a copy of WatchlistState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? lists = null,Object? selectedIndex = null,Object? loaded = null,}) {
  return _then(_WatchlistState(
lists: null == lists ? _self._lists : lists // ignore: cast_nullable_to_non_nullable
as List<Watchlist>,selectedIndex: null == selectedIndex ? _self.selectedIndex : selectedIndex // ignore: cast_nullable_to_non_nullable
as int,loaded: null == loaded ? _self.loaded : loaded // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
