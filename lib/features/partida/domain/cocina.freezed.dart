// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'cocina.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$Coccion {

 Ingrediente get ingrediente; double get segundos;
/// Create a copy of Coccion
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CoccionCopyWith<Coccion> get copyWith => _$CoccionCopyWithImpl<Coccion>(this as Coccion, _$identity);

  /// Serializes this Coccion to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as Coccion;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Coccion&&(identical(other.ingrediente, _this.ingrediente) || other.ingrediente == _this.ingrediente)&&(identical(other.segundos, _this.segundos) || other.segundos == _this.segundos));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as Coccion;
  return Object.hash(runtimeType,_this.ingrediente,_this.segundos);
}

@override
String toString() {
  final _this = this as Coccion;
  return 'Coccion(ingrediente: ${_this.ingrediente}, segundos: ${_this.segundos})';
}


}

/// @nodoc
abstract mixin class $CoccionCopyWith<$Res>  {
  factory $CoccionCopyWith(Coccion value, $Res Function(Coccion) _then) = _$CoccionCopyWithImpl;
@useResult
$Res call({
 Ingrediente ingrediente, double segundos
});




}
/// @nodoc
class _$CoccionCopyWithImpl<$Res>
    implements $CoccionCopyWith<$Res> {
  _$CoccionCopyWithImpl(this._self, this._then);

  final Coccion _self;
  final $Res Function(Coccion) _then;

/// Create a copy of Coccion
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? ingrediente = null,Object? segundos = null,}) {
  return _then(Coccion(
ingrediente: null == ingrediente ? _self.ingrediente : ingrediente // ignore: cast_nullable_to_non_nullable
as Ingrediente,segundos: null == segundos ? _self.segundos : segundos // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

}


/// Adds pattern-matching-related methods to [Coccion].
extension CoccionPatterns on Coccion {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Coccion value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Coccion() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Coccion value)  $default,){
final _that = this;
switch (_that) {
case _Coccion():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Coccion value)?  $default,){
final _that = this;
switch (_that) {
case _Coccion() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( Ingrediente ingrediente,  double segundos)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Coccion() when $default != null:
return $default(_that.ingrediente,_that.segundos);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( Ingrediente ingrediente,  double segundos)  $default,) {final _that = this;
switch (_that) {
case _Coccion():
return $default(_that.ingrediente,_that.segundos);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( Ingrediente ingrediente,  double segundos)?  $default,) {final _that = this;
switch (_that) {
case _Coccion() when $default != null:
return $default(_that.ingrediente,_that.segundos);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Coccion implements Coccion {
  const _Coccion({required this.ingrediente, this.segundos = 0.0});
  factory _Coccion.fromJson(Map<String, dynamic> json) => _$CoccionFromJson(json);

@override final  Ingrediente ingrediente;
@override@JsonKey() final  double segundos;

/// Create a copy of Coccion
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CoccionCopyWith<_Coccion> get copyWith => __$CoccionCopyWithImpl<_Coccion>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CoccionToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Coccion&&(identical(other.ingrediente, ingrediente) || other.ingrediente == ingrediente)&&(identical(other.segundos, segundos) || other.segundos == segundos));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,ingrediente,segundos);
}

@override
String toString() {
    return 'Coccion(ingrediente: $ingrediente, segundos: $segundos)';
}


}

/// @nodoc
abstract mixin class _$CoccionCopyWith<$Res> implements $CoccionCopyWith<$Res> {
  factory _$CoccionCopyWith(_Coccion value, $Res Function(_Coccion) _then) = __$CoccionCopyWithImpl;
@override @useResult
$Res call({
 Ingrediente ingrediente, double segundos
});




}
/// @nodoc
class __$CoccionCopyWithImpl<$Res>
    implements _$CoccionCopyWith<$Res> {
  __$CoccionCopyWithImpl(this._self, this._then);

  final _Coccion _self;
  final $Res Function(_Coccion) _then;

/// Create a copy of Coccion
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? ingrediente = null,Object? segundos = null,}) {
  return _then(_Coccion(
ingrediente: null == ingrediente ? _self.ingrediente : ingrediente // ignore: cast_nullable_to_non_nullable
as Ingrediente,segundos: null == segundos ? _self.segundos : segundos // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}


/// @nodoc
mixin _$Cocina {

/// Lugares de la plancha (`null` = vacío).
 List<Coccion?> get plancha;/// Una canastilla por ingrediente de freidora del nivel.
 List<Coccion?> get freidora;/// Un vitrolero por bebida del nivel (vaso llenándose o lleno).
 List<Coccion?> get bebidas;/// Los platos de armado. Cada uno ya trae su pan de abajo.
 List<Plato> get platos;/// Plato que el jugador tocó: lo siguiente que toque (carne, verdura,
/// salsa) va ahí, y la basura lo tira.
 int? get platoSeleccionado;/// Escurridor junto a la freidora: papas y aros listos que nadie ha
/// pedido todavía. Ahí ya no se queman.
 List<Ingrediente> get escurridor;/// Tabla de madera junto a las aguas: vasos llenos que esperan cliente
/// (y dejan libre el vitrolero para llenar otro).
 List<Ingrediente> get charola;/// Tacos: segundos desde que se cortó el trompo (se dora solo; ya
/// dorado, un toque le sirve carne a un plato y vuelve a empezar).
 double get trompo;
/// Create a copy of Cocina
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CocinaCopyWith<Cocina> get copyWith => _$CocinaCopyWithImpl<Cocina>(this as Cocina, _$identity);

  /// Serializes this Cocina to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as Cocina;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Cocina&&const DeepCollectionEquality().equals(other.plancha, _this.plancha)&&const DeepCollectionEquality().equals(other.freidora, _this.freidora)&&const DeepCollectionEquality().equals(other.bebidas, _this.bebidas)&&const DeepCollectionEquality().equals(other.platos, _this.platos)&&(identical(other.platoSeleccionado, _this.platoSeleccionado) || other.platoSeleccionado == _this.platoSeleccionado)&&const DeepCollectionEquality().equals(other.escurridor, _this.escurridor)&&const DeepCollectionEquality().equals(other.charola, _this.charola)&&(identical(other.trompo, _this.trompo) || other.trompo == _this.trompo));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as Cocina;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.plancha),const DeepCollectionEquality().hash(_this.freidora),const DeepCollectionEquality().hash(_this.bebidas),const DeepCollectionEquality().hash(_this.platos),_this.platoSeleccionado,const DeepCollectionEquality().hash(_this.escurridor),const DeepCollectionEquality().hash(_this.charola),_this.trompo);
}

@override
String toString() {
  final _this = this as Cocina;
  return 'Cocina(plancha: ${_this.plancha}, freidora: ${_this.freidora}, bebidas: ${_this.bebidas}, platos: ${_this.platos}, platoSeleccionado: ${_this.platoSeleccionado}, escurridor: ${_this.escurridor}, charola: ${_this.charola}, trompo: ${_this.trompo})';
}


}

/// @nodoc
abstract mixin class $CocinaCopyWith<$Res>  {
  factory $CocinaCopyWith(Cocina value, $Res Function(Cocina) _then) = _$CocinaCopyWithImpl;
@useResult
$Res call({
 List<Coccion?> plancha, List<Coccion?> freidora, List<Coccion?> bebidas, List<Plato> platos, int? platoSeleccionado, List<Ingrediente> escurridor, List<Ingrediente> charola, double trompo
});




}
/// @nodoc
class _$CocinaCopyWithImpl<$Res>
    implements $CocinaCopyWith<$Res> {
  _$CocinaCopyWithImpl(this._self, this._then);

  final Cocina _self;
  final $Res Function(Cocina) _then;

/// Create a copy of Cocina
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? plancha = null,Object? freidora = null,Object? bebidas = null,Object? platos = null,Object? platoSeleccionado = freezed,Object? escurridor = null,Object? charola = null,Object? trompo = null,}) {
  return _then(Cocina(
plancha: null == plancha ? _self.plancha : plancha // ignore: cast_nullable_to_non_nullable
as List<Coccion?>,freidora: null == freidora ? _self.freidora : freidora // ignore: cast_nullable_to_non_nullable
as List<Coccion?>,bebidas: null == bebidas ? _self.bebidas : bebidas // ignore: cast_nullable_to_non_nullable
as List<Coccion?>,platos: null == platos ? _self.platos : platos // ignore: cast_nullable_to_non_nullable
as List<Plato>,platoSeleccionado: freezed == platoSeleccionado ? _self.platoSeleccionado : platoSeleccionado // ignore: cast_nullable_to_non_nullable
as int?,escurridor: null == escurridor ? _self.escurridor : escurridor // ignore: cast_nullable_to_non_nullable
as List<Ingrediente>,charola: null == charola ? _self.charola : charola // ignore: cast_nullable_to_non_nullable
as List<Ingrediente>,trompo: null == trompo ? _self.trompo : trompo // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

}


/// Adds pattern-matching-related methods to [Cocina].
extension CocinaPatterns on Cocina {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Cocina value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Cocina() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Cocina value)  $default,){
final _that = this;
switch (_that) {
case _Cocina():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Cocina value)?  $default,){
final _that = this;
switch (_that) {
case _Cocina() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<Coccion?> plancha,  List<Coccion?> freidora,  List<Coccion?> bebidas,  List<Plato> platos,  int? platoSeleccionado,  List<Ingrediente> escurridor,  List<Ingrediente> charola,  double trompo)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Cocina() when $default != null:
return $default(_that.plancha,_that.freidora,_that.bebidas,_that.platos,_that.platoSeleccionado,_that.escurridor,_that.charola,_that.trompo);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<Coccion?> plancha,  List<Coccion?> freidora,  List<Coccion?> bebidas,  List<Plato> platos,  int? platoSeleccionado,  List<Ingrediente> escurridor,  List<Ingrediente> charola,  double trompo)  $default,) {final _that = this;
switch (_that) {
case _Cocina():
return $default(_that.plancha,_that.freidora,_that.bebidas,_that.platos,_that.platoSeleccionado,_that.escurridor,_that.charola,_that.trompo);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<Coccion?> plancha,  List<Coccion?> freidora,  List<Coccion?> bebidas,  List<Plato> platos,  int? platoSeleccionado,  List<Ingrediente> escurridor,  List<Ingrediente> charola,  double trompo)?  $default,) {final _that = this;
switch (_that) {
case _Cocina() when $default != null:
return $default(_that.plancha,_that.freidora,_that.bebidas,_that.platos,_that.platoSeleccionado,_that.escurridor,_that.charola,_that.trompo);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Cocina implements Cocina {
  const _Cocina({required  List<Coccion?> plancha, required  List<Coccion?> freidora, required  List<Coccion?> bebidas, required  List<Plato> platos, this.platoSeleccionado,  List<Ingrediente> escurridor = const <Ingrediente>[],  List<Ingrediente> charola = const <Ingrediente>[], this.trompo = 99.0}): _plancha = plancha,_freidora = freidora,_bebidas = bebidas,_platos = platos,_escurridor = escurridor,_charola = charola;
  factory _Cocina.fromJson(Map<String, dynamic> json) => _$CocinaFromJson(json);

/// Lugares de la plancha (`null` = vacío).
 final  List<Coccion?> _plancha;
/// Lugares de la plancha (`null` = vacío).
@override List<Coccion?> get plancha {
  if (_plancha is EqualUnmodifiableListView) return _plancha;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_plancha);
}

/// Una canastilla por ingrediente de freidora del nivel.
 final  List<Coccion?> _freidora;
/// Una canastilla por ingrediente de freidora del nivel.
@override List<Coccion?> get freidora {
  if (_freidora is EqualUnmodifiableListView) return _freidora;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_freidora);
}

/// Un vitrolero por bebida del nivel (vaso llenándose o lleno).
 final  List<Coccion?> _bebidas;
/// Un vitrolero por bebida del nivel (vaso llenándose o lleno).
@override List<Coccion?> get bebidas {
  if (_bebidas is EqualUnmodifiableListView) return _bebidas;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_bebidas);
}

/// Los platos de armado. Cada uno ya trae su pan de abajo.
 final  List<Plato> _platos;
/// Los platos de armado. Cada uno ya trae su pan de abajo.
@override List<Plato> get platos {
  if (_platos is EqualUnmodifiableListView) return _platos;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_platos);
}

/// Plato que el jugador tocó: lo siguiente que toque (carne, verdura,
/// salsa) va ahí, y la basura lo tira.
@override final  int? platoSeleccionado;
/// Escurridor junto a la freidora: papas y aros listos que nadie ha
/// pedido todavía. Ahí ya no se queman.
 final  List<Ingrediente> _escurridor;
/// Escurridor junto a la freidora: papas y aros listos que nadie ha
/// pedido todavía. Ahí ya no se queman.
@override@JsonKey() List<Ingrediente> get escurridor {
  if (_escurridor is EqualUnmodifiableListView) return _escurridor;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_escurridor);
}

