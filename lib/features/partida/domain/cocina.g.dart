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
  escurridor:
      (json['escurridor'] as List<dynamic>?)
          ?.map((e) => $enumDecode(_$IngredienteEnumMap, e))
          .toList() ??
      const <Ingrediente>[],
  charola:
      (json['charola'] as List<dynamic>?)
          ?.map((e) => $enumDecode(_$IngredienteEnumMap, e))
          .toList() ??
      const <Ingrediente>[],
  trompo: (json['trompo'] as num?)?.toDouble() ?? 99.0,
);

Map<String, dynamic> _$CocinaToJson(_Cocina instance) => <String, dynamic>{
  'plancha': instance.plancha.map((e) => e?.toJson()).toList(),
  'freidora': instance.freidora.map((e) => e?.toJson()).toList(),
  'bebidas': instance.bebidas.map((e) => e?.toJson()).toList(),
  'platos': instance.platos.map((e) => e.toJson()).toList(),
  'platoSeleccionado': instance.platoSeleccionado,
  'escurridor': instance.escurridor
      .map((e) => _$IngredienteEnumMap[e]!)
      .toList(),
  'charola': instance.charola.map((e) => _$IngredienteEnumMap[e]!).toList(),
  'trompo': instance.trompo,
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

AccionEscurridor _$AccionEscurridorFromJson(Map<String, dynamic> json) =>
    AccionEscurridor(
      (json['lugar'] as num).toInt(),
      $type: json['runtimeType'] as String?,
    );

Map<String, dynamic> _$AccionEscurridorToJson(AccionEscurridor instance) =>
    <String, dynamic>{'lugar': instance.lugar, 'runtimeType': instance.$type};

AccionCharola _$AccionCharolaFromJson(Map<String, dynamic> json) =>
    AccionCharola(
      (json['lugar'] as num).toInt(),
      $type: json['runtimeType'] as String?,
    );

Map<String, dynamic> _$AccionCharolaToJson(AccionCharola instance) =>
    <String, dynamic>{'lugar': instance.lugar, 'runtimeType': instance.$type};

AccionPinata _$AccionPinataFromJson(Map<String, dynamic> json) =>
    AccionPinata($type: json['runtimeType'] as String?);

Map<String, dynamic> _$AccionPinataToJson(AccionPinata instance) =>
    <String, dynamic>{'runtimeType': instance.$type};

_Modificadores _$ModificadoresFromJson(Map<String, dynamic> json) =>
    _Modificadores(
      lugaresPlancha: (json['lugaresPlancha'] as num?)?.toInt() ?? 3,
      velocidadPlancha: (json['velocidadPlancha'] as num?)?.toDouble() ?? 1.0,
      velocidadFreidora: (json['velocidadFreidora'] as num?)?.toDouble() ?? 1.0,
      velocidadBebidas: (json['velocidadBebidas'] as num?)?.toDouble() ?? 1.0,
      paciencia: (json['paciencia'] as num?)?.toDouble() ?? 1.0,
      propina: (json['propina'] as num?)?.toDouble() ?? 1.0,
      piezaPlancha: (json['piezaPlancha'] as num?)?.toInt() ?? 1,
      piezaFreidora: (json['piezaFreidora'] as num?)?.toInt() ?? 1,
      piezaAguas: (json['piezaAguas'] as num?)?.toInt() ?? 1,
    );

Map<String, dynamic> _$ModificadoresToJson(_Modificadores instance) =>
    <String, dynamic>{
      'lugaresPlancha': instance.lugaresPlancha,
      'velocidadPlancha': instance.velocidadPlancha,
      'velocidadFreidora': instance.velocidadFreidora,
      'velocidadBebidas': instance.velocidadBebidas,
      'paciencia': instance.paciencia,
      'propina': instance.propina,
      'piezaPlancha': instance.piezaPlancha,
      'piezaFreidora': instance.piezaFreidora,
      'piezaAguas': instance.piezaAguas,
    };

EnFuente _$EnFuenteFromJson(Map<String, dynamic> json) => EnFuente(
  $enumDecode(_$IngredienteEnumMap, json['ingrediente']),
  $type: json['runtimeType'] as String?,
);

Map<String, dynamic> _$EnFuenteToJson(EnFuente instance) => <String, dynamic>{
  'ingrediente': _$IngredienteEnumMap[instance.ingrediente]!,
  'runtimeType': instance.$type,
};

EnPlancha _$EnPlanchaFromJson(Map<String, dynamic> json) => EnPlancha(
  (json['lugar'] as num).toInt(),
  $type: json['runtimeType'] as String?,
);

Map<String, dynamic> _$EnPlanchaToJson(EnPlancha instance) => <String, dynamic>{
  'lugar': instance.lugar,
  'runtimeType': instance.$type,
};

EnPlato _$EnPlatoFromJson(Map<String, dynamic> json) => EnPlato(
  (json['plato'] as num).toInt(),
  $type: json['runtimeType'] as String?,
);

Map<String, dynamic> _$EnPlatoToJson(EnPlato instance) => <String, dynamic>{
  'plato': instance.plato,
  'runtimeType': instance.$type,
};

EnFreidora _$EnFreidoraFromJson(Map<String, dynamic> json) => EnFreidora(
  (json['lugar'] as num).toInt(),
  $type: json['runtimeType'] as String?,
);

Map<String, dynamic> _$EnFreidoraToJson(EnFreidora instance) =>
    <String, dynamic>{'lugar': instance.lugar, 'runtimeType': instance.$type};

EnBebida _$EnBebidaFromJson(Map<String, dynamic> json) => EnBebida(
  (json['lugar'] as num).toInt(),
  $type: json['runtimeType'] as String?,
);

Map<String, dynamic> _$EnBebidaToJson(EnBebida instance) => <String, dynamic>{
  'lugar': instance.lugar,
  'runtimeType': instance.$type,
};

EnEscurridor _$EnEscurridorFromJson(Map<String, dynamic> json) => EnEscurridor(
  (json['lugar'] as num).toInt(),
  $type: json['runtimeType'] as String?,
);

Map<String, dynamic> _$EnEscurridorToJson(EnEscurridor instance) =>
    <String, dynamic>{'lugar': instance.lugar, 'runtimeType': instance.$type};

EnCharola _$EnCharolaFromJson(Map<String, dynamic> json) => EnCharola(
  (json['lugar'] as num).toInt(),
  $type: json['runtimeType'] as String?,
);

Map<String, dynamic> _$EnCharolaToJson(EnCharola instance) => <String, dynamic>{
  'lugar': instance.lugar,
  'runtimeType': instance.$type,
};

EnCliente _$EnClienteFromJson(Map<String, dynamic> json) => EnCliente(
  (json['lugar'] as num).toInt(),
  $type: json['runtimeType'] as String?,
);

Map<String, dynamic> _$EnClienteToJson(EnCliente instance) => <String, dynamic>{
  'lugar': instance.lugar,
  'runtimeType': instance.$type,
};

EnBasura _$EnBasuraFromJson(Map<String, dynamic> json) =>
    EnBasura($type: json['runtimeType'] as String?);

Map<String, dynamic> _$EnBasuraToJson(EnBasura instance) => <String, dynamic>{
  'runtimeType': instance.$type,
};

EnPinata _$EnPinataFromJson(Map<String, dynamic> json) =>
    EnPinata($type: json['runtimeType'] as String?);

Map<String, dynamic> _$EnPinataToJson(EnPinata instance) => <String, dynamic>{
  'runtimeType': instance.$type,
};

EnCocina _$EnCocinaFromJson(Map<String, dynamic> json) =>
    EnCocina($type: json['runtimeType'] as String?);

Map<String, dynamic> _$EnCocinaToJson(EnCocina instance) => <String, dynamic>{
  'runtimeType': instance.$type,
};

_EventoPartida _$EventoPartidaFromJson(Map<String, dynamic> json) =>
    _EventoPartida(
      id: (json['id'] as num).toInt(),
      tipo: $enumDecode(_$TipoEventoEnumMap, json['tipo']),
      donde: Ubicacion.fromJson(json['donde'] as Map<String, dynamic>),
      hacia: json['hacia'] == null
          ? null
          : Ubicacion.fromJson(json['hacia'] as Map<String, dynamic>),
      cosa: $enumDecodeNullable(_$IngredienteEnumMap, json['cosa']),
      punto: (json['punto'] as num?)?.toDouble(),
      pila:
          (json['pila'] as List<dynamic>?)
              ?.map((e) => $enumDecode(_$IngredienteEnumMap, e))
              .toList() ??
          const <Ingrediente>[],
      valor: (json['valor'] as num?)?.toInt() ?? 0,
      edad: (json['edad'] as num?)?.toDouble() ?? 0.0,
    );

Map<String, dynamic> _$EventoPartidaToJson(_EventoPartida instance) =>
    <String, dynamic>{
      'id': instance.id,
      'tipo': _$TipoEventoEnumMap[instance.tipo]!,
      'donde': instance.donde.toJson(),
      'hacia': instance.hacia?.toJson(),
      'cosa': _$IngredienteEnumMap[instance.cosa],
      'punto': instance.punto,
      'pila': instance.pila.map((e) => _$IngredienteEnumMap[e]!).toList(),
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
  TipoEvento.escurridorLleno: 'escurridorLleno',
  TipoEvento.charolaLlena: 'charolaLlena',
  TipoEvento.nadieLoPidio: 'nadieLoPidio',
  TipoEvento.eligePlato: 'eligePlato',
  TipoEvento.leFalta: 'leFalta',
  TipoEvento.powerUp: 'powerUp',
  TipoEvento.movimiento: 'movimiento',
  TipoEvento.estrella: 'estrella',
  TipoEvento.trompoCrudo: 'trompoCrudo',
  TipoEvento.enSuPunto: 'enSuPunto',
  TipoEvento.picos: 'picos',
  TipoEvento.pinataLlena: 'pinataLlena',
  TipoEvento.fiesta: 'fiesta',
};
