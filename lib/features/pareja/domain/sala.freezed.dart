// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'sala.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$JugadorSala {

 String get uid; String get nombre; AparienciaChef get apariencia;/// 1 = anfitrión (turquesa), 2 = invitado (rosa).
 int get numero; bool get listo; bool get conectado;
/// Create a copy of JugadorSala
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$JugadorSalaCopyWith<JugadorSala> get copyWith => _$JugadorSalaCopyWithImpl<JugadorSala>(this as JugadorSala, _$identity);

  /// Serializes this JugadorSala to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as JugadorSala;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is JugadorSala&&(identical(other.uid, _this.uid) || other.uid == _this.uid)&&(identical(other.nombre, _this.nombre) || other.nombre == _this.nombre)&&(identical(other.apariencia, _this.apariencia) || other.apariencia == _this.apariencia)&&(identical(other.numero, _this.numero) || other.numero == _this.numero)&&(identical(other.listo, _this.listo) || other.listo == _this.listo)&&(identical(other.conectado, _this.conectado) || other.conectado == _this.conectado));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as JugadorSala;
  return Object.hash(runtimeType,_this.uid,_this.nombre,_this.apariencia,_this.numero,_this.listo,_this.conectado);
}

@override
String toString() {
  final _this = this as JugadorSala;
  return 'JugadorSala(uid: ${_this.uid}, nombre: ${_this.nombre}, apariencia: ${_this.apariencia}, numero: ${_this.numero}, listo: ${_this.listo}, conectado: ${_this.conectado})';
}


}

/// @nodoc
abstract mixin class $JugadorSalaCopyWith<$Res>  {
  factory $JugadorSalaCopyWith(JugadorSala value, $Res Function(JugadorSala) _then) = _$JugadorSalaCopyWithImpl;
@useResult
$Res call({
 String uid, String nombre, AparienciaChef apariencia, int numero, bool listo, bool conectado
});


$AparienciaChefCopyWith<$Res> get apariencia;

}
/// @nodoc
class _$JugadorSalaCopyWithImpl<$Res>
    implements $JugadorSalaCopyWith<$Res> {
  _$JugadorSalaCopyWithImpl(this._self, this._then);

  final JugadorSala _self;
  final $Res Function(JugadorSala) _then;

/// Create a copy of JugadorSala
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? uid = null,Object? nombre = null,Object? apariencia = null,Object? numero = null,Object? listo = null,Object? conectado = null,}) {
  return _then(JugadorSala(
uid: null == uid ? _self.uid : uid // ignore: cast_nullable_to_non_nullable
as String,nombre: null == nombre ? _self.nombre : nombre // ignore: cast_nullable_to_non_nullable
as String,apariencia: null == apariencia ? _self.apariencia : apariencia // ignore: cast_nullable_to_non_nullable
as AparienciaChef,numero: null == numero ? _self.numero : numero // ignore: cast_nullable_to_non_nullable
as int,listo: null == listo ? _self.listo : listo // ignore: cast_nullable_to_non_nullable
as bool,conectado: null == conectado ? _self.conectado : conectado // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}
/// Create a copy of JugadorSala
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AparienciaChefCopyWith<$Res> get apariencia {
  
  return $AparienciaChefCopyWith<$Res>(_self.apariencia, (value) {
    return _then(_self.copyWith(apariencia: value));
  });
}
}


/// Adds pattern-matching-related methods to [JugadorSala].
extension JugadorSalaPatterns on JugadorSala {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _JugadorSala value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _JugadorSala() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _JugadorSala value)  $default,){
final _that = this;
switch (_that) {
case _JugadorSala():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _JugadorSala value)?  $default,){
final _that = this;
switch (_that) {
case _JugadorSala() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String uid,  String nombre,  AparienciaChef apariencia,  int numero,  bool listo,  bool conectado)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _JugadorSala() when $default != null:
return $default(_that.uid,_that.nombre,_that.apariencia,_that.numero,_that.listo,_that.conectado);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String uid,  String nombre,  AparienciaChef apariencia,  int numero,  bool listo,  bool conectado)  $default,) {final _that = this;
switch (_that) {
case _JugadorSala():
return $default(_that.uid,_that.nombre,_that.apariencia,_that.numero,_that.listo,_that.conectado);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String uid,  String nombre,  AparienciaChef apariencia,  int numero,  bool listo,  bool conectado)?  $default,) {final _that = this;
switch (_that) {
case _JugadorSala() when $default != null:
return $default(_that.uid,_that.nombre,_that.apariencia,_that.numero,_that.listo,_that.conectado);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _JugadorSala implements JugadorSala {
  const _JugadorSala({required this.uid, required this.nombre, required this.apariencia, required this.numero, this.listo = false, this.conectado = true});
  factory _JugadorSala.fromJson(Map<String, dynamic> json) => _$JugadorSalaFromJson(json);

@override final  String uid;
@override final  String nombre;
@override final  AparienciaChef apariencia;
/// 1 = anfitrión (turquesa), 2 = invitado (rosa).
@override final  int numero;
@override@JsonKey() final  bool listo;
@override@JsonKey() final  bool conectado;

/// Create a copy of JugadorSala
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$JugadorSalaCopyWith<_JugadorSala> get copyWith => __$JugadorSalaCopyWithImpl<_JugadorSala>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$JugadorSalaToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _JugadorSala&&(identical(other.uid, uid) || other.uid == uid)&&(identical(other.nombre, nombre) || other.nombre == nombre)&&(identical(other.apariencia, apariencia) || other.apariencia == apariencia)&&(identical(other.numero, numero) || other.numero == numero)&&(identical(other.listo, listo) || other.listo == listo)&&(identical(other.conectado, conectado) || other.conectado == conectado));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,uid,nombre,apariencia,numero,listo,conectado);
}

@override
String toString() {
    return 'JugadorSala(uid: $uid, nombre: $nombre, apariencia: $apariencia, numero: $numero, listo: $listo, conectado: $conectado)';
}


}