/// Tabla de madera junto a las aguas: vasos llenos que esperan cliente
/// (y dejan libre el vitrolero para llenar otro).
 final  List<Ingrediente> _charola;
/// Tabla de madera junto a las aguas: vasos llenos que esperan cliente
/// (y dejan libre el vitrolero para llenar otro).
@override@JsonKey() List<Ingrediente> get charola {
  if (_charola is EqualUnmodifiableListView) return _charola;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_charola);
}

/// Tacos: segundos desde que se cortó el trompo (se dora solo; ya
/// dorado, un toque le sirve carne a un plato y vuelve a empezar).
@override@JsonKey() final  double trompo;

/// Create a copy of Cocina
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CocinaCopyWith<_Cocina> get copyWith => __$CocinaCopyWithImpl<_Cocina>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CocinaToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Cocina&&const DeepCollectionEquality().equals(other.plancha, _plancha)&&const DeepCollectionEquality().equals(other.freidora, _freidora)&&const DeepCollectionEquality().equals(other.bebidas, _bebidas)&&const DeepCollectionEquality().equals(other.platos, _platos)&&(identical(other.platoSeleccionado, platoSeleccionado) || other.platoSeleccionado == platoSeleccionado)&&const DeepCollectionEquality().equals(other.escurridor, _escurridor)&&const DeepCollectionEquality().equals(other.charola, _charola)&&(identical(other.trompo, trompo) || other.trompo == trompo));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_plancha),const DeepCollectionEquality().hash(_freidora),const DeepCollectionEquality().hash(_bebidas),const DeepCollectionEquality().hash(_platos),platoSeleccionado,const DeepCollectionEquality().hash(_escurridor),const DeepCollectionEquality().hash(_charola),trompo);
}

@override
String toString() {
    return 'Cocina(plancha: $plancha, freidora: $freidora, bebidas: $bebidas, platos: $platos, platoSeleccionado: $platoSeleccionado, escurridor: $escurridor, charola: $charola, trompo: $trompo)';
}


}

