// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'perfil_publico.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$PerfilPublico {

 String get uid; String get nombre; int get nivel; AparienciaChef get chef; AparienciaTruck get truck;/// Menús que tiene (hamburguesas, hotDogs, tacos).
 List<String> get menus;/// Código para que lo agreguen (p. ej. `MAX-4821`).
 String get codigo;
/// Create a copy of PerfilPublico
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PerfilPublicoCopyWith<PerfilPublico> get copyWith => _$PerfilPublicoCopyWithImpl<PerfilPublico>(this as PerfilPublico, _$identity);

  /// Serializes this PerfilPublico to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as PerfilPublico;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PerfilPublico&&(identical(other.uid, _this.uid) || other.uid == _this.uid)&&(identical(other.nombre, _this.nombre) || other.nombre == _this.nombre)&&(identical(other.nivel, _this.nivel) || other.nivel == _this.nivel)&&(identical(other.chef, _this.chef) || other.chef == _this.chef)&&(identical(other.truck, _this.truck) || other.truck == _this.truck)&&const DeepCollectionEquality().equals(other.menus, _this.menus)&&(identical(other.codigo, _this.codigo) || other.codigo == _this.codigo));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as PerfilPublico;
  return Object.hash(runtimeType,_this.uid,_this.nombre,_this.nivel,_this.chef,_this.truck,const DeepCollectionEquality().hash(_this.menus),_this.codigo);
}

@override
String toString() {
  final _this = this as PerfilPublico;
  return 'PerfilPublico(uid: ${_this.uid}, nombre: ${_this.nombre}, nivel: ${_this.nivel}, chef: ${_this.chef}, truck: ${_this.truck}, menus: ${_this.menus}, codigo: ${_this.codigo})';
}


}

/// @nodoc
abstract mixin class $PerfilPublicoCopyWith<$Res>  {
  factory $PerfilPublicoCopyWith(PerfilPublico value, $Res Function(PerfilPublico) _then) = _$PerfilPublicoCopyWithImpl;
@useResult
$Res call({
 String uid, String nombre, int nivel, AparienciaChef chef, AparienciaTruck truck, List<String> menus, String codigo
});


$AparienciaChefCopyWith<$Res> get chef;$AparienciaTruckCopyWith<$Res> get truck;

}
/// @nodoc
class _$PerfilPublicoCopyWithImpl<$Res>
    implements $PerfilPublicoCopyWith<$Res> {
  _$PerfilPublicoCopyWithImpl(this._self, this._then);

  final PerfilPublico _self;
  final $Res Function(PerfilPublico) _then;

/// Create a copy of PerfilPublico
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? uid = null,Object? nombre = null,Object? nivel = null,Object? chef = null,Object? truck = null,Object? menus = null,Object? codigo = null,}) {
  return _then(PerfilPublico(
uid: null == uid ? _self.uid : uid // ignore: cast_nullable_to_non_nullable
as String,nombre: null == nombre ? _self.nombre : nombre // ignore: cast_nullable_to_non_nullable
as String,nivel: null == nivel ? _self.nivel : nivel // ignore: cast_nullable_to_non_nullable
as int,chef: null == chef ? _self.chef : chef // ignore: cast_nullable_to_non_nullable
as AparienciaChef,truck: null == truck ? _self.truck : truck // ignore: cast_nullable_to_non_nullable
as AparienciaTruck,menus: null == menus ? _self.menus : menus // ignore: cast_nullable_to_non_nullable
as List<String>,codigo: null == codigo ? _self.codigo : codigo // ignore: cast_nullable_to_non_nullable
as String,
  ));
}
/// Create a copy of PerfilPublico
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AparienciaChefCopyWith<$Res> get chef {
  
  return $AparienciaChefCopyWith<$Res>(_self.chef, (value) {
    return _then(_self.copyWith(chef: value));
  });
}/// Create a copy of PerfilPublico
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AparienciaTruckCopyWith<$Res> get truck {
  
  return $AparienciaTruckCopyWith<$Res>(_self.truck, (value) {
    return _then(_self.copyWith(truck: value));
  });
}
}


