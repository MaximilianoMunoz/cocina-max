// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'perfil_jugador.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$AjustesJugador {

 bool get vibracion; bool get musica; bool get efectos;
/// Create a copy of AjustesJugador
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AjustesJugadorCopyWith<AjustesJugador> get copyWith => _$AjustesJugadorCopyWithImpl<AjustesJugador>(this as AjustesJugador, _$identity);

  /// Serializes this AjustesJugador to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AjustesJugador;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AjustesJugador&&(identical(other.vibracion, _this.vibracion) || other.vibracion == _this.vibracion)&&(identical(other.musica, _this.musica) || other.musica == _this.musica)&&(identical(other.efectos, _this.efectos) || other.efectos == _this.efectos));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AjustesJugador;
  return Object.hash(runtimeType,_this.vibracion,_this.musica,_this.efectos);
}

@override
String toString() {
  final _this = this as AjustesJugador;
  return 'AjustesJugador(vibracion: ${_this.vibracion}, musica: ${_this.musica}, efectos: ${_this.efectos})';
}


}

/// @nodoc
abstract mixin class $AjustesJugadorCopyWith<$Res>  {
  factory $AjustesJugadorCopyWith(AjustesJugador value, $Res Function(AjustesJugador) _then) = _$AjustesJugadorCopyWithImpl;
@useResult
$Res call({
 bool vibracion, bool musica, bool efectos
});




}
/// @nodoc
class _$AjustesJugadorCopyWithImpl<$Res>
    implements $AjustesJugadorCopyWith<$Res> {
  _$AjustesJugadorCopyWithImpl(this._self, this._then);

  final AjustesJugador _self;
  final $Res Function(AjustesJugador) _then;

/// Create a copy of AjustesJugador
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? vibracion = null,Object? musica = null,Object? efectos = null,}) {
  return _then(AjustesJugador(
vibracion: null == vibracion ? _self.vibracion : vibracion // ignore: cast_nullable_to_non_nullable
as bool,musica: null == musica ? _self.musica : musica // ignore: cast_nullable_to_non_nullable
as bool,efectos: null == efectos ? _self.efectos : efectos // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [AjustesJugador].
extension AjustesJugadorPatterns on AjustesJugador {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AjustesJugador value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AjustesJugador() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AjustesJugador value)  $default,){
final _that = this;
switch (_that) {
case _AjustesJugador():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AjustesJugador value)?  $default,){
final _that = this;
switch (_that) {
case _AjustesJugador() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool vibracion,  bool musica,  bool efectos)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AjustesJugador() when $default != null:
return $default(_that.vibracion,_that.musica,_that.efectos);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool vibracion,  bool musica,  bool efectos)  $default,) {final _that = this;
switch (_that) {
case _AjustesJugador():
return $default(_that.vibracion,_that.musica,_that.efectos);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool vibracion,  bool musica,  bool efectos)?  $default,) {final _that = this;
switch (_that) {
case _AjustesJugador() when $default != null:
return $default(_that.vibracion,_that.musica,_that.efectos);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AjustesJugador implements AjustesJugador {
  const _AjustesJugador({this.vibracion = true, this.musica = true, this.efectos = true});
  factory _AjustesJugador.fromJson(Map<String, dynamic> json) => _$AjustesJugadorFromJson(json);

@override@JsonKey() final  bool vibracion;
@override@JsonKey() final  bool musica;
@override@JsonKey() final  bool efectos;

/// Create a copy of AjustesJugador
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AjustesJugadorCopyWith<_AjustesJugador> get copyWith => __$AjustesJugadorCopyWithImpl<_AjustesJugador>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AjustesJugadorToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AjustesJugador&&(identical(other.vibracion, vibracion) || other.vibracion == vibracion)&&(identical(other.musica, musica) || other.musica == musica)&&(identical(other.efectos, efectos) || other.efectos == efectos));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,vibracion,musica,efectos);
}

@override
String toString() {
    return 'AjustesJugador(vibracion: $vibracion, musica: $musica, efectos: $efectos)';
}


}