/// @nodoc
abstract mixin class _$CocinaCopyWith<$Res> implements $CocinaCopyWith<$Res> {
  factory _$CocinaCopyWith(_Cocina value, $Res Function(_Cocina) _then) = __$CocinaCopyWithImpl;
@override @useResult
$Res call({
 List<Coccion?> plancha, List<Coccion?> freidora, List<Coccion?> bebidas, List<Plato> platos, int? platoSeleccionado, List<Ingrediente> escurridor, List<Ingrediente> charola, double trompo
});




}
/// @nodoc
class __$CocinaCopyWithImpl<$Res>
    implements _$CocinaCopyWith<$Res> {
  __$CocinaCopyWithImpl(this._self, this._then);

  final _Cocina _self;
  final $Res Function(_Cocina) _then;

/// Create a copy of Cocina
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? plancha = null,Object? freidora = null,Object? bebidas = null,Object? platos = null,Object? platoSeleccionado = freezed,Object? escurridor = null,Object? charola = null,Object? trompo = null,}) {
  return _then(_Cocina(
plancha: null == plancha ? _self._plancha : plancha // ignore: cast_nullable_to_non_nullable
as List<Coccion?>,freidora: null == freidora ? _self._freidora : freidora // ignore: cast_nullable_to_non_nullable
as List<Coccion?>,bebidas: null == bebidas ? _self._bebidas : bebidas // ignore: cast_nullable_to_non_nullable
as List<Coccion?>,platos: null == platos ? _self._platos : platos // ignore: cast_nullable_to_non_nullable
as List<Plato>,platoSeleccionado: freezed == platoSeleccionado ? _self.platoSeleccionado : platoSeleccionado // ignore: cast_nullable_to_non_nullable
as int?,escurridor: null == escurridor ? _self._escurridor : escurridor // ignore: cast_nullable_to_non_nullable
as List<Ingrediente>,charola: null == charola ? _self._charola : charola // ignore: cast_nullable_to_non_nullable
as List<Ingrediente>,trompo: null == trompo ? _self.trompo : trompo // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}

AccionCocina _$AccionCocinaFromJson(
  Map<String, dynamic> json
) {
        switch (json['runtimeType']) {
                  case 'plancha':
          return AccionPlancha.fromJson(
            json
          );
                case 'freidora':
          return AccionFreidora.fromJson(
            json
          );
                case 'bebida':
          return AccionBebida.fromJson(
            json
          );
                case 'ingrediente':
          return AccionIngrediente.fromJson(
            json
          );
                case 'basura':
          return AccionBasura.fromJson(
            json
          );
                case 'plato':
          return AccionPlato.fromJson(
            json
          );
                case 'cliente':
          return AccionCliente.fromJson(
            json
          );
                case 'escurridor':
          return AccionEscurridor.fromJson(
            json
          );
                case 'charola':
          return AccionCharola.fromJson(
            json
          );
                case 'pinata':
          return AccionPinata.fromJson(
            json
          );
        
          default:
            throw CheckedFromJsonException(
  json,
  'runtimeType',
  'AccionCocina',
  'Invalid union type "${json['runtimeType']}"!'
);
        }
      
}

/// @nodoc
mixin _$AccionCocina {



  /// Serializes this AccionCocina to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AccionCocina);
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'AccionCocina()';
}


}

/// @nodoc
class $AccionCocinaCopyWith<$Res>  {
$AccionCocinaCopyWith(AccionCocina _, $Res Function(AccionCocina) __);
}


/// Adds pattern-matching-related methods to [AccionCocina].
extension AccionCocinaPatterns on AccionCocina {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( AccionPlancha value)?  plancha,TResult Function( AccionFreidora value)?  freidora,TResult Function( AccionBebida value)?  bebida,TResult Function( AccionIngrediente value)?  ingrediente,TResult Function( AccionBasura value)?  basura,TResult Function( AccionPlato value)?  plato,TResult Function( AccionCliente value)?  cliente,TResult Function( AccionEscurridor value)?  escurridor,TResult Function( AccionCharola value)?  charola,TResult Function( AccionPinata value)?  pinata,required TResult orElse(),}){
final _that = this;
switch (_that) {
case AccionPlancha() when plancha != null:
return plancha(_that);case AccionFreidora() when freidora != null:
return freidora(_that);case AccionBebida() when bebida != null:
return bebida(_that);case AccionIngrediente() when ingrediente != null:
return ingrediente(_that);case AccionBasura() when basura != null:
return basura(_that);case AccionPlato() when plato != null:
return plato(_that);case AccionCliente() when cliente != null:
return cliente(_that);case AccionEscurridor() when escurridor != null:
return escurridor(_that);case AccionCharola() when charola != null:
return charola(_that);case AccionPinata() when pinata != null:
return pinata(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( AccionPlancha value)  plancha,required TResult Function( AccionFreidora value)  freidora,required TResult Function( AccionBebida value)  bebida,required TResult Function( AccionIngrediente value)  ingrediente,required TResult Function( AccionBasura value)  basura,required TResult Function( AccionPlato value)  plato,required TResult Function( AccionCliente value)  cliente,required TResult Function( AccionEscurridor value)  escurridor,required TResult Function( AccionCharola value)  charola,required TResult Function( AccionPinata value)  pinata,}){
final _that = this;
switch (_that) {
case AccionPlancha():
return plancha(_that);case AccionFreidora():
return freidora(_that);case AccionBebida():
return bebida(_that);case AccionIngrediente():
return ingrediente(_that);case AccionBasura():
return basura(_that);case AccionPlato():
return plato(_that);case AccionCliente():
return cliente(_that);case AccionEscurridor():
return escurridor(_that);case AccionCharola():
return charola(_that);case AccionPinata():
return pinata(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( AccionPlancha value)?  plancha,TResult? Function( AccionFreidora value)?  freidora,TResult? Function( AccionBebida value)?  bebida,TResult? Function( AccionIngrediente value)?  ingrediente,TResult? Function( AccionBasura value)?  basura,TResult? Function( AccionPlato value)?  plato,TResult? Function( AccionCliente value)?  cliente,TResult? Function( AccionEscurridor value)?  escurridor,TResult? Function( AccionCharola value)?  charola,TResult? Function( AccionPinata value)?  pinata,}){
final _that = this;
switch (_that) {
case AccionPlancha() when plancha != null:
return plancha(_that);case AccionFreidora() when freidora != null:
return freidora(_that);case AccionBebida() when bebida != null:
return bebida(_that);case AccionIngrediente() when ingrediente != null:
return ingrediente(_that);case AccionBasura() when basura != null:
return basura(_that);case AccionPlato() when plato != null:
return plato(_that);case AccionCliente() when cliente != null:
return cliente(_that);case AccionEscurridor() when escurridor != null:
return escurridor(_that);case AccionCharola() when charola != null:
return charola(_that);case AccionPinata() when pinata != null:
return pinata(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( int lugar)?  plancha,TResult Function( int lugar)?  freidora,TResult Function( int lugar)?  bebida,TResult Function( Ingrediente ingrediente)?  ingrediente,TResult Function()?  basura,TResult Function( int plato)?  plato,TResult Function( int clienteId)?  cliente,TResult Function( int lugar)?  escurridor,TResult Function( int lugar)?  charola,TResult Function()?  pinata,required TResult orElse(),}) {final _that = this;
switch (_that) {
case AccionPlancha() when plancha != null:
return plancha(_that.lugar);case AccionFreidora() when freidora != null:
return freidora(_that.lugar);case AccionBebida() when bebida != null:
return bebida(_that.lugar);case AccionIngrediente() when ingrediente != null:
return ingrediente(_that.ingrediente);case AccionBasura() when basura != null:
return basura();case AccionPlato() when plato != null:
return plato(_that.plato);case AccionCliente() when cliente != null:
return cliente(_that.clienteId);case AccionEscurridor() when escurridor != null:
return escurridor(_that.lugar);case AccionCharola() when charola != null:
return charola(_that.lugar);case AccionPinata() when pinata != null:
return pinata();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( int lugar)  plancha,required TResult Function( int lugar)  freidora,required TResult Function( int lugar)  bebida,required TResult Function( Ingrediente ingrediente)  ingrediente,required TResult Function()  basura,required TResult Function( int plato)  plato,required TResult Function( int clienteId)  cliente,required TResult Function( int lugar)  escurridor,required TResult Function( int lugar)  charola,required TResult Function()  pinata,}) {final _that = this;
switch (_that) {
case AccionPlancha():
return plancha(_that.lugar);case AccionFreidora():
return freidora(_that.lugar);case AccionBebida():
return bebida(_that.lugar);case AccionIngrediente():
return ingrediente(_that.ingrediente);case AccionBasura():
return basura();case AccionPlato():
return plato(_that.plato);case AccionCliente():
return cliente(_that.clienteId);case AccionEscurridor():
return escurridor(_that.lugar);case AccionCharola():
return charola(_that.lugar);case AccionPinata():
return pinata();}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( int lugar)?  plancha,TResult? Function( int lugar)?  freidora,TResult? Function( int lugar)?  bebida,TResult? Function( Ingrediente ingrediente)?  ingrediente,TResult? Function()?  basura,TResult? Function( int plato)?  plato,TResult? Function( int clienteId)?  cliente,TResult? Function( int lugar)?  escurridor,TResult? Function( int lugar)?  charola,TResult? Function()?  pinata,}) {final _that = this;
switch (_that) {
case AccionPlancha() when plancha != null:
return plancha(_that.lugar);case AccionFreidora() when freidora != null:
return freidora(_that.lugar);case AccionBebida() when bebida != null:
return bebida(_that.lugar);case AccionIngrediente() when ingrediente != null:
return ingrediente(_that.ingrediente);case AccionBasura() when basura != null:
return basura();case AccionPlato() when plato != null:
return plato(_that.plato);case AccionCliente() when cliente != null:
return cliente(_that.clienteId);case AccionEscurridor() when escurridor != null:
return escurridor(_that.lugar);case AccionCharola() when charola != null:
return charola(_that.lugar);case AccionPinata() when pinata != null:
return pinata();case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class AccionPlancha implements AccionCocina {
  const AccionPlancha(this.lugar, { String? $type}): $type = $type ?? 'plancha';
  factory AccionPlancha.fromJson(Map<String, dynamic> json) => _$AccionPlanchaFromJson(json);

 final  int lugar;

@JsonKey(name: 'runtimeType')
final String $type;


/// Create a copy of AccionCocina
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AccionPlanchaCopyWith<AccionPlancha> get copyWith => _$AccionPlanchaCopyWithImpl<AccionPlancha>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AccionPlanchaToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AccionPlancha&&(identical(other.lugar, lugar) || other.lugar == lugar));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,lugar);
}

@override
String toString() {
    return 'AccionCocina.plancha(lugar: $lugar)';
}


}

/// @nodoc
abstract mixin class $AccionPlanchaCopyWith<$Res> implements $AccionCocinaCopyWith<$Res> {
  factory $AccionPlanchaCopyWith(AccionPlancha value, $Res Function(AccionPlancha) _then) = _$AccionPlanchaCopyWithImpl;
@useResult
$Res call({
 int lugar
});




}
/// @nodoc
class _$AccionPlanchaCopyWithImpl<$Res>
    implements $AccionPlanchaCopyWith<$Res> {
  _$AccionPlanchaCopyWithImpl(this._self, this._then);

  final AccionPlancha _self;
  final $Res Function(AccionPlancha) _then;

/// Create a copy of AccionCocina
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? lugar = null,}) {
  return _then(AccionPlancha(
null == lugar ? _self.lugar : lugar // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc
@JsonSerializable()

class AccionFreidora implements AccionCocina {
  const AccionFreidora(this.lugar, { String? $type}): $type = $type ?? 'freidora';
  factory AccionFreidora.fromJson(Map<String, dynamic> json) => _$AccionFreidoraFromJson(json);

 final  int lugar;

@JsonKey(name: 'runtimeType')
final String $type;


/// Create a copy of AccionCocina
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AccionFreidoraCopyWith<AccionFreidora> get copyWith => _$AccionFreidoraCopyWithImpl<AccionFreidora>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AccionFreidoraToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AccionFreidora&&(identical(other.lugar, lugar) || other.lugar == lugar));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,lugar);
}

@override
String toString() {
    return 'AccionCocina.freidora(lugar: $lugar)';
}


}

/// @nodoc
abstract mixin class $AccionFreidoraCopyWith<$Res> implements $AccionCocinaCopyWith<$Res> {
  factory $AccionFreidoraCopyWith(AccionFreidora value, $Res Function(AccionFreidora) _then) = _$AccionFreidoraCopyWithImpl;
@useResult
$Res call({
 int lugar
});




}
/// @nodoc
class _$AccionFreidoraCopyWithImpl<$Res>
    implements $AccionFreidoraCopyWith<$Res> {
  _$AccionFreidoraCopyWithImpl(this._self, this._then);

  final AccionFreidora _self;
  final $Res Function(AccionFreidora) _then;

/// Create a copy of AccionCocina
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? lugar = null,}) {
  return _then(AccionFreidora(
null == lugar ? _self.lugar : lugar // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc
@JsonSerializable()

class AccionBebida implements AccionCocina {
  const AccionBebida(this.lugar, { String? $type}): $type = $type ?? 'bebida';
  factory AccionBebida.fromJson(Map<String, dynamic> json) => _$AccionBebidaFromJson(json);

 final  int lugar;

@JsonKey(name: 'runtimeType')
final String $type;


/// Create a copy of AccionCocina
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AccionBebidaCopyWith<AccionBebida> get copyWith => _$AccionBebidaCopyWithImpl<AccionBebida>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AccionBebidaToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AccionBebida&&(identical(other.lugar, lugar) || other.lugar == lugar));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,lugar);
}

@override
String toString() {
    return 'AccionCocina.bebida(lugar: $lugar)';
}


}

/// @nodoc
abstract mixin class $AccionBebidaCopyWith<$Res> implements $AccionCocinaCopyWith<$Res> {
  factory $AccionBebidaCopyWith(AccionBebida value, $Res Function(AccionBebida) _then) = _$AccionBebidaCopyWithImpl;
@useResult
$Res call({
 int lugar
});




}
/// @nodoc
class _$AccionBebidaCopyWithImpl<$Res>
    implements $AccionBebidaCopyWith<$Res> {
  _$AccionBebidaCopyWithImpl(this._self, this._then);

  final AccionBebida _self;
  final $Res Function(AccionBebida) _then;

/// Create a copy of AccionCocina
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? lugar = null,}) {
  return _then(AccionBebida(
null == lugar ? _self.lugar : lugar // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc
@JsonSerializable()

class AccionIngrediente implements AccionCocina {
  const AccionIngrediente(this.ingrediente, { String? $type}): $type = $type ?? 'ingrediente';
  factory AccionIngrediente.fromJson(Map<String, dynamic> json) => _$AccionIngredienteFromJson(json);

 final  Ingrediente ingrediente;

@JsonKey(name: 'runtimeType')
final String $type;


/// Create a copy of AccionCocina
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AccionIngredienteCopyWith<AccionIngrediente> get copyWith => _$AccionIngredienteCopyWithImpl<AccionIngrediente>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AccionIngredienteToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AccionIngrediente&&(identical(other.ingrediente, ingrediente) || other.ingrediente == ingrediente));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,ingrediente);
}

@override
String toString() {
    return 'AccionCocina.ingrediente(ingrediente: $ingrediente)';
}


}

/// @nodoc
abstract mixin class $AccionIngredienteCopyWith<$Res> implements $AccionCocinaCopyWith<$Res> {
  factory $AccionIngredienteCopyWith(AccionIngrediente value, $Res Function(AccionIngrediente) _then) = _$AccionIngredienteCopyWithImpl;
@useResult
$Res call({
 Ingrediente ingrediente
});




}
/// @nodoc
class _$AccionIngredienteCopyWithImpl<$Res>
    implements $AccionIngredienteCopyWith<$Res> {
  _$AccionIngredienteCopyWithImpl(this._self, this._then);

  final AccionIngrediente _self;
  final $Res Function(AccionIngrediente) _then;

/// Create a copy of AccionCocina
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? ingrediente = null,}) {
  return _then(AccionIngrediente(
null == ingrediente ? _self.ingrediente : ingrediente // ignore: cast_nullable_to_non_nullable
as Ingrediente,
  ));
}


}

