// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'cliente_en_fila.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ClienteEnFila {

 int get id;/// Lugar frente a la ventanilla (0 = el de la izquierda). No cambia
/// aunque los de al lado se vayan.
 int get lugar; TipoCliente get tipo; Pedido get pedido; double get pacienciaTotal; double get pacienciaRestante;/// Ya recibió su hamburguesa.
 bool get hamburguesaServida;/// Los extras que ya recibió (papas o aros y bebidas).
 List<Ingrediente> get extrasServidos;
/// Create a copy of ClienteEnFila
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ClienteEnFilaCopyWith<ClienteEnFila> get copyWith => _$ClienteEnFilaCopyWithImpl<ClienteEnFila>(this as ClienteEnFila, _$identity);

  /// Serializes this ClienteEnFila to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ClienteEnFila;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ClienteEnFila&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.lugar, _this.lugar) || other.lugar == _this.lugar)&&(identical(other.tipo, _this.tipo) || other.tipo == _this.tipo)&&(identical(other.pedido, _this.pedido) || other.pedido == _this.pedido)&&(identical(other.pacienciaTotal, _this.pacienciaTotal) || other.pacienciaTotal == _this.pacienciaTotal)&&(identical(other.pacienciaRestante, _this.pacienciaRestante) || other.pacienciaRestante == _this.pacienciaRestante)&&(identical(other.hamburguesaServida, _this.hamburguesaServida) || other.hamburguesaServida == _this.hamburguesaServida)&&const DeepCollectionEquality().equals(other.extrasServidos, _this.extrasServidos));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ClienteEnFila;
  return Object.hash(runtimeType,_this.id,_this.lugar,_this.tipo,_this.pedido,_this.pacienciaTotal,_this.pacienciaRestante,_this.hamburguesaServida,const DeepCollectionEquality().hash(_this.extrasServidos));
}

@override
String toString() {
  final _this = this as ClienteEnFila;
  return 'ClienteEnFila(id: ${_this.id}, lugar: ${_this.lugar}, tipo: ${_this.tipo}, pedido: ${_this.pedido}, pacienciaTotal: ${_this.pacienciaTotal}, pacienciaRestante: ${_this.pacienciaRestante}, hamburguesaServida: ${_this.hamburguesaServida}, extrasServidos: ${_this.extrasServidos})';
}


}

/// @nodoc
abstract mixin class $ClienteEnFilaCopyWith<$Res>  {
  factory $ClienteEnFilaCopyWith(ClienteEnFila value, $Res Function(ClienteEnFila) _then) = _$ClienteEnFilaCopyWithImpl;
@useResult
$Res call({
 int id, int lugar, TipoCliente tipo, Pedido pedido, double pacienciaTotal, double pacienciaRestante, bool hamburguesaServida, List<Ingrediente> extrasServidos
});


$PedidoCopyWith<$Res> get pedido;

}
/// @nodoc
class _$ClienteEnFilaCopyWithImpl<$Res>
    implements $ClienteEnFilaCopyWith<$Res> {
  _$ClienteEnFilaCopyWithImpl(this._self, this._then);

  final ClienteEnFila _self;
  final $Res Function(ClienteEnFila) _then;

/// Create a copy of ClienteEnFila
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? lugar = null,Object? tipo = null,Object? pedido = null,Object? pacienciaTotal = null,Object? pacienciaRestante = null,Object? hamburguesaServida = null,Object? extrasServidos = null,}) {
  return _then(ClienteEnFila(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,lugar: null == lugar ? _self.lugar : lugar // ignore: cast_nullable_to_non_nullable
as int,tipo: null == tipo ? _self.tipo : tipo // ignore: cast_nullable_to_non_nullable
as TipoCliente,pedido: null == pedido ? _self.pedido : pedido // ignore: cast_nullable_to_non_nullable
as Pedido,pacienciaTotal: null == pacienciaTotal ? _self.pacienciaTotal : pacienciaTotal // ignore: cast_nullable_to_non_nullable
as double,pacienciaRestante: null == pacienciaRestante ? _self.pacienciaRestante : pacienciaRestante // ignore: cast_nullable_to_non_nullable
as double,hamburguesaServida: null == hamburguesaServida ? _self.hamburguesaServida : hamburguesaServida // ignore: cast_nullable_to_non_nullable
as bool,extrasServidos: null == extrasServidos ? _self.extrasServidos : extrasServidos // ignore: cast_nullable_to_non_nullable
as List<Ingrediente>,
  ));
}
/// Create a copy of ClienteEnFila
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PedidoCopyWith<$Res> get pedido {
  
  return $PedidoCopyWith<$Res>(_self.pedido, (value) {
    return _then(_self.copyWith(pedido: value));
  });
}
}


