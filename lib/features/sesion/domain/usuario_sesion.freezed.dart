// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'usuario_sesion.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$UsuarioSesion {

 String get uid; bool get esInvitado; String? get nombre; String? get correo;/// Cuentas vinculadas (vacío = solo invitado).
 List<ProveedorSesion> get proveedores;
/// Create a copy of UsuarioSesion
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UsuarioSesionCopyWith<UsuarioSesion> get copyWith => _$UsuarioSesionCopyWithImpl<UsuarioSesion>(this as UsuarioSesion, _$identity);

  /// Serializes this UsuarioSesion to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as UsuarioSesion;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UsuarioSesion&&(identical(other.uid, _this.uid) || other.uid == _this.uid)&&(identical(other.esInvitado, _this.esInvitado) || other.esInvitado == _this.esInvitado)&&(identical(other.nombre, _this.nombre) || other.nombre == _this.nombre)&&(identical(other.correo, _this.correo) || other.correo == _this.correo)&&const DeepCollectionEquality().equals(other.proveedores, _this.proveedores));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as UsuarioSesion;
  return Object.hash(runtimeType,_this.uid,_this.esInvitado,_this.nombre,_this.correo,const DeepCollectionEquality().hash(_this.proveedores));
}

@override
String toString() {
  final _this = this as UsuarioSesion;
  return 'UsuarioSesion(uid: ${_this.uid}, esInvitado: ${_this.esInvitado}, nombre: ${_this.nombre}, correo: ${_this.correo}, proveedores: ${_this.proveedores})';
}


}

/// @nodoc
abstract mixin class $UsuarioSesionCopyWith<$Res>  {
  factory $UsuarioSesionCopyWith(UsuarioSesion value, $Res Function(UsuarioSesion) _then) = _$UsuarioSesionCopyWithImpl;
@useResult
$Res call({
 String uid, bool esInvitado, String? nombre, String? correo, List<ProveedorSesion> proveedores
});




}
/// @nodoc
class _$UsuarioSesionCopyWithImpl<$Res>
    implements $UsuarioSesionCopyWith<$Res> {
  _$UsuarioSesionCopyWithImpl(this._self, this._then);

  final UsuarioSesion _self;
  final $Res Function(UsuarioSesion) _then;

/// Create a copy of UsuarioSesion
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? uid = null,Object? esInvitado = null,Object? nombre = freezed,Object? correo = freezed,Object? proveedores = null,}) {
  return _then(UsuarioSesion(
uid: null == uid ? _self.uid : uid // ignore: cast_nullable_to_non_nullable
as String,esInvitado: null == esInvitado ? _self.esInvitado : esInvitado // ignore: cast_nullable_to_non_nullable
as bool,nombre: freezed == nombre ? _self.nombre : nombre // ignore: cast_nullable_to_non_nullable
as String?,correo: freezed == correo ? _self.correo : correo // ignore: cast_nullable_to_non_nullable
as String?,proveedores: null == proveedores ? _self.proveedores : proveedores // ignore: cast_nullable_to_non_nullable
as List<ProveedorSesion>,
  ));
}

}


/// Adds pattern-matching-related methods to [UsuarioSesion].
extension UsuarioSesionPatterns on UsuarioSesion {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _UsuarioSesion value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _UsuarioSesion() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _UsuarioSesion value)  $default,){
final _that = this;
switch (_that) {
case _UsuarioSesion():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _UsuarioSesion value)?  $default,){
final _that = this;
switch (_that) {
case _UsuarioSesion() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String uid,  bool esInvitado,  String? nombre,  String? correo,  List<ProveedorSesion> proveedores)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _UsuarioSesion() when $default != null:
return $default(_that.uid,_that.esInvitado,_that.nombre,_that.correo,_that.proveedores);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String uid,  bool esInvitado,  String? nombre,  String? correo,  List<ProveedorSesion> proveedores)  $default,) {final _that = this;
switch (_that) {
case _UsuarioSesion():
return $default(_that.uid,_that.esInvitado,_that.nombre,_that.correo,_that.proveedores);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String uid,  bool esInvitado,  String? nombre,  String? correo,  List<ProveedorSesion> proveedores)?  $default,) {final _that = this;
switch (_that) {
case _UsuarioSesion() when $default != null:
return $default(_that.uid,_that.esInvitado,_that.nombre,_that.correo,_that.proveedores);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _UsuarioSesion implements UsuarioSesion {
  const _UsuarioSesion({required this.uid, required this.esInvitado, this.nombre, this.correo,  List<ProveedorSesion> proveedores = const <ProveedorSesion>[]}): _proveedores = proveedores;
  factory _UsuarioSesion.fromJson(Map<String, dynamic> json) => _$UsuarioSesionFromJson(json);

@override final  String uid;
@override final  bool esInvitado;
@override final  String? nombre;
@override final  String? correo;
/// Cuentas vinculadas (vacío = solo invitado).
 final  List<ProveedorSesion> _proveedores;
/// Cuentas vinculadas (vacío = solo invitado).
@override@JsonKey() List<ProveedorSesion> get proveedores {
  if (_proveedores is EqualUnmodifiableListView) return _proveedores;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_proveedores);
}


/// Create a copy of UsuarioSesion
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UsuarioSesionCopyWith<_UsuarioSesion> get copyWith => __$UsuarioSesionCopyWithImpl<_UsuarioSesion>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$UsuarioSesionToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _UsuarioSesion&&(identical(other.uid, uid) || other.uid == uid)&&(identical(other.esInvitado, esInvitado) || other.esInvitado == esInvitado)&&(identical(other.nombre, nombre) || other.nombre == nombre)&&(identical(other.correo, correo) || other.correo == correo)&&const DeepCollectionEquality().equals(other.proveedores, _proveedores));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,uid,esInvitado,nombre,correo,const DeepCollectionEquality().hash(_proveedores));
}

@override
String toString() {
    return 'UsuarioSesion(uid: $uid, esInvitado: $esInvitado, nombre: $nombre, correo: $correo, proveedores: $proveedores)';
}


}

/// @nodoc
abstract mixin class _$UsuarioSesionCopyWith<$Res> implements $UsuarioSesionCopyWith<$Res> {
  factory _$UsuarioSesionCopyWith(_UsuarioSesion value, $Res Function(_UsuarioSesion) _then) = __$UsuarioSesionCopyWithImpl;
@override @useResult
$Res call({
 String uid, bool esInvitado, String? nombre, String? correo, List<ProveedorSesion> proveedores
});




}
/// @nodoc
class __$UsuarioSesionCopyWithImpl<$Res>
    implements _$UsuarioSesionCopyWith<$Res> {
  __$UsuarioSesionCopyWithImpl(this._self, this._then);

  final _UsuarioSesion _self;
  final $Res Function(_UsuarioSesion) _then;

/// Create a copy of UsuarioSesion
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? uid = null,Object? esInvitado = null,Object? nombre = freezed,Object? correo = freezed,Object? proveedores = null,}) {
  return _then(_UsuarioSesion(
uid: null == uid ? _self.uid : uid // ignore: cast_nullable_to_non_nullable
as String,esInvitado: null == esInvitado ? _self.esInvitado : esInvitado // ignore: cast_nullable_to_non_nullable
as bool,nombre: freezed == nombre ? _self.nombre : nombre // ignore: cast_nullable_to_non_nullable
as String?,correo: freezed == correo ? _self.correo : correo // ignore: cast_nullable_to_non_nullable
as String?,proveedores: null == proveedores ? _self._proveedores : proveedores // ignore: cast_nullable_to_non_nullable
as List<ProveedorSesion>,
  ));
}


}

// dart format on