/// @nodoc
@JsonSerializable()

class AccionBasura implements AccionCocina {
  const AccionBasura({ String? $type}): $type = $type ?? 'basura';
  factory AccionBasura.fromJson(Map<String, dynamic> json) => _$AccionBasuraFromJson(json);



@JsonKey(name: 'runtimeType')
final String $type;



@override
Map<String, dynamic> toJson() {
  return _$AccionBasuraToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AccionBasura);
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'AccionCocina.basura()';
}


}




/// @nodoc
@JsonSerializable()

class AccionPlato implements AccionCocina {
  const AccionPlato(this.plato, { String? $type}): $type = $type ?? 'plato';
  factory AccionPlato.fromJson(Map<String, dynamic> json) => _$AccionPlatoFromJson(json);

 final  int plato;

@JsonKey(name: 'runtimeType')
final String $type;


/// Create a copy of AccionCocina
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AccionPlatoCopyWith<AccionPlato> get copyWith => _$AccionPlatoCopyWithImpl<AccionPlato>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AccionPlatoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AccionPlato&&(identical(other.plato, plato) || other.plato == plato));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,plato);
}

@override
String toString() {
    return 'AccionCocina.plato(plato: $plato)';
}


}

/// @nodoc
abstract mixin class $AccionPlatoCopyWith<$Res> implements $AccionCocinaCopyWith<$Res> {
  factory $AccionPlatoCopyWith(AccionPlato value, $Res Function(AccionPlato) _then) = _$AccionPlatoCopyWithImpl;
@useResult
$Res call({
 int plato
});




}
/// @nodoc
class _$AccionPlatoCopyWithImpl<$Res>
    implements $AccionPlatoCopyWith<$Res> {
  _$AccionPlatoCopyWithImpl(this._self, this._then);

  final AccionPlato _self;
  final $Res Function(AccionPlato) _then;

/// Create a copy of AccionCocina
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? plato = null,}) {
  return _then(AccionPlato(
null == plato ? _self.plato : plato // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc
@JsonSerializable()

class AccionCliente implements AccionCocina {
  const AccionCliente(this.clienteId, { String? $type}): $type = $type ?? 'cliente';
  factory AccionCliente.fromJson(Map<String, dynamic> json) => _$AccionClienteFromJson(json);

 final  int clienteId;

@JsonKey(name: 'runtimeType')
final String $type;


/// Create a copy of AccionCocina
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AccionClienteCopyWith<AccionCliente> get copyWith => _$AccionClienteCopyWithImpl<AccionCliente>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AccionClienteToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AccionCliente&&(identical(other.clienteId, clienteId) || other.clienteId == clienteId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,clienteId);
}

@override
String toString() {
    return 'AccionCocina.cliente(clienteId: $clienteId)';
}


}

/// @nodoc
abstract mixin class $AccionClienteCopyWith<$Res> implements $AccionCocinaCopyWith<$Res> {
  factory $AccionClienteCopyWith(AccionCliente value, $Res Function(AccionCliente) _then) = _$AccionClienteCopyWithImpl;
@useResult
$Res call({
 int clienteId
});




}
/// @nodoc
class _$AccionClienteCopyWithImpl<$Res>
    implements $AccionClienteCopyWith<$Res> {
  _$AccionClienteCopyWithImpl(this._self, this._then);

  final AccionCliente _self;
  final $Res Function(AccionCliente) _then;

/// Create a copy of AccionCocina
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? clienteId = null,}) {
  return _then(AccionCliente(
null == clienteId ? _self.clienteId : clienteId // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc
@JsonSerializable()

class AccionEscurridor implements AccionCocina {
  const AccionEscurridor(this.lugar, { String? $type}): $type = $type ?? 'escurridor';
  factory AccionEscurridor.fromJson(Map<String, dynamic> json) => _$AccionEscurridorFromJson(json);

 final  int lugar;

@JsonKey(name: 'runtimeType')
final String $type;


/// Create a copy of AccionCocina
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AccionEscurridorCopyWith<AccionEscurridor> get copyWith => _$AccionEscurridorCopyWithImpl<AccionEscurridor>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AccionEscurridorToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AccionEscurridor&&(identical(other.lugar, lugar) || other.lugar == lugar));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,lugar);
}

@override
String toString() {
    return 'AccionCocina.escurridor(lugar: $lugar)';
}


}

/// @nodoc
abstract mixin class $AccionEscurridorCopyWith<$Res> implements $AccionCocinaCopyWith<$Res> {
  factory $AccionEscurridorCopyWith(AccionEscurridor value, $Res Function(AccionEscurridor) _then) = _$AccionEscurridorCopyWithImpl;
@useResult
$Res call({
 int lugar
});




}
/// @nodoc
class _$AccionEscurridorCopyWithImpl<$Res>
    implements $AccionEscurridorCopyWith<$Res> {
  _$AccionEscurridorCopyWithImpl(this._self, this._then);

  final AccionEscurridor _self;
  final $Res Function(AccionEscurridor) _then;

/// Create a copy of AccionCocina
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? lugar = null,}) {
  return _then(AccionEscurridor(
null == lugar ? _self.lugar : lugar // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc
@JsonSerializable()

class AccionCharola implements AccionCocina {
  const AccionCharola(this.lugar, { String? $type}): $type = $type ?? 'charola';
  factory AccionCharola.fromJson(Map<String, dynamic> json) => _$AccionCharolaFromJson(json);

 final  int lugar;

@JsonKey(name: 'runtimeType')
final String $type;


/// Create a copy of AccionCocina
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AccionCharolaCopyWith<AccionCharola> get copyWith => _$AccionCharolaCopyWithImpl<AccionCharola>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AccionCharolaToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AccionCharola&&(identical(other.lugar, lugar) || other.lugar == lugar));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,lugar);
}

@override
String toString() {
    return 'AccionCocina.charola(lugar: $lugar)';
}


}

