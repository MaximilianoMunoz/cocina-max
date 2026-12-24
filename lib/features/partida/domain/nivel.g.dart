// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'nivel.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Reto _$RetoFromJson(Map<String, dynamic> json) => _Reto(
  tipo: $enumDecode(_$TipoRetoEnumMap, json['tipo']),
  meta: (json['meta'] as num?)?.toInt() ?? 0,
  premio: (json['premio'] as num?)?.toInt() ?? 50,
);

Map<String, dynamic> _$RetoToJson(_Reto instance) => <String, dynamic>{
  'tipo': _$TipoRetoEnumMap[instance.tipo]!,
  'meta': instance.meta,
  'premio': instance.premio,
};

const _$TipoRetoEnumMap = {
  TipoReto.sinQuemar: 'sinQuemar',
  TipoReto.sinPerder: 'sinPerder',
  TipoReto.combo: 'combo',
  TipoReto.clientes: 'clientes',
};

_Nivel _$NivelFromJson(Map<String, dynamic> json) => _Nivel(
  id: json['id'] as String,
  colonia: json['colonia'] as String,
  numero: (json['numero'] as num).toInt(),
  metas: (json['metas'] as List<dynamic>)
      .map((e) => (e as num).toInt())
      .toList(),
  ingredientes: (json['ingredientes'] as List<dynamic>)
      .map((e) => $enumDecode(_$IngredienteEnumMap, e))
      .toList(),
  clientes: (json['clientes'] as List<dynamic>)
      .map((e) => $enumDecode(_$TipoClienteEnumMap, e))
      .toList(),
  duracionSegundos: (json['duracionSegundos'] as num?)?.toInt() ?? 60,
  clientesTotales: (json['clientesTotales'] as num?)?.toInt(),
  lugares: (json['lugares'] as num?)?.toInt() ?? 4,
  pacienciaBaseSegundos:
      (json['pacienciaBaseSegundos'] as num?)?.toDouble() ?? 30.0,
  segundosEntreClientes:
      (json['segundosEntreClientes'] as num?)?.toDouble() ?? 6.0,
  maxRellenoExtra: (json['maxRellenoExtra'] as num?)?.toInt() ?? 3,
  maxExtras: (json['maxExtras'] as num?)?.toInt() ?? 1,
  esEvento: json['esEvento'] as bool? ?? false,
  reto: json['reto'] == null
      ? null
      : Reto.fromJson(json['reto'] as Map<String, dynamic>),
  menu: $enumDecodeNullable(_$MenuEnumMap, json['menu']) ?? Menu.hamburguesas,
);

Map<String, dynamic> _$NivelToJson(_Nivel instance) => <String, dynamic>{
  'id': instance.id,
  'colonia': instance.colonia,
  'numero': instance.numero,
  'metas': instance.metas,
  'ingredientes': instance.ingredientes
      .map((e) => _$IngredienteEnumMap[e]!)
      .toList(),
  'clientes': instance.clientes.map((e) => _$TipoClienteEnumMap[e]!).toList(),
  'duracionSegundos': instance.duracionSegundos,
  'clientesTotales': instance.clientesTotales,
  'lugares': instance.lugares,
  'pacienciaBaseSegundos': instance.pacienciaBaseSegundos,
  'segundosEntreClientes': instance.segundosEntreClientes,
  'maxRellenoExtra': instance.maxRellenoExtra,
  'maxExtras': instance.maxExtras,
  'esEvento': instance.esEvento,
  'reto': instance.reto?.toJson(),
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

const _$MenuEnumMap = {
  Menu.hamburguesas: 'hamburguesas',
  Menu.hotDogs: 'hotDogs',
  Menu.tacos: 'tacos',
};