/// @nodoc
abstract mixin class _$AjustesJugadorCopyWith<$Res> implements $AjustesJugadorCopyWith<$Res> {
  factory _$AjustesJugadorCopyWith(_AjustesJugador value, $Res Function(_AjustesJugador) _then) = __$AjustesJugadorCopyWithImpl;
@override @useResult
$Res call({
 bool vibracion, bool musica, bool efectos
});




}
/// @nodoc
class __$AjustesJugadorCopyWithImpl<$Res>
    implements _$AjustesJugadorCopyWith<$Res> {
  __$AjustesJugadorCopyWithImpl(this._self, this._then);

  final _AjustesJugador _self;
  final $Res Function(_AjustesJugador) _then;

/// Create a copy of AjustesJugador
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? vibracion = null,Object? musica = null,Object? efectos = null,}) {
  return _then(_AjustesJugador(
vibracion: null == vibracion ? _self.vibracion : vibracion // ignore: cast_nullable_to_non_nullable
as bool,musica: null == musica ? _self.musica : musica // ignore: cast_nullable_to_non_nullable
as bool,efectos: null == efectos ? _self.efectos : efectos // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}


/// @nodoc
mixin _$PerfilJugador {

 String get uid; String get nombre; AparienciaChef get apariencia;/// Para gastar en mejoras y power-ups. Se empieza con algo para probar.
 int get monedas; int get xp;/// Mejor resultado por nivel (id del nivel → estrellas, 0 a 3).
 Map<String, int> get estrellas; Map<Mejora, int> get mejoras;/// Pieza de cada equipo que se tiene (0, 1 o 2).
 Map<Equipo, int> get equipo;/// Chiles de oro: la moneda que también se compra con dinero.
 int get chiles;/// Menús que tiene (nombres de `Menu`).
 List<String> get menus;/// Menús que ya probó gratis (una partida de prueba cada uno).
 List<String> get pruebas;/// Cómo se ve su truck por fuera y su cocina por dentro.
 AparienciaTruck get truck;/// Cosméticos comprados (`pintura:dorada`, `adorno:pinata`…).
 List<String> get cosmeticos;/// Ya no ve anuncios entre partidas (lo compró).
 bool get sinAnuncios;/// Anuncios con recompensa vistos hoy: `{dia, monedas, chiles}`.
 Map<String, int> get anunciosHoy; Map<PowerUp, int> get powerUps; int get partidasJugadas;/// Récord de monedas en partida rápida.
 int get recordRapida; AjustesJugador get ajustes;/// Ya pasó por el creador de chef (la primera vez se le manda ahí).
 bool get chefCreado;
/// Create a copy of PerfilJugador
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PerfilJugadorCopyWith<PerfilJugador> get copyWith => _$PerfilJugadorCopyWithImpl<PerfilJugador>(this as PerfilJugador, _$identity);

  /// Serializes this PerfilJugador to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as PerfilJugador;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PerfilJugador&&(identical(other.uid, _this.uid) || other.uid == _this.uid)&&(identical(other.nombre, _this.nombre) || other.nombre == _this.nombre)&&(identical(other.apariencia, _this.apariencia) || other.apariencia == _this.apariencia)&&(identical(other.monedas, _this.monedas) || other.monedas == _this.monedas)&&(identical(other.xp, _this.xp) || other.xp == _this.xp)&&const DeepCollectionEquality().equals(other.estrellas, _this.estrellas)&&const DeepCollectionEquality().equals(other.mejoras, _this.mejoras)&&const DeepCollectionEquality().equals(other.equipo, _this.equipo)&&(identical(other.chiles, _this.chiles) || other.chiles == _this.chiles)&&const DeepCollectionEquality().equals(other.menus, _this.menus)&&const DeepCollectionEquality().equals(other.pruebas, _this.pruebas)&&(identical(other.truck, _this.truck) || other.truck == _this.truck)&&const DeepCollectionEquality().equals(other.cosmeticos, _this.cosmeticos)&&(identical(other.sinAnuncios, _this.sinAnuncios) || other.sinAnuncios == _this.sinAnuncios)&&const DeepCollectionEquality().equals(other.anunciosHoy, _this.anunciosHoy)&&const DeepCollectionEquality().equals(other.powerUps, _this.powerUps)&&(identical(other.partidasJugadas, _this.partidasJugadas) || other.partidasJugadas == _this.partidasJugadas)&&(identical(other.recordRapida, _this.recordRapida) || other.recordRapida == _this.recordRapida)&&(identical(other.ajustes, _this.ajustes) || other.ajustes == _this.ajustes)&&(identical(other.chefCreado, _this.chefCreado) || other.chefCreado == _this.chefCreado));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as PerfilJugador;
  return Object.hashAll([runtimeType,_this.uid,_this.nombre,_this.apariencia,_this.monedas,_this.xp,const DeepCollectionEquality().hash(_this.estrellas),const DeepCollectionEquality().hash(_this.mejoras),const DeepCollectionEquality().hash(_this.equipo),_this.chiles,const DeepCollectionEquality().hash(_this.menus),const DeepCollectionEquality().hash(_this.pruebas),_this.truck,const DeepCollectionEquality().hash(_this.cosmeticos),_this.sinAnuncios,const DeepCollectionEquality().hash(_this.anunciosHoy),const DeepCollectionEquality().hash(_this.powerUps),_this.partidasJugadas,_this.recordRapida,_this.ajustes,_this.chefCreado]);
}

@override
String toString() {
  final _this = this as PerfilJugador;
  return 'PerfilJugador(uid: ${_this.uid}, nombre: ${_this.nombre}, apariencia: ${_this.apariencia}, monedas: ${_this.monedas}, xp: ${_this.xp}, estrellas: ${_this.estrellas}, mejoras: ${_this.mejoras}, equipo: ${_this.equipo}, chiles: ${_this.chiles}, menus: ${_this.menus}, pruebas: ${_this.pruebas}, truck: ${_this.truck}, cosmeticos: ${_this.cosmeticos}, sinAnuncios: ${_this.sinAnuncios}, anunciosHoy: ${_this.anunciosHoy}, powerUps: ${_this.powerUps}, partidasJugadas: ${_this.partidasJugadas}, recordRapida: ${_this.recordRapida}, ajustes: ${_this.ajustes}, chefCreado: ${_this.chefCreado})';
}


}

/// @nodoc
abstract mixin class $PerfilJugadorCopyWith<$Res>  {
  factory $PerfilJugadorCopyWith(PerfilJugador value, $Res Function(PerfilJugador) _then) = _$PerfilJugadorCopyWithImpl;
@useResult
$Res call({
 String uid, String nombre, AparienciaChef apariencia, int monedas, int xp, Map<String, int> estrellas, Map<Mejora, int> mejoras, Map<Equipo, int> equipo, int chiles, List<String> menus, List<String> pruebas, AparienciaTruck truck, List<String> cosmeticos, bool sinAnuncios, Map<String, int> anunciosHoy, Map<PowerUp, int> powerUps, int partidasJugadas, int recordRapida, AjustesJugador ajustes, bool chefCreado
});


$AparienciaChefCopyWith<$Res> get apariencia;$AparienciaTruckCopyWith<$Res> get truck;$AjustesJugadorCopyWith<$Res> get ajustes;

}
/// @nodoc
class _$PerfilJugadorCopyWithImpl<$Res>
    implements $PerfilJugadorCopyWith<$Res> {
  _$PerfilJugadorCopyWithImpl(this._self, this._then);

  final PerfilJugador _self;
  final $Res Function(PerfilJugador) _then;

/// Create a copy of PerfilJugador
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? uid = null,Object? nombre = null,Object? apariencia = null,Object? monedas = null,Object? xp = null,Object? estrellas = null,Object? mejoras = null,Object? equipo = null,Object? chiles = null,Object? menus = null,Object? pruebas = null,Object? truck = null,Object? cosmeticos = null,Object? sinAnuncios = null,Object? anunciosHoy = null,Object? powerUps = null,Object? partidasJugadas = null,Object? recordRapida = null,Object? ajustes = null,Object? chefCreado = null,}) {
  return _then(PerfilJugador(
uid: null == uid ? _self.uid : uid // ignore: cast_nullable_to_non_nullable
as String,nombre: null == nombre ? _self.nombre : nombre // ignore: cast_nullable_to_non_nullable
as String,apariencia: null == apariencia ? _self.apariencia : apariencia // ignore: cast_nullable_to_non_nullable
as AparienciaChef,monedas: null == monedas ? _self.monedas : monedas // ignore: cast_nullable_to_non_nullable
as int,xp: null == xp ? _self.xp : xp // ignore: cast_nullable_to_non_nullable
as int,estrellas: null == estrellas ? _self.estrellas : estrellas // ignore: cast_nullable_to_non_nullable
as Map<String, int>,mejoras: null == mejoras ? _self.mejoras : mejoras // ignore: cast_nullable_to_non_nullable
as Map<Mejora, int>,equipo: null == equipo ? _self.equipo : equipo // ignore: cast_nullable_to_non_nullable
as Map<Equipo, int>,chiles: null == chiles ? _self.chiles : chiles // ignore: cast_nullable_to_non_nullable
as int,menus: null == menus ? _self.menus : menus // ignore: cast_nullable_to_non_nullable
as List<String>,pruebas: null == pruebas ? _self.pruebas : pruebas // ignore: cast_nullable_to_non_nullable
as List<String>,truck: null == truck ? _self.truck : truck // ignore: cast_nullable_to_non_nullable
as AparienciaTruck,cosmeticos: null == cosmeticos ? _self.cosmeticos : cosmeticos // ignore: cast_nullable_to_non_nullable
as List<String>,sinAnuncios: null == sinAnuncios ? _self.sinAnuncios : sinAnuncios // ignore: cast_nullable_to_non_nullable
as bool,anunciosHoy: null == anunciosHoy ? _self.anunciosHoy : anunciosHoy // ignore: cast_nullable_to_non_nullable
as Map<String, int>,powerUps: null == powerUps ? _self.powerUps : powerUps // ignore: cast_nullable_to_non_nullable
as Map<PowerUp, int>,partidasJugadas: null == partidasJugadas ? _self.partidasJugadas : partidasJugadas // ignore: cast_nullable_to_non_nullable
as int,recordRapida: null == recordRapida ? _self.recordRapida : recordRapida // ignore: cast_nullable_to_non_nullable
as int,ajustes: null == ajustes ? _self.ajustes : ajustes // ignore: cast_nullable_to_non_nullable
as AjustesJugador,chefCreado: null == chefCreado ? _self.chefCreado : chefCreado // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}
/// Create a copy of PerfilJugador
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AparienciaChefCopyWith<$Res> get apariencia {
  
  return $AparienciaChefCopyWith<$Res>(_self.apariencia, (value) {
    return _then(_self.copyWith(apariencia: value));
  });
}/// Create a copy of PerfilJugador
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AparienciaTruckCopyWith<$Res> get truck {
  
  return $AparienciaTruckCopyWith<$Res>(_self.truck, (value) {
    return _then(_self.copyWith(truck: value));
  });
}/// Create a copy of PerfilJugador
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AjustesJugadorCopyWith<$Res> get ajustes {
  
  return $AjustesJugadorCopyWith<$Res>(_self.ajustes, (value) {
    return _then(_self.copyWith(ajustes: value));
  });
}
}


/// Adds pattern-matching-related methods to [PerfilJugador].
extension PerfilJugadorPatterns on PerfilJugador {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PerfilJugador value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PerfilJugador() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PerfilJugador value)  $default,){
final _that = this;
switch (_that) {
case _PerfilJugador():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PerfilJugador value)?  $default,){
final _that = this;
switch (_that) {
case _PerfilJugador() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String uid,  String nombre,  AparienciaChef apariencia,  int monedas,  int xp,  Map<String, int> estrellas,  Map<Mejora, int> mejoras,  Map<Equipo, int> equipo,  int chiles,  List<String> menus,  List<String> pruebas,  AparienciaTruck truck,  List<String> cosmeticos,  bool sinAnuncios,  Map<String, int> anunciosHoy,  Map<PowerUp, int> powerUps,  int partidasJugadas,  int recordRapida,  AjustesJugador ajustes,  bool chefCreado)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PerfilJugador() when $default != null:
return $default(_that.uid,_that.nombre,_that.apariencia,_that.monedas,_that.xp,_that.estrellas,_that.mejoras,_that.equipo,_that.chiles,_that.menus,_that.pruebas,_that.truck,_that.cosmeticos,_that.sinAnuncios,_that.anunciosHoy,_that.powerUps,_that.partidasJugadas,_that.recordRapida,_that.ajustes,_that.chefCreado);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String uid,  String nombre,  AparienciaChef apariencia,  int monedas,  int xp,  Map<String, int> estrellas,  Map<Mejora, int> mejoras,  Map<Equipo, int> equipo,  int chiles,  List<String> menus,  List<String> pruebas,  AparienciaTruck truck,  List<String> cosmeticos,  bool sinAnuncios,  Map<String, int> anunciosHoy,  Map<PowerUp, int> powerUps,  int partidasJugadas,  int recordRapida,  AjustesJugador ajustes,  bool chefCreado)  $default,) {final _that = this;
switch (_that) {
case _PerfilJugador():
return $default(_that.uid,_that.nombre,_that.apariencia,_that.monedas,_that.xp,_that.estrellas,_that.mejoras,_that.equipo,_that.chiles,_that.menus,_that.pruebas,_that.truck,_that.cosmeticos,_that.sinAnuncios,_that.anunciosHoy,_that.powerUps,_that.partidasJugadas,_that.recordRapida,_that.ajustes,_that.chefCreado);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String uid,  String nombre,  AparienciaChef apariencia,  int monedas,  int xp,  Map<String, int> estrellas,  Map<Mejora, int> mejoras,  Map<Equipo, int> equipo,  int chiles,  List<String> menus,  List<String> pruebas,  AparienciaTruck truck,  List<String> cosmeticos,  bool sinAnuncios,  Map<String, int> anunciosHoy,  Map<PowerUp, int> powerUps,  int partidasJugadas,  int recordRapida,  AjustesJugador ajustes,  bool chefCreado)?  $default,) {final _that = this;
switch (_that) {
case _PerfilJugador() when $default != null:
return $default(_that.uid,_that.nombre,_that.apariencia,_that.monedas,_that.xp,_that.estrellas,_that.mejoras,_that.equipo,_that.chiles,_that.menus,_that.pruebas,_that.truck,_that.cosmeticos,_that.sinAnuncios,_that.anunciosHoy,_that.powerUps,_that.partidasJugadas,_that.recordRapida,_that.ajustes,_that.chefCreado);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PerfilJugador implements PerfilJugador {
  const _PerfilJugador({required this.uid, this.nombre = 'Max', this.apariencia = const AparienciaChef(), this.monedas = 300, this.xp = 0,  Map<String, int> estrellas = const <String, int>{},  Map<Mejora, int> mejoras = const <Mejora, int>{},  Map<Equipo, int> equipo = const <Equipo, int>{}, this.chiles = 0,  List<String> menus = const <String>['hamburguesas'],  List<String> pruebas = const <String>[], this.truck = const AparienciaTruck(),  List<String> cosmeticos = const <String>[], this.sinAnuncios = false,  Map<String, int> anunciosHoy = const <String, int>{},  Map<PowerUp, int> powerUps = const <PowerUp, int>{PowerUp.congelarPaciencia : 1, PowerUp.coccionInstantanea : 1}, this.partidasJugadas = 0, this.recordRapida = 0, this.ajustes = const AjustesJugador(), this.chefCreado = false}): _estrellas = estrellas,_mejoras = mejoras,_equipo = equipo,_menus = menus,_pruebas = pruebas,_cosmeticos = cosmeticos,_anunciosHoy = anunciosHoy,_powerUps = powerUps;
  factory _PerfilJugador.fromJson(Map<String, dynamic> json) => _$PerfilJugadorFromJson(json);

@override final  String uid;
@override@JsonKey() final  String nombre;
@override@JsonKey() final  AparienciaChef apariencia;
/// Para gastar en mejoras y power-ups. Se empieza con algo para probar.
@override@JsonKey() final  int monedas;
@override@JsonKey() final  int xp;
/// Mejor resultado por nivel (id del nivel → estrellas, 0 a 3).
 final  Map<String, int> _estrellas;
/// Mejor resultado por nivel (id del nivel → estrellas, 0 a 3).
@override@JsonKey() Map<String, int> get estrellas {
  if (_estrellas is EqualUnmodifiableMapView) return _estrellas;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_estrellas);
}

 final  Map<Mejora, int> _mejoras;
@override@JsonKey() Map<Mejora, int> get mejoras {
  if (_mejoras is EqualUnmodifiableMapView) return _mejoras;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_mejoras);
}

/// Pieza de cada equipo que se tiene (0, 1 o 2).
 final  Map<Equipo, int> _equipo;
/// Pieza de cada equipo que se tiene (0, 1 o 2).
@override@JsonKey() Map<Equipo, int> get equipo {
  if (_equipo is EqualUnmodifiableMapView) return _equipo;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_equipo);
}

/// Chiles de oro: la moneda que también se compra con dinero.
@override@JsonKey() final  int chiles;
/// Menús que tiene (nombres de `Menu`).
 final  List<String> _menus;
/// Menús que tiene (nombres de `Menu`).
@override@JsonKey() List<String> get menus {
  if (_menus is EqualUnmodifiableListView) return _menus;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_menus);
}