/// Adds pattern-matching-related methods to [PerfilPublico].
extension PerfilPublicoPatterns on PerfilPublico {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PerfilPublico value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PerfilPublico() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PerfilPublico value)  $default,){
final _that = this;
switch (_that) {
case _PerfilPublico():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PerfilPublico value)?  $default,){
final _that = this;
switch (_that) {
case _PerfilPublico() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String uid,  String nombre,  int nivel,  AparienciaChef chef,  AparienciaTruck truck,  List<String> menus,  String codigo)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PerfilPublico() when $default != null:
return $default(_that.uid,_that.nombre,_that.nivel,_that.chef,_that.truck,_that.menus,_that.codigo);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String uid,  String nombre,  int nivel,  AparienciaChef chef,  AparienciaTruck truck,  List<String> menus,  String codigo)  $default,) {final _that = this;
switch (_that) {
case _PerfilPublico():
return $default(_that.uid,_that.nombre,_that.nivel,_that.chef,_that.truck,_that.menus,_that.codigo);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String uid,  String nombre,  int nivel,  AparienciaChef chef,  AparienciaTruck truck,  List<String> menus,  String codigo)?  $default,) {final _that = this;
switch (_that) {
case _PerfilPublico() when $default != null:
return $default(_that.uid,_that.nombre,_that.nivel,_that.chef,_that.truck,_that.menus,_that.codigo);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PerfilPublico implements PerfilPublico {
  const _PerfilPublico({required this.uid, this.nombre = 'Max', this.nivel = 1, this.chef = const AparienciaChef(), this.truck = const AparienciaTruck(),  List<String> menus = const <String>['hamburguesas'], this.codigo = ''}): _menus = menus;
  factory _PerfilPublico.fromJson(Map<String, dynamic> json) => _$PerfilPublicoFromJson(json);

@override final  String uid;
@override@JsonKey() final  String nombre;
@override@JsonKey() final  int nivel;
@override@JsonKey() final  AparienciaChef chef;
@override@JsonKey() final  AparienciaTruck truck;
/// Menús que tiene (hamburguesas, hotDogs, tacos).
 final  List<String> _menus;
/// Menús que tiene (hamburguesas, hotDogs, tacos).
@override@JsonKey() List<String> get menus {
  if (_menus is EqualUnmodifiableListView) return _menus;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_menus);
}

/// Código para que lo agreguen (p. ej. `MAX-4821`).
@override@JsonKey() final  String codigo;

/// Create a copy of PerfilPublico
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PerfilPublicoCopyWith<_PerfilPublico> get copyWith => __$PerfilPublicoCopyWithImpl<_PerfilPublico>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PerfilPublicoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PerfilPublico&&(identical(other.uid, uid) || other.uid == uid)&&(identical(other.nombre, nombre) || other.nombre == nombre)&&(identical(other.nivel, nivel) || other.nivel == nivel)&&(identical(other.chef, chef) || other.chef == chef)&&(identical(other.truck, truck) || other.truck == truck)&&const DeepCollectionEquality().equals(other.menus, _menus)&&(identical(other.codigo, codigo) || other.codigo == codigo));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,uid,nombre,nivel,chef,truck,const DeepCollectionEquality().hash(_menus),codigo);
}

@override
String toString() {
    return 'PerfilPublico(uid: $uid, nombre: $nombre, nivel: $nivel, chef: $chef, truck: $truck, menus: $menus, codigo: $codigo)';
}


}