/// @nodoc
abstract mixin class _$JugadorSalaCopyWith<$Res> implements $JugadorSalaCopyWith<$Res> {
  factory _$JugadorSalaCopyWith(_JugadorSala value, $Res Function(_JugadorSala) _then) = __$JugadorSalaCopyWithImpl;
@override @useResult
$Res call({
 String uid, String nombre, AparienciaChef apariencia, int numero, bool listo, bool conectado
});


@override $AparienciaChefCopyWith<$Res> get apariencia;

}
/// @nodoc
class __$JugadorSalaCopyWithImpl<$Res>
    implements _$JugadorSalaCopyWith<$Res> {
  __$JugadorSalaCopyWithImpl(this._self, this._then);

  final _JugadorSala _self;
  final $Res Function(_JugadorSala) _then;

/// Create a copy of JugadorSala
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? uid = null,Object? nombre = null,Object? apariencia = null,Object? numero = null,Object? listo = null,Object? conectado = null,}) {
  return _then(_JugadorSala(
uid: null == uid ? _self.uid : uid // ignore: cast_nullable_to_non_nullable
as String,nombre: null == nombre ? _self.nombre : nombre // ignore: cast_nullable_to_non_nullable
as String,apariencia: null == apariencia ? _self.apariencia : apariencia // ignore: cast_nullable_to_non_nullable
as AparienciaChef,numero: null == numero ? _self.numero : numero // ignore: cast_nullable_to_non_nullable
as int,listo: null == listo ? _self.listo : listo // ignore: cast_nullable_to_non_nullable
as bool,conectado: null == conectado ? _self.conectado : conectado // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

/// Create a copy of JugadorSala
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AparienciaChefCopyWith<$Res> get apariencia {
  
  return $AparienciaChefCopyWith<$Res>(_self.apariencia, (value) {
    return _then(_self.copyWith(apariencia: value));
  });
}
}


/// @nodoc
mixin _$MarcadorVersus {

 int get monedas; int get clientes; int get comboMaximo; int get strikes; bool get terminado;
/// Create a copy of MarcadorVersus
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MarcadorVersusCopyWith<MarcadorVersus> get copyWith => _$MarcadorVersusCopyWithImpl<MarcadorVersus>(this as MarcadorVersus, _$identity);

  /// Serializes this MarcadorVersus to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as MarcadorVersus;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MarcadorVersus&&(identical(other.monedas, _this.monedas) || other.monedas == _this.monedas)&&(identical(other.clientes, _this.clientes) || other.clientes == _this.clientes)&&(identical(other.comboMaximo, _this.comboMaximo) || other.comboMaximo == _this.comboMaximo)&&(identical(other.strikes, _this.strikes) || other.strikes == _this.strikes)&&(identical(other.terminado, _this.terminado) || other.terminado == _this.terminado));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as MarcadorVersus;
  return Object.hash(runtimeType,_this.monedas,_this.clientes,_this.comboMaximo,_this.strikes,_this.terminado);
}

@override
String toString() {
  final _this = this as MarcadorVersus;
  return 'MarcadorVersus(monedas: ${_this.monedas}, clientes: ${_this.clientes}, comboMaximo: ${_this.comboMaximo}, strikes: ${_this.strikes}, terminado: ${_this.terminado})';
}


}

/// @nodoc
abstract mixin class $MarcadorVersusCopyWith<$Res>  {
  factory $MarcadorVersusCopyWith(MarcadorVersus value, $Res Function(MarcadorVersus) _then) = _$MarcadorVersusCopyWithImpl;
@useResult
$Res call({
 int monedas, int clientes, int comboMaximo, int strikes, bool terminado
});




}
/// @nodoc
class _$MarcadorVersusCopyWithImpl<$Res>
    implements $MarcadorVersusCopyWith<$Res> {
  _$MarcadorVersusCopyWithImpl(this._self, this._then);

  final MarcadorVersus _self;
  final $Res Function(MarcadorVersus) _then;

/// Create a copy of MarcadorVersus
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? monedas = null,Object? clientes = null,Object? comboMaximo = null,Object? strikes = null,Object? terminado = null,}) {
  return _then(MarcadorVersus(
monedas: null == monedas ? _self.monedas : monedas // ignore: cast_nullable_to_non_nullable
as int,clientes: null == clientes ? _self.clientes : clientes // ignore: cast_nullable_to_non_nullable
as int,comboMaximo: null == comboMaximo ? _self.comboMaximo : comboMaximo // ignore: cast_nullable_to_non_nullable
as int,strikes: null == strikes ? _self.strikes : strikes // ignore: cast_nullable_to_non_nullable
as int,terminado: null == terminado ? _self.terminado : terminado // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [MarcadorVersus].
extension MarcadorVersusPatterns on MarcadorVersus {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MarcadorVersus value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MarcadorVersus() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MarcadorVersus value)  $default,){
final _that = this;
switch (_that) {
case _MarcadorVersus():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MarcadorVersus value)?  $default,){
final _that = this;
switch (_that) {
case _MarcadorVersus() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int monedas,  int clientes,  int comboMaximo,  int strikes,  bool terminado)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MarcadorVersus() when $default != null:
return $default(_that.monedas,_that.clientes,_that.comboMaximo,_that.strikes,_that.terminado);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int monedas,  int clientes,  int comboMaximo,  int strikes,  bool terminado)  $default,) {final _that = this;
switch (_that) {
case _MarcadorVersus():
return $default(_that.monedas,_that.clientes,_that.comboMaximo,_that.strikes,_that.terminado);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int monedas,  int clientes,  int comboMaximo,  int strikes,  bool terminado)?  $default,) {final _that = this;
switch (_that) {
case _MarcadorVersus() when $default != null:
return $default(_that.monedas,_that.clientes,_that.comboMaximo,_that.strikes,_that.terminado);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _MarcadorVersus implements MarcadorVersus {
  const _MarcadorVersus({this.monedas = 0, this.clientes = 0, this.comboMaximo = 0, this.strikes = 0, this.terminado = false});
  factory _MarcadorVersus.fromJson(Map<String, dynamic> json) => _$MarcadorVersusFromJson(json);

@override@JsonKey() final  int monedas;
@override@JsonKey() final  int clientes;
@override@JsonKey() final  int comboMaximo;
@override@JsonKey() final  int strikes;
@override@JsonKey() final  bool terminado;

/// Create a copy of MarcadorVersus
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MarcadorVersusCopyWith<_MarcadorVersus> get copyWith => __$MarcadorVersusCopyWithImpl<_MarcadorVersus>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MarcadorVersusToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _MarcadorVersus&&(identical(other.monedas, monedas) || other.monedas == monedas)&&(identical(other.clientes, clientes) || other.clientes == clientes)&&(identical(other.comboMaximo, comboMaximo) || other.comboMaximo == comboMaximo)&&(identical(other.strikes, strikes) || other.strikes == strikes)&&(identical(other.terminado, terminado) || other.terminado == terminado));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,monedas,clientes,comboMaximo,strikes,terminado);
}

@override
String toString() {
    return 'MarcadorVersus(monedas: $monedas, clientes: $clientes, comboMaximo: $comboMaximo, strikes: $strikes, terminado: $terminado)';
}


}