/// Menús que ya probó gratis (una partida de prueba cada uno).
 final  List<String> _pruebas;
/// Menús que ya probó gratis (una partida de prueba cada uno).
@override@JsonKey() List<String> get pruebas {
  if (_pruebas is EqualUnmodifiableListView) return _pruebas;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_pruebas);
}

/// Cómo se ve su truck por fuera y su cocina por dentro.
@override@JsonKey() final  AparienciaTruck truck;
/// Cosméticos comprados (`pintura:dorada`, `adorno:pinata`…).
 final  List<String> _cosmeticos;
/// Cosméticos comprados (`pintura:dorada`, `adorno:pinata`…).
@override@JsonKey() List<String> get cosmeticos {
  if (_cosmeticos is EqualUnmodifiableListView) return _cosmeticos;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_cosmeticos);
}

/// Ya no ve anuncios entre partidas (lo compró).
@override@JsonKey() final  bool sinAnuncios;
/// Anuncios con recompensa vistos hoy: `{dia, monedas, chiles}`.
 final  Map<String, int> _anunciosHoy;
/// Anuncios con recompensa vistos hoy: `{dia, monedas, chiles}`.
@override@JsonKey() Map<String, int> get anunciosHoy {
  if (_anunciosHoy is EqualUnmodifiableMapView) return _anunciosHoy;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_anunciosHoy);
}

 final  Map<PowerUp, int> _powerUps;
