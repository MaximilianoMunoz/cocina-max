// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'apariencia_chef.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$AparienciaChef {

 int get piel; PeloChef get pelo; int get colorPelo; GorroChef get gorro; int get mandil; EstampadoMandil get estampado; AccesorioChef get accesorio;
/// Create a copy of AparienciaChef
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AparienciaChefCopyWith<AparienciaChef> get copyWith => _$AparienciaChefCopyWithImpl<AparienciaChef>(this as AparienciaChef, _$identity);

  /// Serializes this AparienciaChef to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AparienciaChef;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AparienciaChef&&(identical(other.piel, _this.piel) || other.piel == _this.piel)&&(identical(other.pelo, _this.pelo) || other.pelo == _this.pelo)&&(identical(other.colorPelo, _this.colorPelo) || other.colorPelo == _this.colorPelo)&&(identical(other.gorro, _this.gorro) || other.gorro == _this.gorro)&&(identical(other.mandil, _this.mandil) || other.mandil == _this.mandil)&&(identical(other.estampado, _this.estampado) || other.estampado == _this.estampado)&&(identical(other.accesorio, _this.accesorio) || other.accesorio == _this.accesorio));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AparienciaChef;
  return Object.hash(runtimeType,_this.piel,_this.pelo,_this.colorPelo,_this.gorro,_this.mandil,_this.estampado,_this.accesorio);
}

@override
String toString() {
  final _this = this as AparienciaChef;
  return 'AparienciaChef(piel: ${_this.piel}, pelo: ${_this.pelo}, colorPelo: ${_this.colorPelo}, gorro: ${_this.gorro}, mandil: ${_this.mandil}, estampado: ${_this.estampado}, accesorio: ${_this.accesorio})';
}


}

/// @nodoc
abstract mixin class $AparienciaChefCopyWith<$Res>  {
  factory $AparienciaChefCopyWith(AparienciaChef value, $Res Function(AparienciaChef) _then) = _$AparienciaChefCopyWithImpl;
@useResult
$Res call({
 int piel, PeloChef pelo, int colorPelo, GorroChef gorro, int mandil, EstampadoMandil estampado, AccesorioChef accesorio
});




}
/// @nodoc
class _$AparienciaChefCopyWithImpl<$Res>
    implements $AparienciaChefCopyWith<$Res> {
  _$AparienciaChefCopyWithImpl(this._self, this._then);

  final AparienciaChef _self;
  final $Res Function(AparienciaChef) _then;

/// Create a copy of AparienciaChef
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? piel = null,Object? pelo = null,Object? colorPelo = null,Object? gorro = null,Object? mandil = null,Object? estampado = null,Object? accesorio = null,}) {
  return _then(AparienciaChef(
piel: null == piel ? _self.piel : piel // ignore: cast_nullable_to_non_nullable
as int,pelo: null == pelo ? _self.pelo : pelo // ignore: cast_nullable_to_non_nullable
as PeloChef,colorPelo: null == colorPelo ? _self.colorPelo : colorPelo // ignore: cast_nullable_to_non_nullable
as int,gorro: null == gorro ? _self.gorro : gorro // ignore: cast_nullable_to_non_nullable
as GorroChef,mandil: null == mandil ? _self.mandil : mandil // ignore: cast_nullable_to_non_nullable
as int,estampado: null == estampado ? _self.estampado : estampado // ignore: cast_nullable_to_non_nullable
as EstampadoMandil,accesorio: null == accesorio ? _self.accesorio : accesorio // ignore: cast_nullable_to_non_nullable
as AccesorioChef,
  ));
}

}