/// @nodoc
abstract mixin class _$MarcadorVersusCopyWith<$Res> implements $MarcadorVersusCopyWith<$Res> {
  factory _$MarcadorVersusCopyWith(_MarcadorVersus value, $Res Function(_MarcadorVersus) _then) = __$MarcadorVersusCopyWithImpl;
@override @useResult
$Res call({
 int monedas, int clientes, int comboMaximo, int strikes, bool terminado
});




}
/// @nodoc
class __$MarcadorVersusCopyWithImpl<$Res>
    implements _$MarcadorVersusCopyWith<$Res> {
  __$MarcadorVersusCopyWithImpl(this._self, this._then);

  final _MarcadorVersus _self;
  final $Res Function(_MarcadorVersus) _then;

/// Create a copy of MarcadorVersus
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? monedas = null,Object? clientes = null,Object? comboMaximo = null,Object? strikes = null,Object? terminado = null,}) {
  return _then(_MarcadorVersus(
monedas: null == monedas ? _self.monedas : monedas // ignore: cast_nullable_to_non_nullable
as int,clientes: null == clientes ? _self.clientes : clientes // ignore: cast_nullable_to_non_nullable
as int,comboMaximo: null == comboMaximo ? _self.comboMaximo : comboMaximo // ignore: cast_nullable_to_non_nullable
as int,strikes: null == strikes ? _self.strikes : strikes // ignore: cast_nullable_to_non_nullable
as int,terminado: null == terminado ? _self.terminado : terminado // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}


/// @nodoc
mixin _$EmoteEnviado {

 Emote get emote; int get momento;
/// Create a copy of EmoteEnviado
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EmoteEnviadoCopyWith<EmoteEnviado> get copyWith => _$EmoteEnviadoCopyWithImpl<EmoteEnviado>(this as EmoteEnviado, _$identity);

  /// Serializes this EmoteEnviado to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as EmoteEnviado;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EmoteEnviado&&(identical(other.emote, _this.emote) || other.emote == _this.emote)&&(identical(other.momento, _this.momento) || other.momento == _this.momento));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as EmoteEnviado;
  return Object.hash(runtimeType,_this.emote,_this.momento);
}

@override
String toString() {
  final _this = this as EmoteEnviado;
  return 'EmoteEnviado(emote: ${_this.emote}, momento: ${_this.momento})';
}


}

/// @nodoc
abstract mixin class $EmoteEnviadoCopyWith<$Res>  {
  factory $EmoteEnviadoCopyWith(EmoteEnviado value, $Res Function(EmoteEnviado) _then) = _$EmoteEnviadoCopyWithImpl;
@useResult
$Res call({
 Emote emote, int momento
});




}
/// @nodoc
class _$EmoteEnviadoCopyWithImpl<$Res>
    implements $EmoteEnviadoCopyWith<$Res> {
  _$EmoteEnviadoCopyWithImpl(this._self, this._then);

  final EmoteEnviado _self;
  final $Res Function(EmoteEnviado) _then;

/// Create a copy of EmoteEnviado
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? emote = null,Object? momento = null,}) {
  return _then(EmoteEnviado(
emote: null == emote ? _self.emote : emote // ignore: cast_nullable_to_non_nullable
as Emote,momento: null == momento ? _self.momento : momento // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [EmoteEnviado].
extension EmoteEnviadoPatterns on EmoteEnviado {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _EmoteEnviado value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _EmoteEnviado() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _EmoteEnviado value)  $default,){
final _that = this;
switch (_that) {
case _EmoteEnviado():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _EmoteEnviado value)?  $default,){
final _that = this;
switch (_that) {
case _EmoteEnviado() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( Emote emote,  int momento)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _EmoteEnviado() when $default != null:
return $default(_that.emote,_that.momento);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( Emote emote,  int momento)  $default,) {final _that = this;
switch (_that) {
case _EmoteEnviado():
return $default(_that.emote,_that.momento);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( Emote emote,  int momento)?  $default,) {final _that = this;
switch (_that) {
case _EmoteEnviado() when $default != null:
return $default(_that.emote,_that.momento);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _EmoteEnviado implements EmoteEnviado {
  const _EmoteEnviado({required this.emote, required this.momento});
  factory _EmoteEnviado.fromJson(Map<String, dynamic> json) => _$EmoteEnviadoFromJson(json);

@override final  Emote emote;
@override final  int momento;

/// Create a copy of EmoteEnviado
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$EmoteEnviadoCopyWith<_EmoteEnviado> get copyWith => __$EmoteEnviadoCopyWithImpl<_EmoteEnviado>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$EmoteEnviadoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _EmoteEnviado&&(identical(other.emote, emote) || other.emote == emote)&&(identical(other.momento, momento) || other.momento == momento));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,emote,momento);
}

@override
String toString() {
    return 'EmoteEnviado(emote: $emote, momento: $momento)';
}


}

/// @nodoc
abstract mixin class _$EmoteEnviadoCopyWith<$Res> implements $EmoteEnviadoCopyWith<$Res> {
  factory _$EmoteEnviadoCopyWith(_EmoteEnviado value, $Res Function(_EmoteEnviado) _then) = __$EmoteEnviadoCopyWithImpl;
@override @useResult
$Res call({
 Emote emote, int momento
});




}
/// @nodoc
class __$EmoteEnviadoCopyWithImpl<$Res>
    implements _$EmoteEnviadoCopyWith<$Res> {
  __$EmoteEnviadoCopyWithImpl(this._self, this._then);

  final _EmoteEnviado _self;
  final $Res Function(_EmoteEnviado) _then;

/// Create a copy of EmoteEnviado
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? emote = null,Object? momento = null,}) {
  return _then(_EmoteEnviado(
emote: null == emote ? _self.emote : emote // ignore: cast_nullable_to_non_nullable
as Emote,momento: null == momento ? _self.momento : momento // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$Sala {

 String get codigo; String get anfitrion; ModoPareja get modo; String get nivelId; int get semilla; EstadoSala get estado; Map<String, JugadorSala> get jugadores; Map<String, MarcadorVersus> get marcadores; Map<String, EmoteEnviado> get emotes;
/// Create a copy of Sala
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SalaCopyWith<Sala> get copyWith => _$SalaCopyWithImpl<Sala>(this as Sala, _$identity);

  /// Serializes this Sala to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as Sala;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Sala&&(identical(other.codigo, _this.codigo) || other.codigo == _this.codigo)&&(identical(other.anfitrion, _this.anfitrion) || other.anfitrion == _this.anfitrion)&&(identical(other.modo, _this.modo) || other.modo == _this.modo)&&(identical(other.nivelId, _this.nivelId) || other.nivelId == _this.nivelId)&&(identical(other.semilla, _this.semilla) || other.semilla == _this.semilla)&&(identical(other.estado, _this.estado) || other.estado == _this.estado)&&const DeepCollectionEquality().equals(other.jugadores, _this.jugadores)&&const DeepCollectionEquality().equals(other.marcadores, _this.marcadores)&&const DeepCollectionEquality().equals(other.emotes, _this.emotes));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as Sala;
  return Object.hash(runtimeType,_this.codigo,_this.anfitrion,_this.modo,_this.nivelId,_this.semilla,_this.estado,const DeepCollectionEquality().hash(_this.jugadores),const DeepCollectionEquality().hash(_this.marcadores),const DeepCollectionEquality().hash(_this.emotes));
}

@override
String toString() {
  final _this = this as Sala;
  return 'Sala(codigo: ${_this.codigo}, anfitrion: ${_this.anfitrion}, modo: ${_this.modo}, nivelId: ${_this.nivelId}, semilla: ${_this.semilla}, estado: ${_this.estado}, jugadores: ${_this.jugadores}, marcadores: ${_this.marcadores}, emotes: ${_this.emotes})';
}


}

/// @nodoc
abstract mixin class $SalaCopyWith<$Res>  {
  factory $SalaCopyWith(Sala value, $Res Function(Sala) _then) = _$SalaCopyWithImpl;
@useResult
$Res call({
 String codigo, String anfitrion, ModoPareja modo, String nivelId, int semilla, EstadoSala estado, Map<String, JugadorSala> jugadores, Map<String, MarcadorVersus> marcadores, Map<String, EmoteEnviado> emotes
});




}
/// @nodoc
class _$SalaCopyWithImpl<$Res>
    implements $SalaCopyWith<$Res> {
  _$SalaCopyWithImpl(this._self, this._then);

  final Sala _self;
  final $Res Function(Sala) _then;

/// Create a copy of Sala
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? codigo = null,Object? anfitrion = null,Object? modo = null,Object? nivelId = null,Object? semilla = null,Object? estado = null,Object? jugadores = null,Object? marcadores = null,Object? emotes = null,}) {
  return _then(Sala(
codigo: null == codigo ? _self.codigo : codigo // ignore: cast_nullable_to_non_nullable
as String,anfitrion: null == anfitrion ? _self.anfitrion : anfitrion // ignore: cast_nullable_to_non_nullable
as String,modo: null == modo ? _self.modo : modo // ignore: cast_nullable_to_non_nullable
as ModoPareja,nivelId: null == nivelId ? _self.nivelId : nivelId // ignore: cast_nullable_to_non_nullable
as String,semilla: null == semilla ? _self.semilla : semilla // ignore: cast_nullable_to_non_nullable
as int,estado: null == estado ? _self.estado : estado // ignore: cast_nullable_to_non_nullable
as EstadoSala,jugadores: null == jugadores ? _self.jugadores : jugadores // ignore: cast_nullable_to_non_nullable
as Map<String, JugadorSala>,marcadores: null == marcadores ? _self.marcadores : marcadores // ignore: cast_nullable_to_non_nullable
as Map<String, MarcadorVersus>,emotes: null == emotes ? _self.emotes : emotes // ignore: cast_nullable_to_non_nullable
as Map<String, EmoteEnviado>,
  ));
}

}


/// Adds pattern-matching-related methods to [Sala].
extension SalaPatterns on Sala {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Sala value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Sala() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Sala value)  $default,){
final _that = this;
switch (_that) {
case _Sala():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Sala value)?  $default,){
final _that = this;
switch (_that) {
case _Sala() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String codigo,  String anfitrion,  ModoPareja modo,  String nivelId,  int semilla,  EstadoSala estado,  Map<String, JugadorSala> jugadores,  Map<String, MarcadorVersus> marcadores,  Map<String, EmoteEnviado> emotes)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Sala() when $default != null:
return $default(_that.codigo,_that.anfitrion,_that.modo,_that.nivelId,_that.semilla,_that.estado,_that.jugadores,_that.marcadores,_that.emotes);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String codigo,  String anfitrion,  ModoPareja modo,  String nivelId,  int semilla,  EstadoSala estado,  Map<String, JugadorSala> jugadores,  Map<String, MarcadorVersus> marcadores,  Map<String, EmoteEnviado> emotes)  $default,) {final _that = this;
switch (_that) {
case _Sala():
return $default(_that.codigo,_that.anfitrion,_that.modo,_that.nivelId,_that.semilla,_that.estado,_that.jugadores,_that.marcadores,_that.emotes);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String codigo,  String anfitrion,  ModoPareja modo,  String nivelId,  int semilla,  EstadoSala estado,  Map<String, JugadorSala> jugadores,  Map<String, MarcadorVersus> marcadores,  Map<String, EmoteEnviado> emotes)?  $default,) {final _that = this;
switch (_that) {
case _Sala() when $default != null:
return $default(_that.codigo,_that.anfitrion,_that.modo,_that.nivelId,_that.semilla,_that.estado,_that.jugadores,_that.marcadores,_that.emotes);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Sala extends Sala {
  const _Sala({required this.codigo, required this.anfitrion, this.modo = ModoPareja.coop, required this.nivelId, this.semilla = 0, this.estado = EstadoSala.esperando,  Map<String, JugadorSala> jugadores = const <String, JugadorSala>{},  Map<String, MarcadorVersus> marcadores = const <String, MarcadorVersus>{},  Map<String, EmoteEnviado> emotes = const <String, EmoteEnviado>{}}): _jugadores = jugadores,_marcadores = marcadores,_emotes = emotes,super._();
  factory _Sala.fromJson(Map<String, dynamic> json) => _$SalaFromJson(json);

@override final  String codigo;
@override final  String anfitrion;
@override@JsonKey() final  ModoPareja modo;
@override final  String nivelId;
@override@JsonKey() final  int semilla;
@override@JsonKey() final  EstadoSala estado;
 final  Map<String, JugadorSala> _jugadores;
@override@JsonKey() Map<String, JugadorSala> get jugadores {
  if (_jugadores is EqualUnmodifiableMapView) return _jugadores;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_jugadores);
}

 final  Map<String, MarcadorVersus> _marcadores;
@override@JsonKey() Map<String, MarcadorVersus> get marcadores {
  if (_marcadores is EqualUnmodifiableMapView) return _marcadores;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_marcadores);
}

 final  Map<String, EmoteEnviado> _emotes;
@override@JsonKey() Map<String, EmoteEnviado> get emotes {
  if (_emotes is EqualUnmodifiableMapView) return _emotes;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_emotes);
}