/// Adds pattern-matching-related methods to [ClienteEnFila].
extension ClienteEnFilaPatterns on ClienteEnFila {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ClienteEnFila value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ClienteEnFila() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ClienteEnFila value)  $default,){
final _that = this;
switch (_that) {
case _ClienteEnFila():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ClienteEnFila value)?  $default,){
final _that = this;
switch (_that) {
case _ClienteEnFila() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  int lugar,  TipoCliente tipo,  Pedido pedido,  double pacienciaTotal,  double pacienciaRestante,  bool hamburguesaServida,  List<Ingrediente> extrasServidos)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ClienteEnFila() when $default != null:
return $default(_that.id,_that.lugar,_that.tipo,_that.pedido,_that.pacienciaTotal,_that.pacienciaRestante,_that.hamburguesaServida,_that.extrasServidos);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  int lugar,  TipoCliente tipo,  Pedido pedido,  double pacienciaTotal,  double pacienciaRestante,  bool hamburguesaServida,  List<Ingrediente> extrasServidos)  $default,) {final _that = this;
switch (_that) {
case _ClienteEnFila():
return $default(_that.id,_that.lugar,_that.tipo,_that.pedido,_that.pacienciaTotal,_that.pacienciaRestante,_that.hamburguesaServida,_that.extrasServidos);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  int lugar,  TipoCliente tipo,  Pedido pedido,  double pacienciaTotal,  double pacienciaRestante,  bool hamburguesaServida,  List<Ingrediente> extrasServidos)?  $default,) {final _that = this;
switch (_that) {
case _ClienteEnFila() when $default != null:
return $default(_that.id,_that.lugar,_that.tipo,_that.pedido,_that.pacienciaTotal,_that.pacienciaRestante,_that.hamburguesaServida,_that.extrasServidos);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ClienteEnFila extends ClienteEnFila {
  const _ClienteEnFila({required this.id, required this.lugar, required this.tipo, required this.pedido, required this.pacienciaTotal, required this.pacienciaRestante, this.hamburguesaServida = false,  List<Ingrediente> extrasServidos = const <Ingrediente>[]}): _extrasServidos = extrasServidos,super._();
  factory _ClienteEnFila.fromJson(Map<String, dynamic> json) => _$ClienteEnFilaFromJson(json);

@override final  int id;
/// Lugar frente a la ventanilla (0 = el de la izquierda). No cambia
/// aunque los de al lado se vayan.
@override final  int lugar;
@override final  TipoCliente tipo;
@override final  Pedido pedido;
@override final  double pacienciaTotal;
@override final  double pacienciaRestante;
/// Ya recibió su hamburguesa.
@override@JsonKey() final  bool hamburguesaServida;
/// Los extras que ya recibió (papas o aros y bebidas).
 final  List<Ingrediente> _extrasServidos;
/// Los extras que ya recibió (papas o aros y bebidas).
@override@JsonKey() List<Ingrediente> get extrasServidos {
  if (_extrasServidos is EqualUnmodifiableListView) return _extrasServidos;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_extrasServidos);
}


/// Create a copy of ClienteEnFila
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ClienteEnFilaCopyWith<_ClienteEnFila> get copyWith => __$ClienteEnFilaCopyWithImpl<_ClienteEnFila>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ClienteEnFilaToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ClienteEnFila&&(identical(other.id, id) || other.id == id)&&(identical(other.lugar, lugar) || other.lugar == lugar)&&(identical(other.tipo, tipo) || other.tipo == tipo)&&(identical(other.pedido, pedido) || other.pedido == pedido)&&(identical(other.pacienciaTotal, pacienciaTotal) || other.pacienciaTotal == pacienciaTotal)&&(identical(other.pacienciaRestante, pacienciaRestante) || other.pacienciaRestante == pacienciaRestante)&&(identical(other.hamburguesaServida, hamburguesaServida) || other.hamburguesaServida == hamburguesaServida)&&const DeepCollectionEquality().equals(other.extrasServidos, _extrasServidos));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,lugar,tipo,pedido,pacienciaTotal,pacienciaRestante,hamburguesaServida,const DeepCollectionEquality().hash(_extrasServidos));
}

