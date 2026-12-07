// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'nivel.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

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
  duracionSegundos: (json['duracionSegundos'] as num?)?.toInt() ?? 90,
  lugares: (json['lugares'] as num?)?.toInt() ?? 4,
  pacienciaBaseSegundos:
      (json['pacienciaBaseSegundos'] as num?)?.toDouble() ?? 30.0,
  segundosEntreClientes:
      (json['segundosEntreClientes'] as num?)?.toDouble() ?? 6.0,
  maxRellenoExtra: (json['maxRellenoExtra'] as num?)?.toInt() ?? 3,
  maxExtras: (json['maxExtras'] as num?)?.toInt() ?? 1,
  esEvento: json['esEvento'] as bool? ?? false,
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
  'lugares': instance.lugares,
  'pacienciaBaseSegundos': instance.pacienciaBaseSegundos,
  'segundosEntreClientes': instance.segundosEntreClientes,
  'maxRellenoExtra': instance.maxRellenoExtra,
  'maxExtras': instance.maxExtras,
  'esEvento': instance.esEvento,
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