/// Create a copy of Sala
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SalaCopyWith<_Sala> get copyWith => __$SalaCopyWithImpl<_Sala>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SalaToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Sala&&(identical(other.codigo, codigo) || other.codigo == codigo)&&(identical(other.anfitrion, anfitrion) || other.anfitrion == anfitrion)&&(identical(other.modo, modo) || other.modo == modo)&&(identical(other.nivelId, nivelId) || other.nivelId == nivelId)&&(identical(other.semilla, semilla) || other.semilla == semilla)&&(identical(other.estado, estado) || other.estado == estado)&&const DeepCollectionEquality().equals(other.jugadores, _jugadores)&&const DeepCollectionEquality().equals(other.marcadores, _marcadores)&&const DeepCollectionEquality().equals(other.emotes, _emotes));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,codigo,anfitrion,modo,nivelId,semilla,estado,const DeepCollectionEquality().hash(_jugadores),const DeepCollectionEquality().hash(_marcadores),const DeepCollectionEquality().hash(_emotes));
}

@override
String toString() {
    return 'Sala(codigo: $codigo, anfitrion: $anfitrion, modo: $modo, nivelId: $nivelId, semilla: $semilla, estado: $estado, jugadores: $jugadores, marcadores: $marcadores, emotes: $emotes)';
}


}

