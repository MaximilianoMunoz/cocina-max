// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'apariencia_truck.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$AparienciaTruck {

/// Nombre en el letrero (vacío = "Mi truck").
 String get nombre; String get pintura; String get toldo;/// Letrero del techo: hamburguesa, hotDog o taco.
 String get mascota;/// Estilo de la cocina: talavera, cantina o neon.
 String get estilo;/// Adorno puesto en cada lugar (pared, barra, techo).
 Map<String, String> get adornos;
/// Create a copy of AparienciaTruck
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AparienciaTruckCopyWith<AparienciaTruck> get copyWith => _$AparienciaTruckCopyWithImpl<AparienciaTruck>(this as AparienciaTruck, _$identity);

  /// Serializes this AparienciaTruck to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AparienciaTruck;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AparienciaTruck&&(identical(other.nombre, _this.nombre) || other.nombre == _this.nombre)&&(identical(other.pintura, _this.pintura) || other.pintura == _this.pintura)&&(identical(other.toldo, _this.toldo) || other.toldo == _this.toldo)&&(identical(other.mascota, _this.mascota) || other.mascota == _this.mascota)&&(identical(other.estilo, _this.estilo) || other.estilo == _this.estilo)&&const DeepCollectionEquality().equals(other.adornos, _this.adornos));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AparienciaTruck;
  return Object.hash(runtimeType,_this.nombre,_this.pintura,_this.toldo,_this.mascota,_this.estilo,const DeepCollectionEquality().hash(_this.adornos));
}

@override
String toString() {
  final _this = this as AparienciaTruck;
  return 'AparienciaTruck(nombre: ${_this.nombre}, pintura: ${_this.pintura}, toldo: ${_this.toldo}, mascota: ${_this.mascota}, estilo: ${_this.estilo}, adornos: ${_this.adornos})';
}


}

/// @nodoc
abstract mixin class $AparienciaTruckCopyWith<$Res>  {
  factory $AparienciaTruckCopyWith(AparienciaTruck value, $Res Function(AparienciaTruck) _then) = _$AparienciaTruckCopyWithImpl;
@useResult
$Res call({
 String nombre, String pintura, String toldo, String mascota, String estilo, Map<String, String> adornos
});




}
/// @nodoc
class _$AparienciaTruckCopyWithImpl<$Res>
    implements $AparienciaTruckCopyWith<$Res> {
  _$AparienciaTruckCopyWithImpl(this._self, this._then);

  final AparienciaTruck _self;
  final $Res Function(AparienciaTruck) _then;

/// Create a copy of AparienciaTruck
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? nombre = null,Object? pintura = null,Object? toldo = null,Object? mascota = null,Object? estilo = null,Object? adornos = null,}) {
  return _then(AparienciaTruck(
nombre: null == nombre ? _self.nombre : nombre // ignore: cast_nullable_to_non_nullable
as String,pintura: null == pintura ? _self.pintura : pintura // ignore: cast_nullable_to_non_nullable
as String,toldo: null == toldo ? _self.toldo : toldo // ignore: cast_nullable_to_non_nullable
as String,mascota: null == mascota ? _self.mascota : mascota // ignore: cast_nullable_to_non_nullable
as String,estilo: null == estilo ? _self.estilo : estilo // ignore: cast_nullable_to_non_nullable
as String,adornos: null == adornos ? _self.adornos : adornos // ignore: cast_nullable_to_non_nullable
as Map<String, String>,
  ));
}

}


