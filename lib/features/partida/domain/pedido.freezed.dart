// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'pedido.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$Pedido {

/// De arriba hacia abajo, como se ve la hamburguesa: empieza en
/// `panArriba` y termina en `panAbajo`.
 List<Ingrediente> get capas; List<Ingrediente> get extras;
/// Create a copy of Pedido
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PedidoCopyWith<Pedido> get copyWith => _$PedidoCopyWithImpl<Pedido>(this as Pedido, _$identity);

  /// Serializes this Pedido to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as Pedido;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Pedido&&const DeepCollectionEquality().equals(other.capas, _this.capas)&&const DeepCollectionEquality().equals(other.extras, _this.extras));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as Pedido;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.capas),const DeepCollectionEquality().hash(_this.extras));
}

@override
String toString() {
  final _this = this as Pedido;
  return 'Pedido(capas: ${_this.capas}, extras: ${_this.extras})';
}


}

/// @nodoc
abstract mixin class $PedidoCopyWith<$Res>  {
  factory $PedidoCopyWith(Pedido value, $Res Function(Pedido) _then) = _$PedidoCopyWithImpl;
@useResult
$Res call({
 List<Ingrediente> capas, List<Ingrediente> extras
});




}
/// @nodoc
class _$PedidoCopyWithImpl<$Res>
    implements $PedidoCopyWith<$Res> {
  _$PedidoCopyWithImpl(this._self, this._then);

  final Pedido _self;
  final $Res Function(Pedido) _then;

/// Create a copy of Pedido
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? capas = null,Object? extras = null,}) {
  return _then(Pedido(
capas: null == capas ? _self.capas : capas // ignore: cast_nullable_to_non_nullable
as List<Ingrediente>,extras: null == extras ? _self.extras : extras // ignore: cast_nullable_to_non_nullable
as List<Ingrediente>,
  ));
}

}


/// Adds pattern-matching-related methods to [Pedido].
extension PedidoPatterns on Pedido {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Pedido value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Pedido() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Pedido value)  $default,){
final _that = this;
switch (_that) {
case _Pedido():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Pedido value)?  $default,){
final _that = this;
switch (_that) {
case _Pedido() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<Ingrediente> capas,  List<Ingrediente> extras)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Pedido() when $default != null:
return $default(_that.capas,_that.extras);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<Ingrediente> capas,  List<Ingrediente> extras)  $default,) {final _that = this;
switch (_that) {
case _Pedido():
return $default(_that.capas,_that.extras);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<Ingrediente> capas,  List<Ingrediente> extras)?  $default,) {final _that = this;
switch (_that) {
case _Pedido() when $default != null:
return $default(_that.capas,_that.extras);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Pedido extends Pedido {
  const _Pedido({required  List<Ingrediente> capas,  List<Ingrediente> extras = const <Ingrediente>[]}): _capas = capas,_extras = extras,super._();
  factory _Pedido.fromJson(Map<String, dynamic> json) => _$PedidoFromJson(json);

/// De arriba hacia abajo, como se ve la hamburguesa: empieza en
/// `panArriba` y termina en `panAbajo`.
 final  List<Ingrediente> _capas;
/// De arriba hacia abajo, como se ve la hamburguesa: empieza en
/// `panArriba` y termina en `panAbajo`.
@override List<Ingrediente> get capas {
  if (_capas is EqualUnmodifiableListView) return _capas;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_capas);
}

 final  List<Ingrediente> _extras;
@override@JsonKey() List<Ingrediente> get extras {
  if (_extras is EqualUnmodifiableListView) return _extras;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_extras);
}


/// Create a copy of Pedido
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PedidoCopyWith<_Pedido> get copyWith => __$PedidoCopyWithImpl<_Pedido>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PedidoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Pedido&&const DeepCollectionEquality().equals(other.capas, _capas)&&const DeepCollectionEquality().equals(other.extras, _extras));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_capas),const DeepCollectionEquality().hash(_extras));
}

@override
String toString() {
    return 'Pedido(capas: $capas, extras: $extras)';
}


}

/// @nodoc
abstract mixin class _$PedidoCopyWith<$Res> implements $PedidoCopyWith<$Res> {
  factory _$PedidoCopyWith(_Pedido value, $Res Function(_Pedido) _then) = __$PedidoCopyWithImpl;
@override @useResult
$Res call({
 List<Ingrediente> capas, List<Ingrediente> extras
});




}
/// @nodoc
class __$PedidoCopyWithImpl<$Res>
    implements _$PedidoCopyWith<$Res> {
  __$PedidoCopyWithImpl(this._self, this._then);

  final _Pedido _self;
  final $Res Function(_Pedido) _then;

/// Create a copy of Pedido
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? capas = null,Object? extras = null,}) {
  return _then(_Pedido(
capas: null == capas ? _self._capas : capas // ignore: cast_nullable_to_non_nullable
as List<Ingrediente>,extras: null == extras ? _self._extras : extras // ignore: cast_nullable_to_non_nullable
as List<Ingrediente>,
  ));
}


}