/// @nodoc
abstract mixin class _$PerfilPublicoCopyWith<$Res> implements $PerfilPublicoCopyWith<$Res> {
  factory _$PerfilPublicoCopyWith(_PerfilPublico value, $Res Function(_PerfilPublico) _then) = __$PerfilPublicoCopyWithImpl;
@override @useResult
$Res call({
 String uid, String nombre, int nivel, AparienciaChef chef, AparienciaTruck truck, List<String> menus, String codigo
});


@override $AparienciaChefCopyWith<$Res> get chef;@override $AparienciaTruckCopyWith<$Res> get truck;

}
/// @nodoc
class __$PerfilPublicoCopyWithImpl<$Res>
    implements _$PerfilPublicoCopyWith<$Res> {
  __$PerfilPublicoCopyWithImpl(this._self, this._then);

  final _PerfilPublico _self;
  final $Res Function(_PerfilPublico) _then;

/// Create a copy of PerfilPublico
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? uid = null,Object? nombre = null,Object? nivel = null,Object? chef = null,Object? truck = null,Object? menus = null,Object? codigo = null,}) {
  return _then(_PerfilPublico(
uid: null == uid ? _self.uid : uid // ignore: cast_nullable_to_non_nullable
as String,nombre: null == nombre ? _self.nombre : nombre // ignore: cast_nullable_to_non_nullable
as String,nivel: null == nivel ? _self.nivel : nivel // ignore: cast_nullable_to_non_nullable
as int,chef: null == chef ? _self.chef : chef // ignore: cast_nullable_to_non_nullable
as AparienciaChef,truck: null == truck ? _self.truck : truck // ignore: cast_nullable_to_non_nullable
as AparienciaTruck,menus: null == menus ? _self._menus : menus // ignore: cast_nullable_to_non_nullable
as List<String>,codigo: null == codigo ? _self.codigo : codigo // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

/// Create a copy of PerfilPublico
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AparienciaChefCopyWith<$Res> get chef {
  
  return $AparienciaChefCopyWith<$Res>(_self.chef, (value) {
    return _then(_self.copyWith(chef: value));
  });
}/// Create a copy of PerfilPublico
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AparienciaTruckCopyWith<$Res> get truck {
  
  return $AparienciaTruckCopyWith<$Res>(_self.truck, (value) {
    return _then(_self.copyWith(truck: value));
  });
}
}


/// @nodoc
mixin _$Amistad {

/// Los dos uids, en orden.
 List<String> get uids;/// Quién mandó la solicitud.
 String get de; bool get aceptada;
/// Create a copy of Amistad
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AmistadCopyWith<Amistad> get copyWith => _$AmistadCopyWithImpl<Amistad>(this as Amistad, _$identity);

  /// Serializes this Amistad to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as Amistad;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Amistad&&const DeepCollectionEquality().equals(other.uids, _this.uids)&&(identical(other.de, _this.de) || other.de == _this.de)&&(identical(other.aceptada, _this.aceptada) || other.aceptada == _this.aceptada));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as Amistad;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.uids),_this.de,_this.aceptada);
}

@override
String toString() {
  final _this = this as Amistad;
  return 'Amistad(uids: ${_this.uids}, de: ${_this.de}, aceptada: ${_this.aceptada})';
}


}

/// @nodoc
abstract mixin class $AmistadCopyWith<$Res>  {
  factory $AmistadCopyWith(Amistad value, $Res Function(Amistad) _then) = _$AmistadCopyWithImpl;
@useResult
$Res call({
 List<String> uids, String de, bool aceptada
});




}
/// @nodoc
class _$AmistadCopyWithImpl<$Res>
    implements $AmistadCopyWith<$Res> {
  _$AmistadCopyWithImpl(this._self, this._then);

  final Amistad _self;
  final $Res Function(Amistad) _then;

/// Create a copy of Amistad
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? uids = null,Object? de = null,Object? aceptada = null,}) {
  return _then(Amistad(
uids: null == uids ? _self.uids : uids // ignore: cast_nullable_to_non_nullable
as List<String>,de: null == de ? _self.de : de // ignore: cast_nullable_to_non_nullable
as String,aceptada: null == aceptada ? _self.aceptada : aceptada // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [Amistad].
extension AmistadPatterns on Amistad {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Amistad value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Amistad() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Amistad value)  $default,){
final _that = this;
switch (_that) {
case _Amistad():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Amistad value)?  $default,){
final _that = this;
switch (_that) {
case _Amistad() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<String> uids,  String de,  bool aceptada)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Amistad() when $default != null:
return $default(_that.uids,_that.de,_that.aceptada);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<String> uids,  String de,  bool aceptada)  $default,) {final _that = this;
switch (_that) {
case _Amistad():
return $default(_that.uids,_that.de,_that.aceptada);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<String> uids,  String de,  bool aceptada)?  $default,) {final _that = this;
switch (_that) {
case _Amistad() when $default != null:
return $default(_that.uids,_that.de,_that.aceptada);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Amistad extends Amistad {
  const _Amistad({required  List<String> uids, required this.de, this.aceptada = false}): _uids = uids,super._();
  factory _Amistad.fromJson(Map<String, dynamic> json) => _$AmistadFromJson(json);

/// Los dos uids, en orden.
 final  List<String> _uids;
/// Los dos uids, en orden.
@override List<String> get uids {
  if (_uids is EqualUnmodifiableListView) return _uids;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_uids);
}

/// Quién mandó la solicitud.
@override final  String de;
@override@JsonKey() final  bool aceptada;

/// Create a copy of Amistad
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AmistadCopyWith<_Amistad> get copyWith => __$AmistadCopyWithImpl<_Amistad>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AmistadToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Amistad&&const DeepCollectionEquality().equals(other.uids, _uids)&&(identical(other.de, de) || other.de == de)&&(identical(other.aceptada, aceptada) || other.aceptada == aceptada));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_uids),de,aceptada);
}

