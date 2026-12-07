// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'usuario_sesion.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_UsuarioSesion _$UsuarioSesionFromJson(Map<String, dynamic> json) =>
    _UsuarioSesion(
      uid: json['uid'] as String,
      esInvitado: json['esInvitado'] as bool,
      nombre: json['nombre'] as String?,
      correo: json['correo'] as String?,
      proveedores:
          (json['proveedores'] as List<dynamic>?)
              ?.map((e) => $enumDecode(_$ProveedorSesionEnumMap, e))
              .toList() ??
          const <ProveedorSesion>[],
    );

Map<String, dynamic> _$UsuarioSesionToJson(_UsuarioSesion instance) =>
    <String, dynamic>{
      'uid': instance.uid,
      'esInvitado': instance.esInvitado,
      'nombre': instance.nombre,
      'correo': instance.correo,
      'proveedores': instance.proveedores
          .map((e) => _$ProveedorSesionEnumMap[e]!)
          .toList(),
    };

const _$ProveedorSesionEnumMap = {
  ProveedorSesion.google: 'google',
  ProveedorSesion.apple: 'apple',
};
