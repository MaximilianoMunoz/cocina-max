// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'pedido.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Pedido _$PedidoFromJson(Map<String, dynamic> json) => _Pedido(
  capas: (json['capas'] as List<dynamic>)
      .map((e) => $enumDecode(_$IngredienteEnumMap, e))
      .toList(),
  extras:
      (json['extras'] as List<dynamic>?)
          ?.map((e) => $enumDecode(_$IngredienteEnumMap, e))
          .toList() ??
      const <Ingrediente>[],
);

Map<String, dynamic> _$PedidoToJson(_Pedido instance) => <String, dynamic>{
  'capas': instance.capas.map((e) => _$IngredienteEnumMap[e]!).toList(),
  'extras': instance.extras.map((e) => _$IngredienteEnumMap[e]!).toList(),
};

const _$IngredienteEnumMap = {
  Ingrediente.panArriba: 'panArriba',
  Ingrediente.panAbajo: 'panAbajo',
  Ingrediente.carne: 'carne',
  Ingrediente.queso: 'queso',
  Ingrediente.lechuga: 'lechuga',
  Ingrediente.jitomate: 'jitomate',
  Ingrediente.cebolla: 'cebolla',
  Ingrediente.jalapeno: 'jalapeno',
  Ingrediente.aguacate: 'aguacate',
  Ingrediente.catsup: 'catsup',
  Ingrediente.mostaza: 'mostaza',
  Ingrediente.chipotle: 'chipotle',
  Ingrediente.papas: 'papas',
  Ingrediente.aros: 'aros',
  Ingrediente.horchata: 'horchata',
  Ingrediente.jamaica: 'jamaica',
  Ingrediente.refresco: 'refresco',
  Ingrediente.churros: 'churros',
  Ingrediente.helado: 'helado',
};

_Plato _$PlatoFromJson(Map<String, dynamic> json) => _Plato(
  capas:
      (json['capas'] as List<dynamic>?)
          ?.map((e) => $enumDecode(_$IngredienteEnumMap, e))
          .toList() ??
      const <Ingrediente>[],
  extras:
      (json['extras'] as List<dynamic>?)
          ?.map((e) => $enumDecode(_$IngredienteEnumMap, e))
          .toList() ??
      const <Ingrediente>[],
);

Map<String, dynamic> _$PlatoToJson(_Plato instance) => <String, dynamic>{
  'capas': instance.capas.map((e) => _$IngredienteEnumMap[e]!).toList(),
  'extras': instance.extras.map((e) => _$IngredienteEnumMap[e]!).toList(),
};
