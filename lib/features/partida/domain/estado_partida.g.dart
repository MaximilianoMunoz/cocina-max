// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'estado_partida.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_EstadoPartida _$EstadoPartidaFromJson(
  Map<String, dynamic> json,
) => _EstadoPartida(
  nivel: Nivel.fromJson(json['nivel'] as Map<String, dynamic>),
  semilla: (json['semilla'] as num).toInt(),
  segundosRestantes: (json['segundosRestantes'] as num).toDouble(),
  monedas: (json['monedas'] as num?)?.toInt() ?? 0,
  strikes: (json['strikes'] as num?)?.toInt() ?? 0,
  combo: (json['combo'] as num?)?.toInt() ?? 0,
  segundosDesdeUltimaEntrega:
      (json['segundosDesdeUltimaEntrega'] as num?)?.toDouble() ?? 999.0,
  clientes:
      (json['clientes'] as List<dynamic>?)
          ?.map((e) => ClienteEnFila.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <ClienteEnFila>[],
  siguienteClienteEn: (json['siguienteClienteEn'] as num?)?.toDouble() ?? 0.0,
  clientesCreados: (json['clientesCreados'] as num?)?.toInt() ?? 0,
  clientesAtendidos: (json['clientesAtendidos'] as num?)?.toInt() ?? 0,
  resultado: json['resultado'] == null
      ? const ResultadoPartida.enCurso()
      : ResultadoPartida.fromJson(json['resultado'] as Map<String, dynamic>),
);

Map<String, dynamic> _$EstadoPartidaToJson(_EstadoPartida instance) =>
    <String, dynamic>{
      'nivel': instance.nivel.toJson(),
      'semilla': instance.semilla,
      'segundosRestantes': instance.segundosRestantes,
      'monedas': instance.monedas,
      'strikes': instance.strikes,
      'combo': instance.combo,
      'segundosDesdeUltimaEntrega': instance.segundosDesdeUltimaEntrega,
      'clientes': instance.clientes.map((e) => e.toJson()).toList(),
      'siguienteClienteEn': instance.siguienteClienteEn,
      'clientesCreados': instance.clientesCreados,
      'clientesAtendidos': instance.clientesAtendidos,
      'resultado': instance.resultado.toJson(),
    };
