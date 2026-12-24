// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'nivel.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$Reto {

 TipoReto get tipo; int get meta; int get premio;
/// Create a copy of Reto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RetoCopyWith<Reto> get copyWith => _$RetoCopyWithImpl<Reto>(this as Reto, _$identity);

  /// Serializes this Reto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as Reto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Reto&&(identical(other.tipo, _this.tipo) || other.tipo == _this.tipo)&&(identical(other.meta, _this.meta) || other.meta == _this.meta)&&(identical(other.premio, _this.premio) || other.premio == _this.premio));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as Reto;
  return Object.hash(runtimeType,_this.tipo,_this.meta,_this.premio);
}

@override
String toString() {
  final _this = this as Reto;
  return 'Reto(tipo: ${_this.tipo}, meta: ${_this.meta}, premio: ${_this.premio})';
}


}

/// @nodoc
abstract mixin class $RetoCopyWith<$Res>  {
  factory $RetoCopyWith(Reto value, $Res Function(Reto) _then) = _$RetoCopyWithImpl;
@useResult
$Res call({
 TipoReto tipo, int meta, int premio
});




}
/// @nodoc
class _$RetoCopyWithImpl<$Res>
    implements $RetoCopyWith<$Res> {
  _$RetoCopyWithImpl(this._self, this._then);

  final Reto _self;
  final $Res Function(Reto) _then;

/// Create a copy of Reto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? tipo = null,Object? meta = null,Object? premio = null,}) {
  return _then(Reto(
tipo: null == tipo ? _self.tipo : tipo // ignore: cast_nullable_to_non_nullable
as TipoReto,meta: null == meta ? _self.meta : meta // ignore: cast_nullable_to_non_nullable
as int,premio: null == premio ? _self.premio : premio // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [Reto].
extension RetoPatterns on Reto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Reto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Reto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Reto value)  $default,){
final _that = this;
switch (_that) {
case _Reto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Reto value)?  $default,){
final _that = this;
switch (_that) {
case _Reto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( TipoReto tipo,  int meta,  int premio)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Reto() when $default != null:
return $default(_that.tipo,_that.meta,_that.premio);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( TipoReto tipo,  int meta,  int premio)  $default,) {final _that = this;
switch (_that) {
case _Reto():
return $default(_that.tipo,_that.meta,_that.premio);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( TipoReto tipo,  int meta,  int premio)?  $default,) {final _that = this;
switch (_that) {
case _Reto() when $default != null:
return $default(_that.tipo,_that.meta,_that.premio);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Reto implements Reto {
  const _Reto({required this.tipo, this.meta = 0, this.premio = 50});
  factory _Reto.fromJson(Map<String, dynamic> json) => _$RetoFromJson(json);

@override final  TipoReto tipo;
@override@JsonKey() final  int meta;
@override@JsonKey() final  int premio;

/// Create a copy of Reto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RetoCopyWith<_Reto> get copyWith => __$RetoCopyWithImpl<_Reto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$RetoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Reto&&(identical(other.tipo, tipo) || other.tipo == tipo)&&(identical(other.meta, meta) || other.meta == meta)&&(identical(other.premio, premio) || other.premio == premio));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,tipo,meta,premio);
}

@override
String toString() {
    return 'Reto(tipo: $tipo, meta: $meta, premio: $premio)';
}


}

/// @nodoc
abstract mixin class _$RetoCopyWith<$Res> implements $RetoCopyWith<$Res> {
  factory _$RetoCopyWith(_Reto value, $Res Function(_Reto) _then) = __$RetoCopyWithImpl;
@override @useResult
$Res call({
 TipoReto tipo, int meta, int premio
});




}
/// @nodoc
class __$RetoCopyWithImpl<$Res>
    implements _$RetoCopyWith<$Res> {
  __$RetoCopyWithImpl(this._self, this._then);

  final _Reto _self;
  final $Res Function(_Reto) _then;

/// Create a copy of Reto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? tipo = null,Object? meta = null,Object? premio = null,}) {
  return _then(_Reto(
tipo: null == tipo ? _self.tipo : tipo // ignore: cast_nullable_to_non_nullable
as TipoReto,meta: null == meta ? _self.meta : meta // ignore: cast_nullable_to_non_nullable
as int,premio: null == premio ? _self.premio : premio // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$Nivel {

/// Identificador estable (se guarda en el progreso), p. ej. `centro-4`.
 String get id; String get colonia; int get numero;/// Monedas para 1, 2 y 3 estrellas.
 List<int> get metas;/// Ingredientes que existen en este nivel (las estaciones habilitadas).
 List<Ingrediente> get ingredientes;/// Tipos de cliente que pueden llegar.
 List<TipoCliente> get clientes; int get duracionSegundos;/// Cuántos clientes vienen. Con número, el nivel no lleva reloj: se
/// acaba cuando se va el último. `null`: es por tiempo.
 int? get clientesTotales;/// Lugares frente a la ventanilla.
 int get lugares; double get pacienciaBaseSegundos; double get segundosEntreClientes;/// Máximo de capas de relleno además de la carne.
 int get maxRellenoExtra; int get maxExtras;/// Nivel especial que cierra la colonia (más clientes).
 bool get esEvento;/// Reto opcional del nivel (el primero no trae).
 Reto? get reto;/// Qué se vende en este nivel.
 Menu get menu;
/// Create a copy of Nivel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NivelCopyWith<Nivel> get copyWith => _$NivelCopyWithImpl<Nivel>(this as Nivel, _$identity);

  /// Serializes this Nivel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as Nivel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Nivel&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.colonia, _this.colonia) || other.colonia == _this.colonia)&&(identical(other.numero, _this.numero) || other.numero == _this.numero)&&const DeepCollectionEquality().equals(other.metas, _this.metas)&&const DeepCollectionEquality().equals(other.ingredientes, _this.ingredientes)&&const DeepCollectionEquality().equals(other.clientes, _this.clientes)&&(identical(other.duracionSegundos, _this.duracionSegundos) || other.duracionSegundos == _this.duracionSegundos)&&(identical(other.clientesTotales, _this.clientesTotales) || other.clientesTotales == _this.clientesTotales)&&(identical(other.lugares, _this.lugares) || other.lugares == _this.lugares)&&(identical(other.pacienciaBaseSegundos, _this.pacienciaBaseSegundos) || other.pacienciaBaseSegundos == _this.pacienciaBaseSegundos)&&(identical(other.segundosEntreClientes, _this.segundosEntreClientes) || other.segundosEntreClientes == _this.segundosEntreClientes)&&(identical(other.maxRellenoExtra, _this.maxRellenoExtra) || other.maxRellenoExtra == _this.maxRellenoExtra)&&(identical(other.maxExtras, _this.maxExtras) || other.maxExtras == _this.maxExtras)&&(identical(other.esEvento, _this.esEvento) || other.esEvento == _this.esEvento)&&(identical(other.reto, _this.reto) || other.reto == _this.reto)&&(identical(other.menu, _this.menu) || other.menu == _this.menu));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as Nivel;
  return Object.hash(runtimeType,_this.id,_this.colonia,_this.numero,const DeepCollectionEquality().hash(_this.metas),const DeepCollectionEquality().hash(_this.ingredientes),const DeepCollectionEquality().hash(_this.clientes),_this.duracionSegundos,_this.clientesTotales,_this.lugares,_this.pacienciaBaseSegundos,_this.segundosEntreClientes,_this.maxRellenoExtra,_this.maxExtras,_this.esEvento,_this.reto,_this.menu);
}

@override
String toString() {
  final _this = this as Nivel;
  return 'Nivel(id: ${_this.id}, colonia: ${_this.colonia}, numero: ${_this.numero}, metas: ${_this.metas}, ingredientes: ${_this.ingredientes}, clientes: ${_this.clientes}, duracionSegundos: ${_this.duracionSegundos}, clientesTotales: ${_this.clientesTotales}, lugares: ${_this.lugares}, pacienciaBaseSegundos: ${_this.pacienciaBaseSegundos}, segundosEntreClientes: ${_this.segundosEntreClientes}, maxRellenoExtra: ${_this.maxRellenoExtra}, maxExtras: ${_this.maxExtras}, esEvento: ${_this.esEvento}, reto: ${_this.reto}, menu: ${_this.menu})';
}


}

/// @nodoc
abstract mixin class $NivelCopyWith<$Res>  {
  factory $NivelCopyWith(Nivel value, $Res Function(Nivel) _then) = _$NivelCopyWithImpl;
@useResult
$Res call({
 String id, String colonia, int numero, List<int> metas, List<Ingrediente> ingredientes, List<TipoCliente> clientes, int duracionSegundos, int? clientesTotales, int lugares, double pacienciaBaseSegundos, double segundosEntreClientes, int maxRellenoExtra, int maxExtras, bool esEvento, Reto? reto, Menu menu
});


$RetoCopyWith<$Res>? get reto;

}
/// @nodoc
class _$NivelCopyWithImpl<$Res>
    implements $NivelCopyWith<$Res> {
  _$NivelCopyWithImpl(this._self, this._then);

  final Nivel _self;
  final $Res Function(Nivel) _then;

/// Create a copy of Nivel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? colonia = null,Object? numero = null,Object? metas = null,Object? ingredientes = null,Object? clientes = null,Object? duracionSegundos = null,Object? clientesTotales = freezed,Object? lugares = null,Object? pacienciaBaseSegundos = null,Object? segundosEntreClientes = null,Object? maxRellenoExtra = null,Object? maxExtras = null,Object? esEvento = null,Object? reto = freezed,Object? menu = null,}) {
  return _then(Nivel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,colonia: null == colonia ? _self.colonia : colonia // ignore: cast_nullable_to_non_nullable
as String,numero: null == numero ? _self.numero : numero // ignore: cast_nullable_to_non_nullable
as int,metas: null == metas ? _self.metas : metas // ignore: cast_nullable_to_non_nullable
as List<int>,ingredientes: null == ingredientes ? _self.ingredientes : ingredientes // ignore: cast_nullable_to_non_nullable
as List<Ingrediente>,clientes: null == clientes ? _self.clientes : clientes // ignore: cast_nullable_to_non_nullable
as List<TipoCliente>,duracionSegundos: null == duracionSegundos ? _self.duracionSegundos : duracionSegundos // ignore: cast_nullable_to_non_nullable
as int,clientesTotales: freezed == clientesTotales ? _self.clientesTotales : clientesTotales // ignore: cast_nullable_to_non_nullable
as int?,lugares: null == lugares ? _self.lugares : lugares // ignore: cast_nullable_to_non_nullable
as int,pacienciaBaseSegundos: null == pacienciaBaseSegundos ? _self.pacienciaBaseSegundos : pacienciaBaseSegundos // ignore: cast_nullable_to_non_nullable
as double,segundosEntreClientes: null == segundosEntreClientes ? _self.segundosEntreClientes : segundosEntreClientes // ignore: cast_nullable_to_non_nullable
as double,maxRellenoExtra: null == maxRellenoExtra ? _self.maxRellenoExtra : maxRellenoExtra // ignore: cast_nullable_to_non_nullable
as int,maxExtras: null == maxExtras ? _self.maxExtras : maxExtras // ignore: cast_nullable_to_non_nullable
as int,esEvento: null == esEvento ? _self.esEvento : esEvento // ignore: cast_nullable_to_non_nullable
as bool,reto: freezed == reto ? _self.reto : reto // ignore: cast_nullable_to_non_nullable
as Reto?,menu: null == menu ? _self.menu : menu // ignore: cast_nullable_to_non_nullable
as Menu,
  ));
}
/// Create a copy of Nivel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$RetoCopyWith<$Res>? get reto {
    if (_self.reto == null) {
    return null;
  }

  return $RetoCopyWith<$Res>(_self.reto!, (value) {
    return _then(_self.copyWith(reto: value));
  });
}
}


/// Adds pattern-matching-related methods to [Nivel].
extension NivelPatterns on Nivel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Nivel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Nivel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Nivel value)  $default,){
final _that = this;
switch (_that) {
case _Nivel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Nivel value)?  $default,){
final _that = this;
switch (_that) {
case _Nivel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String colonia,  int numero,  List<int> metas,  List<Ingrediente> ingredientes,  List<TipoCliente> clientes,  int duracionSegundos,  int? clientesTotales,  int lugares,  double pacienciaBaseSegundos,  double segundosEntreClientes,  int maxRellenoExtra,  int maxExtras,  bool esEvento,  Reto? reto,  Menu menu)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Nivel() when $default != null:
return $default(_that.id,_that.colonia,_that.numero,_that.metas,_that.ingredientes,_that.clientes,_that.duracionSegundos,_that.clientesTotales,_that.lugares,_that.pacienciaBaseSegundos,_that.segundosEntreClientes,_that.maxRellenoExtra,_that.maxExtras,_that.esEvento,_that.reto,_that.menu);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String colonia,  int numero,  List<int> metas,  List<Ingrediente> ingredientes,  List<TipoCliente> clientes,  int duracionSegundos,  int? clientesTotales,  int lugares,  double pacienciaBaseSegundos,  double segundosEntreClientes,  int maxRellenoExtra,  int maxExtras,  bool esEvento,  Reto? reto,  Menu menu)  $default,) {final _that = this;
switch (_that) {
case _Nivel():
return $default(_that.id,_that.colonia,_that.numero,_that.metas,_that.ingredientes,_that.clientes,_that.duracionSegundos,_that.clientesTotales,_that.lugares,_that.pacienciaBaseSegundos,_that.segundosEntreClientes,_that.maxRellenoExtra,_that.maxExtras,_that.esEvento,_that.reto,_that.menu);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String colonia,  int numero,  List<int> metas,  List<Ingrediente> ingredientes,  List<TipoCliente> clientes,  int duracionSegundos,  int? clientesTotales,  int lugares,  double pacienciaBaseSegundos,  double segundosEntreClientes,  int maxRellenoExtra,  int maxExtras,  bool esEvento,  Reto? reto,  Menu menu)?  $default,) {final _that = this;
switch (_that) {
case _Nivel() when $default != null:
return $default(_that.id,_that.colonia,_that.numero,_that.metas,_that.ingredientes,_that.clientes,_that.duracionSegundos,_that.clientesTotales,_that.lugares,_that.pacienciaBaseSegundos,_that.segundosEntreClientes,_that.maxRellenoExtra,_that.maxExtras,_that.esEvento,_that.reto,_that.menu);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Nivel extends Nivel {
  const _Nivel({required this.id, required this.colonia, required this.numero, required  List<int> metas, required  List<Ingrediente> ingredientes, required  List<TipoCliente> clientes, this.duracionSegundos = 60, this.clientesTotales, this.lugares = 4, this.pacienciaBaseSegundos = 30.0, this.segundosEntreClientes = 6.0, this.maxRellenoExtra = 3, this.maxExtras = 1, this.esEvento = false, this.reto, this.menu = Menu.hamburguesas}): _metas = metas,_ingredientes = ingredientes,_clientes = clientes,super._();
  factory _Nivel.fromJson(Map<String, dynamic> json) => _$NivelFromJson(json);

/// Identificador estable (se guarda en el progreso), p. ej. `centro-4`.
@override final  String id;
@override final  String colonia;
@override final  int numero;
/// Monedas para 1, 2 y 3 estrellas.
 final  List<int> _metas;
/// Monedas para 1, 2 y 3 estrellas.
@override List<int> get metas {
  if (_metas is EqualUnmodifiableListView) return _metas;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_metas);
}

/// Ingredientes que existen en este nivel (las estaciones habilitadas).
 final  List<Ingrediente> _ingredientes;
/// Ingredientes que existen en este nivel (las estaciones habilitadas).
@override List<Ingrediente> get ingredientes {
  if (_ingredientes is EqualUnmodifiableListView) return _ingredientes;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_ingredientes);
}

/// Tipos de cliente que pueden llegar.
 final  List<TipoCliente> _clientes;
/// Tipos de cliente que pueden llegar.
@override List<TipoCliente> get clientes {
  if (_clientes is EqualUnmodifiableListView) return _clientes;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_clientes);
}