/// @nodoc
abstract mixin class _$SalaCopyWith<$Res> implements $SalaCopyWith<$Res> {
  factory _$SalaCopyWith(_Sala value, $Res Function(_Sala) _then) = __$SalaCopyWithImpl;
@override @useResult
$Res call({
 String codigo, String anfitrion, ModoPareja modo, String nivelId, int semilla, EstadoSala estado, Map<String, JugadorSala> jugadores, Map<String, MarcadorVersus> marcadores, Map<String, EmoteEnviado> emotes
});




}
/// @nodoc
class __$SalaCopyWithImpl<$Res>
    implements _$SalaCopyWith<$Res> {
  __$SalaCopyWithImpl(this._self, this._then);

  final _Sala _self;
  final $Res Function(_Sala) _then;

/// Create a copy of Sala
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? codigo = null,Object? anfitrion = null,Object? modo = null,Object? nivelId = null,Object? semilla = null,Object? estado = null,Object? jugadores = null,Object? marcadores = null,Object? emotes = null,}) {
  return _then(_Sala(
codigo: null == codigo ? _self.codigo : codigo // ignore: cast_nullable_to_non_nullable
as String,anfitrion: null == anfitrion ? _self.anfitrion : anfitrion // ignore: cast_nullable_to_non_nullable
as String,modo: null == modo ? _self.modo : modo // ignore: cast_nullable_to_non_nullable
as ModoPareja,nivelId: null == nivelId ? _self.nivelId : nivelId // ignore: cast_nullable_to_non_nullable
as String,semilla: null == semilla ? _self.semilla : semilla // ignore: cast_nullable_to_non_nullable
as int,estado: null == estado ? _self.estado : estado // ignore: cast_nullable_to_non_nullable
as EstadoSala,jugadores: null == jugadores ? _self._jugadores : jugadores // ignore: cast_nullable_to_non_nullable
as Map<String, JugadorSala>,marcadores: null == marcadores ? _self._marcadores : marcadores // ignore: cast_nullable_to_non_nullable
as Map<String, MarcadorVersus>,emotes: null == emotes ? _self._emotes : emotes // ignore: cast_nullable_to_non_nullable
as Map<String, EmoteEnviado>,
  ));
}


}

ToqueCoop _$ToqueCoopFromJson(
  Map<String, dynamic> json
) {
        switch (json['runtimeType']) {
                  case 'plancha':
          return ToquePlancha.fromJson(
            json
          );
                case 'freidora':
          return ToqueFreidora.fromJson(
            json
          );
                case 'bebida':
          return ToqueBebida.fromJson(
            json
          );
                case 'ingrediente':
          return ToqueIngrediente.fromJson(
            json
          );
                case 'basura':
          return ToqueBasura.fromJson(
            json
          );
                case 'plato':
          return ToquePlato.fromJson(
            json
          );
                case 'cliente':
          return ToqueCliente.fromJson(
            json
          );
                case 'powerUp':
          return ToquePowerUp.fromJson(
            json
          );
        
          default:
            throw CheckedFromJsonException(
  json,
  'runtimeType',
  'ToqueCoop',
  'Invalid union type "${json['runtimeType']}"!'
);
        }
      
}