/// Adds pattern-matching-related methods to [AparienciaChef].
extension AparienciaChefPatterns on AparienciaChef {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AparienciaChef value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AparienciaChef() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AparienciaChef value)  $default,){
final _that = this;
switch (_that) {
case _AparienciaChef():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AparienciaChef value)?  $default,){
final _that = this;
switch (_that) {
case _AparienciaChef() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int piel,  PeloChef pelo,  int colorPelo,  GorroChef gorro,  int mandil,  EstampadoMandil estampado,  AccesorioChef accesorio)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AparienciaChef() when $default != null:
return $default(_that.piel,_that.pelo,_that.colorPelo,_that.gorro,_that.mandil,_that.estampado,_that.accesorio);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int piel,  PeloChef pelo,  int colorPelo,  GorroChef gorro,  int mandil,  EstampadoMandil estampado,  AccesorioChef accesorio)  $default,) {final _that = this;
switch (_that) {
case _AparienciaChef():
return $default(_that.piel,_that.pelo,_that.colorPelo,_that.gorro,_that.mandil,_that.estampado,_that.accesorio);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int piel,  PeloChef pelo,  int colorPelo,  GorroChef gorro,  int mandil,  EstampadoMandil estampado,  AccesorioChef accesorio)?  $default,) {final _that = this;
switch (_that) {
case _AparienciaChef() when $default != null:
return $default(_that.piel,_that.pelo,_that.colorPelo,_that.gorro,_that.mandil,_that.estampado,_that.accesorio);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AparienciaChef implements AparienciaChef {
  const _AparienciaChef({this.piel = 0xFFC98B5E, this.pelo = PeloChef.corto, this.colorPelo = 0xFF2B1A12, this.gorro = GorroChef.alto, this.mandil = 0xFF17B2A6, this.estampado = EstampadoMandil.talavera, this.accesorio = AccesorioChef.ninguno});
  factory _AparienciaChef.fromJson(Map<String, dynamic> json) => _$AparienciaChefFromJson(json);

@override@JsonKey() final  int piel;
@override@JsonKey() final  PeloChef pelo;
@override@JsonKey() final  int colorPelo;
@override@JsonKey() final  GorroChef gorro;
@override@JsonKey() final  int mandil;
@override@JsonKey() final  EstampadoMandil estampado;
@override@JsonKey() final  AccesorioChef accesorio;

/// Create a copy of AparienciaChef
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AparienciaChefCopyWith<_AparienciaChef> get copyWith => __$AparienciaChefCopyWithImpl<_AparienciaChef>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AparienciaChefToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AparienciaChef&&(identical(other.piel, piel) || other.piel == piel)&&(identical(other.pelo, pelo) || other.pelo == pelo)&&(identical(other.colorPelo, colorPelo) || other.colorPelo == colorPelo)&&(identical(other.gorro, gorro) || other.gorro == gorro)&&(identical(other.mandil, mandil) || other.mandil == mandil)&&(identical(other.estampado, estampado) || other.estampado == estampado)&&(identical(other.accesorio, accesorio) || other.accesorio == accesorio));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,piel,pelo,colorPelo,gorro,mandil,estampado,accesorio);
}

@override
String toString() {
    return 'AparienciaChef(piel: $piel, pelo: $pelo, colorPelo: $colorPelo, gorro: $gorro, mandil: $mandil, estampado: $estampado, accesorio: $accesorio)';
}


}

/// @nodoc
abstract mixin class _$AparienciaChefCopyWith<$Res> implements $AparienciaChefCopyWith<$Res> {
  factory _$AparienciaChefCopyWith(_AparienciaChef value, $Res Function(_AparienciaChef) _then) = __$AparienciaChefCopyWithImpl;
@override @useResult
$Res call({
 int piel, PeloChef pelo, int colorPelo, GorroChef gorro, int mandil, EstampadoMandil estampado, AccesorioChef accesorio
});




}
/// @nodoc
class __$AparienciaChefCopyWithImpl<$Res>
    implements _$AparienciaChefCopyWith<$Res> {
  __$AparienciaChefCopyWithImpl(this._self, this._then);

  final _AparienciaChef _self;
  final $Res Function(_AparienciaChef) _then;

/// Create a copy of AparienciaChef
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? piel = null,Object? pelo = null,Object? colorPelo = null,Object? gorro = null,Object? mandil = null,Object? estampado = null,Object? accesorio = null,}) {
  return _then(_AparienciaChef(
piel: null == piel ? _self.piel : piel // ignore: cast_nullable_to_non_nullable
as int,pelo: null == pelo ? _self.pelo : pelo // ignore: cast_nullable_to_non_nullable
as PeloChef,colorPelo: null == colorPelo ? _self.colorPelo : colorPelo // ignore: cast_nullable_to_non_nullable
as int,gorro: null == gorro ? _self.gorro : gorro // ignore: cast_nullable_to_non_nullable
as GorroChef,mandil: null == mandil ? _self.mandil : mandil // ignore: cast_nullable_to_non_nullable
as int,estampado: null == estampado ? _self.estampado : estampado // ignore: cast_nullable_to_non_nullable
as EstampadoMandil,accesorio: null == accesorio ? _self.accesorio : accesorio // ignore: cast_nullable_to_non_nullable
as AccesorioChef,
  ));
}


}

// dart format on
