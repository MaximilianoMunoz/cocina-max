// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'estado_partida.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$EstadoPartida {

 Nivel get nivel;/// Misma semilla = mismos clientes y pedidos (los dos teléfonos en versus).
 int get semilla; double get segundosRestantes; int get monedas;/// Clientes que se fueron enojados (3 = derrota).
 int get strikes; int get combo;/// Tiempo desde la última entrega correcta (para el combo).
 double get segundosDesdeUltimaEntrega; List<ClienteEnFila> get clientes;/// Cuenta regresiva para que llegue el siguiente cliente.
 double get siguienteClienteEn; int get clientesCreados; int get clientesAtendidos; ResultadoPartida get resultado;
/// Create a copy of EstadoPartida
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EstadoPartidaCopyWith<EstadoPartida> get copyWith => _$EstadoPartidaCopyWithImpl<EstadoPartida>(this as EstadoPartida, _$identity);

  /// Serializes this EstadoPartida to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as EstadoPartida;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EstadoPartida&&(identical(other.nivel, _this.nivel) || other.nivel == _this.nivel)&&(identical(other.semilla, _this.semilla) || other.semilla == _this.semilla)&&(identical(other.segundosRestantes, _this.segundosRestantes) || other.segundosRestantes == _this.segundosRestantes)&&(identical(other.monedas, _this.monedas) || other.monedas == _this.monedas)&&(identical(other.strikes, _this.strikes) || other.strikes == _this.strikes)&&(identical(other.combo, _this.combo) || other.combo == _this.combo)&&(identical(other.segundosDesdeUltimaEntrega, _this.segundosDesdeUltimaEntrega) || other.segundosDesdeUltimaEntrega == _this.segundosDesdeUltimaEntrega)&&const DeepCollectionEquality().equals(other.clientes, _this.clientes)&&(identical(other.siguienteClienteEn, _this.siguienteClienteEn) || other.siguienteClienteEn == _this.siguienteClienteEn)&&(identical(other.clientesCreados, _this.clientesCreados) || other.clientesCreados == _this.clientesCreados)&&(identical(other.clientesAtendidos, _this.clientesAtendidos) || other.clientesAtendidos == _this.clientesAtendidos)&&(identical(other.resultado, _this.resultado) || other.resultado == _this.resultado));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as EstadoPartida;
  return Object.hash(runtimeType,_this.nivel,_this.semilla,_this.segundosRestantes,_this.monedas,_this.strikes,_this.combo,_this.segundosDesdeUltimaEntrega,const DeepCollectionEquality().hash(_this.clientes),_this.siguienteClienteEn,_this.clientesCreados,_this.clientesAtendidos,_this.resultado);
}

@override
String toString() {
  final _this = this as EstadoPartida;
  return 'EstadoPartida(nivel: ${_this.nivel}, semilla: ${_this.semilla}, segundosRestantes: ${_this.segundosRestantes}, monedas: ${_this.monedas}, strikes: ${_this.strikes}, combo: ${_this.combo}, segundosDesdeUltimaEntrega: ${_this.segundosDesdeUltimaEntrega}, clientes: ${_this.clientes}, siguienteClienteEn: ${_this.siguienteClienteEn}, clientesCreados: ${_this.clientesCreados}, clientesAtendidos: ${_this.clientesAtendidos}, resultado: ${_this.resultado})';
}


}