/// @nodoc
mixin _$ToqueCoop {



  /// Serializes this ToqueCoop to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ToqueCoop);
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'ToqueCoop()';
}


}

/// @nodoc
class $ToqueCoopCopyWith<$Res>  {
$ToqueCoopCopyWith(ToqueCoop _, $Res Function(ToqueCoop) __);
}


/// Adds pattern-matching-related methods to [ToqueCoop].
extension ToqueCoopPatterns on ToqueCoop {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( ToquePlancha value)?  plancha,TResult Function( ToqueFreidora value)?  freidora,TResult Function( ToqueBebida value)?  bebida,TResult Function( ToqueIngrediente value)?  ingrediente,TResult Function( ToqueBasura value)?  basura,TResult Function( ToquePlato value)?  plato,TResult Function( ToqueCliente value)?  cliente,TResult Function( ToquePowerUp value)?  powerUp,required TResult orElse(),}){
final _that = this;
switch (_that) {
case ToquePlancha() when plancha != null:
return plancha(_that);case ToqueFreidora() when freidora != null:
return freidora(_that);case ToqueBebida() when bebida != null:
return bebida(_that);case ToqueIngrediente() when ingrediente != null:
return ingrediente(_that);case ToqueBasura() when basura != null:
return basura(_that);case ToquePlato() when plato != null:
return plato(_that);case ToqueCliente() when cliente != null:
return cliente(_that);case ToquePowerUp() when powerUp != null:
return powerUp(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( ToquePlancha value)  plancha,required TResult Function( ToqueFreidora value)  freidora,required TResult Function( ToqueBebida value)  bebida,required TResult Function( ToqueIngrediente value)  ingrediente,required TResult Function( ToqueBasura value)  basura,required TResult Function( ToquePlato value)  plato,required TResult Function( ToqueCliente value)  cliente,required TResult Function( ToquePowerUp value)  powerUp,}){
final _that = this;
switch (_that) {
case ToquePlancha():
return plancha(_that);case ToqueFreidora():
return freidora(_that);case ToqueBebida():
return bebida(_that);case ToqueIngrediente():
return ingrediente(_that);case ToqueBasura():
return basura(_that);case ToquePlato():
return plato(_that);case ToqueCliente():
return cliente(_that);case ToquePowerUp():
return powerUp(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( ToquePlancha value)?  plancha,TResult? Function( ToqueFreidora value)?  freidora,TResult? Function( ToqueBebida value)?  bebida,TResult? Function( ToqueIngrediente value)?  ingrediente,TResult? Function( ToqueBasura value)?  basura,TResult? Function( ToquePlato value)?  plato,TResult? Function( ToqueCliente value)?  cliente,TResult? Function( ToquePowerUp value)?  powerUp,}){
final _that = this;
switch (_that) {
case ToquePlancha() when plancha != null:
return plancha(_that);case ToqueFreidora() when freidora != null:
return freidora(_that);case ToqueBebida() when bebida != null:
return bebida(_that);case ToqueIngrediente() when ingrediente != null:
return ingrediente(_that);case ToqueBasura() when basura != null:
return basura(_that);case ToquePlato() when plato != null:
return plato(_that);case ToqueCliente() when cliente != null:
return cliente(_that);case ToquePowerUp() when powerUp != null:
return powerUp(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( int lugar)?  plancha,TResult Function( int lugar)?  freidora,TResult Function( int lugar)?  bebida,TResult Function( Ingrediente ingrediente)?  ingrediente,TResult Function()?  basura,TResult Function( int plato)?  plato,TResult Function( int clienteId)?  cliente,TResult Function( PowerUp powerUp)?  powerUp,required TResult orElse(),}) {final _that = this;
switch (_that) {
case ToquePlancha() when plancha != null:
return plancha(_that.lugar);case ToqueFreidora() when freidora != null:
return freidora(_that.lugar);case ToqueBebida() when bebida != null:
return bebida(_that.lugar);case ToqueIngrediente() when ingrediente != null:
return ingrediente(_that.ingrediente);case ToqueBasura() when basura != null:
return basura();case ToquePlato() when plato != null:
return plato(_that.plato);case ToqueCliente() when cliente != null:
return cliente(_that.clienteId);case ToquePowerUp() when powerUp != null:
return powerUp(_that.powerUp);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( int lugar)  plancha,required TResult Function( int lugar)  freidora,required TResult Function( int lugar)  bebida,required TResult Function( Ingrediente ingrediente)  ingrediente,required TResult Function()  basura,required TResult Function( int plato)  plato,required TResult Function( int clienteId)  cliente,required TResult Function( PowerUp powerUp)  powerUp,}) {final _that = this;
switch (_that) {
case ToquePlancha():
return plancha(_that.lugar);case ToqueFreidora():
return freidora(_that.lugar);case ToqueBebida():
return bebida(_that.lugar);case ToqueIngrediente():
return ingrediente(_that.ingrediente);case ToqueBasura():
return basura();case ToquePlato():
return plato(_that.plato);case ToqueCliente():
return cliente(_that.clienteId);case ToquePowerUp():
return powerUp(_that.powerUp);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( int lugar)?  plancha,TResult? Function( int lugar)?  freidora,TResult? Function( int lugar)?  bebida,TResult? Function( Ingrediente ingrediente)?  ingrediente,TResult? Function()?  basura,TResult? Function( int plato)?  plato,TResult? Function( int clienteId)?  cliente,TResult? Function( PowerUp powerUp)?  powerUp,}) {final _that = this;
switch (_that) {
case ToquePlancha() when plancha != null:
return plancha(_that.lugar);case ToqueFreidora() when freidora != null:
return freidora(_that.lugar);case ToqueBebida() when bebida != null:
return bebida(_that.lugar);case ToqueIngrediente() when ingrediente != null:
return ingrediente(_that.ingrediente);case ToqueBasura() when basura != null:
return basura();case ToquePlato() when plato != null:
return plato(_that.plato);case ToqueCliente() when cliente != null:
return cliente(_that.clienteId);case ToquePowerUp() when powerUp != null:
return powerUp(_that.powerUp);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class ToquePlancha implements ToqueCoop {
  const ToquePlancha(this.lugar, { String? $type}): $type = $type ?? 'plancha';
  factory ToquePlancha.fromJson(Map<String, dynamic> json) => _$ToquePlanchaFromJson(json);

 final  int lugar;

@JsonKey(name: 'runtimeType')
final String $type;


/// Create a copy of ToqueCoop
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ToquePlanchaCopyWith<ToquePlancha> get copyWith => _$ToquePlanchaCopyWithImpl<ToquePlancha>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ToquePlanchaToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ToquePlancha&&(identical(other.lugar, lugar) || other.lugar == lugar));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,lugar);
}

@override
String toString() {
    return 'ToqueCoop.plancha(lugar: $lugar)';
}


}

/// @nodoc
abstract mixin class $ToquePlanchaCopyWith<$Res> implements $ToqueCoopCopyWith<$Res> {
  factory $ToquePlanchaCopyWith(ToquePlancha value, $Res Function(ToquePlancha) _then) = _$ToquePlanchaCopyWithImpl;
@useResult
$Res call({
 int lugar
});




}
/// @nodoc
class _$ToquePlanchaCopyWithImpl<$Res>
    implements $ToquePlanchaCopyWith<$Res> {
  _$ToquePlanchaCopyWithImpl(this._self, this._then);

  final ToquePlancha _self;
  final $Res Function(ToquePlancha) _then;

/// Create a copy of ToqueCoop
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? lugar = null,}) {
  return _then(ToquePlancha(
null == lugar ? _self.lugar : lugar // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc
@JsonSerializable()

class ToqueFreidora implements ToqueCoop {
  const ToqueFreidora(this.lugar, { String? $type}): $type = $type ?? 'freidora';
  factory ToqueFreidora.fromJson(Map<String, dynamic> json) => _$ToqueFreidoraFromJson(json);

 final  int lugar;

@JsonKey(name: 'runtimeType')
final String $type;


/// Create a copy of ToqueCoop
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ToqueFreidoraCopyWith<ToqueFreidora> get copyWith => _$ToqueFreidoraCopyWithImpl<ToqueFreidora>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ToqueFreidoraToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ToqueFreidora&&(identical(other.lugar, lugar) || other.lugar == lugar));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,lugar);
}

@override
String toString() {
    return 'ToqueCoop.freidora(lugar: $lugar)';
}


}

/// @nodoc
abstract mixin class $ToqueFreidoraCopyWith<$Res> implements $ToqueCoopCopyWith<$Res> {
  factory $ToqueFreidoraCopyWith(ToqueFreidora value, $Res Function(ToqueFreidora) _then) = _$ToqueFreidoraCopyWithImpl;
@useResult
$Res call({
 int lugar
});




}
/// @nodoc
class _$ToqueFreidoraCopyWithImpl<$Res>
    implements $ToqueFreidoraCopyWith<$Res> {
  _$ToqueFreidoraCopyWithImpl(this._self, this._then);

  final ToqueFreidora _self;
  final $Res Function(ToqueFreidora) _then;

/// Create a copy of ToqueCoop
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? lugar = null,}) {
  return _then(ToqueFreidora(
null == lugar ? _self.lugar : lugar // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc
@JsonSerializable()

class ToqueBebida implements ToqueCoop {
  const ToqueBebida(this.lugar, { String? $type}): $type = $type ?? 'bebida';
  factory ToqueBebida.fromJson(Map<String, dynamic> json) => _$ToqueBebidaFromJson(json);

 final  int lugar;

@JsonKey(name: 'runtimeType')
final String $type;


/// Create a copy of ToqueCoop
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ToqueBebidaCopyWith<ToqueBebida> get copyWith => _$ToqueBebidaCopyWithImpl<ToqueBebida>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ToqueBebidaToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ToqueBebida&&(identical(other.lugar, lugar) || other.lugar == lugar));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,lugar);
}

@override
String toString() {
    return 'ToqueCoop.bebida(lugar: $lugar)';
}


}

