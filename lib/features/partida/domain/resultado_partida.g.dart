// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'resultado_partida.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PartidaEnCurso _$PartidaEnCursoFromJson(Map<String, dynamic> json) =>
    PartidaEnCurso($type: json['runtimeType'] as String?);

Map<String, dynamic> _$PartidaEnCursoToJson(PartidaEnCurso instance) =>
    <String, dynamic>{'runtimeType': instance.$type};

PartidaGanada _$PartidaGanadaFromJson(Map<String, dynamic> json) =>
    PartidaGanada(
      estrellas: (json['estrellas'] as num).toInt(),
      $type: json['runtimeType'] as String?,
    );

Map<String, dynamic> _$PartidaGanadaToJson(PartidaGanada instance) =>
    <String, dynamic>{
      'estrellas': instance.estrellas,
      'runtimeType': instance.$type,
    };

PartidaPerdida _$PartidaPerdidaFromJson(Map<String, dynamic> json) =>
    PartidaPerdida(
      motivo: $enumDecode(_$MotivoDerrotaEnumMap, json['motivo']),
      $type: json['runtimeType'] as String?,
    );

Map<String, dynamic> _$PartidaPerdidaToJson(PartidaPerdida instance) =>
    <String, dynamic>{
      'motivo': _$MotivoDerrotaEnumMap[instance.motivo]!,
      'runtimeType': instance.$type,
    };

const _$MotivoDerrotaEnumMap = {
  MotivoDerrota.clientesEnojados: 'clientesEnojados',
  MotivoDerrota.metaNoAlcanzada: 'metaNoAlcanzada',
};