/// @nodoc
abstract mixin class $EstadoPartidaCopyWith<$Res>  {
  factory $EstadoPartidaCopyWith(EstadoPartida value, $Res Function(EstadoPartida) _then) = _$EstadoPartidaCopyWithImpl;
@useResult
$Res call({
 Nivel nivel, int semilla, double segundosRestantes, int monedas, int strikes, int combo, double segundosDesdeUltimaEntrega, List<ClienteEnFila> clientes, double siguienteClienteEn, int clientesCreados, int clientesAtendidos, ResultadoPartida resultado
});


$NivelCopyWith<$Res> get nivel;$ResultadoPartidaCopyWith<$Res> get resultado;

}
/// @nodoc
class _$EstadoPartidaCopyWithImpl<$Res>
    implements $EstadoPartidaCopyWith<$Res> {
  _$EstadoPartidaCopyWithImpl(this._self, this._then);

  final EstadoPartida _self;
  final $Res Function(EstadoPartida) _then;

/// Create a copy of EstadoPartida
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? nivel = null,Object? semilla = null,Object? segundosRestantes = null,Object? monedas = null,Object? strikes = null,Object? combo = null,Object? segundosDesdeUltimaEntrega = null,Object? clientes = null,Object? siguienteClienteEn = null,Object? clientesCreados = null,Object? clientesAtendidos = null,Object? resultado = null,}) {
  return _then(EstadoPartida(
nivel: null == nivel ? _self.nivel : nivel // ignore: cast_nullable_to_non_nullable
as Nivel,semilla: null == semilla ? _self.semilla : semilla // ignore: cast_nullable_to_non_nullable
as int,segundosRestantes: null == segundosRestantes ? _self.segundosRestantes : segundosRestantes // ignore: cast_nullable_to_non_nullable
as double,monedas: null == monedas ? _self.monedas : monedas // ignore: cast_nullable_to_non_nullable
as int,strikes: null == strikes ? _self.strikes : strikes // ignore: cast_nullable_to_non_nullable
as int,combo: null == combo ? _self.combo : combo // ignore: cast_nullable_to_non_nullable
as int,segundosDesdeUltimaEntrega: null == segundosDesdeUltimaEntrega ? _self.segundosDesdeUltimaEntrega : segundosDesdeUltimaEntrega // ignore: cast_nullable_to_non_nullable
as double,clientes: null == clientes ? _self.clientes : clientes // ignore: cast_nullable_to_non_nullable
as List<ClienteEnFila>,siguienteClienteEn: null == siguienteClienteEn ? _self.siguienteClienteEn : siguienteClienteEn // ignore: cast_nullable_to_non_nullable
as double,clientesCreados: null == clientesCreados ? _self.clientesCreados : clientesCreados // ignore: cast_nullable_to_non_nullable
as int,clientesAtendidos: null == clientesAtendidos ? _self.clientesAtendidos : clientesAtendidos // ignore: cast_nullable_to_non_nullable
as int,resultado: null == resultado ? _self.resultado : resultado // ignore: cast_nullable_to_non_nullable
as ResultadoPartida,
  ));
}
/// Create a copy of EstadoPartida
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$NivelCopyWith<$Res> get nivel {
  
  return $NivelCopyWith<$Res>(_self.nivel, (value) {
    return _then(_self.copyWith(nivel: value));
  });
}/// Create a copy of EstadoPartida
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ResultadoPartidaCopyWith<$Res> get resultado {
  
  return $ResultadoPartidaCopyWith<$Res>(_self.resultado, (value) {
    return _then(_self.copyWith(resultado: value));
  });
}
}


