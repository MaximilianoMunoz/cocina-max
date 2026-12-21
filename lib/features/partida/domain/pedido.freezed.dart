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

/// Hamburguesas: de arriba hacia abajo, como se ve, de `panArriba` a
/// `panAbajo`. Hot dogs y tacos: solo lo que va en el plato.
 List<Ingrediente> get capas; List<Ingrediente> get extras; Menu get menu;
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
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Pedido&&const DeepCollectionEquality().equals(other.capas, _this.capas)&&const DeepCollectionEquality().equals(other.extras, _this.extras)&&(identical(other.menu, _this.menu) || other.menu == _this.menu));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as Pedido;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.capas),const DeepCollectionEquality().hash(_this.extras),_this.menu);
}

@override
String toString() {
  final _this = this as Pedido;
  return 'Pedido(capas: ${_this.capas}, extras: ${_this.extras}, menu: ${_this.menu})';
}


}

/// @nodoc
abstract mixin class $PedidoCopyWith<$Res>  {
  factory $PedidoCopyWith(Pedido value, $Res Function(Pedido) _then) = _$PedidoCopyWithImpl;
@useResult
$Res call({
 List<Ingrediente> capas, List<Ingrediente> extras, Menu menu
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
@pragma('vm:prefer-inline') @override $Res call({Object? capas = null,Object? extras = null,Object? menu = null,}) {
  return _then(Pedido(
capas: null == capas ? _self.capas : capas // ignore: cast_nullable_to_non_nullable
as List<Ingrediente>,extras: null == extras ? _self.extras : extras // ignore: cast_nullable_to_non_nullable
as List<Ingrediente>,menu: null == menu ? _self.menu : menu // ignore: cast_nullable_to_non_nullable
as Menu,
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<Ingrediente> capas,  List<Ingrediente> extras,  Menu menu)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Pedido() when $default != null:
return $default(_that.capas,_that.extras,_that.menu);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<Ingrediente> capas,  List<Ingrediente> extras,  Menu menu)  $default,) {final _that = this;
switch (_that) {
case _Pedido():
return $default(_that.capas,_that.extras,_that.menu);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<Ingrediente> capas,  List<Ingrediente> extras,  Menu menu)?  $default,) {final _that = this;
switch (_that) {
case _Pedido() when $default != null:
return $default(_that.capas,_that.extras,_that.menu);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Pedido extends Pedido {
  const _Pedido({required  List<Ingrediente> capas,  List<Ingrediente> extras = const <Ingrediente>[], this.menu = Menu.hamburguesas}): _capas = capas,_extras = extras,super._();
  factory _Pedido.fromJson(Map<String, dynamic> json) => _$PedidoFromJson(json);

/// Hamburguesas: de arriba hacia abajo, como se ve, de `panArriba` a
/// `panAbajo`. Hot dogs y tacos: solo lo que va en el plato.
 final  List<Ingrediente> _capas;
/// Hamburguesas: de arriba hacia abajo, como se ve, de `panArriba` a
/// `panAbajo`. Hot dogs y tacos: solo lo que va en el plato.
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

@override@JsonKey() final  Menu menu;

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
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Pedido&&const DeepCollectionEquality().equals(other.capas, _capas)&&const DeepCollectionEquality().equals(other.extras, _extras)&&(identical(other.menu, menu) || other.menu == menu));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_capas),const DeepCollectionEquality().hash(_extras),menu);
}

@override
String toString() {
    return 'Pedido(capas: $capas, extras: $extras, menu: $menu)';
}


}

/// @nodoc
abstract mixin class _$PedidoCopyWith<$Res> implements $PedidoCopyWith<$Res> {
  factory _$PedidoCopyWith(_Pedido value, $Res Function(_Pedido) _then) = __$PedidoCopyWithImpl;
@override @useResult
$Res call({
 List<Ingrediente> capas, List<Ingrediente> extras, Menu menu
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
@override @pragma('vm:prefer-inline') $Res call({Object? capas = null,Object? extras = null,Object? menu = null,}) {
  return _then(_Pedido(
capas: null == capas ? _self._capas : capas // ignore: cast_nullable_to_non_nullable
as List<Ingrediente>,extras: null == extras ? _self._extras : extras // ignore: cast_nullable_to_non_nullable
as List<Ingrediente>,menu: null == menu ? _self.menu : menu // ignore: cast_nullable_to_non_nullable
as Menu,
  ));
}


}


/// @nodoc
mixin _$Plato {

/// Lo que va encima del pan de abajo (que siempre está), de abajo hacia
/// arriba en el orden en que se puso.
 List<Ingrediente> get relleno;/// Lleva algo que se sacó de la plancha en su punto: al entregarlo
/// prende más picos de la piñata.
 bool get enSuPunto;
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
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Plato&&const DeepCollectionEquality().equals(other.relleno, _this.relleno)&&(identical(other.enSuPunto, _this.enSuPunto) || other.enSuPunto == _this.enSuPunto));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as Plato;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.relleno),_this.enSuPunto);
}

