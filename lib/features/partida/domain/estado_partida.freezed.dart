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
 int get semilla;/// Lo que le queda al reloj. En un nivel por clientes no se mueve.
 double get segundosRestantes; Cocina get cocina; Modificadores get modificadores;/// Cuenta regresiva "3, 2, 1, ¡A cocinar!" antes de empezar.
 double get segundosCuenta; bool get pausada; int get monedas; int get propinas;/// Clientes que se fueron enojados (3 = derrota).
 int get strikes;/// Cosas que se dejaron quemar (para el reto "sin quemar").
 int get quemados; int get combo; int get comboMaximo;/// Tiempo desde la última entrega correcta (para el combo).
 double get segundosDesdeUltimaEntrega; List<ClienteEnFila> get clientes;/// Cuenta regresiva para que llegue el siguiente cliente.
 double get siguienteClienteEn; int get clientesCreados; int get clientesAtendidos;/// Power-ups que se trajeron a la partida y cuántos quedan.
 Map<PowerUp, int> get powerUps; double get congelarRestante; double get propinaDobleRestante; double get fuegoRapidoRestante;/// Picos prendidos de la piñata (7 = llena, se le puede pegar).
 int get picos;/// Lo que le queda a la Hora de fiesta (segundos).
 double get fiestaRestante;/// Cuántas veces se sacó algo de la plancha en su punto.
 int get enSuPunto; List<EventoPartida> get eventos; int get siguienteEventoId; ResultadoPartida get resultado;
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
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EstadoPartida&&(identical(other.nivel, _this.nivel) || other.nivel == _this.nivel)&&(identical(other.semilla, _this.semilla) || other.semilla == _this.semilla)&&(identical(other.segundosRestantes, _this.segundosRestantes) || other.segundosRestantes == _this.segundosRestantes)&&(identical(other.cocina, _this.cocina) || other.cocina == _this.cocina)&&(identical(other.modificadores, _this.modificadores) || other.modificadores == _this.modificadores)&&(identical(other.segundosCuenta, _this.segundosCuenta) || other.segundosCuenta == _this.segundosCuenta)&&(identical(other.pausada, _this.pausada) || other.pausada == _this.pausada)&&(identical(other.monedas, _this.monedas) || other.monedas == _this.monedas)&&(identical(other.propinas, _this.propinas) || other.propinas == _this.propinas)&&(identical(other.strikes, _this.strikes) || other.strikes == _this.strikes)&&(identical(other.quemados, _this.quemados) || other.quemados == _this.quemados)&&(identical(other.combo, _this.combo) || other.combo == _this.combo)&&(identical(other.comboMaximo, _this.comboMaximo) || other.comboMaximo == _this.comboMaximo)&&(identical(other.segundosDesdeUltimaEntrega, _this.segundosDesdeUltimaEntrega) || other.segundosDesdeUltimaEntrega == _this.segundosDesdeUltimaEntrega)&&const DeepCollectionEquality().equals(other.clientes, _this.clientes)&&(identical(other.siguienteClienteEn, _this.siguienteClienteEn) || other.siguienteClienteEn == _this.siguienteClienteEn)&&(identical(other.clientesCreados, _this.clientesCreados) || other.clientesCreados == _this.clientesCreados)&&(identical(other.clientesAtendidos, _this.clientesAtendidos) || other.clientesAtendidos == _this.clientesAtendidos)&&const DeepCollectionEquality().equals(other.powerUps, _this.powerUps)&&(identical(other.congelarRestante, _this.congelarRestante) || other.congelarRestante == _this.congelarRestante)&&(identical(other.propinaDobleRestante, _this.propinaDobleRestante) || other.propinaDobleRestante == _this.propinaDobleRestante)&&(identical(other.fuegoRapidoRestante, _this.fuegoRapidoRestante) || other.fuegoRapidoRestante == _this.fuegoRapidoRestante)&&(identical(other.picos, _this.picos) || other.picos == _this.picos)&&(identical(other.fiestaRestante, _this.fiestaRestante) || other.fiestaRestante == _this.fiestaRestante)&&(identical(other.enSuPunto, _this.enSuPunto) || other.enSuPunto == _this.enSuPunto)&&const DeepCollectionEquality().equals(other.eventos, _this.eventos)&&(identical(other.siguienteEventoId, _this.siguienteEventoId) || other.siguienteEventoId == _this.siguienteEventoId)&&(identical(other.resultado, _this.resultado) || other.resultado == _this.resultado));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as EstadoPartida;
  return Object.hashAll([runtimeType,_this.nivel,_this.semilla,_this.segundosRestantes,_this.cocina,_this.modificadores,_this.segundosCuenta,_this.pausada,_this.monedas,_this.propinas,_this.strikes,_this.quemados,_this.combo,_this.comboMaximo,_this.segundosDesdeUltimaEntrega,const DeepCollectionEquality().hash(_this.clientes),_this.siguienteClienteEn,_this.clientesCreados,_this.clientesAtendidos,const DeepCollectionEquality().hash(_this.powerUps),_this.congelarRestante,_this.propinaDobleRestante,_this.fuegoRapidoRestante,_this.picos,_this.fiestaRestante,_this.enSuPunto,const DeepCollectionEquality().hash(_this.eventos),_this.siguienteEventoId,_this.resultado]);
}