@override@JsonKey() Map<PowerUp, int> get powerUps {
  if (_powerUps is EqualUnmodifiableMapView) return _powerUps;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_powerUps);
}

@override@JsonKey() final  int partidasJugadas;
/// Récord de monedas en partida rápida.
@override@JsonKey() final  int recordRapida;
@override@JsonKey() final  AjustesJugador ajustes;
/// Ya pasó por el creador de chef (la primera vez se le manda ahí).
@override@JsonKey() final  bool chefCreado;

/// Create a copy of PerfilJugador
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PerfilJugadorCopyWith<_PerfilJugador> get copyWith => __$PerfilJugadorCopyWithImpl<_PerfilJugador>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PerfilJugadorToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PerfilJugador&&(identical(other.uid, uid) || other.uid == uid)&&(identical(other.nombre, nombre) || other.nombre == nombre)&&(identical(other.apariencia, apariencia) || other.apariencia == apariencia)&&(identical(other.monedas, monedas) || other.monedas == monedas)&&(identical(other.xp, xp) || other.xp == xp)&&const DeepCollectionEquality().equals(other.estrellas, _estrellas)&&const DeepCollectionEquality().equals(other.mejoras, _mejoras)&&const DeepCollectionEquality().equals(other.equipo, _equipo)&&(identical(other.chiles, chiles) || other.chiles == chiles)&&const DeepCollectionEquality().equals(other.menus, _menus)&&const DeepCollectionEquality().equals(other.pruebas, _pruebas)&&(identical(other.truck, truck) || other.truck == truck)&&const DeepCollectionEquality().equals(other.cosmeticos, _cosmeticos)&&(identical(other.sinAnuncios, sinAnuncios) || other.sinAnuncios == sinAnuncios)&&const DeepCollectionEquality().equals(other.anunciosHoy, _anunciosHoy)&&const DeepCollectionEquality().equals(other.powerUps, _powerUps)&&(identical(other.partidasJugadas, partidasJugadas) || other.partidasJugadas == partidasJugadas)&&(identical(other.recordRapida, recordRapida) || other.recordRapida == recordRapida)&&(identical(other.ajustes, ajustes) || other.ajustes == ajustes)&&(identical(other.chefCreado, chefCreado) || other.chefCreado == chefCreado));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hashAll([runtimeType,uid,nombre,apariencia,monedas,xp,const DeepCollectionEquality().hash(_estrellas),const DeepCollectionEquality().hash(_mejoras),const DeepCollectionEquality().hash(_equipo),chiles,const DeepCollectionEquality().hash(_menus),const DeepCollectionEquality().hash(_pruebas),truck,const DeepCollectionEquality().hash(_cosmeticos),sinAnuncios,const DeepCollectionEquality().hash(_anunciosHoy),const DeepCollectionEquality().hash(_powerUps),partidasJugadas,recordRapida,ajustes,chefCreado]);
}