/// @nodoc
abstract mixin class $AccionCharolaCopyWith<$Res> implements $AccionCocinaCopyWith<$Res> {
  factory $AccionCharolaCopyWith(AccionCharola value, $Res Function(AccionCharola) _then) = _$AccionCharolaCopyWithImpl;
@useResult
$Res call({
 int lugar
});




}
/// @nodoc
class _$AccionCharolaCopyWithImpl<$Res>
    implements $AccionCharolaCopyWith<$Res> {
  _$AccionCharolaCopyWithImpl(this._self, this._then);

  final AccionCharola _self;
  final $Res Function(AccionCharola) _then;

/// Create a copy of AccionCocina
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? lugar = null,}) {
  return _then(AccionCharola(
null == lugar ? _self.lugar : lugar // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc
@JsonSerializable()

class AccionPinata implements AccionCocina {
  const AccionPinata({ String? $type}): $type = $type ?? 'pinata';
  factory AccionPinata.fromJson(Map<String, dynamic> json) => _$AccionPinataFromJson(json);



@JsonKey(name: 'runtimeType')
final String $type;



@override
Map<String, dynamic> toJson() {
  return _$AccionPinataToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AccionPinata);
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'AccionCocina.pinata()';
}


}





/// @nodoc
mixin _$Modificadores {

 int get lugaresPlancha;/// Multiplica la velocidad de cocción / llenado (1.15 = 15 % más rápido).
 double get velocidadPlancha; double get velocidadFreidora; double get velocidadBebidas; double get paciencia; double get propina;/// Qué pieza se ve en la cocina (1 a 3): comal, plancha de fonda o de
/// lujo; cazo, freidora de acero o doble; jarras, vitroleros o
/// despachador.
 int get piezaPlancha; int get piezaFreidora; int get piezaAguas;
/// Create a copy of Modificadores
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ModificadoresCopyWith<Modificadores> get copyWith => _$ModificadoresCopyWithImpl<Modificadores>(this as Modificadores, _$identity);

  /// Serializes this Modificadores to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as Modificadores;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Modificadores&&(identical(other.lugaresPlancha, _this.lugaresPlancha) || other.lugaresPlancha == _this.lugaresPlancha)&&(identical(other.velocidadPlancha, _this.velocidadPlancha) || other.velocidadPlancha == _this.velocidadPlancha)&&(identical(other.velocidadFreidora, _this.velocidadFreidora) || other.velocidadFreidora == _this.velocidadFreidora)&&(identical(other.velocidadBebidas, _this.velocidadBebidas) || other.velocidadBebidas == _this.velocidadBebidas)&&(identical(other.paciencia, _this.paciencia) || other.paciencia == _this.paciencia)&&(identical(other.propina, _this.propina) || other.propina == _this.propina)&&(identical(other.piezaPlancha, _this.piezaPlancha) || other.piezaPlancha == _this.piezaPlancha)&&(identical(other.piezaFreidora, _this.piezaFreidora) || other.piezaFreidora == _this.piezaFreidora)&&(identical(other.piezaAguas, _this.piezaAguas) || other.piezaAguas == _this.piezaAguas));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as Modificadores;
  return Object.hash(runtimeType,_this.lugaresPlancha,_this.velocidadPlancha,_this.velocidadFreidora,_this.velocidadBebidas,_this.paciencia,_this.propina,_this.piezaPlancha,_this.piezaFreidora,_this.piezaAguas);
}

@override
String toString() {
  final _this = this as Modificadores;
  return 'Modificadores(lugaresPlancha: ${_this.lugaresPlancha}, velocidadPlancha: ${_this.velocidadPlancha}, velocidadFreidora: ${_this.velocidadFreidora}, velocidadBebidas: ${_this.velocidadBebidas}, paciencia: ${_this.paciencia}, propina: ${_this.propina}, piezaPlancha: ${_this.piezaPlancha}, piezaFreidora: ${_this.piezaFreidora}, piezaAguas: ${_this.piezaAguas})';
}


}

/// @nodoc
abstract mixin class $ModificadoresCopyWith<$Res>  {
  factory $ModificadoresCopyWith(Modificadores value, $Res Function(Modificadores) _then) = _$ModificadoresCopyWithImpl;
@useResult
$Res call({
 int lugaresPlancha, double velocidadPlancha, double velocidadFreidora, double velocidadBebidas, double paciencia, double propina, int piezaPlancha, int piezaFreidora, int piezaAguas
});




}
/// @nodoc
class _$ModificadoresCopyWithImpl<$Res>
    implements $ModificadoresCopyWith<$Res> {
  _$ModificadoresCopyWithImpl(this._self, this._then);

  final Modificadores _self;
  final $Res Function(Modificadores) _then;

/// Create a copy of Modificadores
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? lugaresPlancha = null,Object? velocidadPlancha = null,Object? velocidadFreidora = null,Object? velocidadBebidas = null,Object? paciencia = null,Object? propina = null,Object? piezaPlancha = null,Object? piezaFreidora = null,Object? piezaAguas = null,}) {
  return _then(Modificadores(
lugaresPlancha: null == lugaresPlancha ? _self.lugaresPlancha : lugaresPlancha // ignore: cast_nullable_to_non_nullable
as int,velocidadPlancha: null == velocidadPlancha ? _self.velocidadPlancha : velocidadPlancha // ignore: cast_nullable_to_non_nullable
as double,velocidadFreidora: null == velocidadFreidora ? _self.velocidadFreidora : velocidadFreidora // ignore: cast_nullable_to_non_nullable
as double,velocidadBebidas: null == velocidadBebidas ? _self.velocidadBebidas : velocidadBebidas // ignore: cast_nullable_to_non_nullable
as double,paciencia: null == paciencia ? _self.paciencia : paciencia // ignore: cast_nullable_to_non_nullable
as double,propina: null == propina ? _self.propina : propina // ignore: cast_nullable_to_non_nullable
as double,piezaPlancha: null == piezaPlancha ? _self.piezaPlancha : piezaPlancha // ignore: cast_nullable_to_non_nullable
as int,piezaFreidora: null == piezaFreidora ? _self.piezaFreidora : piezaFreidora // ignore: cast_nullable_to_non_nullable
as int,piezaAguas: null == piezaAguas ? _self.piezaAguas : piezaAguas // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [Modificadores].
extension ModificadoresPatterns on Modificadores {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Modificadores value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Modificadores() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Modificadores value)  $default,){
final _that = this;
switch (_that) {
case _Modificadores():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Modificadores value)?  $default,){
final _that = this;
switch (_that) {
case _Modificadores() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int lugaresPlancha,  double velocidadPlancha,  double velocidadFreidora,  double velocidadBebidas,  double paciencia,  double propina,  int piezaPlancha,  int piezaFreidora,  int piezaAguas)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Modificadores() when $default != null:
return $default(_that.lugaresPlancha,_that.velocidadPlancha,_that.velocidadFreidora,_that.velocidadBebidas,_that.paciencia,_that.propina,_that.piezaPlancha,_that.piezaFreidora,_that.piezaAguas);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int lugaresPlancha,  double velocidadPlancha,  double velocidadFreidora,  double velocidadBebidas,  double paciencia,  double propina,  int piezaPlancha,  int piezaFreidora,  int piezaAguas)  $default,) {final _that = this;
switch (_that) {
case _Modificadores():
return $default(_that.lugaresPlancha,_that.velocidadPlancha,_that.velocidadFreidora,_that.velocidadBebidas,_that.paciencia,_that.propina,_that.piezaPlancha,_that.piezaFreidora,_that.piezaAguas);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int lugaresPlancha,  double velocidadPlancha,  double velocidadFreidora,  double velocidadBebidas,  double paciencia,  double propina,  int piezaPlancha,  int piezaFreidora,  int piezaAguas)?  $default,) {final _that = this;
switch (_that) {
case _Modificadores() when $default != null:
return $default(_that.lugaresPlancha,_that.velocidadPlancha,_that.velocidadFreidora,_that.velocidadBebidas,_that.paciencia,_that.propina,_that.piezaPlancha,_that.piezaFreidora,_that.piezaAguas);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Modificadores implements Modificadores {
  const _Modificadores({this.lugaresPlancha = 3, this.velocidadPlancha = 1.0, this.velocidadFreidora = 1.0, this.velocidadBebidas = 1.0, this.paciencia = 1.0, this.propina = 1.0, this.piezaPlancha = 1, this.piezaFreidora = 1, this.piezaAguas = 1});
  factory _Modificadores.fromJson(Map<String, dynamic> json) => _$ModificadoresFromJson(json);

@override@JsonKey() final  int lugaresPlancha;
/// Multiplica la velocidad de cocción / llenado (1.15 = 15 % más rápido).
@override@JsonKey() final  double velocidadPlancha;
@override@JsonKey() final  double velocidadFreidora;
@override@JsonKey() final  double velocidadBebidas;
@override@JsonKey() final  double paciencia;
@override@JsonKey() final  double propina;
/// Qué pieza se ve en la cocina (1 a 3): comal, plancha de fonda o de
/// lujo; cazo, freidora de acero o doble; jarras, vitroleros o
/// despachador.
@override@JsonKey() final  int piezaPlancha;
@override@JsonKey() final  int piezaFreidora;
@override@JsonKey() final  int piezaAguas;

/// Create a copy of Modificadores
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ModificadoresCopyWith<_Modificadores> get copyWith => __$ModificadoresCopyWithImpl<_Modificadores>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ModificadoresToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Modificadores&&(identical(other.lugaresPlancha, lugaresPlancha) || other.lugaresPlancha == lugaresPlancha)&&(identical(other.velocidadPlancha, velocidadPlancha) || other.velocidadPlancha == velocidadPlancha)&&(identical(other.velocidadFreidora, velocidadFreidora) || other.velocidadFreidora == velocidadFreidora)&&(identical(other.velocidadBebidas, velocidadBebidas) || other.velocidadBebidas == velocidadBebidas)&&(identical(other.paciencia, paciencia) || other.paciencia == paciencia)&&(identical(other.propina, propina) || other.propina == propina)&&(identical(other.piezaPlancha, piezaPlancha) || other.piezaPlancha == piezaPlancha)&&(identical(other.piezaFreidora, piezaFreidora) || other.piezaFreidora == piezaFreidora)&&(identical(other.piezaAguas, piezaAguas) || other.piezaAguas == piezaAguas));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,lugaresPlancha,velocidadPlancha,velocidadFreidora,velocidadBebidas,paciencia,propina,piezaPlancha,piezaFreidora,piezaAguas);
}

@override
String toString() {
    return 'Modificadores(lugaresPlancha: $lugaresPlancha, velocidadPlancha: $velocidadPlancha, velocidadFreidora: $velocidadFreidora, velocidadBebidas: $velocidadBebidas, paciencia: $paciencia, propina: $propina, piezaPlancha: $piezaPlancha, piezaFreidora: $piezaFreidora, piezaAguas: $piezaAguas)';
}


}

