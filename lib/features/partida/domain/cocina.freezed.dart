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
 List<Coccion?> get freidora;/// Un despachador por bebida del nivel (vaso llenándose o lleno).
 List<Coccion?> get bebidas;/// Los platos de armado del mostrador.
 List<Plato> get platos; int? get platoSeleccionado;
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
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Cocina&&const DeepCollectionEquality().equals(other.plancha, _this.plancha)&&const DeepCollectionEquality().equals(other.freidora, _this.freidora)&&const DeepCollectionEquality().equals(other.bebidas, _this.bebidas)&&const DeepCollectionEquality().equals(other.platos, _this.platos)&&(identical(other.platoSeleccionado, _this.platoSeleccionado) || other.platoSeleccionado == _this.platoSeleccionado));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as Cocina;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.plancha),const DeepCollectionEquality().hash(_this.freidora),const DeepCollectionEquality().hash(_this.bebidas),const DeepCollectionEquality().hash(_this.platos),_this.platoSeleccionado);
}

@override
String toString() {
  final _this = this as Cocina;
  return 'Cocina(plancha: ${_this.plancha}, freidora: ${_this.freidora}, bebidas: ${_this.bebidas}, platos: ${_this.platos}, platoSeleccionado: ${_this.platoSeleccionado})';
}


}

/// @nodoc
abstract mixin class $CocinaCopyWith<$Res>  {
  factory $CocinaCopyWith(Cocina value, $Res Function(Cocina) _then) = _$CocinaCopyWithImpl;
@useResult
$Res call({
 List<Coccion?> plancha, List<Coccion?> freidora, List<Coccion?> bebidas, List<Plato> platos, int? platoSeleccionado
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
@pragma('vm:prefer-inline') @override $Res call({Object? plancha = null,Object? freidora = null,Object? bebidas = null,Object? platos = null,Object? platoSeleccionado = freezed,}) {
  return _then(Cocina(
plancha: null == plancha ? _self.plancha : plancha // ignore: cast_nullable_to_non_nullable
as List<Coccion?>,freidora: null == freidora ? _self.freidora : freidora // ignore: cast_nullable_to_non_nullable
as List<Coccion?>,bebidas: null == bebidas ? _self.bebidas : bebidas // ignore: cast_nullable_to_non_nullable
as List<Coccion?>,platos: null == platos ? _self.platos : platos // ignore: cast_nullable_to_non_nullable
as List<Plato>,platoSeleccionado: freezed == platoSeleccionado ? _self.platoSeleccionado : platoSeleccionado // ignore: cast_nullable_to_non_nullable
as int?,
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<Coccion?> plancha,  List<Coccion?> freidora,  List<Coccion?> bebidas,  List<Plato> platos,  int? platoSeleccionado)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Cocina() when $default != null:
return $default(_that.plancha,_that.freidora,_that.bebidas,_that.platos,_that.platoSeleccionado);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<Coccion?> plancha,  List<Coccion?> freidora,  List<Coccion?> bebidas,  List<Plato> platos,  int? platoSeleccionado)  $default,) {final _that = this;
switch (_that) {
case _Cocina():
return $default(_that.plancha,_that.freidora,_that.bebidas,_that.platos,_that.platoSeleccionado);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<Coccion?> plancha,  List<Coccion?> freidora,  List<Coccion?> bebidas,  List<Plato> platos,  int? platoSeleccionado)?  $default,) {final _that = this;
switch (_that) {
case _Cocina() when $default != null:
return $default(_that.plancha,_that.freidora,_that.bebidas,_that.platos,_that.platoSeleccionado);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Cocina implements Cocina {
  const _Cocina({required  List<Coccion?> plancha, required  List<Coccion?> freidora, required  List<Coccion?> bebidas, required  List<Plato> platos, this.platoSeleccionado}): _plancha = plancha,_freidora = freidora,_bebidas = bebidas,_platos = platos;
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

/// Un despachador por bebida del nivel (vaso llenándose o lleno).
 final  List<Coccion?> _bebidas;
/// Un despachador por bebida del nivel (vaso llenándose o lleno).
@override List<Coccion?> get bebidas {
  if (_bebidas is EqualUnmodifiableListView) return _bebidas;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_bebidas);
}

/// Los platos de armado del mostrador.
 final  List<Plato> _platos;
/// Los platos de armado del mostrador.
@override List<Plato> get platos {
  if (_platos is EqualUnmodifiableListView) return _platos;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_platos);
}

@override final  int? platoSeleccionado;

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
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Cocina&&const DeepCollectionEquality().equals(other.plancha, _plancha)&&const DeepCollectionEquality().equals(other.freidora, _freidora)&&const DeepCollectionEquality().equals(other.bebidas, _bebidas)&&const DeepCollectionEquality().equals(other.platos, _platos)&&(identical(other.platoSeleccionado, platoSeleccionado) || other.platoSeleccionado == platoSeleccionado));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_plancha),const DeepCollectionEquality().hash(_freidora),const DeepCollectionEquality().hash(_bebidas),const DeepCollectionEquality().hash(_platos),platoSeleccionado);
}