@override
String toString() {
    return 'PerfilJugador(uid: $uid, nombre: $nombre, apariencia: $apariencia, monedas: $monedas, xp: $xp, estrellas: $estrellas, mejoras: $mejoras, equipo: $equipo, chiles: $chiles, menus: $menus, pruebas: $pruebas, truck: $truck, cosmeticos: $cosmeticos, sinAnuncios: $sinAnuncios, anunciosHoy: $anunciosHoy, powerUps: $powerUps, partidasJugadas: $partidasJugadas, recordRapida: $recordRapida, ajustes: $ajustes, chefCreado: $chefCreado)';
}


}

/// @nodoc
abstract mixin class _$PerfilJugadorCopyWith<$Res> implements $PerfilJugadorCopyWith<$Res> {
  factory _$PerfilJugadorCopyWith(_PerfilJugador value, $Res Function(_PerfilJugador) _then) = __$PerfilJugadorCopyWithImpl;
@override @useResult
$Res call({
 String uid, String nombre, AparienciaChef apariencia, int monedas, int xp, Map<String, int> estrellas, Map<Mejora, int> mejoras, Map<Equipo, int> equipo, int chiles, List<String> menus, List<String> pruebas, AparienciaTruck truck, List<String> cosmeticos, bool sinAnuncios, Map<String, int> anunciosHoy, Map<PowerUp, int> powerUps, int partidasJugadas, int recordRapida, AjustesJugador ajustes, bool chefCreado
});


@override $AparienciaChefCopyWith<$Res> get apariencia;@override $AparienciaTruckCopyWith<$Res> get truck;@override $AjustesJugadorCopyWith<$Res> get ajustes;

}
/// @nodoc
class __$PerfilJugadorCopyWithImpl<$Res>
    implements _$PerfilJugadorCopyWith<$Res> {
  __$PerfilJugadorCopyWithImpl(this._self, this._then);

  final _PerfilJugador _self;
  final $Res Function(_PerfilJugador) _then;

/// Create a copy of PerfilJugador
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? uid = null,Object? nombre = null,Object? apariencia = null,Object? monedas = null,Object? xp = null,Object? estrellas = null,Object? mejoras = null,Object? equipo = null,Object? chiles = null,Object? menus = null,Object? pruebas = null,Object? truck = null,Object? cosmeticos = null,Object? sinAnuncios = null,Object? anunciosHoy = null,Object? powerUps = null,Object? partidasJugadas = null,Object? recordRapida = null,Object? ajustes = null,Object? chefCreado = null,}) {
  return _then(_PerfilJugador(
uid: null == uid ? _self.uid : uid // ignore: cast_nullable_to_non_nullable
as String,nombre: null == nombre ? _self.nombre : nombre // ignore: cast_nullable_to_non_nullable
as String,apariencia: null == apariencia ? _self.apariencia : apariencia // ignore: cast_nullable_to_non_nullable
as AparienciaChef,monedas: null == monedas ? _self.monedas : monedas // ignore: cast_nullable_to_non_nullable
as int,xp: null == xp ? _self.xp : xp // ignore: cast_nullable_to_non_nullable
as int,estrellas: null == estrellas ? _self._estrellas : estrellas // ignore: cast_nullable_to_non_nullable
as Map<String, int>,mejoras: null == mejoras ? _self._mejoras : mejoras // ignore: cast_nullable_to_non_nullable
as Map<Mejora, int>,equipo: null == equipo ? _self._equipo : equipo // ignore: cast_nullable_to_non_nullable
as Map<Equipo, int>,chiles: null == chiles ? _self.chiles : chiles // ignore: cast_nullable_to_non_nullable
as int,menus: null == menus ? _self._menus : menus // ignore: cast_nullable_to_non_nullable
as List<String>,pruebas: null == pruebas ? _self._pruebas : pruebas // ignore: cast_nullable_to_non_nullable
as List<String>,truck: null == truck ? _self.truck : truck // ignore: cast_nullable_to_non_nullable
as AparienciaTruck,cosmeticos: null == cosmeticos ? _self._cosmeticos : cosmeticos // ignore: cast_nullable_to_non_nullable
as List<String>,sinAnuncios: null == sinAnuncios ? _self.sinAnuncios : sinAnuncios // ignore: cast_nullable_to_non_nullable
as bool,anunciosHoy: null == anunciosHoy ? _self._anunciosHoy : anunciosHoy // ignore: cast_nullable_to_non_nullable
as Map<String, int>,powerUps: null == powerUps ? _self._powerUps : powerUps // ignore: cast_nullable_to_non_nullable
as Map<PowerUp, int>,partidasJugadas: null == partidasJugadas ? _self.partidasJugadas : partidasJugadas // ignore: cast_nullable_to_non_nullable
as int,recordRapida: null == recordRapida ? _self.recordRapida : recordRapida // ignore: cast_nullable_to_non_nullable
as int,ajustes: null == ajustes ? _self.ajustes : ajustes // ignore: cast_nullable_to_non_nullable
as AjustesJugador,chefCreado: null == chefCreado ? _self.chefCreado : chefCreado // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

/// Create a copy of PerfilJugador
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AparienciaChefCopyWith<$Res> get apariencia {
  
  return $AparienciaChefCopyWith<$Res>(_self.apariencia, (value) {
    return _then(_self.copyWith(apariencia: value));
  });
}/// Create a copy of PerfilJugador
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AparienciaTruckCopyWith<$Res> get truck {
  
  return $AparienciaTruckCopyWith<$Res>(_self.truck, (value) {
    return _then(_self.copyWith(truck: value));
  });
}/// Create a copy of PerfilJugador
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AjustesJugadorCopyWith<$Res> get ajustes {
  
  return $AjustesJugadorCopyWith<$Res>(_self.ajustes, (value) {
    return _then(_self.copyWith(ajustes: value));
  });
}
}

// dart format on