/// @nodoc
abstract mixin class _$ModificadoresCopyWith<$Res> implements $ModificadoresCopyWith<$Res> {
  factory _$ModificadoresCopyWith(_Modificadores value, $Res Function(_Modificadores) _then) = __$ModificadoresCopyWithImpl;
@override @useResult
$Res call({
 int lugaresPlancha, double velocidadPlancha, double velocidadFreidora, double velocidadBebidas, double paciencia, double propina, int piezaPlancha, int piezaFreidora, int piezaAguas
});




}
/// @nodoc
class __$ModificadoresCopyWithImpl<$Res>
    implements _$ModificadoresCopyWith<$Res> {
  __$ModificadoresCopyWithImpl(this._self, this._then);

  final _Modificadores _self;
  final $Res Function(_Modificadores) _then;

/// Create a copy of Modificadores
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? lugaresPlancha = null,Object? velocidadPlancha = null,Object? velocidadFreidora = null,Object? velocidadBebidas = null,Object? paciencia = null,Object? propina = null,Object? piezaPlancha = null,Object? piezaFreidora = null,Object? piezaAguas = null,}) {
  return _then(_Modificadores(
lugaresPlancha: null == lugaresPlancha ? _self.lugaresPlancha : lugaresPlancha // ignore: cast_nullable_to_non_nullable
as int,velocidadPlancha: null == velocidadPlancha ? _self.velocidadPlancha : velocidadPlancha // ignore: cast_nullable_to_non_nullable
as double,velocidadFreidora: null == velocidadFreidora ? _self.velocidadFreidora : velocidadFreidora // ignore: cast_nullable_to_non_nullable
as double,velocidadBebidas: null == velocidadBebidas ? _self.velocidadBebidas : velocidadBebidas // ignore: cast_nullable_to_non_nullable
as double,paciencia: null == paciencia ? _self.paciencia : paciencia // ignore: cast_nullable_to_non_nullable
as double,propina: null == propina ? _self.propina : propina // ignore: cast_nullable_to_non_nullable
as double,piezaPlancha: null == piezaPlancha ? _self.piezaPlancha : piezaPlancha // ignore: cast_nullable_to_non_nullable
as int,piezaFreidora: null == piezaFreidora ? _self.piezaFreidora : piezaFreidora // ignore: cast_nullable_to_non_nullable
as int,piezaAguas: null == piezaAguas ? _self.piezaAguas : piezaAguas // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

Ubicacion _$UbicacionFromJson(
  Map<String, dynamic> json
) {
        switch (json['runtimeType']) {
                  case 'fuente':
          return EnFuente.fromJson(
            json
          );
                case 'plancha':
          return EnPlancha.fromJson(
            json
          );
                case 'plato':
          return EnPlato.fromJson(
            json
          );
                case 'freidora':
          return EnFreidora.fromJson(
            json
          );
                case 'bebida':
          return EnBebida.fromJson(
            json
          );
                case 'escurridor':
          return EnEscurridor.fromJson(
            json
          );
                case 'charola':
          return EnCharola.fromJson(
            json
          );
                case 'cliente':
          return EnCliente.fromJson(
            json
          );
                case 'basura':
          return EnBasura.fromJson(
            json
          );
                case 'pinata':
          return EnPinata.fromJson(
            json
          );
                case 'cocina':
          return EnCocina.fromJson(
            json
          );
        
          default:
            throw CheckedFromJsonException(
  json,
  'runtimeType',
  'Ubicacion',
  'Invalid union type "${json['runtimeType']}"!'
);
        }
      
}

/// @nodoc
mixin _$Ubicacion {



  /// Serializes this Ubicacion to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is Ubicacion);
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'Ubicacion()';
}


}

/// @nodoc
class $UbicacionCopyWith<$Res>  {
$UbicacionCopyWith(Ubicacion _, $Res Function(Ubicacion) __);
}


/// Adds pattern-matching-related methods to [Ubicacion].
extension UbicacionPatterns on Ubicacion {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( EnFuente value)?  fuente,TResult Function( EnPlancha value)?  plancha,TResult Function( EnPlato value)?  plato,TResult Function( EnFreidora value)?  freidora,TResult Function( EnBebida value)?  bebida,TResult Function( EnEscurridor value)?  escurridor,TResult Function( EnCharola value)?  charola,TResult Function( EnCliente value)?  cliente,TResult Function( EnBasura value)?  basura,TResult Function( EnPinata value)?  pinata,TResult Function( EnCocina value)?  cocina,required TResult orElse(),}){
final _that = this;
switch (_that) {
case EnFuente() when fuente != null:
return fuente(_that);case EnPlancha() when plancha != null:
return plancha(_that);case EnPlato() when plato != null:
return plato(_that);case EnFreidora() when freidora != null:
return freidora(_that);case EnBebida() when bebida != null:
return bebida(_that);case EnEscurridor() when escurridor != null:
return escurridor(_that);case EnCharola() when charola != null:
return charola(_that);case EnCliente() when cliente != null:
return cliente(_that);case EnBasura() when basura != null:
return basura(_that);case EnPinata() when pinata != null:
return pinata(_that);case EnCocina() when cocina != null:
return cocina(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( EnFuente value)  fuente,required TResult Function( EnPlancha value)  plancha,required TResult Function( EnPlato value)  plato,required TResult Function( EnFreidora value)  freidora,required TResult Function( EnBebida value)  bebida,required TResult Function( EnEscurridor value)  escurridor,required TResult Function( EnCharola value)  charola,required TResult Function( EnCliente value)  cliente,required TResult Function( EnBasura value)  basura,required TResult Function( EnPinata value)  pinata,required TResult Function( EnCocina value)  cocina,}){
final _that = this;
switch (_that) {
case EnFuente():
return fuente(_that);case EnPlancha():
return plancha(_that);case EnPlato():
return plato(_that);case EnFreidora():
return freidora(_that);case EnBebida():
return bebida(_that);case EnEscurridor():
return escurridor(_that);case EnCharola():
return charola(_that);case EnCliente():
return cliente(_that);case EnBasura():
return basura(_that);case EnPinata():
return pinata(_that);case EnCocina():
return cocina(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( EnFuente value)?  fuente,TResult? Function( EnPlancha value)?  plancha,TResult? Function( EnPlato value)?  plato,TResult? Function( EnFreidora value)?  freidora,TResult? Function( EnBebida value)?  bebida,TResult? Function( EnEscurridor value)?  escurridor,TResult? Function( EnCharola value)?  charola,TResult? Function( EnCliente value)?  cliente,TResult? Function( EnBasura value)?  basura,TResult? Function( EnPinata value)?  pinata,TResult? Function( EnCocina value)?  cocina,}){
final _that = this;
switch (_that) {
case EnFuente() when fuente != null:
return fuente(_that);case EnPlancha() when plancha != null:
return plancha(_that);case EnPlato() when plato != null:
return plato(_that);case EnFreidora() when freidora != null:
return freidora(_that);case EnBebida() when bebida != null:
return bebida(_that);case EnEscurridor() when escurridor != null:
return escurridor(_that);case EnCharola() when charola != null:
return charola(_that);case EnCliente() when cliente != null:
return cliente(_that);case EnBasura() when basura != null:
return basura(_that);case EnPinata() when pinata != null:
return pinata(_that);case EnCocina() when cocina != null:
return cocina(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( Ingrediente ingrediente)?  fuente,TResult Function( int lugar)?  plancha,TResult Function( int plato)?  plato,TResult Function( int lugar)?  freidora,TResult Function( int lugar)?  bebida,TResult Function( int lugar)?  escurridor,TResult Function( int lugar)?  charola,TResult Function( int lugar)?  cliente,TResult Function()?  basura,TResult Function()?  pinata,TResult Function()?  cocina,required TResult orElse(),}) {final _that = this;
switch (_that) {
case EnFuente() when fuente != null:
return fuente(_that.ingrediente);case EnPlancha() when plancha != null:
return plancha(_that.lugar);case EnPlato() when plato != null:
return plato(_that.plato);case EnFreidora() when freidora != null:
return freidora(_that.lugar);case EnBebida() when bebida != null:
return bebida(_that.lugar);case EnEscurridor() when escurridor != null:
return escurridor(_that.lugar);case EnCharola() when charola != null:
return charola(_that.lugar);case EnCliente() when cliente != null:
return cliente(_that.lugar);case EnBasura() when basura != null:
return basura();case EnPinata() when pinata != null:
return pinata();case EnCocina() when cocina != null:
return cocina();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( Ingrediente ingrediente)  fuente,required TResult Function( int lugar)  plancha,required TResult Function( int plato)  plato,required TResult Function( int lugar)  freidora,required TResult Function( int lugar)  bebida,required TResult Function( int lugar)  escurridor,required TResult Function( int lugar)  charola,required TResult Function( int lugar)  cliente,required TResult Function()  basura,required TResult Function()  pinata,required TResult Function()  cocina,}) {final _that = this;
switch (_that) {
case EnFuente():
return fuente(_that.ingrediente);case EnPlancha():
return plancha(_that.lugar);case EnPlato():
return plato(_that.plato);case EnFreidora():
return freidora(_that.lugar);case EnBebida():
return bebida(_that.lugar);case EnEscurridor():
return escurridor(_that.lugar);case EnCharola():
return charola(_that.lugar);case EnCliente():
return cliente(_that.lugar);case EnBasura():
return basura();case EnPinata():
return pinata();case EnCocina():
return cocina();}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( Ingrediente ingrediente)?  fuente,TResult? Function( int lugar)?  plancha,TResult? Function( int plato)?  plato,TResult? Function( int lugar)?  freidora,TResult? Function( int lugar)?  bebida,TResult? Function( int lugar)?  escurridor,TResult? Function( int lugar)?  charola,TResult? Function( int lugar)?  cliente,TResult? Function()?  basura,TResult? Function()?  pinata,TResult? Function()?  cocina,}) {final _that = this;
switch (_that) {
case EnFuente() when fuente != null:
return fuente(_that.ingrediente);case EnPlancha() when plancha != null:
return plancha(_that.lugar);case EnPlato() when plato != null:
return plato(_that.plato);case EnFreidora() when freidora != null:
return freidora(_that.lugar);case EnBebida() when bebida != null:
return bebida(_that.lugar);case EnEscurridor() when escurridor != null:
return escurridor(_that.lugar);case EnCharola() when charola != null:
return charola(_that.lugar);case EnCliente() when cliente != null:
return cliente(_that.lugar);case EnBasura() when basura != null:
return basura();case EnPinata() when pinata != null:
return pinata();case EnCocina() when cocina != null:
return cocina();case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class EnFuente implements Ubicacion {
  const EnFuente(this.ingrediente, { String? $type}): $type = $type ?? 'fuente';
  factory EnFuente.fromJson(Map<String, dynamic> json) => _$EnFuenteFromJson(json);

 final  Ingrediente ingrediente;

@JsonKey(name: 'runtimeType')
final String $type;


/// Create a copy of Ubicacion
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EnFuenteCopyWith<EnFuente> get copyWith => _$EnFuenteCopyWithImpl<EnFuente>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$EnFuenteToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is EnFuente&&(identical(other.ingrediente, ingrediente) || other.ingrediente == ingrediente));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,ingrediente);
}

@override
String toString() {
    return 'Ubicacion.fuente(ingrediente: $ingrediente)';
}


}

/// @nodoc
abstract mixin class $EnFuenteCopyWith<$Res> implements $UbicacionCopyWith<$Res> {
  factory $EnFuenteCopyWith(EnFuente value, $Res Function(EnFuente) _then) = _$EnFuenteCopyWithImpl;
@useResult
$Res call({
 Ingrediente ingrediente
});




}
/// @nodoc
class _$EnFuenteCopyWithImpl<$Res>
    implements $EnFuenteCopyWith<$Res> {
  _$EnFuenteCopyWithImpl(this._self, this._then);

  final EnFuente _self;
  final $Res Function(EnFuente) _then;

/// Create a copy of Ubicacion
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? ingrediente = null,}) {
  return _then(EnFuente(
null == ingrediente ? _self.ingrediente : ingrediente // ignore: cast_nullable_to_non_nullable
as Ingrediente,
  ));
}


}

/// @nodoc
@JsonSerializable()

class EnPlancha implements Ubicacion {
  const EnPlancha(this.lugar, { String? $type}): $type = $type ?? 'plancha';
  factory EnPlancha.fromJson(Map<String, dynamic> json) => _$EnPlanchaFromJson(json);

 final  int lugar;

@JsonKey(name: 'runtimeType')
final String $type;


/// Create a copy of Ubicacion
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EnPlanchaCopyWith<EnPlancha> get copyWith => _$EnPlanchaCopyWithImpl<EnPlancha>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$EnPlanchaToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is EnPlancha&&(identical(other.lugar, lugar) || other.lugar == lugar));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,lugar);
}

@override
String toString() {
    return 'Ubicacion.plancha(lugar: $lugar)';
}


}

/// @nodoc
abstract mixin class $EnPlanchaCopyWith<$Res> implements $UbicacionCopyWith<$Res> {
  factory $EnPlanchaCopyWith(EnPlancha value, $Res Function(EnPlancha) _then) = _$EnPlanchaCopyWithImpl;
@useResult
$Res call({
 int lugar
});




}
/// @nodoc
class _$EnPlanchaCopyWithImpl<$Res>
    implements $EnPlanchaCopyWith<$Res> {
  _$EnPlanchaCopyWithImpl(this._self, this._then);

  final EnPlancha _self;
  final $Res Function(EnPlancha) _then;

/// Create a copy of Ubicacion
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? lugar = null,}) {
  return _then(EnPlancha(
null == lugar ? _self.lugar : lugar // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc
@JsonSerializable()

class EnPlato implements Ubicacion {
  const EnPlato(this.plato, { String? $type}): $type = $type ?? 'plato';
  factory EnPlato.fromJson(Map<String, dynamic> json) => _$EnPlatoFromJson(json);

 final  int plato;

@JsonKey(name: 'runtimeType')
final String $type;


/// Create a copy of Ubicacion
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EnPlatoCopyWith<EnPlato> get copyWith => _$EnPlatoCopyWithImpl<EnPlato>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$EnPlatoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is EnPlato&&(identical(other.plato, plato) || other.plato == plato));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,plato);
}

@override
String toString() {
    return 'Ubicacion.plato(plato: $plato)';
}


}

