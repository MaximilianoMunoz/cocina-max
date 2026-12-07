// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'resultado_partida.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
ResultadoPartida _$ResultadoPartidaFromJson(
  Map<String, dynamic> json
) {
        switch (json['runtimeType']) {
                  case 'enCurso':
          return PartidaEnCurso.fromJson(
            json
          );
                case 'victoria':
          return PartidaGanada.fromJson(
            json
          );
                case 'derrota':
          return PartidaPerdida.fromJson(
            json
          );
        
          default:
            throw CheckedFromJsonException(
  json,
  'runtimeType',
  'ResultadoPartida',
  'Invalid union type "${json['runtimeType']}"!'
);
        }
      
}

/// @nodoc
mixin _$ResultadoPartida {



  /// Serializes this ResultadoPartida to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ResultadoPartida);
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'ResultadoPartida()';
}


}

/// @nodoc
class $ResultadoPartidaCopyWith<$Res>  {
$ResultadoPartidaCopyWith(ResultadoPartida _, $Res Function(ResultadoPartida) __);
}


/// Adds pattern-matching-related methods to [ResultadoPartida].
extension ResultadoPartidaPatterns on ResultadoPartida {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( PartidaEnCurso value)?  enCurso,TResult Function( PartidaGanada value)?  victoria,TResult Function( PartidaPerdida value)?  derrota,required TResult orElse(),}){
final _that = this;
switch (_that) {
case PartidaEnCurso() when enCurso != null:
return enCurso(_that);case PartidaGanada() when victoria != null:
return victoria(_that);case PartidaPerdida() when derrota != null:
return derrota(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( PartidaEnCurso value)  enCurso,required TResult Function( PartidaGanada value)  victoria,required TResult Function( PartidaPerdida value)  derrota,}){
final _that = this;
switch (_that) {
case PartidaEnCurso():
return enCurso(_that);case PartidaGanada():
return victoria(_that);case PartidaPerdida():
return derrota(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( PartidaEnCurso value)?  enCurso,TResult? Function( PartidaGanada value)?  victoria,TResult? Function( PartidaPerdida value)?  derrota,}){
final _that = this;
switch (_that) {
case PartidaEnCurso() when enCurso != null:
return enCurso(_that);case PartidaGanada() when victoria != null:
return victoria(_that);case PartidaPerdida() when derrota != null:
return derrota(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  enCurso,TResult Function( int estrellas)?  victoria,TResult Function( MotivoDerrota motivo)?  derrota,required TResult orElse(),}) {final _that = this;
switch (_that) {
case PartidaEnCurso() when enCurso != null:
return enCurso();case PartidaGanada() when victoria != null:
return victoria(_that.estrellas);case PartidaPerdida() when derrota != null:
return derrota(_that.motivo);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  enCurso,required TResult Function( int estrellas)  victoria,required TResult Function( MotivoDerrota motivo)  derrota,}) {final _that = this;
switch (_that) {
case PartidaEnCurso():
return enCurso();case PartidaGanada():
return victoria(_that.estrellas);case PartidaPerdida():
return derrota(_that.motivo);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  enCurso,TResult? Function( int estrellas)?  victoria,TResult? Function( MotivoDerrota motivo)?  derrota,}) {final _that = this;
switch (_that) {
case PartidaEnCurso() when enCurso != null:
return enCurso();case PartidaGanada() when victoria != null:
return victoria(_that.estrellas);case PartidaPerdida() when derrota != null:
return derrota(_that.motivo);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class PartidaEnCurso implements ResultadoPartida {
  const PartidaEnCurso({ String? $type}): $type = $type ?? 'enCurso';
  factory PartidaEnCurso.fromJson(Map<String, dynamic> json) => _$PartidaEnCursoFromJson(json);



@JsonKey(name: 'runtimeType')
final String $type;



@override
Map<String, dynamic> toJson() {
  return _$PartidaEnCursoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is PartidaEnCurso);
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'ResultadoPartida.enCurso()';
}


}




/// @nodoc
@JsonSerializable()

class PartidaGanada implements ResultadoPartida {
  const PartidaGanada({required this.estrellas,  String? $type}): $type = $type ?? 'victoria';
  factory PartidaGanada.fromJson(Map<String, dynamic> json) => _$PartidaGanadaFromJson(json);

 final  int estrellas;

@JsonKey(name: 'runtimeType')
final String $type;


/// Create a copy of ResultadoPartida
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PartidaGanadaCopyWith<PartidaGanada> get copyWith => _$PartidaGanadaCopyWithImpl<PartidaGanada>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PartidaGanadaToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is PartidaGanada&&(identical(other.estrellas, estrellas) || other.estrellas == estrellas));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,estrellas);
}

@override
String toString() {
    return 'ResultadoPartida.victoria(estrellas: $estrellas)';
}


}

/// @nodoc
abstract mixin class $PartidaGanadaCopyWith<$Res> implements $ResultadoPartidaCopyWith<$Res> {
  factory $PartidaGanadaCopyWith(PartidaGanada value, $Res Function(PartidaGanada) _then) = _$PartidaGanadaCopyWithImpl;
@useResult
$Res call({
 int estrellas
});




}
/// @nodoc
class _$PartidaGanadaCopyWithImpl<$Res>
    implements $PartidaGanadaCopyWith<$Res> {
  _$PartidaGanadaCopyWithImpl(this._self, this._then);

  final PartidaGanada _self;
  final $Res Function(PartidaGanada) _then;

/// Create a copy of ResultadoPartida
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? estrellas = null,}) {
  return _then(PartidaGanada(
estrellas: null == estrellas ? _self.estrellas : estrellas // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc
@JsonSerializable()

class PartidaPerdida implements ResultadoPartida {
  const PartidaPerdida({required this.motivo,  String? $type}): $type = $type ?? 'derrota';
  factory PartidaPerdida.fromJson(Map<String, dynamic> json) => _$PartidaPerdidaFromJson(json);

 final  MotivoDerrota motivo;

@JsonKey(name: 'runtimeType')
final String $type;


/// Create a copy of ResultadoPartida
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PartidaPerdidaCopyWith<PartidaPerdida> get copyWith => _$PartidaPerdidaCopyWithImpl<PartidaPerdida>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PartidaPerdidaToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is PartidaPerdida&&(identical(other.motivo, motivo) || other.motivo == motivo));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,motivo);
}

@override
String toString() {
    return 'ResultadoPartida.derrota(motivo: $motivo)';
}


}

/// @nodoc
abstract mixin class $PartidaPerdidaCopyWith<$Res> implements $ResultadoPartidaCopyWith<$Res> {
  factory $PartidaPerdidaCopyWith(PartidaPerdida value, $Res Function(PartidaPerdida) _then) = _$PartidaPerdidaCopyWithImpl;
@useResult
$Res call({
 MotivoDerrota motivo
});




}
/// @nodoc
class _$PartidaPerdidaCopyWithImpl<$Res>
    implements $PartidaPerdidaCopyWith<$Res> {
  _$PartidaPerdidaCopyWithImpl(this._self, this._then);

  final PartidaPerdida _self;
  final $Res Function(PartidaPerdida) _then;

/// Create a copy of ResultadoPartida
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? motivo = null,}) {
  return _then(PartidaPerdida(
motivo: null == motivo ? _self.motivo : motivo // ignore: cast_nullable_to_non_nullable
as MotivoDerrota,
  ));
}


}

// dart format on
