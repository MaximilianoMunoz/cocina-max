// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'apariencia_truck.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_AparienciaTruck _$AparienciaTruckFromJson(Map<String, dynamic> json) =>
    _AparienciaTruck(
      nombre: json['nombre'] as String? ?? '',
      pintura: json['pintura'] as String? ?? 'jitomate',
      toldo: json['toldo'] as String? ?? 'rojo',
      mascota: json['mascota'] as String? ?? 'hamburguesa',
      estilo: json['estilo'] as String? ?? 'talavera',
      adornos:
          (json['adornos'] as Map<String, dynamic>?)?.map(
            (k, e) => MapEntry(k, e as String),
          ) ??
          const <String, String>{},
    );

Map<String, dynamic> _$AparienciaTruckToJson(_AparienciaTruck instance) =>
    <String, dynamic>{
      'nombre': instance.nombre,
      'pintura': instance.pintura,
      'toldo': instance.toldo,
      'mascota': instance.mascota,
      'estilo': instance.estilo,
      'adornos': instance.adornos,
    };