@override
String toString() {
  final _this = this as EstadoPartida;
  return 'EstadoPartida(nivel: ${_this.nivel}, semilla: ${_this.semilla}, segundosRestantes: ${_this.segundosRestantes}, cocina: ${_this.cocina}, modificadores: ${_this.modificadores}, segundosCuenta: ${_this.segundosCuenta}, pausada: ${_this.pausada}, monedas: ${_this.monedas}, propinas: ${_this.propinas}, strikes: ${_this.strikes}, quemados: ${_this.quemados}, combo: ${_this.combo}, comboMaximo: ${_this.comboMaximo}, segundosDesdeUltimaEntrega: ${_this.segundosDesdeUltimaEntrega}, clientes: ${_this.clientes}, siguienteClienteEn: ${_this.siguienteClienteEn}, clientesCreados: ${_this.clientesCreados}, clientesAtendidos: ${_this.clientesAtendidos}, powerUps: ${_this.powerUps}, congelarRestante: ${_this.congelarRestante}, propinaDobleRestante: ${_this.propinaDobleRestante}, fuegoRapidoRestante: ${_this.fuegoRapidoRestante}, picos: ${_this.picos}, fiestaRestante: ${_this.fiestaRestante}, enSuPunto: ${_this.enSuPunto}, eventos: ${_this.eventos}, siguienteEventoId: ${_this.siguienteEventoId}, resultado: ${_this.resultado})';
}


}