/// @nodoc
abstract mixin class $ToqueBebidaCopyWith<$Res> implements $ToqueCoopCopyWith<$Res> {
  factory $ToqueBebidaCopyWith(ToqueBebida value, $Res Function(ToqueBebida) _then) = _$ToqueBebidaCopyWithImpl;
@useResult
$Res call({
 int lugar
});




}
/// @nodoc
class _$ToqueBebidaCopyWithImpl<$Res>
    implements $ToqueBebidaCopyWith<$Res> {
  _$ToqueBebidaCopyWithImpl(this._self, this._then);

  final ToqueBebida _self;
  final $Res Function(ToqueBebida) _then;

/// Create a copy of ToqueCoop
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? lugar = null,}) {
  return _then(ToqueBebida(
null == lugar ? _self.lugar : lugar // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc
@JsonSerializable()

class ToqueIngrediente implements ToqueCoop {
  const ToqueIngrediente(this.ingrediente, { String? $type}): $type = $type ?? 'ingrediente';
  factory ToqueIngrediente.fromJson(Map<String, dynamic> json) => _$ToqueIngredienteFromJson(json);

 final  Ingrediente ingrediente;

@JsonKey(name: 'runtimeType')
final String $type;


/// Create a copy of ToqueCoop
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ToqueIngredienteCopyWith<ToqueIngrediente> get copyWith => _$ToqueIngredienteCopyWithImpl<ToqueIngrediente>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ToqueIngredienteToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ToqueIngrediente&&(identical(other.ingrediente, ingrediente) || other.ingrediente == ingrediente));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,ingrediente);
}

@override
String toString() {
    return 'ToqueCoop.ingrediente(ingrediente: $ingrediente)';
}


}