/// @nodoc
mixin _$Plato {

/// De arriba hacia abajo, igual que [Pedido.capas].
 List<Ingrediente> get capas; List<Ingrediente> get extras;
/// Create a copy of Plato
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PlatoCopyWith<Plato> get copyWith => _$PlatoCopyWithImpl<Plato>(this as Plato, _$identity);

  /// Serializes this Plato to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as Plato;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Plato&&const DeepCollectionEquality().equals(other.capas, _this.capas)&&const DeepCollectionEquality().equals(other.extras, _this.extras));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as Plato;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.capas),const DeepCollectionEquality().hash(_this.extras));
}

@override
String toString() {
  final _this = this as Plato;
  return 'Plato(capas: ${_this.capas}, extras: ${_this.extras})';
}


}

/// @nodoc
abstract mixin class $PlatoCopyWith<$Res>  {
  factory $PlatoCopyWith(Plato value, $Res Function(Plato) _then) = _$PlatoCopyWithImpl;
@useResult
$Res call({
 List<Ingrediente> capas, List<Ingrediente> extras
});




}
/// @nodoc
class _$PlatoCopyWithImpl<$Res>
    implements $PlatoCopyWith<$Res> {
  _$PlatoCopyWithImpl(this._self, this._then);

  final Plato _self;
  final $Res Function(Plato) _then;

/// Create a copy of Plato
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? capas = null,Object? extras = null,}) {
  return _then(Plato(
capas: null == capas ? _self.capas : capas // ignore: cast_nullable_to_non_nullable
as List<Ingrediente>,extras: null == extras ? _self.extras : extras // ignore: cast_nullable_to_non_nullable
as List<Ingrediente>,
  ));
}

}


/// Adds pattern-matching-related methods to [Plato].
extension PlatoPatterns on Plato {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Plato value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Plato() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Plato value)  $default,){
final _that = this;
switch (_that) {
case _Plato():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Plato value)?  $default,){
final _that = this;
switch (_that) {
case _Plato() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<Ingrediente> capas,  List<Ingrediente> extras)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Plato() when $default != null:
return $default(_that.capas,_that.extras);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<Ingrediente> capas,  List<Ingrediente> extras)  $default,) {final _that = this;
switch (_that) {
case _Plato():
return $default(_that.capas,_that.extras);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<Ingrediente> capas,  List<Ingrediente> extras)?  $default,) {final _that = this;
switch (_that) {
case _Plato() when $default != null:
return $default(_that.capas,_that.extras);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Plato extends Plato {
  const _Plato({ List<Ingrediente> capas = const <Ingrediente>[],  List<Ingrediente> extras = const <Ingrediente>[]}): _capas = capas,_extras = extras,super._();
  factory _Plato.fromJson(Map<String, dynamic> json) => _$PlatoFromJson(json);

/// De arriba hacia abajo, igual que [Pedido.capas].
 final  List<Ingrediente> _capas;
/// De arriba hacia abajo, igual que [Pedido.capas].
@override@JsonKey() List<Ingrediente> get capas {
  if (_capas is EqualUnmodifiableListView) return _capas;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_capas);
}

 final  List<Ingrediente> _extras;
@override@JsonKey() List<Ingrediente> get extras {
  if (_extras is EqualUnmodifiableListView) return _extras;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_extras);
}


/// Create a copy of Plato
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PlatoCopyWith<_Plato> get copyWith => __$PlatoCopyWithImpl<_Plato>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PlatoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Plato&&const DeepCollectionEquality().equals(other.capas, _capas)&&const DeepCollectionEquality().equals(other.extras, _extras));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_capas),const DeepCollectionEquality().hash(_extras));
}

@override
String toString() {
    return 'Plato(capas: $capas, extras: $extras)';
}


}

/// @nodoc
abstract mixin class _$PlatoCopyWith<$Res> implements $PlatoCopyWith<$Res> {
  factory _$PlatoCopyWith(_Plato value, $Res Function(_Plato) _then) = __$PlatoCopyWithImpl;
@override @useResult
$Res call({
 List<Ingrediente> capas, List<Ingrediente> extras
});




}
/// @nodoc
class __$PlatoCopyWithImpl<$Res>
    implements _$PlatoCopyWith<$Res> {
  __$PlatoCopyWithImpl(this._self, this._then);

  final _Plato _self;
  final $Res Function(_Plato) _then;

/// Create a copy of Plato
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? capas = null,Object? extras = null,}) {
  return _then(_Plato(
capas: null == capas ? _self._capas : capas // ignore: cast_nullable_to_non_nullable
as List<Ingrediente>,extras: null == extras ? _self._extras : extras // ignore: cast_nullable_to_non_nullable
as List<Ingrediente>,
  ));
}


}

// dart format on