/// Adds pattern-matching-related methods to [EstadoPartida].
extension EstadoPartidaPatterns on EstadoPartida {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _EstadoPartida value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _EstadoPartida() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _EstadoPartida value)  $default,){
final _that = this;
switch (_that) {
case _EstadoPartida():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _EstadoPartida value)?  $default,){
final _that = this;
switch (_that) {
case _EstadoPartida() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( Nivel nivel,  int semilla,  double segundosRestantes,  int monedas,  int strikes,  int combo,  double segundosDesdeUltimaEntrega,  List<ClienteEnFila> clientes,  double siguienteClienteEn,  int clientesCreados,  int clientesAtendidos,  ResultadoPartida resultado)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _EstadoPartida() when $default != null:
return $default(_that.nivel,_that.semilla,_that.segundosRestantes,_that.monedas,_that.strikes,_that.combo,_that.segundosDesdeUltimaEntrega,_that.clientes,_that.siguienteClienteEn,_that.clientesCreados,_that.clientesAtendidos,_that.resultado);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( Nivel nivel,  int semilla,  double segundosRestantes,  int monedas,  int strikes,  int combo,  double segundosDesdeUltimaEntrega,  List<ClienteEnFila> clientes,  double siguienteClienteEn,  int clientesCreados,  int clientesAtendidos,  ResultadoPartida resultado)  $default,) {final _that = this;
switch (_that) {
case _EstadoPartida():
return $default(_that.nivel,_that.semilla,_that.segundosRestantes,_that.monedas,_that.strikes,_that.combo,_that.segundosDesdeUltimaEntrega,_that.clientes,_that.siguienteClienteEn,_that.clientesCreados,_that.clientesAtendidos,_that.resultado);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( Nivel nivel,  int semilla,  double segundosRestantes,  int monedas,  int strikes,  int combo,  double segundosDesdeUltimaEntrega,  List<ClienteEnFila> clientes,  double siguienteClienteEn,  int clientesCreados,  int clientesAtendidos,  ResultadoPartida resultado)?  $default,) {final _that = this;
switch (_that) {
case _EstadoPartida() when $default != null:
return $default(_that.nivel,_that.semilla,_that.segundosRestantes,_that.monedas,_that.strikes,_that.combo,_that.segundosDesdeUltimaEntrega,_that.clientes,_that.siguienteClienteEn,_that.clientesCreados,_that.clientesAtendidos,_that.resultado);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _EstadoPartida extends EstadoPartida {
  const _EstadoPartida({required this.nivel, required this.semilla, required this.segundosRestantes, this.monedas = 0, this.strikes = 0, this.combo = 0, this.segundosDesdeUltimaEntrega = 999.0,  List<ClienteEnFila> clientes = const <ClienteEnFila>[], this.siguienteClienteEn = 0.0, this.clientesCreados = 0, this.clientesAtendidos = 0, this.resultado = const ResultadoPartida.enCurso()}): _clientes = clientes,super._();
  factory _EstadoPartida.fromJson(Map<String, dynamic> json) => _$EstadoPartidaFromJson(json);

@override final  Nivel nivel;
/// Misma semilla = mismos clientes y pedidos (los dos teléfonos en versus).
@override final  int semilla;
@override final  double segundosRestantes;
@override@JsonKey() final  int monedas;
/// Clientes que se fueron enojados (3 = derrota).
@override@JsonKey() final  int strikes;
@override@JsonKey() final  int combo;
/// Tiempo desde la última entrega correcta (para el combo).
@override@JsonKey() final  double segundosDesdeUltimaEntrega;
 final  List<ClienteEnFila> _clientes;
@override@JsonKey() List<ClienteEnFila> get clientes {
  if (_clientes is EqualUnmodifiableListView) return _clientes;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_clientes);
}

/// Cuenta regresiva para que llegue el siguiente cliente.
@override@JsonKey() final  double siguienteClienteEn;
@override@JsonKey() final  int clientesCreados;
@override@JsonKey() final  int clientesAtendidos;
@override@JsonKey() final  ResultadoPartida resultado;

/// Create a copy of EstadoPartida
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$EstadoPartidaCopyWith<_EstadoPartida> get copyWith => __$EstadoPartidaCopyWithImpl<_EstadoPartida>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$EstadoPartidaToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _EstadoPartida&&(identical(other.nivel, nivel) || other.nivel == nivel)&&(identical(other.semilla, semilla) || other.semilla == semilla)&&(identical(other.segundosRestantes, segundosRestantes) || other.segundosRestantes == segundosRestantes)&&(identical(other.monedas, monedas) || other.monedas == monedas)&&(identical(other.strikes, strikes) || other.strikes == strikes)&&(identical(other.combo, combo) || other.combo == combo)&&(identical(other.segundosDesdeUltimaEntrega, segundosDesdeUltimaEntrega) || other.segundosDesdeUltimaEntrega == segundosDesdeUltimaEntrega)&&const DeepCollectionEquality().equals(other.clientes, _clientes)&&(identical(other.siguienteClienteEn, siguienteClienteEn) || other.siguienteClienteEn == siguienteClienteEn)&&(identical(other.clientesCreados, clientesCreados) || other.clientesCreados == clientesCreados)&&(identical(other.clientesAtendidos, clientesAtendidos) || other.clientesAtendidos == clientesAtendidos)&&(identical(other.resultado, resultado) || other.resultado == resultado));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,nivel,semilla,segundosRestantes,monedas,strikes,combo,segundosDesdeUltimaEntrega,const DeepCollectionEquality().hash(_clientes),siguienteClienteEn,clientesCreados,clientesAtendidos,resultado);
}

@override
String toString() {
    return 'EstadoPartida(nivel: $nivel, semilla: $semilla, segundosRestantes: $segundosRestantes, monedas: $monedas, strikes: $strikes, combo: $combo, segundosDesdeUltimaEntrega: $segundosDesdeUltimaEntrega, clientes: $clientes, siguienteClienteEn: $siguienteClienteEn, clientesCreados: $clientesCreados, clientesAtendidos: $clientesAtendidos, resultado: $resultado)';
}


}