/// @nodoc
abstract mixin class $ToqueIngredienteCopyWith<$Res> implements $ToqueCoopCopyWith<$Res> {
  factory $ToqueIngredienteCopyWith(ToqueIngrediente value, $Res Function(ToqueIngrediente) _then) = _$ToqueIngredienteCopyWithImpl;
@useResult
$Res call({
 Ingrediente ingrediente
});




}
/// @nodoc
class _$ToqueIngredienteCopyWithImpl<$Res>
    implements $ToqueIngredienteCopyWith<$Res> {
  _$ToqueIngredienteCopyWithImpl(this._self, this._then);

  final ToqueIngrediente _self;
  final $Res Function(ToqueIngrediente) _then;

/// Create a copy of ToqueCoop
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? ingrediente = null,}) {
  return _then(ToqueIngrediente(
null == ingrediente ? _self.ingrediente : ingrediente // ignore: cast_nullable_to_non_nullable
as Ingrediente,
  ));
}


}

/// @nodoc
@JsonSerializable()

class ToqueBasura implements ToqueCoop {
  const ToqueBasura({ String? $type}): $type = $type ?? 'basura';
  factory ToqueBasura.fromJson(Map<String, dynamic> json) => _$ToqueBasuraFromJson(json);



@JsonKey(name: 'runtimeType')
final String $type;



@override
Map<String, dynamic> toJson() {
  return _$ToqueBasuraToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ToqueBasura);
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'ToqueCoop.basura()';
}


}




/// @nodoc
@JsonSerializable()

class ToquePlato implements ToqueCoop {
  const ToquePlato(this.plato, { String? $type}): $type = $type ?? 'plato';
  factory ToquePlato.fromJson(Map<String, dynamic> json) => _$ToquePlatoFromJson(json);

 final  int plato;

@JsonKey(name: 'runtimeType')
final String $type;


/// Create a copy of ToqueCoop
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ToquePlatoCopyWith<ToquePlato> get copyWith => _$ToquePlatoCopyWithImpl<ToquePlato>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ToquePlatoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ToquePlato&&(identical(other.plato, plato) || other.plato == plato));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,plato);
}

@override
String toString() {
    return 'ToqueCoop.plato(plato: $plato)';
}


}

/// @nodoc
abstract mixin class $ToquePlatoCopyWith<$Res> implements $ToqueCoopCopyWith<$Res> {
  factory $ToquePlatoCopyWith(ToquePlato value, $Res Function(ToquePlato) _then) = _$ToquePlatoCopyWithImpl;
@useResult
$Res call({
 int plato
});




}
/// @nodoc
class _$ToquePlatoCopyWithImpl<$Res>
    implements $ToquePlatoCopyWith<$Res> {
  _$ToquePlatoCopyWithImpl(this._self, this._then);

  final ToquePlato _self;
  final $Res Function(ToquePlato) _then;

/// Create a copy of ToqueCoop
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? plato = null,}) {
  return _then(ToquePlato(
null == plato ? _self.plato : plato // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc
@JsonSerializable()

class ToqueCliente implements ToqueCoop {
  const ToqueCliente(this.clienteId, { String? $type}): $type = $type ?? 'cliente';
  factory ToqueCliente.fromJson(Map<String, dynamic> json) => _$ToqueClienteFromJson(json);

 final  int clienteId;

@JsonKey(name: 'runtimeType')
final String $type;


/// Create a copy of ToqueCoop
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ToqueClienteCopyWith<ToqueCliente> get copyWith => _$ToqueClienteCopyWithImpl<ToqueCliente>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ToqueClienteToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ToqueCliente&&(identical(other.clienteId, clienteId) || other.clienteId == clienteId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,clienteId);
}

@override
String toString() {
    return 'ToqueCoop.cliente(clienteId: $clienteId)';
}


}

/// @nodoc
abstract mixin class $ToqueClienteCopyWith<$Res> implements $ToqueCoopCopyWith<$Res> {
  factory $ToqueClienteCopyWith(ToqueCliente value, $Res Function(ToqueCliente) _then) = _$ToqueClienteCopyWithImpl;
@useResult
$Res call({
 int clienteId
});




}
/// @nodoc
class _$ToqueClienteCopyWithImpl<$Res>
    implements $ToqueClienteCopyWith<$Res> {
  _$ToqueClienteCopyWithImpl(this._self, this._then);

  final ToqueCliente _self;
  final $Res Function(ToqueCliente) _then;

/// Create a copy of ToqueCoop
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? clienteId = null,}) {
  return _then(ToqueCliente(
null == clienteId ? _self.clienteId : clienteId // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc
@JsonSerializable()

class ToquePowerUp implements ToqueCoop {
  const ToquePowerUp(this.powerUp, { String? $type}): $type = $type ?? 'powerUp';
  factory ToquePowerUp.fromJson(Map<String, dynamic> json) => _$ToquePowerUpFromJson(json);

 final  PowerUp powerUp;

@JsonKey(name: 'runtimeType')
final String $type;


/// Create a copy of ToqueCoop
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ToquePowerUpCopyWith<ToquePowerUp> get copyWith => _$ToquePowerUpCopyWithImpl<ToquePowerUp>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ToquePowerUpToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ToquePowerUp&&(identical(other.powerUp, powerUp) || other.powerUp == powerUp));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,powerUp);
}

@override
String toString() {
    return 'ToqueCoop.powerUp(powerUp: $powerUp)';
}


}

/// @nodoc
abstract mixin class $ToquePowerUpCopyWith<$Res> implements $ToqueCoopCopyWith<$Res> {
  factory $ToquePowerUpCopyWith(ToquePowerUp value, $Res Function(ToquePowerUp) _then) = _$ToquePowerUpCopyWithImpl;
@useResult
$Res call({
 PowerUp powerUp
});




}
/// @nodoc
class _$ToquePowerUpCopyWithImpl<$Res>
    implements $ToquePowerUpCopyWith<$Res> {
  _$ToquePowerUpCopyWithImpl(this._self, this._then);

  final ToquePowerUp _self;
  final $Res Function(ToquePowerUp) _then;

/// Create a copy of ToqueCoop
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? powerUp = null,}) {
  return _then(ToquePowerUp(
null == powerUp ? _self.powerUp : powerUp // ignore: cast_nullable_to_non_nullable
as PowerUp,
  ));
}


}

// dart format on