/// Adds pattern-matching-related methods to [AparienciaTruck].
extension AparienciaTruckPatterns on AparienciaTruck {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AparienciaTruck value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AparienciaTruck() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AparienciaTruck value)  $default,){
final _that = this;
switch (_that) {
case _AparienciaTruck():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AparienciaTruck value)?  $default,){
final _that = this;
switch (_that) {
case _AparienciaTruck() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String nombre,  String pintura,  String toldo,  String mascota,  String estilo,  Map<String, String> adornos)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AparienciaTruck() when $default != null:
return $default(_that.nombre,_that.pintura,_that.toldo,_that.mascota,_that.estilo,_that.adornos);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String nombre,  String pintura,  String toldo,  String mascota,  String estilo,  Map<String, String> adornos)  $default,) {final _that = this;
switch (_that) {
case _AparienciaTruck():
return $default(_that.nombre,_that.pintura,_that.toldo,_that.mascota,_that.estilo,_that.adornos);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String nombre,  String pintura,  String toldo,  String mascota,  String estilo,  Map<String, String> adornos)?  $default,) {final _that = this;
switch (_that) {
case _AparienciaTruck() when $default != null:
return $default(_that.nombre,_that.pintura,_that.toldo,_that.mascota,_that.estilo,_that.adornos);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AparienciaTruck implements AparienciaTruck {
  const _AparienciaTruck({this.nombre = '', this.pintura = 'jitomate', this.toldo = 'rojo', this.mascota = 'hamburguesa', this.estilo = 'talavera',  Map<String, String> adornos = const <String, String>{}}): _adornos = adornos;
  factory _AparienciaTruck.fromJson(Map<String, dynamic> json) => _$AparienciaTruckFromJson(json);

/// Nombre en el letrero (vacío = "Mi truck").
@override@JsonKey() final  String nombre;
@override@JsonKey() final  String pintura;
@override@JsonKey() final  String toldo;
/// Letrero del techo: hamburguesa, hotDog o taco.
@override@JsonKey() final  String mascota;
/// Estilo de la cocina: talavera, cantina o neon.
@override@JsonKey() final  String estilo;
/// Adorno puesto en cada lugar (pared, barra, techo).
 final  Map<String, String> _adornos;
/// Adorno puesto en cada lugar (pared, barra, techo).
@override@JsonKey() Map<String, String> get adornos {
  if (_adornos is EqualUnmodifiableMapView) return _adornos;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_adornos);
}


/// Create a copy of AparienciaTruck
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AparienciaTruckCopyWith<_AparienciaTruck> get copyWith => __$AparienciaTruckCopyWithImpl<_AparienciaTruck>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AparienciaTruckToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AparienciaTruck&&(identical(other.nombre, nombre) || other.nombre == nombre)&&(identical(other.pintura, pintura) || other.pintura == pintura)&&(identical(other.toldo, toldo) || other.toldo == toldo)&&(identical(other.mascota, mascota) || other.mascota == mascota)&&(identical(other.estilo, estilo) || other.estilo == estilo)&&const DeepCollectionEquality().equals(other.adornos, _adornos));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,nombre,pintura,toldo,mascota,estilo,const DeepCollectionEquality().hash(_adornos));
}

@override
String toString() {
    return 'AparienciaTruck(nombre: $nombre, pintura: $pintura, toldo: $toldo, mascota: $mascota, estilo: $estilo, adornos: $adornos)';
}


}

/// @nodoc
abstract mixin class _$AparienciaTruckCopyWith<$Res> implements $AparienciaTruckCopyWith<$Res> {
  factory _$AparienciaTruckCopyWith(_AparienciaTruck value, $Res Function(_AparienciaTruck) _then) = __$AparienciaTruckCopyWithImpl;
@override @useResult
$Res call({
 String nombre, String pintura, String toldo, String mascota, String estilo, Map<String, String> adornos
});




}
/// @nodoc
class __$AparienciaTruckCopyWithImpl<$Res>
    implements _$AparienciaTruckCopyWith<$Res> {
  __$AparienciaTruckCopyWithImpl(this._self, this._then);

  final _AparienciaTruck _self;
  final $Res Function(_AparienciaTruck) _then;

/// Create a copy of AparienciaTruck
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? nombre = null,Object? pintura = null,Object? toldo = null,Object? mascota = null,Object? estilo = null,Object? adornos = null,}) {
  return _then(_AparienciaTruck(
nombre: null == nombre ? _self.nombre : nombre // ignore: cast_nullable_to_non_nullable
as String,pintura: null == pintura ? _self.pintura : pintura // ignore: cast_nullable_to_non_nullable
as String,toldo: null == toldo ? _self.toldo : toldo // ignore: cast_nullable_to_non_nullable
as String,mascota: null == mascota ? _self.mascota : mascota // ignore: cast_nullable_to_non_nullable
as String,estilo: null == estilo ? _self.estilo : estilo // ignore: cast_nullable_to_non_nullable
as String,adornos: null == adornos ? _self._adornos : adornos // ignore: cast_nullable_to_non_nullable
as Map<String, String>,
  ));
}


}

// dart format on