@override
String toString() {
    return 'Cocina(plancha: $plancha, freidora: $freidora, bebidas: $bebidas, platos: $platos, platoSeleccionado: $platoSeleccionado)';
}


}

/// @nodoc
abstract mixin class _$CocinaCopyWith<$Res> implements $CocinaCopyWith<$Res> {
  factory _$CocinaCopyWith(_Cocina value, $Res Function(_Cocina) _then) = __$CocinaCopyWithImpl;
@override @useResult
$Res call({
 List<Coccion?> plancha, List<Coccion?> freidora, List<Coccion?> bebidas, List<Plato> platos, int? platoSeleccionado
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
@override @pragma('vm:prefer-inline') $Res call({Object? plancha = null,Object? freidora = null,Object? bebidas = null,Object? platos = null,Object? platoSeleccionado = freezed,}) {
  return _then(_Cocina(
plancha: null == plancha ? _self._plancha : plancha // ignore: cast_nullable_to_non_nullable
as List<Coccion?>,freidora: null == freidora ? _self._freidora : freidora // ignore: cast_nullable_to_non_nullable
as List<Coccion?>,bebidas: null == bebidas ? _self._bebidas : bebidas // ignore: cast_nullable_to_non_nullable
as List<Coccion?>,platos: null == platos ? _self._platos : platos // ignore: cast_nullable_to_non_nullable
as List<Plato>,platoSeleccionado: freezed == platoSeleccionado ? _self.platoSeleccionado : platoSeleccionado // ignore: cast_nullable_to_non_nullable
as int?,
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
                case 'entregar':
          return AccionEntregar.fromJson(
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( AccionPlancha value)?  plancha,TResult Function( AccionFreidora value)?  freidora,TResult Function( AccionBebida value)?  bebida,TResult Function( AccionIngrediente value)?  ingrediente,TResult Function( AccionBasura value)?  basura,TResult Function( AccionEntregar value)?  entregar,required TResult orElse(),}){
final _that = this;
switch (_that) {
case AccionPlancha() when plancha != null:
return plancha(_that);case AccionFreidora() when freidora != null:
return freidora(_that);case AccionBebida() when bebida != null:
return bebida(_that);case AccionIngrediente() when ingrediente != null:
return ingrediente(_that);case AccionBasura() when basura != null:
return basura(_that);case AccionEntregar() when entregar != null:
return entregar(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( AccionPlancha value)  plancha,required TResult Function( AccionFreidora value)  freidora,required TResult Function( AccionBebida value)  bebida,required TResult Function( AccionIngrediente value)  ingrediente,required TResult Function( AccionBasura value)  basura,required TResult Function( AccionEntregar value)  entregar,}){
final _that = this;
switch (_that) {
case AccionPlancha():
return plancha(_that);case AccionFreidora():
return freidora(_that);case AccionBebida():
return bebida(_that);case AccionIngrediente():
return ingrediente(_that);case AccionBasura():
return basura(_that);case AccionEntregar():
return entregar(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( AccionPlancha value)?  plancha,TResult? Function( AccionFreidora value)?  freidora,TResult? Function( AccionBebida value)?  bebida,TResult? Function( AccionIngrediente value)?  ingrediente,TResult? Function( AccionBasura value)?  basura,TResult? Function( AccionEntregar value)?  entregar,}){
final _that = this;
switch (_that) {
case AccionPlancha() when plancha != null:
return plancha(_that);case AccionFreidora() when freidora != null:
return freidora(_that);case AccionBebida() when bebida != null:
return bebida(_that);case AccionIngrediente() when ingrediente != null:
return ingrediente(_that);case AccionBasura() when basura != null:
return basura(_that);case AccionEntregar() when entregar != null:
return entregar(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( int lugar)?  plancha,TResult Function( int lugar)?  freidora,TResult Function( int lugar)?  bebida,TResult Function( Ingrediente ingrediente)?  ingrediente,TResult Function()?  basura,TResult Function( int plato,  int clienteId)?  entregar,required TResult orElse(),}) {final _that = this;
switch (_that) {
case AccionPlancha() when plancha != null:
return plancha(_that.lugar);case AccionFreidora() when freidora != null:
return freidora(_that.lugar);case AccionBebida() when bebida != null:
return bebida(_that.lugar);case AccionIngrediente() when ingrediente != null:
return ingrediente(_that.ingrediente);case AccionBasura() when basura != null:
return basura();case AccionEntregar() when entregar != null:
return entregar(_that.plato,_that.clienteId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( int lugar)  plancha,required TResult Function( int lugar)  freidora,required TResult Function( int lugar)  bebida,required TResult Function( Ingrediente ingrediente)  ingrediente,required TResult Function()  basura,required TResult Function( int plato,  int clienteId)  entregar,}) {final _that = this;
switch (_that) {
case AccionPlancha():
return plancha(_that.lugar);case AccionFreidora():
return freidora(_that.lugar);case AccionBebida():
return bebida(_that.lugar);case AccionIngrediente():
return ingrediente(_that.ingrediente);case AccionBasura():
return basura();case AccionEntregar():
return entregar(_that.plato,_that.clienteId);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( int lugar)?  plancha,TResult? Function( int lugar)?  freidora,TResult? Function( int lugar)?  bebida,TResult? Function( Ingrediente ingrediente)?  ingrediente,TResult? Function()?  basura,TResult? Function( int plato,  int clienteId)?  entregar,}) {final _that = this;
switch (_that) {
case AccionPlancha() when plancha != null:
return plancha(_that.lugar);case AccionFreidora() when freidora != null:
return freidora(_that.lugar);case AccionBebida() when bebida != null:
return bebida(_that.lugar);case AccionIngrediente() when ingrediente != null:
return ingrediente(_that.ingrediente);case AccionBasura() when basura != null:
return basura();case AccionEntregar() when entregar != null:
return entregar(_that.plato,_that.clienteId);case _:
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

class AccionEntregar implements AccionCocina {
  const AccionEntregar({required this.plato, required this.clienteId,  String? $type}): $type = $type ?? 'entregar';
  factory AccionEntregar.fromJson(Map<String, dynamic> json) => _$AccionEntregarFromJson(json);

 final  int plato;
 final  int clienteId;

@JsonKey(name: 'runtimeType')
final String $type;


/// Create a copy of AccionCocina
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AccionEntregarCopyWith<AccionEntregar> get copyWith => _$AccionEntregarCopyWithImpl<AccionEntregar>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AccionEntregarToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AccionEntregar&&(identical(other.plato, plato) || other.plato == plato)&&(identical(other.clienteId, clienteId) || other.clienteId == clienteId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,plato,clienteId);
}

@override
String toString() {
    return 'AccionCocina.entregar(plato: $plato, clienteId: $clienteId)';
}


}

/// @nodoc
abstract mixin class $AccionEntregarCopyWith<$Res> implements $AccionCocinaCopyWith<$Res> {
  factory $AccionEntregarCopyWith(AccionEntregar value, $Res Function(AccionEntregar) _then) = _$AccionEntregarCopyWithImpl;
@useResult
$Res call({
 int plato, int clienteId
});




}
/// @nodoc
class _$AccionEntregarCopyWithImpl<$Res>
    implements $AccionEntregarCopyWith<$Res> {
  _$AccionEntregarCopyWithImpl(this._self, this._then);

  final AccionEntregar _self;
  final $Res Function(AccionEntregar) _then;

/// Create a copy of AccionCocina
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? plato = null,Object? clienteId = null,}) {
  return _then(AccionEntregar(
plato: null == plato ? _self.plato : plato // ignore: cast_nullable_to_non_nullable
as int,clienteId: null == clienteId ? _self.clienteId : clienteId // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$Chef {

 double get x; List<AccionCocina> get cola;
/// Create a copy of Chef
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ChefCopyWith<Chef> get copyWith => _$ChefCopyWithImpl<Chef>(this as Chef, _$identity);

  /// Serializes this Chef to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as Chef;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Chef&&(identical(other.x, _this.x) || other.x == _this.x)&&const DeepCollectionEquality().equals(other.cola, _this.cola));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as Chef;
  return Object.hash(runtimeType,_this.x,const DeepCollectionEquality().hash(_this.cola));
}

@override
String toString() {
  final _this = this as Chef;
  return 'Chef(x: ${_this.x}, cola: ${_this.cola})';
}


}

/// @nodoc
abstract mixin class $ChefCopyWith<$Res>  {
  factory $ChefCopyWith(Chef value, $Res Function(Chef) _then) = _$ChefCopyWithImpl;
@useResult
$Res call({
 double x, List<AccionCocina> cola
});




}
/// @nodoc
class _$ChefCopyWithImpl<$Res>
    implements $ChefCopyWith<$Res> {
  _$ChefCopyWithImpl(this._self, this._then);

  final Chef _self;
  final $Res Function(Chef) _then;

/// Create a copy of Chef
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? x = null,Object? cola = null,}) {
  return _then(Chef(
x: null == x ? _self.x : x // ignore: cast_nullable_to_non_nullable
as double,cola: null == cola ? _self.cola : cola // ignore: cast_nullable_to_non_nullable
as List<AccionCocina>,
  ));
}

}


/// Adds pattern-matching-related methods to [Chef].
extension ChefPatterns on Chef {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Chef value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Chef() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Chef value)  $default,){
final _that = this;
switch (_that) {
case _Chef():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Chef value)?  $default,){
final _that = this;
switch (_that) {
case _Chef() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( double x,  List<AccionCocina> cola)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Chef() when $default != null:
return $default(_that.x,_that.cola);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( double x,  List<AccionCocina> cola)  $default,) {final _that = this;
switch (_that) {
case _Chef():
return $default(_that.x,_that.cola);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( double x,  List<AccionCocina> cola)?  $default,) {final _that = this;
switch (_that) {
case _Chef() when $default != null:
return $default(_that.x,_that.cola);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Chef implements Chef {
  const _Chef({this.x = .5,  List<AccionCocina> cola = const <AccionCocina>[]}): _cola = cola;
  factory _Chef.fromJson(Map<String, dynamic> json) => _$ChefFromJson(json);

@override@JsonKey() final  double x;
 final  List<AccionCocina> _cola;
@override@JsonKey() List<AccionCocina> get cola {
  if (_cola is EqualUnmodifiableListView) return _cola;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_cola);
}


/// Create a copy of Chef
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ChefCopyWith<_Chef> get copyWith => __$ChefCopyWithImpl<_Chef>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ChefToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Chef&&(identical(other.x, x) || other.x == x)&&const DeepCollectionEquality().equals(other.cola, _cola));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,x,const DeepCollectionEquality().hash(_cola));
}

@override
String toString() {
    return 'Chef(x: $x, cola: $cola)';
}


}

/// @nodoc
abstract mixin class _$ChefCopyWith<$Res> implements $ChefCopyWith<$Res> {
  factory _$ChefCopyWith(_Chef value, $Res Function(_Chef) _then) = __$ChefCopyWithImpl;
@override @useResult
$Res call({
 double x, List<AccionCocina> cola
});




}
/// @nodoc
class __$ChefCopyWithImpl<$Res>
    implements _$ChefCopyWith<$Res> {
  __$ChefCopyWithImpl(this._self, this._then);

  final _Chef _self;
  final $Res Function(_Chef) _then;

/// Create a copy of Chef
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? x = null,Object? cola = null,}) {
  return _then(_Chef(
x: null == x ? _self.x : x // ignore: cast_nullable_to_non_nullable
as double,cola: null == cola ? _self._cola : cola // ignore: cast_nullable_to_non_nullable
as List<AccionCocina>,
  ));
}


}


/// @nodoc
mixin _$Modificadores {

 int get lugaresPlancha;/// Multiplica la velocidad de cocción / llenado (1.15 = 15 % más rápido).
 double get velocidadPlancha; double get velocidadFreidora; double get velocidadBebidas; double get paciencia; double get propina;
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
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Modificadores&&(identical(other.lugaresPlancha, _this.lugaresPlancha) || other.lugaresPlancha == _this.lugaresPlancha)&&(identical(other.velocidadPlancha, _this.velocidadPlancha) || other.velocidadPlancha == _this.velocidadPlancha)&&(identical(other.velocidadFreidora, _this.velocidadFreidora) || other.velocidadFreidora == _this.velocidadFreidora)&&(identical(other.velocidadBebidas, _this.velocidadBebidas) || other.velocidadBebidas == _this.velocidadBebidas)&&(identical(other.paciencia, _this.paciencia) || other.paciencia == _this.paciencia)&&(identical(other.propina, _this.propina) || other.propina == _this.propina));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as Modificadores;
  return Object.hash(runtimeType,_this.lugaresPlancha,_this.velocidadPlancha,_this.velocidadFreidora,_this.velocidadBebidas,_this.paciencia,_this.propina);
}

@override
String toString() {
  final _this = this as Modificadores;
  return 'Modificadores(lugaresPlancha: ${_this.lugaresPlancha}, velocidadPlancha: ${_this.velocidadPlancha}, velocidadFreidora: ${_this.velocidadFreidora}, velocidadBebidas: ${_this.velocidadBebidas}, paciencia: ${_this.paciencia}, propina: ${_this.propina})';
}


}

/// @nodoc
abstract mixin class $ModificadoresCopyWith<$Res>  {
  factory $ModificadoresCopyWith(Modificadores value, $Res Function(Modificadores) _then) = _$ModificadoresCopyWithImpl;
@useResult
$Res call({
 int lugaresPlancha, double velocidadPlancha, double velocidadFreidora, double velocidadBebidas, double paciencia, double propina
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
@pragma('vm:prefer-inline') @override $Res call({Object? lugaresPlancha = null,Object? velocidadPlancha = null,Object? velocidadFreidora = null,Object? velocidadBebidas = null,Object? paciencia = null,Object? propina = null,}) {
  return _then(Modificadores(
lugaresPlancha: null == lugaresPlancha ? _self.lugaresPlancha : lugaresPlancha // ignore: cast_nullable_to_non_nullable
as int,velocidadPlancha: null == velocidadPlancha ? _self.velocidadPlancha : velocidadPlancha // ignore: cast_nullable_to_non_nullable
as double,velocidadFreidora: null == velocidadFreidora ? _self.velocidadFreidora : velocidadFreidora // ignore: cast_nullable_to_non_nullable
as double,velocidadBebidas: null == velocidadBebidas ? _self.velocidadBebidas : velocidadBebidas // ignore: cast_nullable_to_non_nullable
as double,paciencia: null == paciencia ? _self.paciencia : paciencia // ignore: cast_nullable_to_non_nullable
as double,propina: null == propina ? _self.propina : propina // ignore: cast_nullable_to_non_nullable
as double,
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int lugaresPlancha,  double velocidadPlancha,  double velocidadFreidora,  double velocidadBebidas,  double paciencia,  double propina)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Modificadores() when $default != null:
return $default(_that.lugaresPlancha,_that.velocidadPlancha,_that.velocidadFreidora,_that.velocidadBebidas,_that.paciencia,_that.propina);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int lugaresPlancha,  double velocidadPlancha,  double velocidadFreidora,  double velocidadBebidas,  double paciencia,  double propina)  $default,) {final _that = this;
switch (_that) {
case _Modificadores():
return $default(_that.lugaresPlancha,_that.velocidadPlancha,_that.velocidadFreidora,_that.velocidadBebidas,_that.paciencia,_that.propina);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int lugaresPlancha,  double velocidadPlancha,  double velocidadFreidora,  double velocidadBebidas,  double paciencia,  double propina)?  $default,) {final _that = this;
switch (_that) {
case _Modificadores() when $default != null:
return $default(_that.lugaresPlancha,_that.velocidadPlancha,_that.velocidadFreidora,_that.velocidadBebidas,_that.paciencia,_that.propina);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Modificadores implements Modificadores {
  const _Modificadores({this.lugaresPlancha = 3, this.velocidadPlancha = 1.0, this.velocidadFreidora = 1.0, this.velocidadBebidas = 1.0, this.paciencia = 1.0, this.propina = 1.0});
  factory _Modificadores.fromJson(Map<String, dynamic> json) => _$ModificadoresFromJson(json);

@override@JsonKey() final  int lugaresPlancha;
/// Multiplica la velocidad de cocción / llenado (1.15 = 15 % más rápido).
@override@JsonKey() final  double velocidadPlancha;
@override@JsonKey() final  double velocidadFreidora;
@override@JsonKey() final  double velocidadBebidas;
@override@JsonKey() final  double paciencia;
@override@JsonKey() final  double propina;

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
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Modificadores&&(identical(other.lugaresPlancha, lugaresPlancha) || other.lugaresPlancha == lugaresPlancha)&&(identical(other.velocidadPlancha, velocidadPlancha) || other.velocidadPlancha == velocidadPlancha)&&(identical(other.velocidadFreidora, velocidadFreidora) || other.velocidadFreidora == velocidadFreidora)&&(identical(other.velocidadBebidas, velocidadBebidas) || other.velocidadBebidas == velocidadBebidas)&&(identical(other.paciencia, paciencia) || other.paciencia == paciencia)&&(identical(other.propina, propina) || other.propina == propina));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,lugaresPlancha,velocidadPlancha,velocidadFreidora,velocidadBebidas,paciencia,propina);
}

@override
String toString() {
    return 'Modificadores(lugaresPlancha: $lugaresPlancha, velocidadPlancha: $velocidadPlancha, velocidadFreidora: $velocidadFreidora, velocidadBebidas: $velocidadBebidas, paciencia: $paciencia, propina: $propina)';
}


}

/// @nodoc
abstract mixin class _$ModificadoresCopyWith<$Res> implements $ModificadoresCopyWith<$Res> {
  factory _$ModificadoresCopyWith(_Modificadores value, $Res Function(_Modificadores) _then) = __$ModificadoresCopyWithImpl;
@override @useResult
$Res call({
 int lugaresPlancha, double velocidadPlancha, double velocidadFreidora, double velocidadBebidas, double paciencia, double propina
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
@override @pragma('vm:prefer-inline') $Res call({Object? lugaresPlancha = null,Object? velocidadPlancha = null,Object? velocidadFreidora = null,Object? velocidadBebidas = null,Object? paciencia = null,Object? propina = null,}) {
  return _then(_Modificadores(
lugaresPlancha: null == lugaresPlancha ? _self.lugaresPlancha : lugaresPlancha // ignore: cast_nullable_to_non_nullable
as int,velocidadPlancha: null == velocidadPlancha ? _self.velocidadPlancha : velocidadPlancha // ignore: cast_nullable_to_non_nullable
as double,velocidadFreidora: null == velocidadFreidora ? _self.velocidadFreidora : velocidadFreidora // ignore: cast_nullable_to_non_nullable
as double,velocidadBebidas: null == velocidadBebidas ? _self.velocidadBebidas : velocidadBebidas // ignore: cast_nullable_to_non_nullable
as double,paciencia: null == paciencia ? _self.paciencia : paciencia // ignore: cast_nullable_to_non_nullable
as double,propina: null == propina ? _self.propina : propina // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}


/// @nodoc
mixin _$EventoPartida {

 int get id; TipoEvento get tipo;/// Dónde ocurrió, en la misma escala que `DisposicionCocina`.
 double get x;/// `true` = sobre la fila de clientes; `false` = en la cocina.
 bool get enClientes; int get valor; double get edad;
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
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EventoPartida&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.tipo, _this.tipo) || other.tipo == _this.tipo)&&(identical(other.x, _this.x) || other.x == _this.x)&&(identical(other.enClientes, _this.enClientes) || other.enClientes == _this.enClientes)&&(identical(other.valor, _this.valor) || other.valor == _this.valor)&&(identical(other.edad, _this.edad) || other.edad == _this.edad));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as EventoPartida;
  return Object.hash(runtimeType,_this.id,_this.tipo,_this.x,_this.enClientes,_this.valor,_this.edad);
}

@override
String toString() {
  final _this = this as EventoPartida;
  return 'EventoPartida(id: ${_this.id}, tipo: ${_this.tipo}, x: ${_this.x}, enClientes: ${_this.enClientes}, valor: ${_this.valor}, edad: ${_this.edad})';
}


}

/// @nodoc
abstract mixin class $EventoPartidaCopyWith<$Res>  {
  factory $EventoPartidaCopyWith(EventoPartida value, $Res Function(EventoPartida) _then) = _$EventoPartidaCopyWithImpl;
@useResult
$Res call({
 int id, TipoEvento tipo, double x, bool enClientes, int valor, double edad
});




}
/// @nodoc
class _$EventoPartidaCopyWithImpl<$Res>
    implements $EventoPartidaCopyWith<$Res> {
  _$EventoPartidaCopyWithImpl(this._self, this._then);

  final EventoPartida _self;
  final $Res Function(EventoPartida) _then;

/// Create a copy of EventoPartida
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? tipo = null,Object? x = null,Object? enClientes = null,Object? valor = null,Object? edad = null,}) {
  return _then(EventoPartida(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,tipo: null == tipo ? _self.tipo : tipo // ignore: cast_nullable_to_non_nullable
as TipoEvento,x: null == x ? _self.x : x // ignore: cast_nullable_to_non_nullable
as double,enClientes: null == enClientes ? _self.enClientes : enClientes // ignore: cast_nullable_to_non_nullable
as bool,valor: null == valor ? _self.valor : valor // ignore: cast_nullable_to_non_nullable
as int,edad: null == edad ? _self.edad : edad // ignore: cast_nullable_to_non_nullable
as double,
  ));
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  TipoEvento tipo,  double x,  bool enClientes,  int valor,  double edad)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _EventoPartida() when $default != null:
return $default(_that.id,_that.tipo,_that.x,_that.enClientes,_that.valor,_that.edad);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  TipoEvento tipo,  double x,  bool enClientes,  int valor,  double edad)  $default,) {final _that = this;
switch (_that) {
case _EventoPartida():
return $default(_that.id,_that.tipo,_that.x,_that.enClientes,_that.valor,_that.edad);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  TipoEvento tipo,  double x,  bool enClientes,  int valor,  double edad)?  $default,) {final _that = this;
switch (_that) {
case _EventoPartida() when $default != null:
return $default(_that.id,_that.tipo,_that.x,_that.enClientes,_that.valor,_that.edad);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _EventoPartida implements EventoPartida {
  const _EventoPartida({required this.id, required this.tipo, required this.x, this.enClientes = false, this.valor = 0, this.edad = 0.0});
  factory _EventoPartida.fromJson(Map<String, dynamic> json) => _$EventoPartidaFromJson(json);

@override final  int id;
@override final  TipoEvento tipo;
/// Dónde ocurrió, en la misma escala que `DisposicionCocina`.
@override final  double x;
/// `true` = sobre la fila de clientes; `false` = en la cocina.
@override@JsonKey() final  bool enClientes;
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
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _EventoPartida&&(identical(other.id, id) || other.id == id)&&(identical(other.tipo, tipo) || other.tipo == tipo)&&(identical(other.x, x) || other.x == x)&&(identical(other.enClientes, enClientes) || other.enClientes == enClientes)&&(identical(other.valor, valor) || other.valor == valor)&&(identical(other.edad, edad) || other.edad == edad));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,tipo,x,enClientes,valor,edad);
}

@override
String toString() {
    return 'EventoPartida(id: $id, tipo: $tipo, x: $x, enClientes: $enClientes, valor: $valor, edad: $edad)';
}


}

/// @nodoc
abstract mixin class _$EventoPartidaCopyWith<$Res> implements $EventoPartidaCopyWith<$Res> {
  factory _$EventoPartidaCopyWith(_EventoPartida value, $Res Function(_EventoPartida) _then) = __$EventoPartidaCopyWithImpl;
@override @useResult
$Res call({
 int id, TipoEvento tipo, double x, bool enClientes, int valor, double edad
});




}
/// @nodoc
class __$EventoPartidaCopyWithImpl<$Res>
    implements _$EventoPartidaCopyWith<$Res> {
  __$EventoPartidaCopyWithImpl(this._self, this._then);

  final _EventoPartida _self;
  final $Res Function(_EventoPartida) _then;

/// Create a copy of EventoPartida
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? tipo = null,Object? x = null,Object? enClientes = null,Object? valor = null,Object? edad = null,}) {
  return _then(_EventoPartida(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,tipo: null == tipo ? _self.tipo : tipo // ignore: cast_nullable_to_non_nullable
as TipoEvento,x: null == x ? _self.x : x // ignore: cast_nullable_to_non_nullable
as double,enClientes: null == enClientes ? _self.enClientes : enClientes // ignore: cast_nullable_to_non_nullable
as bool,valor: null == valor ? _self.valor : valor // ignore: cast_nullable_to_non_nullable
as int,edad: null == edad ? _self.edad : edad // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}

// dart format on
