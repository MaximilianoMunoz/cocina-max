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
  menu: $enumDecodeNullable(_$MenuEnumMap, json['menu']) ?? Menu.hamburguesas,
);

Map<String, dynamic> _$PedidoToJson(_Pedido instance) => <String, dynamic>{
  'capas': instance.capas.map((e) => _$IngredienteEnumMap[e]!).toList(),
  'extras': instance.extras.map((e) => _$IngredienteEnumMap[e]!).toList(),
  'menu': _$MenuEnumMap[instance.menu]!,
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
};

const _$MenuEnumMap = {
  Menu.hamburguesas: 'hamburguesas',
  Menu.hotDogs: 'hotDogs',
  Menu.tacos: 'tacos',
};

_Plato _$PlatoFromJson(Map<String, dynamic> json) => _Plato(
  relleno:
      (json['relleno'] as List<dynamic>?)
          ?.map((e) => $enumDecode(_$IngredienteEnumMap, e))
          .toList() ??
      const <Ingrediente>[],
  enSuPunto: json['enSuPunto'] as bool? ?? false,
);

Map<String, dynamic> _$PlatoToJson(_Plato instance) => <String, dynamic>{
  'relleno': instance.relleno.map((e) => _$IngredienteEnumMap[e]!).toList(),
  'enSuPunto': instance.enSuPunto,
};
