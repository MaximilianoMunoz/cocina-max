// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'config_partida.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ConfigPartida {

 Nivel get nivel; Modificadores get modificadores; Map<PowerUp, int> get powerUps;
/// Create a copy of ConfigPartida
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ConfigPartidaCopyWith<ConfigPartida> get copyWith => _$ConfigPartidaCopyWithImpl<ConfigPartida>(this as ConfigPartida, _$identity);

  /// Serializes this ConfigPartida to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ConfigPartida;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ConfigPartida&&(identical(other.nivel, _this.nivel) || other.nivel == _this.nivel)&&(identical(other.modificadores, _this.modificadores) || other.modificadores == _this.modificadores)&&const DeepCollectionEquality().equals(other.powerUps, _this.powerUps));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ConfigPartida;
  return Object.hash(runtimeType,_this.nivel,_this.modificadores,const DeepCollectionEquality().hash(_this.powerUps));
}

@override
String toString() {
  final _this = this as ConfigPartida;
  return 'ConfigPartida(nivel: ${_this.nivel}, modificadores: ${_this.modificadores}, powerUps: ${_this.powerUps})';
}


}

/// @nodoc
abstract mixin class $ConfigPartidaCopyWith<$Res>  {
  factory $ConfigPartidaCopyWith(ConfigPartida value, $Res Function(ConfigPartida) _then) = _$ConfigPartidaCopyWithImpl;
@useResult
$Res call({
 Nivel nivel, Modificadores modificadores, Map<PowerUp, int> powerUps
});


$NivelCopyWith<$Res> get nivel;$ModificadoresCopyWith<$Res> get modificadores;

}
/// @nodoc
class _$ConfigPartidaCopyWithImpl<$Res>
    implements $ConfigPartidaCopyWith<$Res> {
  _$ConfigPartidaCopyWithImpl(this._self, this._then);

  final ConfigPartida _self;
  final $Res Function(ConfigPartida) _then;

/// Create a copy of ConfigPartida
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? nivel = null,Object? modificadores = null,Object? powerUps = null,}) {
  return _then(ConfigPartida(
nivel: null == nivel ? _self.nivel : nivel // ignore: cast_nullable_to_non_nullable
as Nivel,modificadores: null == modificadores ? _self.modificadores : modificadores // ignore: cast_nullable_to_non_nullable
as Modificadores,powerUps: null == powerUps ? _self.powerUps : powerUps // ignore: cast_nullable_to_non_nullable
as Map<PowerUp, int>,
  ));
}
/// Create a copy of ConfigPartida
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$NivelCopyWith<$Res> get nivel {
  
  return $NivelCopyWith<$Res>(_self.nivel, (value) {
    return _then(_self.copyWith(nivel: value));
  });
}/// Create a copy of ConfigPartida
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ModificadoresCopyWith<$Res> get modificadores {
  
  return $ModificadoresCopyWith<$Res>(_self.modificadores, (value) {
    return _then(_self.copyWith(modificadores: value));
  });
}
}


/// Adds pattern-matching-related methods to [ConfigPartida].
extension ConfigPartidaPatterns on ConfigPartida {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ConfigPartida value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ConfigPartida() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ConfigPartida value)  $default,){
final _that = this;
switch (_that) {
case _ConfigPartida():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ConfigPartida value)?  $default,){
final _that = this;
switch (_that) {
case _ConfigPartida() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( Nivel nivel,  Modificadores modificadores,  Map<PowerUp, int> powerUps)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ConfigPartida() when $default != null:
return $default(_that.nivel,_that.modificadores,_that.powerUps);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( Nivel nivel,  Modificadores modificadores,  Map<PowerUp, int> powerUps)  $default,) {final _that = this;
switch (_that) {
case _ConfigPartida():
return $default(_that.nivel,_that.modificadores,_that.powerUps);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( Nivel nivel,  Modificadores modificadores,  Map<PowerUp, int> powerUps)?  $default,) {final _that = this;
switch (_that) {
case _ConfigPartida() when $default != null:
return $default(_that.nivel,_that.modificadores,_that.powerUps);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ConfigPartida implements ConfigPartida {
  const _ConfigPartida({required this.nivel, this.modificadores = const Modificadores(),  Map<PowerUp, int> powerUps = const <PowerUp, int>{}}): _powerUps = powerUps;
  factory _ConfigPartida.fromJson(Map<String, dynamic> json) => _$ConfigPartidaFromJson(json);

@override final  Nivel nivel;
@override@JsonKey() final  Modificadores modificadores;
 final  Map<PowerUp, int> _powerUps;
@override@JsonKey() Map<PowerUp, int> get powerUps {
  if (_powerUps is EqualUnmodifiableMapView) return _powerUps;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_powerUps);
}


/// Create a copy of ConfigPartida
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ConfigPartidaCopyWith<_ConfigPartida> get copyWith => __$ConfigPartidaCopyWithImpl<_ConfigPartida>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ConfigPartidaToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ConfigPartida&&(identical(other.nivel, nivel) || other.nivel == nivel)&&(identical(other.modificadores, modificadores) || other.modificadores == modificadores)&&const DeepCollectionEquality().equals(other.powerUps, _powerUps));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,nivel,modificadores,const DeepCollectionEquality().hash(_powerUps));
}

@override
String toString() {
    return 'ConfigPartida(nivel: $nivel, modificadores: $modificadores, powerUps: $powerUps)';
}


}

/// @nodoc
abstract mixin class _$ConfigPartidaCopyWith<$Res> implements $ConfigPartidaCopyWith<$Res> {
  factory _$ConfigPartidaCopyWith(_ConfigPartida value, $Res Function(_ConfigPartida) _then) = __$ConfigPartidaCopyWithImpl;
@override @useResult
$Res call({
 Nivel nivel, Modificadores modificadores, Map<PowerUp, int> powerUps
});


@override $NivelCopyWith<$Res> get nivel;@override $ModificadoresCopyWith<$Res> get modificadores;

}
/// @nodoc
class __$ConfigPartidaCopyWithImpl<$Res>
    implements _$ConfigPartidaCopyWith<$Res> {
  __$ConfigPartidaCopyWithImpl(this._self, this._then);

  final _ConfigPartida _self;
  final $Res Function(_ConfigPartida) _then;

/// Create a copy of ConfigPartida
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? nivel = null,Object? modificadores = null,Object? powerUps = null,}) {
  return _then(_ConfigPartida(
nivel: null == nivel ? _self.nivel : nivel // ignore: cast_nullable_to_non_nullable
as Nivel,modificadores: null == modificadores ? _self.modificadores : modificadores // ignore: cast_nullable_to_non_nullable
as Modificadores,powerUps: null == powerUps ? _self._powerUps : powerUps // ignore: cast_nullable_to_non_nullable
as Map<PowerUp, int>,
  ));
}

/// Create a copy of ConfigPartida
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$NivelCopyWith<$Res> get nivel {
  
  return $NivelCopyWith<$Res>(_self.nivel, (value) {
    return _then(_self.copyWith(nivel: value));
  });
}/// Create a copy of ConfigPartida
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ModificadoresCopyWith<$Res> get modificadores {
  
  return $ModificadoresCopyWith<$Res>(_self.modificadores, (value) {
    return _then(_self.copyWith(modificadores: value));
  });
}
}

// dart format on
