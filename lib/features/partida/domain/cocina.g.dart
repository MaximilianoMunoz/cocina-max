// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'cocina.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Coccion _$CoccionFromJson(Map<String, dynamic> json) => _Coccion(
  ingrediente: $enumDecode(_$IngredienteEnumMap, json['ingrediente']),
  segundos: (json['segundos'] as num?)?.toDouble() ?? 0.0,
);

Map<String, dynamic> _$CoccionToJson(_Coccion instance) => <String, dynamic>{
  'ingrediente': _$IngredienteEnumMap[instance.ingrediente]!,
  'segundos': instance.segundos,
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

_Cocina _$CocinaFromJson(Map<String, dynamic> json) => _Cocina(
  plancha: (json['plancha'] as List<dynamic>)
      .map(
        (e) => e == null ? null : Coccion.fromJson(e as Map<String, dynamic>),
      )
      .toList(),
  freidora: (json['freidora'] as List<dynamic>)
      .map(
        (e) => e == null ? null : Coccion.fromJson(e as Map<String, dynamic>),
      )
      .toList(),
  bebidas: (json['bebidas'] as List<dynamic>)
      .map(
        (e) => e == null ? null : Coccion.fromJson(e as Map<String, dynamic>),
      )
      .toList(),
  platos: (json['platos'] as List<dynamic>)
      .map((e) => Plato.fromJson(e as Map<String, dynamic>))
      .toList(),
  platoSeleccionado: (json['platoSeleccionado'] as num?)?.toInt(),
  charola:
      (json['charola'] as List<dynamic>?)
          ?.map((e) => $enumDecode(_$IngredienteEnumMap, e))
          .toList() ??
      const <Ingrediente>[],
);

Map<String, dynamic> _$CocinaToJson(_Cocina instance) => <String, dynamic>{
  'plancha': instance.plancha.map((e) => e?.toJson()).toList(),
  'freidora': instance.freidora.map((e) => e?.toJson()).toList(),
  'bebidas': instance.bebidas.map((e) => e?.toJson()).toList(),
  'platos': instance.platos.map((e) => e.toJson()).toList(),
  'platoSeleccionado': instance.platoSeleccionado,
  'charola': instance.charola.map((e) => _$IngredienteEnumMap[e]!).toList(),
};

AccionPlancha _$AccionPlanchaFromJson(Map<String, dynamic> json) =>
    AccionPlancha(
      (json['lugar'] as num).toInt(),
      $type: json['runtimeType'] as String?,
    );

Map<String, dynamic> _$AccionPlanchaToJson(AccionPlancha instance) =>
    <String, dynamic>{'lugar': instance.lugar, 'runtimeType': instance.$type};

AccionFreidora _$AccionFreidoraFromJson(Map<String, dynamic> json) =>
    AccionFreidora(
      (json['lugar'] as num).toInt(),
      $type: json['runtimeType'] as String?,
    );

Map<String, dynamic> _$AccionFreidoraToJson(AccionFreidora instance) =>
    <String, dynamic>{'lugar': instance.lugar, 'runtimeType': instance.$type};

AccionBebida _$AccionBebidaFromJson(Map<String, dynamic> json) => AccionBebida(
  (json['lugar'] as num).toInt(),
  $type: json['runtimeType'] as String?,
);

Map<String, dynamic> _$AccionBebidaToJson(AccionBebida instance) =>
    <String, dynamic>{'lugar': instance.lugar, 'runtimeType': instance.$type};

AccionIngrediente _$AccionIngredienteFromJson(Map<String, dynamic> json) =>
    AccionIngrediente(
      $enumDecode(_$IngredienteEnumMap, json['ingrediente']),
      $type: json['runtimeType'] as String?,
    );

Map<String, dynamic> _$AccionIngredienteToJson(AccionIngrediente instance) =>
    <String, dynamic>{
      'ingrediente': _$IngredienteEnumMap[instance.ingrediente]!,
      'runtimeType': instance.$type,
    };

AccionBasura _$AccionBasuraFromJson(Map<String, dynamic> json) =>
    AccionBasura($type: json['runtimeType'] as String?);

Map<String, dynamic> _$AccionBasuraToJson(AccionBasura instance) =>
    <String, dynamic>{'runtimeType': instance.$type};

AccionPlato _$AccionPlatoFromJson(Map<String, dynamic> json) => AccionPlato(
  (json['plato'] as num).toInt(),
  $type: json['runtimeType'] as String?,
);

Map<String, dynamic> _$AccionPlatoToJson(AccionPlato instance) =>
    <String, dynamic>{'plato': instance.plato, 'runtimeType': instance.$type};

AccionCliente _$AccionClienteFromJson(Map<String, dynamic> json) =>
    AccionCliente(
      (json['clienteId'] as num).toInt(),
      $type: json['runtimeType'] as String?,
    );

Map<String, dynamic> _$AccionClienteToJson(AccionCliente instance) =>
    <String, dynamic>{
      'clienteId': instance.clienteId,
      'runtimeType': instance.$type,
    };

AccionCharola _$AccionCharolaFromJson(Map<String, dynamic> json) =>
    AccionCharola(
      (json['lugar'] as num).toInt(),
      $type: json['runtimeType'] as String?,
    );

Map<String, dynamic> _$AccionCharolaToJson(AccionCharola instance) =>
    <String, dynamic>{'lugar': instance.lugar, 'runtimeType': instance.$type};

_Modificadores _$ModificadoresFromJson(Map<String, dynamic> json) =>
    _Modificadores(
      lugaresPlancha: (json['lugaresPlancha'] as num?)?.toInt() ?? 3,
      velocidadPlancha: (json['velocidadPlancha'] as num?)?.toDouble() ?? 1.0,
      velocidadFreidora: (json['velocidadFreidora'] as num?)?.toDouble() ?? 1.0,
      velocidadBebidas: (json['velocidadBebidas'] as num?)?.toDouble() ?? 1.0,
      paciencia: (json['paciencia'] as num?)?.toDouble() ?? 1.0,
      propina: (json['propina'] as num?)?.toDouble() ?? 1.0,
    );

Map<String, dynamic> _$ModificadoresToJson(_Modificadores instance) =>
    <String, dynamic>{
      'lugaresPlancha': instance.lugaresPlancha,
      'velocidadPlancha': instance.velocidadPlancha,
      'velocidadFreidora': instance.velocidadFreidora,
      'velocidadBebidas': instance.velocidadBebidas,
      'paciencia': instance.paciencia,
      'propina': instance.propina,
    };

_EventoPartida _$EventoPartidaFromJson(Map<String, dynamic> json) =>
    _EventoPartida(
      id: (json['id'] as num).toInt(),
      tipo: $enumDecode(_$TipoEventoEnumMap, json['tipo']),
      x: (json['x'] as num).toDouble(),
      enClientes: json['enClientes'] as bool? ?? false,
      valor: (json['valor'] as num?)?.toInt() ?? 0,
      edad: (json['edad'] as num?)?.toDouble() ?? 0.0,
    );

Map<String, dynamic> _$EventoPartidaToJson(_EventoPartida instance) =>
    <String, dynamic>{
      'id': instance.id,
      'tipo': _$TipoEventoEnumMap[instance.tipo]!,
      'x': instance.x,
      'enClientes': instance.enClientes,
      'valor': instance.valor,
      'edad': instance.edad,
    };

const _$TipoEventoEnumMap = {
  TipoEvento.cobro: 'cobro',
  TipoEvento.propina: 'propina',
  TipoEvento.combo: 'combo',
  TipoEvento.quemado: 'quemado',
  TipoEvento.basura: 'basura',
  TipoEvento.seFue: 'seFue',
  TipoEvento.sinPlato: 'sinPlato',
  TipoEvento.planchaLlena: 'planchaLlena',
  TipoEvento.charolaLlena: 'charolaLlena',
  TipoEvento.nadieLoPidio: 'nadieLoPidio',
  TipoEvento.eligePlato: 'eligePlato',
  TipoEvento.powerUp: 'powerUp',
};