@override
String toString() {
  final _this = this as Plato;
  return 'Plato(relleno: ${_this.relleno}, enSuPunto: ${_this.enSuPunto})';
}


}

/// @nodoc
abstract mixin class $PlatoCopyWith<$Res>  {
  factory $PlatoCopyWith(Plato value, $Res Function(Plato) _then) = _$PlatoCopyWithImpl;
@useResult
$Res call({
 List<Ingrediente> relleno, bool enSuPunto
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
@pragma('vm:prefer-inline') @override $Res call({Object? relleno = null,Object? enSuPunto = null,}) {
  return _then(Plato(
relleno: null == relleno ? _self.relleno : relleno // ignore: cast_nullable_to_non_nullable
as List<Ingrediente>,enSuPunto: null == enSuPunto ? _self.enSuPunto : enSuPunto // ignore: cast_nullable_to_non_nullable
as bool,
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<Ingrediente> relleno,  bool enSuPunto)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Plato() when $default != null:
return $default(_that.relleno,_that.enSuPunto);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<Ingrediente> relleno,  bool enSuPunto)  $default,) {final _that = this;
switch (_that) {
case _Plato():
return $default(_that.relleno,_that.enSuPunto);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<Ingrediente> relleno,  bool enSuPunto)?  $default,) {final _that = this;
switch (_that) {
case _Plato() when $default != null:
return $default(_that.relleno,_that.enSuPunto);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Plato extends Plato {
  const _Plato({ List<Ingrediente> relleno = const <Ingrediente>[], this.enSuPunto = false}): _relleno = relleno,super._();
  factory _Plato.fromJson(Map<String, dynamic> json) => _$PlatoFromJson(json);

/// Lo que va encima del pan de abajo (que siempre está), de abajo hacia
/// arriba en el orden en que se puso.
 final  List<Ingrediente> _relleno;
/// Lo que va encima del pan de abajo (que siempre está), de abajo hacia
/// arriba en el orden en que se puso.
@override@JsonKey() List<Ingrediente> get relleno {
  if (_relleno is EqualUnmodifiableListView) return _relleno;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_relleno);
}

/// Lleva algo que se sacó de la plancha en su punto: al entregarlo
/// prende más picos de la piñata.
@override@JsonKey() final  bool enSuPunto;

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
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Plato&&const DeepCollectionEquality().equals(other.relleno, _relleno)&&(identical(other.enSuPunto, enSuPunto) || other.enSuPunto == enSuPunto));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_relleno),enSuPunto);
}

@override
String toString() {
    return 'Plato(relleno: $relleno, enSuPunto: $enSuPunto)';
}


}

/// @nodoc
abstract mixin class _$PlatoCopyWith<$Res> implements $PlatoCopyWith<$Res> {
  factory _$PlatoCopyWith(_Plato value, $Res Function(_Plato) _then) = __$PlatoCopyWithImpl;
@override @useResult
$Res call({
 List<Ingrediente> relleno, bool enSuPunto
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
@override @pragma('vm:prefer-inline') $Res call({Object? relleno = null,Object? enSuPunto = null,}) {
  return _then(_Plato(
relleno: null == relleno ? _self._relleno : relleno // ignore: cast_nullable_to_non_nullable
as List<Ingrediente>,enSuPunto: null == enSuPunto ? _self.enSuPunto : enSuPunto // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