/// @nodoc
abstract mixin class $EnPlatoCopyWith<$Res> implements $UbicacionCopyWith<$Res> {
  factory $EnPlatoCopyWith(EnPlato value, $Res Function(EnPlato) _then) = _$EnPlatoCopyWithImpl;
@useResult
$Res call({
 int plato
});




}
/// @nodoc
class _$EnPlatoCopyWithImpl<$Res>
    implements $EnPlatoCopyWith<$Res> {
  _$EnPlatoCopyWithImpl(this._self, this._then);

  final EnPlato _self;
  final $Res Function(EnPlato) _then;

/// Create a copy of Ubicacion
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? plato = null,}) {
  return _then(EnPlato(
null == plato ? _self.plato : plato // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc
@JsonSerializable()

class EnFreidora implements Ubicacion {
  const EnFreidora(this.lugar, { String? $type}): $type = $type ?? 'freidora';
  factory EnFreidora.fromJson(Map<String, dynamic> json) => _$EnFreidoraFromJson(json);

 final  int lugar;

@JsonKey(name: 'runtimeType')
final String $type;


/// Create a copy of Ubicacion
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EnFreidoraCopyWith<EnFreidora> get copyWith => _$EnFreidoraCopyWithImpl<EnFreidora>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$EnFreidoraToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is EnFreidora&&(identical(other.lugar, lugar) || other.lugar == lugar));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,lugar);
}

@override
String toString() {
    return 'Ubicacion.freidora(lugar: $lugar)';
}


}

/// @nodoc
abstract mixin class $EnFreidoraCopyWith<$Res> implements $UbicacionCopyWith<$Res> {
  factory $EnFreidoraCopyWith(EnFreidora value, $Res Function(EnFreidora) _then) = _$EnFreidoraCopyWithImpl;
@useResult
$Res call({
 int lugar
});




}
/// @nodoc
class _$EnFreidoraCopyWithImpl<$Res>
    implements $EnFreidoraCopyWith<$Res> {
  _$EnFreidoraCopyWithImpl(this._self, this._then);

  final EnFreidora _self;
  final $Res Function(EnFreidora) _then;

/// Create a copy of Ubicacion
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? lugar = null,}) {
  return _then(EnFreidora(
null == lugar ? _self.lugar : lugar // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc
@JsonSerializable()

class EnBebida implements Ubicacion {
  const EnBebida(this.lugar, { String? $type}): $type = $type ?? 'bebida';
  factory EnBebida.fromJson(Map<String, dynamic> json) => _$EnBebidaFromJson(json);

 final  int lugar;

@JsonKey(name: 'runtimeType')
final String $type;


/// Create a copy of Ubicacion
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EnBebidaCopyWith<EnBebida> get copyWith => _$EnBebidaCopyWithImpl<EnBebida>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$EnBebidaToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is EnBebida&&(identical(other.lugar, lugar) || other.lugar == lugar));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,lugar);
}

@override
String toString() {
    return 'Ubicacion.bebida(lugar: $lugar)';
}


}

/// @nodoc
abstract mixin class $EnBebidaCopyWith<$Res> implements $UbicacionCopyWith<$Res> {
  factory $EnBebidaCopyWith(EnBebida value, $Res Function(EnBebida) _then) = _$EnBebidaCopyWithImpl;
@useResult
$Res call({
 int lugar
});




}
/// @nodoc
class _$EnBebidaCopyWithImpl<$Res>
    implements $EnBebidaCopyWith<$Res> {
  _$EnBebidaCopyWithImpl(this._self, this._then);

  final EnBebida _self;
  final $Res Function(EnBebida) _then;

/// Create a copy of Ubicacion
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? lugar = null,}) {
  return _then(EnBebida(
null == lugar ? _self.lugar : lugar // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc
@JsonSerializable()

class EnEscurridor implements Ubicacion {
  const EnEscurridor(this.lugar, { String? $type}): $type = $type ?? 'escurridor';
  factory EnEscurridor.fromJson(Map<String, dynamic> json) => _$EnEscurridorFromJson(json);

 final  int lugar;

@JsonKey(name: 'runtimeType')
final String $type;


/// Create a copy of Ubicacion
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EnEscurridorCopyWith<EnEscurridor> get copyWith => _$EnEscurridorCopyWithImpl<EnEscurridor>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$EnEscurridorToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is EnEscurridor&&(identical(other.lugar, lugar) || other.lugar == lugar));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,lugar);
}

@override
String toString() {
    return 'Ubicacion.escurridor(lugar: $lugar)';
}


}

/// @nodoc
abstract mixin class $EnEscurridorCopyWith<$Res> implements $UbicacionCopyWith<$Res> {
  factory $EnEscurridorCopyWith(EnEscurridor value, $Res Function(EnEscurridor) _then) = _$EnEscurridorCopyWithImpl;
@useResult
$Res call({
 int lugar
});




}
/// @nodoc
class _$EnEscurridorCopyWithImpl<$Res>
    implements $EnEscurridorCopyWith<$Res> {
  _$EnEscurridorCopyWithImpl(this._self, this._then);

  final EnEscurridor _self;
  final $Res Function(EnEscurridor) _then;

/// Create a copy of Ubicacion
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? lugar = null,}) {
  return _then(EnEscurridor(
null == lugar ? _self.lugar : lugar // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc
@JsonSerializable()

class EnCharola implements Ubicacion {
  const EnCharola(this.lugar, { String? $type}): $type = $type ?? 'charola';
  factory EnCharola.fromJson(Map<String, dynamic> json) => _$EnCharolaFromJson(json);

 final  int lugar;

@JsonKey(name: 'runtimeType')
final String $type;


/// Create a copy of Ubicacion
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EnCharolaCopyWith<EnCharola> get copyWith => _$EnCharolaCopyWithImpl<EnCharola>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$EnCharolaToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is EnCharola&&(identical(other.lugar, lugar) || other.lugar == lugar));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,lugar);
}

@override
String toString() {
    return 'Ubicacion.charola(lugar: $lugar)';
}


}

/// @nodoc
abstract mixin class $EnCharolaCopyWith<$Res> implements $UbicacionCopyWith<$Res> {
  factory $EnCharolaCopyWith(EnCharola value, $Res Function(EnCharola) _then) = _$EnCharolaCopyWithImpl;
@useResult
$Res call({
 int lugar
});




}
/// @nodoc
class _$EnCharolaCopyWithImpl<$Res>
    implements $EnCharolaCopyWith<$Res> {
  _$EnCharolaCopyWithImpl(this._self, this._then);

  final EnCharola _self;
  final $Res Function(EnCharola) _then;

/// Create a copy of Ubicacion
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? lugar = null,}) {
  return _then(EnCharola(
null == lugar ? _self.lugar : lugar // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc
@JsonSerializable()

class EnCliente implements Ubicacion {
  const EnCliente(this.lugar, { String? $type}): $type = $type ?? 'cliente';
  factory EnCliente.fromJson(Map<String, dynamic> json) => _$EnClienteFromJson(json);

 final  int lugar;

@JsonKey(name: 'runtimeType')
final String $type;


/// Create a copy of Ubicacion
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EnClienteCopyWith<EnCliente> get copyWith => _$EnClienteCopyWithImpl<EnCliente>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$EnClienteToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is EnCliente&&(identical(other.lugar, lugar) || other.lugar == lugar));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,lugar);
}

@override
String toString() {
    return 'Ubicacion.cliente(lugar: $lugar)';
}


}

/// @nodoc
abstract mixin class $EnClienteCopyWith<$Res> implements $UbicacionCopyWith<$Res> {
  factory $EnClienteCopyWith(EnCliente value, $Res Function(EnCliente) _then) = _$EnClienteCopyWithImpl;
@useResult
$Res call({
 int lugar
});




}
/// @nodoc
class _$EnClienteCopyWithImpl<$Res>
    implements $EnClienteCopyWith<$Res> {
  _$EnClienteCopyWithImpl(this._self, this._then);

  final EnCliente _self;
  final $Res Function(EnCliente) _then;

/// Create a copy of Ubicacion
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? lugar = null,}) {
  return _then(EnCliente(
null == lugar ? _self.lugar : lugar // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc
@JsonSerializable()

class EnBasura implements Ubicacion {
  const EnBasura({ String? $type}): $type = $type ?? 'basura';
  factory EnBasura.fromJson(Map<String, dynamic> json) => _$EnBasuraFromJson(json);



@JsonKey(name: 'runtimeType')
final String $type;



@override
Map<String, dynamic> toJson() {
  return _$EnBasuraToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is EnBasura);
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'Ubicacion.basura()';
}


}




/// @nodoc
@JsonSerializable()

class EnPinata implements Ubicacion {
  const EnPinata({ String? $type}): $type = $type ?? 'pinata';
  factory EnPinata.fromJson(Map<String, dynamic> json) => _$EnPinataFromJson(json);



@JsonKey(name: 'runtimeType')
final String $type;



@override
Map<String, dynamic> toJson() {
  return _$EnPinataToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is EnPinata);
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'Ubicacion.pinata()';
}


}




/// @nodoc
@JsonSerializable()

class EnCocina implements Ubicacion {
  const EnCocina({ String? $type}): $type = $type ?? 'cocina';
  factory EnCocina.fromJson(Map<String, dynamic> json) => _$EnCocinaFromJson(json);



@JsonKey(name: 'runtimeType')
final String $type;



@override
Map<String, dynamic> toJson() {
  return _$EnCocinaToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is EnCocina);
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'Ubicacion.cocina()';
}


}