/// @nodoc
abstract mixin class _$EstadoPartidaCopyWith<$Res> implements $EstadoPartidaCopyWith<$Res> {
  factory _$EstadoPartidaCopyWith(_EstadoPartida value, $Res Function(_EstadoPartida) _then) = __$EstadoPartidaCopyWithImpl;
@override @useResult
$Res call({
 Nivel nivel, int semilla, double segundosRestantes, int monedas, int strikes, int combo, double segundosDesdeUltimaEntrega, List<ClienteEnFila> clientes, double siguienteClienteEn, int clientesCreados, int clientesAtendidos, ResultadoPartida resultado
});


@override $NivelCopyWith<$Res> get nivel;@override $ResultadoPartidaCopyWith<$Res> get resultado;

}
/// @nodoc
class __$EstadoPartidaCopyWithImpl<$Res>
    implements _$EstadoPartidaCopyWith<$Res> {
  __$EstadoPartidaCopyWithImpl(this._self, this._then);

  final _EstadoPartida _self;
  final $Res Function(_EstadoPartida) _then;

/// Create a copy of EstadoPartida
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? nivel = null,Object? semilla = null,Object? segundosRestantes = null,Object? monedas = null,Object? strikes = null,Object? combo = null,Object? segundosDesdeUltimaEntrega = null,Object? clientes = null,Object? siguienteClienteEn = null,Object? clientesCreados = null,Object? clientesAtendidos = null,Object? resultado = null,}) {
  return _then(_EstadoPartida(
nivel: null == nivel ? _self.nivel : nivel // ignore: cast_nullable_to_non_nullable
as Nivel,semilla: null == semilla ? _self.semilla : semilla // ignore: cast_nullable_to_non_nullable
as int,segundosRestantes: null == segundosRestantes ? _self.segundosRestantes : segundosRestantes // ignore: cast_nullable_to_non_nullable
as double,monedas: null == monedas ? _self.monedas : monedas // ignore: cast_nullable_to_non_nullable
as int,strikes: null == strikes ? _self.strikes : strikes // ignore: cast_nullable_to_non_nullable
as int,combo: null == combo ? _self.combo : combo // ignore: cast_nullable_to_non_nullable
as int,segundosDesdeUltimaEntrega: null == segundosDesdeUltimaEntrega ? _self.segundosDesdeUltimaEntrega : segundosDesdeUltimaEntrega // ignore: cast_nullable_to_non_nullable
as double,clientes: null == clientes ? _self._clientes : clientes // ignore: cast_nullable_to_non_nullable
as List<ClienteEnFila>,siguienteClienteEn: null == siguienteClienteEn ? _self.siguienteClienteEn : siguienteClienteEn // ignore: cast_nullable_to_non_nullable
as double,clientesCreados: null == clientesCreados ? _self.clientesCreados : clientesCreados // ignore: cast_nullable_to_non_nullable
as int,clientesAtendidos: null == clientesAtendidos ? _self.clientesAtendidos : clientesAtendidos // ignore: cast_nullable_to_non_nullable
as int,resultado: null == resultado ? _self.resultado : resultado // ignore: cast_nullable_to_non_nullable
as ResultadoPartida,
  ));
}

/// Create a copy of EstadoPartida
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$NivelCopyWith<$Res> get nivel {
  
  return $NivelCopyWith<$Res>(_self.nivel, (value) {
    return _then(_self.copyWith(nivel: value));
  });
}/// Create a copy of EstadoPartida
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ResultadoPartidaCopyWith<$Res> get resultado {
  
  return $ResultadoPartidaCopyWith<$Res>(_self.resultado, (value) {
    return _then(_self.copyWith(resultado: value));
  });
}
}

// dart format on