@override
String toString() {
    return 'ClienteEnFila(id: $id, lugar: $lugar, tipo: $tipo, pedido: $pedido, pacienciaTotal: $pacienciaTotal, pacienciaRestante: $pacienciaRestante, hamburguesaServida: $hamburguesaServida, extrasServidos: $extrasServidos)';
}


}

/// @nodoc
abstract mixin class _$ClienteEnFilaCopyWith<$Res> implements $ClienteEnFilaCopyWith<$Res> {
  factory _$ClienteEnFilaCopyWith(_ClienteEnFila value, $Res Function(_ClienteEnFila) _then) = __$ClienteEnFilaCopyWithImpl;
@override @useResult
$Res call({
 int id, int lugar, TipoCliente tipo, Pedido pedido, double pacienciaTotal, double pacienciaRestante, bool hamburguesaServida, List<Ingrediente> extrasServidos
});


@override $PedidoCopyWith<$Res> get pedido;

}
/// @nodoc
class __$ClienteEnFilaCopyWithImpl<$Res>
    implements _$ClienteEnFilaCopyWith<$Res> {
  __$ClienteEnFilaCopyWithImpl(this._self, this._then);

  final _ClienteEnFila _self;
  final $Res Function(_ClienteEnFila) _then;

/// Create a copy of ClienteEnFila
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? lugar = null,Object? tipo = null,Object? pedido = null,Object? pacienciaTotal = null,Object? pacienciaRestante = null,Object? hamburguesaServida = null,Object? extrasServidos = null,}) {
  return _then(_ClienteEnFila(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,lugar: null == lugar ? _self.lugar : lugar // ignore: cast_nullable_to_non_nullable
as int,tipo: null == tipo ? _self.tipo : tipo // ignore: cast_nullable_to_non_nullable
as TipoCliente,pedido: null == pedido ? _self.pedido : pedido // ignore: cast_nullable_to_non_nullable
as Pedido,pacienciaTotal: null == pacienciaTotal ? _self.pacienciaTotal : pacienciaTotal // ignore: cast_nullable_to_non_nullable
as double,pacienciaRestante: null == pacienciaRestante ? _self.pacienciaRestante : pacienciaRestante // ignore: cast_nullable_to_non_nullable
as double,hamburguesaServida: null == hamburguesaServida ? _self.hamburguesaServida : hamburguesaServida // ignore: cast_nullable_to_non_nullable
as bool,extrasServidos: null == extrasServidos ? _self._extrasServidos : extrasServidos // ignore: cast_nullable_to_non_nullable
as List<Ingrediente>,
  ));
}

/// Create a copy of ClienteEnFila
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PedidoCopyWith<$Res> get pedido {
  
  return $PedidoCopyWith<$Res>(_self.pedido, (value) {
    return _then(_self.copyWith(pedido: value));
  });
}
}

// dart format on
