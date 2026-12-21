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
  cocina: Cocina.fromJson(json['cocina'] as Map<String, dynamic>),
  modificadores: json['modificadores'] == null
      ? const Modificadores()
      : Modificadores.fromJson(json['modificadores'] as Map<String, dynamic>),
  segundosCuenta: (json['segundosCuenta'] as num?)?.toDouble() ?? 3.0,
  pausada: json['pausada'] as bool? ?? false,
  monedas: (json['monedas'] as num?)?.toInt() ?? 0,
  propinas: (json['propinas'] as num?)?.toInt() ?? 0,
  strikes: (json['strikes'] as num?)?.toInt() ?? 0,
  quemados: (json['quemados'] as num?)?.toInt() ?? 0,
  combo: (json['combo'] as num?)?.toInt() ?? 0,
  comboMaximo: (json['comboMaximo'] as num?)?.toInt() ?? 0,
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
  powerUps:
      (json['powerUps'] as Map<String, dynamic>?)?.map(
        (k, e) =>
            MapEntry($enumDecode(_$PowerUpEnumMap, k), (e as num).toInt()),
      ) ??
      const <PowerUp, int>{},
  congelarRestante: (json['congelarRestante'] as num?)?.toDouble() ?? 0.0,
  propinaDobleRestante:
      (json['propinaDobleRestante'] as num?)?.toDouble() ?? 0.0,
  fuegoRapidoRestante: (json['fuegoRapidoRestante'] as num?)?.toDouble() ?? 0.0,
  picos: (json['picos'] as num?)?.toInt() ?? 0,
  fiestaRestante: (json['fiestaRestante'] as num?)?.toDouble() ?? 0.0,
  enSuPunto: (json['enSuPunto'] as num?)?.toInt() ?? 0,
  eventos:
      (json['eventos'] as List<dynamic>?)
          ?.map((e) => EventoPartida.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <EventoPartida>[],
  siguienteEventoId: (json['siguienteEventoId'] as num?)?.toInt() ?? 0,
  resultado: json['resultado'] == null
      ? const ResultadoPartida.enCurso()
      : ResultadoPartida.fromJson(json['resultado'] as Map<String, dynamic>),
);

Map<String, dynamic> _$EstadoPartidaToJson(_EstadoPartida instance) =>
    <String, dynamic>{
      'nivel': instance.nivel.toJson(),
      'semilla': instance.semilla,
      'segundosRestantes': instance.segundosRestantes,
      'cocina': instance.cocina.toJson(),
      'modificadores': instance.modificadores.toJson(),
      'segundosCuenta': instance.segundosCuenta,
      'pausada': instance.pausada,
      'monedas': instance.monedas,
      'propinas': instance.propinas,
      'strikes': instance.strikes,
      'quemados': instance.quemados,
      'combo': instance.combo,
      'comboMaximo': instance.comboMaximo,
      'segundosDesdeUltimaEntrega': instance.segundosDesdeUltimaEntrega,
      'clientes': instance.clientes.map((e) => e.toJson()).toList(),
      'siguienteClienteEn': instance.siguienteClienteEn,
      'clientesCreados': instance.clientesCreados,
      'clientesAtendidos': instance.clientesAtendidos,
      'powerUps': instance.powerUps.map(
        (k, e) => MapEntry(_$PowerUpEnumMap[k]!, e),
      ),
      'congelarRestante': instance.congelarRestante,
      'propinaDobleRestante': instance.propinaDobleRestante,
      'fuegoRapidoRestante': instance.fuegoRapidoRestante,
      'picos': instance.picos,
      'fiestaRestante': instance.fiestaRestante,
      'enSuPunto': instance.enSuPunto,
      'eventos': instance.eventos.map((e) => e.toJson()).toList(),
      'siguienteEventoId': instance.siguienteEventoId,
      'resultado': instance.resultado.toJson(),
    };

const _$PowerUpEnumMap = {
  PowerUp.congelarPaciencia: 'congelarPaciencia',
  PowerUp.coccionInstantanea: 'coccionInstantanea',
  PowerUp.propinaDoble: 'propinaDoble',
  PowerUp.fuegoRapido: 'chefTurbo',
};
