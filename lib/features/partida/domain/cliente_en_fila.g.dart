// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'cliente_en_fila.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ClienteEnFila _$ClienteEnFilaFromJson(Map<String, dynamic> json) =>
    _ClienteEnFila(
      id: (json['id'] as num).toInt(),
      lugar: (json['lugar'] as num).toInt(),
      tipo: $enumDecode(_$TipoClienteEnumMap, json['tipo']),
      pedido: Pedido.fromJson(json['pedido'] as Map<String, dynamic>),
      pacienciaTotal: (json['pacienciaTotal'] as num).toDouble(),
      pacienciaRestante: (json['pacienciaRestante'] as num).toDouble(),
    );

Map<String, dynamic> _$ClienteEnFilaToJson(_ClienteEnFila instance) =>
    <String, dynamic>{
      'id': instance.id,
      'lugar': instance.lugar,
      'tipo': _$TipoClienteEnumMap[instance.tipo]!,
      'pedido': instance.pedido.toJson(),
      'pacienciaTotal': instance.pacienciaTotal,
      'pacienciaRestante': instance.pacienciaRestante,
    };

const _$TipoClienteEnumMap = {
  TipoCliente.oficinista: 'oficinista',
  TipoCliente.senora: 'senora',
  TipoCliente.estudiante: 'estudiante',
  TipoCliente.abuelito: 'abuelito',
  TipoCliente.luchador: 'luchador',
  TipoCliente.nina: 'nina',
  TipoCliente.turista: 'turista',
  TipoCliente.vip: 'vip',
};