/// @nodoc
abstract mixin class $EstadoPartidaCopyWith<$Res>  {
  factory $EstadoPartidaCopyWith(EstadoPartida value, $Res Function(EstadoPartida) _then) = _$EstadoPartidaCopyWithImpl;
@useResult
$Res call({
 Nivel nivel, int semilla, double segundosRestantes, Cocina cocina, Modificadores modificadores, double segundosCuenta, bool pausada, int monedas, int propinas, int strikes, int quemados, int combo, int comboMaximo, double segundosDesdeUltimaEntrega, List<ClienteEnFila> clientes, double siguienteClienteEn, int clientesCreados, int clientesAtendidos, Map<PowerUp, int> powerUps, double congelarRestante, double propinaDobleRestante, double fuegoRapidoRestante, int picos, double fiestaRestante, int enSuPunto, List<EventoPartida> eventos, int siguienteEventoId, ResultadoPartida resultado
});


$NivelCopyWith<$Res> get nivel;$CocinaCopyWith<$Res> get cocina;$ModificadoresCopyWith<$Res> get modificadores;$ResultadoPartidaCopyWith<$Res> get resultado;

}
/// @nodoc
class _$EstadoPartidaCopyWithImpl<$Res>
    implements $EstadoPartidaCopyWith<$Res> {
  _$EstadoPartidaCopyWithImpl(this._self, this._then);

  final EstadoPartida _self;
  final $Res Function(EstadoPartida) _then;

/// Create a copy of EstadoPartida
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? nivel = null,Object? semilla = null,Object? segundosRestantes = null,Object? cocina = null,Object? modificadores = null,Object? segundosCuenta = null,Object? pausada = null,Object? monedas = null,Object? propinas = null,Object? strikes = null,Object? quemados = null,Object? combo = null,Object? comboMaximo = null,Object? segundosDesdeUltimaEntrega = null,Object? clientes = null,Object? siguienteClienteEn = null,Object? clientesCreados = null,Object? clientesAtendidos = null,Object? powerUps = null,Object? congelarRestante = null,Object? propinaDobleRestante = null,Object? fuegoRapidoRestante = null,Object? picos = null,Object? fiestaRestante = null,Object? enSuPunto = null,Object? eventos = null,Object? siguienteEventoId = null,Object? resultado = null,}) {
  return _then(EstadoPartida(
nivel: null == nivel ? _self.nivel : nivel // ignore: cast_nullable_to_non_nullable
as Nivel,semilla: null == semilla ? _self.semilla : semilla // ignore: cast_nullable_to_non_nullable
as int,segundosRestantes: null == segundosRestantes ? _self.segundosRestantes : segundosRestantes // ignore: cast_nullable_to_non_nullable
as double,cocina: null == cocina ? _self.cocina : cocina // ignore: cast_nullable_to_non_nullable
as Cocina,modificadores: null == modificadores ? _self.modificadores : modificadores // ignore: cast_nullable_to_non_nullable
as Modificadores,segundosCuenta: null == segundosCuenta ? _self.segundosCuenta : segundosCuenta // ignore: cast_nullable_to_non_nullable
as double,pausada: null == pausada ? _self.pausada : pausada // ignore: cast_nullable_to_non_nullable
as bool,monedas: null == monedas ? _self.monedas : monedas // ignore: cast_nullable_to_non_nullable
as int,propinas: null == propinas ? _self.propinas : propinas // ignore: cast_nullable_to_non_nullable
as int,strikes: null == strikes ? _self.strikes : strikes // ignore: cast_nullable_to_non_nullable
as int,quemados: null == quemados ? _self.quemados : quemados // ignore: cast_nullable_to_non_nullable
as int,combo: null == combo ? _self.combo : combo // ignore: cast_nullable_to_non_nullable
as int,comboMaximo: null == comboMaximo ? _self.comboMaximo : comboMaximo // ignore: cast_nullable_to_non_nullable
as int,segundosDesdeUltimaEntrega: null == segundosDesdeUltimaEntrega ? _self.segundosDesdeUltimaEntrega : segundosDesdeUltimaEntrega // ignore: cast_nullable_to_non_nullable
as double,clientes: null == clientes ? _self.clientes : clientes // ignore: cast_nullable_to_non_nullable
as List<ClienteEnFila>,siguienteClienteEn: null == siguienteClienteEn ? _self.siguienteClienteEn : siguienteClienteEn // ignore: cast_nullable_to_non_nullable
as double,clientesCreados: null == clientesCreados ? _self.clientesCreados : clientesCreados // ignore: cast_nullable_to_non_nullable
as int,clientesAtendidos: null == clientesAtendidos ? _self.clientesAtendidos : clientesAtendidos // ignore: cast_nullable_to_non_nullable
as int,powerUps: null == powerUps ? _self.powerUps : powerUps // ignore: cast_nullable_to_non_nullable
as Map<PowerUp, int>,congelarRestante: null == congelarRestante ? _self.congelarRestante : congelarRestante // ignore: cast_nullable_to_non_nullable
as double,propinaDobleRestante: null == propinaDobleRestante ? _self.propinaDobleRestante : propinaDobleRestante // ignore: cast_nullable_to_non_nullable
as double,fuegoRapidoRestante: null == fuegoRapidoRestante ? _self.fuegoRapidoRestante : fuegoRapidoRestante // ignore: cast_nullable_to_non_nullable
as double,picos: null == picos ? _self.picos : picos // ignore: cast_nullable_to_non_nullable
as int,fiestaRestante: null == fiestaRestante ? _self.fiestaRestante : fiestaRestante // ignore: cast_nullable_to_non_nullable
as double,enSuPunto: null == enSuPunto ? _self.enSuPunto : enSuPunto // ignore: cast_nullable_to_non_nullable
as int,eventos: null == eventos ? _self.eventos : eventos // ignore: cast_nullable_to_non_nullable
as List<EventoPartida>,siguienteEventoId: null == siguienteEventoId ? _self.siguienteEventoId : siguienteEventoId // ignore: cast_nullable_to_non_nullable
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
$CocinaCopyWith<$Res> get cocina {
  
  return $CocinaCopyWith<$Res>(_self.cocina, (value) {
    return _then(_self.copyWith(cocina: value));
  });
}/// Create a copy of EstadoPartida
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ModificadoresCopyWith<$Res> get modificadores {
  
  return $ModificadoresCopyWith<$Res>(_self.modificadores, (value) {
    return _then(_self.copyWith(modificadores: value));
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( Nivel nivel,  int semilla,  double segundosRestantes,  Cocina cocina,  Modificadores modificadores,  double segundosCuenta,  bool pausada,  int monedas,  int propinas,  int strikes,  int quemados,  int combo,  int comboMaximo,  double segundosDesdeUltimaEntrega,  List<ClienteEnFila> clientes,  double siguienteClienteEn,  int clientesCreados,  int clientesAtendidos,  Map<PowerUp, int> powerUps,  double congelarRestante,  double propinaDobleRestante,  double fuegoRapidoRestante,  int picos,  double fiestaRestante,  int enSuPunto,  List<EventoPartida> eventos,  int siguienteEventoId,  ResultadoPartida resultado)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _EstadoPartida() when $default != null:
return $default(_that.nivel,_that.semilla,_that.segundosRestantes,_that.cocina,_that.modificadores,_that.segundosCuenta,_that.pausada,_that.monedas,_that.propinas,_that.strikes,_that.quemados,_that.combo,_that.comboMaximo,_that.segundosDesdeUltimaEntrega,_that.clientes,_that.siguienteClienteEn,_that.clientesCreados,_that.clientesAtendidos,_that.powerUps,_that.congelarRestante,_that.propinaDobleRestante,_that.fuegoRapidoRestante,_that.picos,_that.fiestaRestante,_that.enSuPunto,_that.eventos,_that.siguienteEventoId,_that.resultado);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( Nivel nivel,  int semilla,  double segundosRestantes,  Cocina cocina,  Modificadores modificadores,  double segundosCuenta,  bool pausada,  int monedas,  int propinas,  int strikes,  int quemados,  int combo,  int comboMaximo,  double segundosDesdeUltimaEntrega,  List<ClienteEnFila> clientes,  double siguienteClienteEn,  int clientesCreados,  int clientesAtendidos,  Map<PowerUp, int> powerUps,  double congelarRestante,  double propinaDobleRestante,  double fuegoRapidoRestante,  int picos,  double fiestaRestante,  int enSuPunto,  List<EventoPartida> eventos,  int siguienteEventoId,  ResultadoPartida resultado)  $default,) {final _that = this;
switch (_that) {
case _EstadoPartida():
return $default(_that.nivel,_that.semilla,_that.segundosRestantes,_that.cocina,_that.modificadores,_that.segundosCuenta,_that.pausada,_that.monedas,_that.propinas,_that.strikes,_that.quemados,_that.combo,_that.comboMaximo,_that.segundosDesdeUltimaEntrega,_that.clientes,_that.siguienteClienteEn,_that.clientesCreados,_that.clientesAtendidos,_that.powerUps,_that.congelarRestante,_that.propinaDobleRestante,_that.fuegoRapidoRestante,_that.picos,_that.fiestaRestante,_that.enSuPunto,_that.eventos,_that.siguienteEventoId,_that.resultado);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( Nivel nivel,  int semilla,  double segundosRestantes,  Cocina cocina,  Modificadores modificadores,  double segundosCuenta,  bool pausada,  int monedas,  int propinas,  int strikes,  int quemados,  int combo,  int comboMaximo,  double segundosDesdeUltimaEntrega,  List<ClienteEnFila> clientes,  double siguienteClienteEn,  int clientesCreados,  int clientesAtendidos,  Map<PowerUp, int> powerUps,  double congelarRestante,  double propinaDobleRestante,  double fuegoRapidoRestante,  int picos,  double fiestaRestante,  int enSuPunto,  List<EventoPartida> eventos,  int siguienteEventoId,  ResultadoPartida resultado)?  $default,) {final _that = this;
switch (_that) {
case _EstadoPartida() when $default != null:
return $default(_that.nivel,_that.semilla,_that.segundosRestantes,_that.cocina,_that.modificadores,_that.segundosCuenta,_that.pausada,_that.monedas,_that.propinas,_that.strikes,_that.quemados,_that.combo,_that.comboMaximo,_that.segundosDesdeUltimaEntrega,_that.clientes,_that.siguienteClienteEn,_that.clientesCreados,_that.clientesAtendidos,_that.powerUps,_that.congelarRestante,_that.propinaDobleRestante,_that.fuegoRapidoRestante,_that.picos,_that.fiestaRestante,_that.enSuPunto,_that.eventos,_that.siguienteEventoId,_that.resultado);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _EstadoPartida extends EstadoPartida {
  const _EstadoPartida({required this.nivel, required this.semilla, required this.segundosRestantes, required this.cocina, this.modificadores = const Modificadores(), this.segundosCuenta = 3.0, this.pausada = false, this.monedas = 0, this.propinas = 0, this.strikes = 0, this.quemados = 0, this.combo = 0, this.comboMaximo = 0, this.segundosDesdeUltimaEntrega = 999.0,  List<ClienteEnFila> clientes = const <ClienteEnFila>[], this.siguienteClienteEn = 0.0, this.clientesCreados = 0, this.clientesAtendidos = 0,  Map<PowerUp, int> powerUps = const <PowerUp, int>{}, this.congelarRestante = 0.0, this.propinaDobleRestante = 0.0, this.fuegoRapidoRestante = 0.0, this.picos = 0, this.fiestaRestante = 0.0, this.enSuPunto = 0,  List<EventoPartida> eventos = const <EventoPartida>[], this.siguienteEventoId = 0, this.resultado = const ResultadoPartida.enCurso()}): _clientes = clientes,_powerUps = powerUps,_eventos = eventos,super._();
  factory _EstadoPartida.fromJson(Map<String, dynamic> json) => _$EstadoPartidaFromJson(json);

@override final  Nivel nivel;
/// Misma semilla = mismos clientes y pedidos (los dos teléfonos en versus).
@override final  int semilla;
/// Lo que le queda al reloj. En un nivel por clientes no se mueve.
@override final  double segundosRestantes;
@override final  Cocina cocina;
@override@JsonKey() final  Modificadores modificadores;
/// Cuenta regresiva "3, 2, 1, ¡A cocinar!" antes de empezar.
@override@JsonKey() final  double segundosCuenta;
@override@JsonKey() final  bool pausada;
@override@JsonKey() final  int monedas;
@override@JsonKey() final  int propinas;
/// Clientes que se fueron enojados (3 = derrota).
@override@JsonKey() final  int strikes;
/// Cosas que se dejaron quemar (para el reto "sin quemar").
@override@JsonKey() final  int quemados;
@override@JsonKey() final  int combo;
@override@JsonKey() final  int comboMaximo;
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
/// Power-ups que se trajeron a la partida y cuántos quedan.
 final  Map<PowerUp, int> _powerUps;
/// Power-ups que se trajeron a la partida y cuántos quedan.
@override@JsonKey() Map<PowerUp, int> get powerUps {
  if (_powerUps is EqualUnmodifiableMapView) return _powerUps;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_powerUps);
}

@override@JsonKey() final  double congelarRestante;
@override@JsonKey() final  double propinaDobleRestante;
@override@JsonKey() final  double fuegoRapidoRestante;
/// Picos prendidos de la piñata (7 = llena, se le puede pegar).
@override@JsonKey() final  int picos;
/// Lo que le queda a la Hora de fiesta (segundos).
@override@JsonKey() final  double fiestaRestante;
/// Cuántas veces se sacó algo de la plancha en su punto.
@override@JsonKey() final  int enSuPunto;
 final  List<EventoPartida> _eventos;
@override@JsonKey() List<EventoPartida> get eventos {
  if (_eventos is EqualUnmodifiableListView) return _eventos;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_eventos);
}

@override@JsonKey() final  int siguienteEventoId;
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
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _EstadoPartida&&(identical(other.nivel, nivel) || other.nivel == nivel)&&(identical(other.semilla, semilla) || other.semilla == semilla)&&(identical(other.segundosRestantes, segundosRestantes) || other.segundosRestantes == segundosRestantes)&&(identical(other.cocina, cocina) || other.cocina == cocina)&&(identical(other.modificadores, modificadores) || other.modificadores == modificadores)&&(identical(other.segundosCuenta, segundosCuenta) || other.segundosCuenta == segundosCuenta)&&(identical(other.pausada, pausada) || other.pausada == pausada)&&(identical(other.monedas, monedas) || other.monedas == monedas)&&(identical(other.propinas, propinas) || other.propinas == propinas)&&(identical(other.strikes, strikes) || other.strikes == strikes)&&(identical(other.quemados, quemados) || other.quemados == quemados)&&(identical(other.combo, combo) || other.combo == combo)&&(identical(other.comboMaximo, comboMaximo) || other.comboMaximo == comboMaximo)&&(identical(other.segundosDesdeUltimaEntrega, segundosDesdeUltimaEntrega) || other.segundosDesdeUltimaEntrega == segundosDesdeUltimaEntrega)&&const DeepCollectionEquality().equals(other.clientes, _clientes)&&(identical(other.siguienteClienteEn, siguienteClienteEn) || other.siguienteClienteEn == siguienteClienteEn)&&(identical(other.clientesCreados, clientesCreados) || other.clientesCreados == clientesCreados)&&(identical(other.clientesAtendidos, clientesAtendidos) || other.clientesAtendidos == clientesAtendidos)&&const DeepCollectionEquality().equals(other.powerUps, _powerUps)&&(identical(other.congelarRestante, congelarRestante) || other.congelarRestante == congelarRestante)&&(identical(other.propinaDobleRestante, propinaDobleRestante) || other.propinaDobleRestante == propinaDobleRestante)&&(identical(other.fuegoRapidoRestante, fuegoRapidoRestante) || other.fuegoRapidoRestante == fuegoRapidoRestante)&&(identical(other.picos, picos) || other.picos == picos)&&(identical(other.fiestaRestante, fiestaRestante) || other.fiestaRestante == fiestaRestante)&&(identical(other.enSuPunto, enSuPunto) || other.enSuPunto == enSuPunto)&&const DeepCollectionEquality().equals(other.eventos, _eventos)&&(identical(other.siguienteEventoId, siguienteEventoId) || other.siguienteEventoId == siguienteEventoId)&&(identical(other.resultado, resultado) || other.resultado == resultado));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hashAll([runtimeType,nivel,semilla,segundosRestantes,cocina,modificadores,segundosCuenta,pausada,monedas,propinas,strikes,quemados,combo,comboMaximo,segundosDesdeUltimaEntrega,const DeepCollectionEquality().hash(_clientes),siguienteClienteEn,clientesCreados,clientesAtendidos,const DeepCollectionEquality().hash(_powerUps),congelarRestante,propinaDobleRestante,fuegoRapidoRestante,picos,fiestaRestante,enSuPunto,const DeepCollectionEquality().hash(_eventos),siguienteEventoId,resultado]);
}

@override
String toString() {
    return 'EstadoPartida(nivel: $nivel, semilla: $semilla, segundosRestantes: $segundosRestantes, cocina: $cocina, modificadores: $modificadores, segundosCuenta: $segundosCuenta, pausada: $pausada, monedas: $monedas, propinas: $propinas, strikes: $strikes, quemados: $quemados, combo: $combo, comboMaximo: $comboMaximo, segundosDesdeUltimaEntrega: $segundosDesdeUltimaEntrega, clientes: $clientes, siguienteClienteEn: $siguienteClienteEn, clientesCreados: $clientesCreados, clientesAtendidos: $clientesAtendidos, powerUps: $powerUps, congelarRestante: $congelarRestante, propinaDobleRestante: $propinaDobleRestante, fuegoRapidoRestante: $fuegoRapidoRestante, picos: $picos, fiestaRestante: $fiestaRestante, enSuPunto: $enSuPunto, eventos: $eventos, siguienteEventoId: $siguienteEventoId, resultado: $resultado)';
}


}

/// @nodoc
abstract mixin class _$EstadoPartidaCopyWith<$Res> implements $EstadoPartidaCopyWith<$Res> {
  factory _$EstadoPartidaCopyWith(_EstadoPartida value, $Res Function(_EstadoPartida) _then) = __$EstadoPartidaCopyWithImpl;
@override @useResult
$Res call({
 Nivel nivel, int semilla, double segundosRestantes, Cocina cocina, Modificadores modificadores, double segundosCuenta, bool pausada, int monedas, int propinas, int strikes, int quemados, int combo, int comboMaximo, double segundosDesdeUltimaEntrega, List<ClienteEnFila> clientes, double siguienteClienteEn, int clientesCreados, int clientesAtendidos, Map<PowerUp, int> powerUps, double congelarRestante, double propinaDobleRestante, double fuegoRapidoRestante, int picos, double fiestaRestante, int enSuPunto, List<EventoPartida> eventos, int siguienteEventoId, ResultadoPartida resultado
});


@override $NivelCopyWith<$Res> get nivel;@override $CocinaCopyWith<$Res> get cocina;@override $ModificadoresCopyWith<$Res> get modificadores;@override $ResultadoPartidaCopyWith<$Res> get resultado;

}
/// @nodoc
class __$EstadoPartidaCopyWithImpl<$Res>
    implements _$EstadoPartidaCopyWith<$Res> {
  __$EstadoPartidaCopyWithImpl(this._self, this._then);

  final _EstadoPartida _self;
  final $Res Function(_EstadoPartida) _then;

/// Create a copy of EstadoPartida
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? nivel = null,Object? semilla = null,Object? segundosRestantes = null,Object? cocina = null,Object? modificadores = null,Object? segundosCuenta = null,Object? pausada = null,Object? monedas = null,Object? propinas = null,Object? strikes = null,Object? quemados = null,Object? combo = null,Object? comboMaximo = null,Object? segundosDesdeUltimaEntrega = null,Object? clientes = null,Object? siguienteClienteEn = null,Object? clientesCreados = null,Object? clientesAtendidos = null,Object? powerUps = null,Object? congelarRestante = null,Object? propinaDobleRestante = null,Object? fuegoRapidoRestante = null,Object? picos = null,Object? fiestaRestante = null,Object? enSuPunto = null,Object? eventos = null,Object? siguienteEventoId = null,Object? resultado = null,}) {
  return _then(_EstadoPartida(
nivel: null == nivel ? _self.nivel : nivel // ignore: cast_nullable_to_non_nullable
as Nivel,semilla: null == semilla ? _self.semilla : semilla // ignore: cast_nullable_to_non_nullable
as int,segundosRestantes: null == segundosRestantes ? _self.segundosRestantes : segundosRestantes // ignore: cast_nullable_to_non_nullable
as double,cocina: null == cocina ? _self.cocina : cocina // ignore: cast_nullable_to_non_nullable
as Cocina,modificadores: null == modificadores ? _self.modificadores : modificadores // ignore: cast_nullable_to_non_nullable
as Modificadores,segundosCuenta: null == segundosCuenta ? _self.segundosCuenta : segundosCuenta // ignore: cast_nullable_to_non_nullable
as double,pausada: null == pausada ? _self.pausada : pausada // ignore: cast_nullable_to_non_nullable
as bool,monedas: null == monedas ? _self.monedas : monedas // ignore: cast_nullable_to_non_nullable
as int,propinas: null == propinas ? _self.propinas : propinas // ignore: cast_nullable_to_non_nullable
as int,strikes: null == strikes ? _self.strikes : strikes // ignore: cast_nullable_to_non_nullable
as int,quemados: null == quemados ? _self.quemados : quemados // ignore: cast_nullable_to_non_nullable
as int,combo: null == combo ? _self.combo : combo // ignore: cast_nullable_to_non_nullable
as int,comboMaximo: null == comboMaximo ? _self.comboMaximo : comboMaximo // ignore: cast_nullable_to_non_nullable
as int,segundosDesdeUltimaEntrega: null == segundosDesdeUltimaEntrega ? _self.segundosDesdeUltimaEntrega : segundosDesdeUltimaEntrega // ignore: cast_nullable_to_non_nullable
as double,clientes: null == clientes ? _self._clientes : clientes // ignore: cast_nullable_to_non_nullable
as List<ClienteEnFila>,siguienteClienteEn: null == siguienteClienteEn ? _self.siguienteClienteEn : siguienteClienteEn // ignore: cast_nullable_to_non_nullable
as double,clientesCreados: null == clientesCreados ? _self.clientesCreados : clientesCreados // ignore: cast_nullable_to_non_nullable
as int,clientesAtendidos: null == clientesAtendidos ? _self.clientesAtendidos : clientesAtendidos // ignore: cast_nullable_to_non_nullable
as int,powerUps: null == powerUps ? _self._powerUps : powerUps // ignore: cast_nullable_to_non_nullable
as Map<PowerUp, int>,congelarRestante: null == congelarRestante ? _self.congelarRestante : congelarRestante // ignore: cast_nullable_to_non_nullable
as double,propinaDobleRestante: null == propinaDobleRestante ? _self.propinaDobleRestante : propinaDobleRestante // ignore: cast_nullable_to_non_nullable
as double,fuegoRapidoRestante: null == fuegoRapidoRestante ? _self.fuegoRapidoRestante : fuegoRapidoRestante // ignore: cast_nullable_to_non_nullable
as double,picos: null == picos ? _self.picos : picos // ignore: cast_nullable_to_non_nullable
as int,fiestaRestante: null == fiestaRestante ? _self.fiestaRestante : fiestaRestante // ignore: cast_nullable_to_non_nullable
as double,enSuPunto: null == enSuPunto ? _self.enSuPunto : enSuPunto // ignore: cast_nullable_to_non_nullable
as int,eventos: null == eventos ? _self._eventos : eventos // ignore: cast_nullable_to_non_nullable
as List<EventoPartida>,siguienteEventoId: null == siguienteEventoId ? _self.siguienteEventoId : siguienteEventoId // ignore: cast_nullable_to_non_nullable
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
$CocinaCopyWith<$Res> get cocina {
  
  return $CocinaCopyWith<$Res>(_self.cocina, (value) {
    return _then(_self.copyWith(cocina: value));
  });
}/// Create a copy of EstadoPartida
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ModificadoresCopyWith<$Res> get modificadores {
  
  return $ModificadoresCopyWith<$Res>(_self.modificadores, (value) {
    return _then(_self.copyWith(modificadores: value));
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