@override@JsonKey() final  int duracionSegundos;
/// Cuántos clientes vienen. Con número, el nivel no lleva reloj: se
/// acaba cuando se va el último. `null`: es por tiempo.
@override final  int? clientesTotales;
/// Lugares frente a la ventanilla.
@override@JsonKey() final  int lugares;
@override@JsonKey() final  double pacienciaBaseSegundos;
@override@JsonKey() final  double segundosEntreClientes;
/// Máximo de capas de relleno además de la carne.
@override@JsonKey() final  int maxRellenoExtra;
@override@JsonKey() final  int maxExtras;
/// Nivel especial que cierra la colonia (más clientes).
@override@JsonKey() final  bool esEvento;
/// Reto opcional del nivel (el primero no trae).
@override final  Reto? reto;
/// Qué se vende en este nivel.
@override@JsonKey() final  Menu menu;

/// Create a copy of Nivel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$NivelCopyWith<_Nivel> get copyWith => __$NivelCopyWithImpl<_Nivel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$NivelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Nivel&&(identical(other.id, id) || other.id == id)&&(identical(other.colonia, colonia) || other.colonia == colonia)&&(identical(other.numero, numero) || other.numero == numero)&&const DeepCollectionEquality().equals(other.metas, _metas)&&const DeepCollectionEquality().equals(other.ingredientes, _ingredientes)&&const DeepCollectionEquality().equals(other.clientes, _clientes)&&(identical(other.duracionSegundos, duracionSegundos) || other.duracionSegundos == duracionSegundos)&&(identical(other.clientesTotales, clientesTotales) || other.clientesTotales == clientesTotales)&&(identical(other.lugares, lugares) || other.lugares == lugares)&&(identical(other.pacienciaBaseSegundos, pacienciaBaseSegundos) || other.pacienciaBaseSegundos == pacienciaBaseSegundos)&&(identical(other.segundosEntreClientes, segundosEntreClientes) || other.segundosEntreClientes == segundosEntreClientes)&&(identical(other.maxRellenoExtra, maxRellenoExtra) || other.maxRellenoExtra == maxRellenoExtra)&&(identical(other.maxExtras, maxExtras) || other.maxExtras == maxExtras)&&(identical(other.esEvento, esEvento) || other.esEvento == esEvento)&&(identical(other.reto, reto) || other.reto == reto)&&(identical(other.menu, menu) || other.menu == menu));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,colonia,numero,const DeepCollectionEquality().hash(_metas),const DeepCollectionEquality().hash(_ingredientes),const DeepCollectionEquality().hash(_clientes),duracionSegundos,clientesTotales,lugares,pacienciaBaseSegundos,segundosEntreClientes,maxRellenoExtra,maxExtras,esEvento,reto,menu);
}