@override
String toString() {
    return 'Amistad(uids: $uids, de: $de, aceptada: $aceptada)';
}


}

/// @nodoc
abstract mixin class _$AmistadCopyWith<$Res> implements $AmistadCopyWith<$Res> {
  factory _$AmistadCopyWith(_Amistad value, $Res Function(_Amistad) _then) = __$AmistadCopyWithImpl;
@override @useResult
$Res call({
 List<String> uids, String de, bool aceptada
});




}
/// @nodoc
class __$AmistadCopyWithImpl<$Res>
    implements _$AmistadCopyWith<$Res> {
  __$AmistadCopyWithImpl(this._self, this._then);

  final _Amistad _self;
  final $Res Function(_Amistad) _then;

/// Create a copy of Amistad
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? uids = null,Object? de = null,Object? aceptada = null,}) {
  return _then(_Amistad(
uids: null == uids ? _self._uids : uids // ignore: cast_nullable_to_non_nullable
as List<String>,de: null == de ? _self.de : de // ignore: cast_nullable_to_non_nullable
as String,aceptada: null == aceptada ? _self.aceptada : aceptada // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}


/// @nodoc
mixin _$Presencia {

 bool get enLinea;/// Nivel que está jugando (`null` = en los menús).
 String? get jugando;/// Última vez que se le vio (milisegundos).
 int get ultimaVez;
/// Create a copy of Presencia
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PresenciaCopyWith<Presencia> get copyWith => _$PresenciaCopyWithImpl<Presencia>(this as Presencia, _$identity);

  /// Serializes this Presencia to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as Presencia;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Presencia&&(identical(other.enLinea, _this.enLinea) || other.enLinea == _this.enLinea)&&(identical(other.jugando, _this.jugando) || other.jugando == _this.jugando)&&(identical(other.ultimaVez, _this.ultimaVez) || other.ultimaVez == _this.ultimaVez));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as Presencia;
  return Object.hash(runtimeType,_this.enLinea,_this.jugando,_this.ultimaVez);
}

@override
String toString() {
  final _this = this as Presencia;
  return 'Presencia(enLinea: ${_this.enLinea}, jugando: ${_this.jugando}, ultimaVez: ${_this.ultimaVez})';
}


}

/// @nodoc
abstract mixin class $PresenciaCopyWith<$Res>  {
  factory $PresenciaCopyWith(Presencia value, $Res Function(Presencia) _then) = _$PresenciaCopyWithImpl;
@useResult
$Res call({
 bool enLinea, String? jugando, int ultimaVez
});




}
/// @nodoc
class _$PresenciaCopyWithImpl<$Res>
    implements $PresenciaCopyWith<$Res> {
  _$PresenciaCopyWithImpl(this._self, this._then);

  final Presencia _self;
  final $Res Function(Presencia) _then;

/// Create a copy of Presencia
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? enLinea = null,Object? jugando = freezed,Object? ultimaVez = null,}) {
  return _then(Presencia(
enLinea: null == enLinea ? _self.enLinea : enLinea // ignore: cast_nullable_to_non_nullable
as bool,jugando: freezed == jugando ? _self.jugando : jugando // ignore: cast_nullable_to_non_nullable
as String?,ultimaVez: null == ultimaVez ? _self.ultimaVez : ultimaVez // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [Presencia].
extension PresenciaPatterns on Presencia {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Presencia value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Presencia() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Presencia value)  $default,){
final _that = this;
switch (_that) {
case _Presencia():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Presencia value)?  $default,){
final _that = this;
switch (_that) {
case _Presencia() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool enLinea,  String? jugando,  int ultimaVez)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Presencia() when $default != null:
return $default(_that.enLinea,_that.jugando,_that.ultimaVez);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool enLinea,  String? jugando,  int ultimaVez)  $default,) {final _that = this;
switch (_that) {
case _Presencia():
return $default(_that.enLinea,_that.jugando,_that.ultimaVez);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool enLinea,  String? jugando,  int ultimaVez)?  $default,) {final _that = this;
switch (_that) {
case _Presencia() when $default != null:
return $default(_that.enLinea,_that.jugando,_that.ultimaVez);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Presencia implements Presencia {
  const _Presencia({this.enLinea = false, this.jugando, this.ultimaVez = 0});
  factory _Presencia.fromJson(Map<String, dynamic> json) => _$PresenciaFromJson(json);

@override@JsonKey() final  bool enLinea;
/// Nivel que está jugando (`null` = en los menús).
@override final  String? jugando;
/// Última vez que se le vio (milisegundos).
@override@JsonKey() final  int ultimaVez;

/// Create a copy of Presencia
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PresenciaCopyWith<_Presencia> get copyWith => __$PresenciaCopyWithImpl<_Presencia>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PresenciaToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Presencia&&(identical(other.enLinea, enLinea) || other.enLinea == enLinea)&&(identical(other.jugando, jugando) || other.jugando == jugando)&&(identical(other.ultimaVez, ultimaVez) || other.ultimaVez == ultimaVez));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,enLinea,jugando,ultimaVez);
}

@override
String toString() {
    return 'Presencia(enLinea: $enLinea, jugando: $jugando, ultimaVez: $ultimaVez)';
}


}

/// @nodoc
abstract mixin class _$PresenciaCopyWith<$Res> implements $PresenciaCopyWith<$Res> {
  factory _$PresenciaCopyWith(_Presencia value, $Res Function(_Presencia) _then) = __$PresenciaCopyWithImpl;
@override @useResult
$Res call({
 bool enLinea, String? jugando, int ultimaVez
});




}
/// @nodoc
class __$PresenciaCopyWithImpl<$Res>
    implements _$PresenciaCopyWith<$Res> {
  __$PresenciaCopyWithImpl(this._self, this._then);

  final _Presencia _self;
  final $Res Function(_Presencia) _then;

/// Create a copy of Presencia
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? enLinea = null,Object? jugando = freezed,Object? ultimaVez = null,}) {
  return _then(_Presencia(
enLinea: null == enLinea ? _self.enLinea : enLinea // ignore: cast_nullable_to_non_nullable
as bool,jugando: freezed == jugando ? _self.jugando : jugando // ignore: cast_nullable_to_non_nullable
as String?,ultimaVez: null == ultimaVez ? _self.ultimaVez : ultimaVez // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
