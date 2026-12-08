// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'perfil_publico.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_PerfilPublico _$PerfilPublicoFromJson(Map<String, dynamic> json) =>
    _PerfilPublico(
      uid: json['uid'] as String,
      nombre: json['nombre'] as String? ?? 'Max',
      nivel: (json['nivel'] as num?)?.toInt() ?? 1,
      chef: json['chef'] == null
          ? const AparienciaChef()
          : AparienciaChef.fromJson(json['chef'] as Map<String, dynamic>),
      truck: json['truck'] == null
          ? const AparienciaTruck()
          : AparienciaTruck.fromJson(json['truck'] as Map<String, dynamic>),
      menus:
          (json['menus'] as List<dynamic>?)?.map((e) => e as String).toList() ??
          const <String>['hamburguesas'],
      codigo: json['codigo'] as String? ?? '',
    );

Map<String, dynamic> _$PerfilPublicoToJson(_PerfilPublico instance) =>
    <String, dynamic>{
      'uid': instance.uid,
      'nombre': instance.nombre,
      'nivel': instance.nivel,
      'chef': instance.chef.toJson(),
      'truck': instance.truck.toJson(),
      'menus': instance.menus,
      'codigo': instance.codigo,
    };

_Amistad _$AmistadFromJson(Map<String, dynamic> json) => _Amistad(
  uids: (json['uids'] as List<dynamic>).map((e) => e as String).toList(),
  de: json['de'] as String,
  aceptada: json['aceptada'] as bool? ?? false,
);

Map<String, dynamic> _$AmistadToJson(_Amistad instance) => <String, dynamic>{
  'uids': instance.uids,
  'de': instance.de,
  'aceptada': instance.aceptada,
};

_Presencia _$PresenciaFromJson(Map<String, dynamic> json) => _Presencia(
  enLinea: json['enLinea'] as bool? ?? false,
  jugando: json['jugando'] as String?,
  ultimaVez: (json['ultimaVez'] as num?)?.toInt() ?? 0,
);

Map<String, dynamic> _$PresenciaToJson(_Presencia instance) =>
    <String, dynamic>{
      'enLinea': instance.enLinea,
      'jugando': instance.jugando,
      'ultimaVez': instance.ultimaVez,
    };
