// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'config_partida.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ConfigPartida _$ConfigPartidaFromJson(Map<String, dynamic> json) =>
    _ConfigPartida(
      nivel: Nivel.fromJson(json['nivel'] as Map<String, dynamic>),
      modificadores: json['modificadores'] == null
          ? const Modificadores()
          : Modificadores.fromJson(
              json['modificadores'] as Map<String, dynamic>,
            ),
      powerUps:
          (json['powerUps'] as Map<String, dynamic>?)?.map(
            (k, e) =>
                MapEntry($enumDecode(_$PowerUpEnumMap, k), (e as num).toInt()),
          ) ??
          const <PowerUp, int>{},
    );

Map<String, dynamic> _$ConfigPartidaToJson(_ConfigPartida instance) =>
    <String, dynamic>{
      'nivel': instance.nivel.toJson(),
      'modificadores': instance.modificadores.toJson(),
      'powerUps': instance.powerUps.map(
        (k, e) => MapEntry(_$PowerUpEnumMap[k]!, e),
      ),
    };

const _$PowerUpEnumMap = {
  PowerUp.congelarPaciencia: 'congelarPaciencia',
  PowerUp.coccionInstantanea: 'coccionInstantanea',
  PowerUp.propinaDoble: 'propinaDoble',
  PowerUp.fuegoRapido: 'chefTurbo',
};
