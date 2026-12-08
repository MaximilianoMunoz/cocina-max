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
      hamburguesaServida: json['hamburguesaServida'] as bool? ?? false,
      extrasServidos:
          (json['extrasServidos'] as List<dynamic>?)
              ?.map((e) => $enumDecode(_$IngredienteEnumMap, e))
              .toList() ??
          const <Ingrediente>[],
    );

Map<String, dynamic> _$ClienteEnFilaToJson(_ClienteEnFila instance) =>
    <String, dynamic>{
      'id': instance.id,
      'lugar': instance.lugar,
      'tipo': _$TipoClienteEnumMap[instance.tipo]!,
      'pedido': instance.pedido.toJson(),
      'pacienciaTotal': instance.pacienciaTotal,
      'pacienciaRestante': instance.pacienciaRestante,
      'hamburguesaServida': instance.hamburguesaServida,
      'extrasServidos': instance.extrasServidos
          .map((e) => _$IngredienteEnumMap[e]!)
          .toList(),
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

const _$IngredienteEnumMap = {
  Ingrediente.panArriba: 'panArriba',
  Ingrediente.panAbajo: 'panAbajo',
  Ingrediente.carne: 'carne',
  Ingrediente.salchicha: 'salchicha',
  Ingrediente.tortilla: 'tortilla',
  Ingrediente.carnePastor: 'carnePastor',
  Ingrediente.panHotDog: 'panHotDog',
  Ingrediente.queso: 'queso',
  Ingrediente.lechuga: 'lechuga',
  Ingrediente.jitomate: 'jitomate',
  Ingrediente.cebolla: 'cebolla',
  Ingrediente.jalapeno: 'jalapeno',
  Ingrediente.aguacate: 'aguacate',
  Ingrediente.pina: 'pina',
  Ingrediente.cilantro: 'cilantro',
  Ingrediente.catsup: 'catsup',
  Ingrediente.mostaza: 'mostaza',
  Ingrediente.chipotle: 'chipotle',
  Ingrediente.mayonesa: 'mayonesa',
  Ingrediente.salsaVerde: 'salsaVerde',
  Ingrediente.salsaRoja: 'salsaRoja',
  Ingrediente.papas: 'papas',
  Ingrediente.aros: 'aros',
  Ingrediente.horchata: 'horchata',
  Ingrediente.jamaica: 'jamaica',
  Ingrediente.refresco: 'refresco',
  Ingrediente.churros: 'churros',
  Ingrediente.helado: 'helado',
};