@override
String toString() {
    return 'Nivel(id: $id, colonia: $colonia, numero: $numero, metas: $metas, ingredientes: $ingredientes, clientes: $clientes, duracionSegundos: $duracionSegundos, clientesTotales: $clientesTotales, lugares: $lugares, pacienciaBaseSegundos: $pacienciaBaseSegundos, segundosEntreClientes: $segundosEntreClientes, maxRellenoExtra: $maxRellenoExtra, maxExtras: $maxExtras, esEvento: $esEvento, reto: $reto, menu: $menu)';
}


}

/// @nodoc
abstract mixin class _$NivelCopyWith<$Res> implements $NivelCopyWith<$Res> {
  factory _$NivelCopyWith(_Nivel value, $Res Function(_Nivel) _then) = __$NivelCopyWithImpl;
@override @useResult
$Res call({
 String id, String colonia, int numero, List<int> metas, List<Ingrediente> ingredientes, List<TipoCliente> clientes, int duracionSegundos, int? clientesTotales, int lugares, double pacienciaBaseSegundos, double segundosEntreClientes, int maxRellenoExtra, int maxExtras, bool esEvento, Reto? reto, Menu menu
});


@override $RetoCopyWith<$Res>? get reto;

}
/// @nodoc
class __$NivelCopyWithImpl<$Res>
    implements _$NivelCopyWith<$Res> {
  __$NivelCopyWithImpl(this._self, this._then);

  final _Nivel _self;
  final $Res Function(_Nivel) _then;

/// Create a copy of Nivel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? colonia = null,Object? numero = null,Object? metas = null,Object? ingredientes = null,Object? clientes = null,Object? duracionSegundos = null,Object? clientesTotales = freezed,Object? lugares = null,Object? pacienciaBaseSegundos = null,Object? segundosEntreClientes = null,Object? maxRellenoExtra = null,Object? maxExtras = null,Object? esEvento = null,Object? reto = freezed,Object? menu = null,}) {
  return _then(_Nivel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,colonia: null == colonia ? _self.colonia : colonia // ignore: cast_nullable_to_non_nullable
as String,numero: null == numero ? _self.numero : numero // ignore: cast_nullable_to_non_nullable
as int,metas: null == metas ? _self._metas : metas // ignore: cast_nullable_to_non_nullable
as List<int>,ingredientes: null == ingredientes ? _self._ingredientes : ingredientes // ignore: cast_nullable_to_non_nullable
as List<Ingrediente>,clientes: null == clientes ? _self._clientes : clientes // ignore: cast_nullable_to_non_nullable
as List<TipoCliente>,duracionSegundos: null == duracionSegundos ? _self.duracionSegundos : duracionSegundos // ignore: cast_nullable_to_non_nullable
as int,clientesTotales: freezed == clientesTotales ? _self.clientesTotales : clientesTotales // ignore: cast_nullable_to_non_nullable
as int?,lugares: null == lugares ? _self.lugares : lugares // ignore: cast_nullable_to_non_nullable
as int,pacienciaBaseSegundos: null == pacienciaBaseSegundos ? _self.pacienciaBaseSegundos : pacienciaBaseSegundos // ignore: cast_nullable_to_non_nullable
as double,segundosEntreClientes: null == segundosEntreClientes ? _self.segundosEntreClientes : segundosEntreClientes // ignore: cast_nullable_to_non_nullable
as double,maxRellenoExtra: null == maxRellenoExtra ? _self.maxRellenoExtra : maxRellenoExtra // ignore: cast_nullable_to_non_nullable
as int,maxExtras: null == maxExtras ? _self.maxExtras : maxExtras // ignore: cast_nullable_to_non_nullable
as int,esEvento: null == esEvento ? _self.esEvento : esEvento // ignore: cast_nullable_to_non_nullable
as bool,reto: freezed == reto ? _self.reto : reto // ignore: cast_nullable_to_non_nullable
as Reto?,menu: null == menu ? _self.menu : menu // ignore: cast_nullable_to_non_nullable
as Menu,
  ));
}

/// Create a copy of Nivel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$RetoCopyWith<$Res>? get reto {
    if (_self.reto == null) {
    return null;
  }

  return $RetoCopyWith<$Res>(_self.reto!, (value) {
    return _then(_self.copyWith(reto: value));
  });
}
}

// dart format on