/// @nodoc
mixin _$EventoPartida {

 int get id; TipoEvento get tipo;/// Dónde ocurrió (en un movimiento, de dónde salió).
 Ubicacion get donde;/// Movimiento: a dónde llegó.
 Ubicacion? get hacia;/// Movimiento: qué se movió ([punto] = qué tan cocido), o la hamburguesa
/// entera en [pila] (de arriba hacia abajo).
 Ingrediente? get cosa; double? get punto; List<Ingrediente> get pila; int get valor; double get edad;
/// Create a copy of EventoPartida
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EventoPartidaCopyWith<EventoPartida> get copyWith => _$EventoPartidaCopyWithImpl<EventoPartida>(this as EventoPartida, _$identity);

  /// Serializes this EventoPartida to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as EventoPartida;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EventoPartida&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.tipo, _this.tipo) || other.tipo == _this.tipo)&&(identical(other.donde, _this.donde) || other.donde == _this.donde)&&(identical(other.hacia, _this.hacia) || other.hacia == _this.hacia)&&(identical(other.cosa, _this.cosa) || other.cosa == _this.cosa)&&(identical(other.punto, _this.punto) || other.punto == _this.punto)&&const DeepCollectionEquality().equals(other.pila, _this.pila)&&(identical(other.valor, _this.valor) || other.valor == _this.valor)&&(identical(other.edad, _this.edad) || other.edad == _this.edad));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as EventoPartida;
  return Object.hash(runtimeType,_this.id,_this.tipo,_this.donde,_this.hacia,_this.cosa,_this.punto,const DeepCollectionEquality().hash(_this.pila),_this.valor,_this.edad);
}

@override
String toString() {
  final _this = this as EventoPartida;
  return 'EventoPartida(id: ${_this.id}, tipo: ${_this.tipo}, donde: ${_this.donde}, hacia: ${_this.hacia}, cosa: ${_this.cosa}, punto: ${_this.punto}, pila: ${_this.pila}, valor: ${_this.valor}, edad: ${_this.edad})';
}


}

/// @nodoc
abstract mixin class $EventoPartidaCopyWith<$Res>  {
  factory $EventoPartidaCopyWith(EventoPartida value, $Res Function(EventoPartida) _then) = _$EventoPartidaCopyWithImpl;
@useResult
$Res call({
 int id, TipoEvento tipo, Ubicacion donde, Ubicacion? hacia, Ingrediente? cosa, double? punto, List<Ingrediente> pila, int valor, double edad
});


$UbicacionCopyWith<$Res> get donde;$UbicacionCopyWith<$Res>? get hacia;

}
/// @nodoc
class _$EventoPartidaCopyWithImpl<$Res>
    implements $EventoPartidaCopyWith<$Res> {
  _$EventoPartidaCopyWithImpl(this._self, this._then);

  final EventoPartida _self;
  final $Res Function(EventoPartida) _then;

/// Create a copy of EventoPartida
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? tipo = null,Object? donde = null,Object? hacia = freezed,Object? cosa = freezed,Object? punto = freezed,Object? pila = null,Object? valor = null,Object? edad = null,}) {
  return _then(EventoPartida(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,tipo: null == tipo ? _self.tipo : tipo // ignore: cast_nullable_to_non_nullable
as TipoEvento,donde: null == donde ? _self.donde : donde // ignore: cast_nullable_to_non_nullable
as Ubicacion,hacia: freezed == hacia ? _self.hacia : hacia // ignore: cast_nullable_to_non_nullable
as Ubicacion?,cosa: freezed == cosa ? _self.cosa : cosa // ignore: cast_nullable_to_non_nullable
as Ingrediente?,punto: freezed == punto ? _self.punto : punto // ignore: cast_nullable_to_non_nullable
as double?,pila: null == pila ? _self.pila : pila // ignore: cast_nullable_to_non_nullable
as List<Ingrediente>,valor: null == valor ? _self.valor : valor // ignore: cast_nullable_to_non_nullable
as int,edad: null == edad ? _self.edad : edad // ignore: cast_nullable_to_non_nullable
as double,
  ));
}
/// Create a copy of EventoPartida
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$UbicacionCopyWith<$Res> get donde {
  
  return $UbicacionCopyWith<$Res>(_self.donde, (value) {
    return _then(_self.copyWith(donde: value));
  });
}/// Create a copy of EventoPartida
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$UbicacionCopyWith<$Res>? get hacia {
    if (_self.hacia == null) {
    return null;
  }

  return $UbicacionCopyWith<$Res>(_self.hacia!, (value) {
    return _then(_self.copyWith(hacia: value));
  });
}
}


/// Adds pattern-matching-related methods to [EventoPartida].
extension EventoPartidaPatterns on EventoPartida {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _EventoPartida value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _EventoPartida() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _EventoPartida value)  $default,){
final _that = this;
switch (_that) {
case _EventoPartida():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _EventoPartida value)?  $default,){
final _that = this;
switch (_that) {
case _EventoPartida() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  TipoEvento tipo,  Ubicacion donde,  Ubicacion? hacia,  Ingrediente? cosa,  double? punto,  List<Ingrediente> pila,  int valor,  double edad)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _EventoPartida() when $default != null:
return $default(_that.id,_that.tipo,_that.donde,_that.hacia,_that.cosa,_that.punto,_that.pila,_that.valor,_that.edad);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  TipoEvento tipo,  Ubicacion donde,  Ubicacion? hacia,  Ingrediente? cosa,  double? punto,  List<Ingrediente> pila,  int valor,  double edad)  $default,) {final _that = this;
switch (_that) {
case _EventoPartida():
return $default(_that.id,_that.tipo,_that.donde,_that.hacia,_that.cosa,_that.punto,_that.pila,_that.valor,_that.edad);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  TipoEvento tipo,  Ubicacion donde,  Ubicacion? hacia,  Ingrediente? cosa,  double? punto,  List<Ingrediente> pila,  int valor,  double edad)?  $default,) {final _that = this;
switch (_that) {
case _EventoPartida() when $default != null:
return $default(_that.id,_that.tipo,_that.donde,_that.hacia,_that.cosa,_that.punto,_that.pila,_that.valor,_that.edad);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _EventoPartida implements EventoPartida {
  const _EventoPartida({required this.id, required this.tipo, required this.donde, this.hacia, this.cosa, this.punto,  List<Ingrediente> pila = const <Ingrediente>[], this.valor = 0, this.edad = 0.0}): _pila = pila;
  factory _EventoPartida.fromJson(Map<String, dynamic> json) => _$EventoPartidaFromJson(json);

@override final  int id;
@override final  TipoEvento tipo;
/// Dónde ocurrió (en un movimiento, de dónde salió).
@override final  Ubicacion donde;
/// Movimiento: a dónde llegó.
@override final  Ubicacion? hacia;
/// Movimiento: qué se movió ([punto] = qué tan cocido), o la hamburguesa
/// entera en [pila] (de arriba hacia abajo).
@override final  Ingrediente? cosa;
@override final  double? punto;
 final  List<Ingrediente> _pila;
@override@JsonKey() List<Ingrediente> get pila {
  if (_pila is EqualUnmodifiableListView) return _pila;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_pila);
}

@override@JsonKey() final  int valor;
@override@JsonKey() final  double edad;

/// Create a copy of EventoPartida
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$EventoPartidaCopyWith<_EventoPartida> get copyWith => __$EventoPartidaCopyWithImpl<_EventoPartida>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$EventoPartidaToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _EventoPartida&&(identical(other.id, id) || other.id == id)&&(identical(other.tipo, tipo) || other.tipo == tipo)&&(identical(other.donde, donde) || other.donde == donde)&&(identical(other.hacia, hacia) || other.hacia == hacia)&&(identical(other.cosa, cosa) || other.cosa == cosa)&&(identical(other.punto, punto) || other.punto == punto)&&const DeepCollectionEquality().equals(other.pila, _pila)&&(identical(other.valor, valor) || other.valor == valor)&&(identical(other.edad, edad) || other.edad == edad));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,tipo,donde,hacia,cosa,punto,const DeepCollectionEquality().hash(_pila),valor,edad);
}

@override
String toString() {
    return 'EventoPartida(id: $id, tipo: $tipo, donde: $donde, hacia: $hacia, cosa: $cosa, punto: $punto, pila: $pila, valor: $valor, edad: $edad)';
}


}

/// @nodoc
abstract mixin class _$EventoPartidaCopyWith<$Res> implements $EventoPartidaCopyWith<$Res> {
  factory _$EventoPartidaCopyWith(_EventoPartida value, $Res Function(_EventoPartida) _then) = __$EventoPartidaCopyWithImpl;
@override @useResult
$Res call({
 int id, TipoEvento tipo, Ubicacion donde, Ubicacion? hacia, Ingrediente? cosa, double? punto, List<Ingrediente> pila, int valor, double edad
});


@override $UbicacionCopyWith<$Res> get donde;@override $UbicacionCopyWith<$Res>? get hacia;

}
/// @nodoc
class __$EventoPartidaCopyWithImpl<$Res>
    implements _$EventoPartidaCopyWith<$Res> {
  __$EventoPartidaCopyWithImpl(this._self, this._then);

  final _EventoPartida _self;
  final $Res Function(_EventoPartida) _then;

/// Create a copy of EventoPartida
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? tipo = null,Object? donde = null,Object? hacia = freezed,Object? cosa = freezed,Object? punto = freezed,Object? pila = null,Object? valor = null,Object? edad = null,}) {
  return _then(_EventoPartida(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,tipo: null == tipo ? _self.tipo : tipo // ignore: cast_nullable_to_non_nullable
as TipoEvento,donde: null == donde ? _self.donde : donde // ignore: cast_nullable_to_non_nullable
as Ubicacion,hacia: freezed == hacia ? _self.hacia : hacia // ignore: cast_nullable_to_non_nullable
as Ubicacion?,cosa: freezed == cosa ? _self.cosa : cosa // ignore: cast_nullable_to_non_nullable
as Ingrediente?,punto: freezed == punto ? _self.punto : punto // ignore: cast_nullable_to_non_nullable
as double?,pila: null == pila ? _self._pila : pila // ignore: cast_nullable_to_non_nullable
as List<Ingrediente>,valor: null == valor ? _self.valor : valor // ignore: cast_nullable_to_non_nullable
as int,edad: null == edad ? _self.edad : edad // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

/// Create a copy of EventoPartida
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$UbicacionCopyWith<$Res> get donde {
  
  return $UbicacionCopyWith<$Res>(_self.donde, (value) {
    return _then(_self.copyWith(donde: value));
  });
}/// Create a copy of EventoPartida
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$UbicacionCopyWith<$Res>? get hacia {
    if (_self.hacia == null) {
    return null;
  }

  return $UbicacionCopyWith<$Res>(_self.hacia!, (value) {
    return _then(_self.copyWith(hacia: value));
  });
}
}

// dart format on
