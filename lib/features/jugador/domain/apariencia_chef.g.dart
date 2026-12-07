// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'apariencia_chef.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_AparienciaChef _$AparienciaChefFromJson(
  Map<String, dynamic> json,
) => _AparienciaChef(
  piel: (json['piel'] as num?)?.toInt() ?? 0xFFC98B5E,
  pelo: $enumDecodeNullable(_$PeloChefEnumMap, json['pelo']) ?? PeloChef.corto,
  colorPelo: (json['colorPelo'] as num?)?.toInt() ?? 0xFF2B1A12,
  gorro:
      $enumDecodeNullable(_$GorroChefEnumMap, json['gorro']) ?? GorroChef.alto,
  mandil: (json['mandil'] as num?)?.toInt() ?? 0xFF17B2A6,
  estampado:
      $enumDecodeNullable(_$EstampadoMandilEnumMap, json['estampado']) ??
      EstampadoMandil.talavera,
  accesorio:
      $enumDecodeNullable(_$AccesorioChefEnumMap, json['accesorio']) ??
      AccesorioChef.ninguno,
);

Map<String, dynamic> _$AparienciaChefToJson(_AparienciaChef instance) =>
    <String, dynamic>{
      'piel': instance.piel,
      'pelo': _$PeloChefEnumMap[instance.pelo]!,
      'colorPelo': instance.colorPelo,
      'gorro': _$GorroChefEnumMap[instance.gorro]!,
      'mandil': instance.mandil,
      'estampado': _$EstampadoMandilEnumMap[instance.estampado]!,
      'accesorio': _$AccesorioChefEnumMap[instance.accesorio]!,
    };

const _$PeloChefEnumMap = {
  PeloChef.corto: 'corto',
  PeloChef.chongo: 'chongo',
  PeloChef.rizado: 'rizado',
  PeloChef.largo: 'largo',
  PeloChef.rapado: 'rapado',
};

const _$GorroChefEnumMap = {
  GorroChef.alto: 'alto',
  GorroChef.bandana: 'bandana',
  GorroChef.gorra: 'gorra',
  GorroChef.ninguno: 'ninguno',
};

const _$EstampadoMandilEnumMap = {
  EstampadoMandil.liso: 'liso',
  EstampadoMandil.rayas: 'rayas',
  EstampadoMandil.talavera: 'talavera',
};

const _$AccesorioChefEnumMap = {
  AccesorioChef.ninguno: 'ninguno',
  AccesorioChef.bigote: 'bigote',
  AccesorioChef.lentes: 'lentes',
  AccesorioChef.paliacate: 'paliacate',
};
