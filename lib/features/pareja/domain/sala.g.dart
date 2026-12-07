// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sala.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_JugadorSala _$JugadorSalaFromJson(Map<String, dynamic> json) => _JugadorSala(
  uid: json['uid'] as String,
  nombre: json['nombre'] as String,
  apariencia: AparienciaChef.fromJson(
    json['apariencia'] as Map<String, dynamic>,
  ),
  numero: (json['numero'] as num).toInt(),
  listo: json['listo'] as bool? ?? false,
  conectado: json['conectado'] as bool? ?? true,
);

Map<String, dynamic> _$JugadorSalaToJson(_JugadorSala instance) =>
    <String, dynamic>{
      'uid': instance.uid,
      'nombre': instance.nombre,
      'apariencia': instance.apariencia.toJson(),
      'numero': instance.numero,
      'listo': instance.listo,
      'conectado': instance.conectado,
    };

_MarcadorVersus _$MarcadorVersusFromJson(Map<String, dynamic> json) =>
    _MarcadorVersus(
      monedas: (json['monedas'] as num?)?.toInt() ?? 0,
      clientes: (json['clientes'] as num?)?.toInt() ?? 0,
      comboMaximo: (json['comboMaximo'] as num?)?.toInt() ?? 0,
      strikes: (json['strikes'] as num?)?.toInt() ?? 0,
      terminado: json['terminado'] as bool? ?? false,
    );

Map<String, dynamic> _$MarcadorVersusToJson(_MarcadorVersus instance) =>
    <String, dynamic>{
      'monedas': instance.monedas,
      'clientes': instance.clientes,
      'comboMaximo': instance.comboMaximo,
      'strikes': instance.strikes,
      'terminado': instance.terminado,
    };

_EmoteEnviado _$EmoteEnviadoFromJson(Map<String, dynamic> json) =>
    _EmoteEnviado(
      emote: $enumDecode(_$EmoteEnumMap, json['emote']),
      momento: (json['momento'] as num).toInt(),
    );

Map<String, dynamic> _$EmoteEnviadoToJson(_EmoteEnviado instance) =>
    <String, dynamic>{
      'emote': _$EmoteEnumMap[instance.emote]!,
      'momento': instance.momento,
    };

const _$EmoteEnumMap = {
  Emote.fuego: 'fuego',
  Emote.risa: 'risa',
  Emote.susto: 'susto',
  Emote.aplauso: 'aplauso',
};

_Sala _$SalaFromJson(Map<String, dynamic> json) => _Sala(
  codigo: json['codigo'] as String,
  anfitrion: json['anfitrion'] as String,
  modo:
      $enumDecodeNullable(_$ModoParejaEnumMap, json['modo']) ?? ModoPareja.coop,
  nivelId: json['nivelId'] as String,
  semilla: (json['semilla'] as num?)?.toInt() ?? 0,
  estado:
      $enumDecodeNullable(_$EstadoSalaEnumMap, json['estado']) ??
      EstadoSala.esperando,
  jugadores:
      (json['jugadores'] as Map<String, dynamic>?)?.map(
        (k, e) => MapEntry(k, JugadorSala.fromJson(e as Map<String, dynamic>)),
      ) ??
      const <String, JugadorSala>{},
  marcadores:
      (json['marcadores'] as Map<String, dynamic>?)?.map(
        (k, e) =>
            MapEntry(k, MarcadorVersus.fromJson(e as Map<String, dynamic>)),
      ) ??
      const <String, MarcadorVersus>{},
  emotes:
      (json['emotes'] as Map<String, dynamic>?)?.map(
        (k, e) => MapEntry(k, EmoteEnviado.fromJson(e as Map<String, dynamic>)),
      ) ??
      const <String, EmoteEnviado>{},
);

Map<String, dynamic> _$SalaToJson(_Sala instance) => <String, dynamic>{
  'codigo': instance.codigo,
  'anfitrion': instance.anfitrion,
  'modo': _$ModoParejaEnumMap[instance.modo]!,
  'nivelId': instance.nivelId,
  'semilla': instance.semilla,
  'estado': _$EstadoSalaEnumMap[instance.estado]!,
  'jugadores': instance.jugadores.map((k, e) => MapEntry(k, e.toJson())),
  'marcadores': instance.marcadores.map((k, e) => MapEntry(k, e.toJson())),
  'emotes': instance.emotes.map((k, e) => MapEntry(k, e.toJson())),
};

const _$ModoParejaEnumMap = {
  ModoPareja.coop: 'coop',
  ModoPareja.versus: 'versus',
};

const _$EstadoSalaEnumMap = {
  EstadoSala.esperando: 'esperando',
  EstadoSala.jugando: 'jugando',
  EstadoSala.terminada: 'terminada',
};

ToquePlancha _$ToquePlanchaFromJson(Map<String, dynamic> json) => ToquePlancha(
  (json['lugar'] as num).toInt(),
  $type: json['runtimeType'] as String?,
);

Map<String, dynamic> _$ToquePlanchaToJson(ToquePlancha instance) =>
    <String, dynamic>{'lugar': instance.lugar, 'runtimeType': instance.$type};

ToqueFreidora _$ToqueFreidoraFromJson(Map<String, dynamic> json) =>
    ToqueFreidora(
      (json['lugar'] as num).toInt(),
      $type: json['runtimeType'] as String?,
    );

Map<String, dynamic> _$ToqueFreidoraToJson(ToqueFreidora instance) =>
    <String, dynamic>{'lugar': instance.lugar, 'runtimeType': instance.$type};

ToqueBebida _$ToqueBebidaFromJson(Map<String, dynamic> json) => ToqueBebida(
  (json['lugar'] as num).toInt(),
  $type: json['runtimeType'] as String?,
);

Map<String, dynamic> _$ToqueBebidaToJson(ToqueBebida instance) =>
    <String, dynamic>{'lugar': instance.lugar, 'runtimeType': instance.$type};

ToqueIngrediente _$ToqueIngredienteFromJson(Map<String, dynamic> json) =>
    ToqueIngrediente(
      $enumDecode(_$IngredienteEnumMap, json['ingrediente']),
      $type: json['runtimeType'] as String?,
    );

Map<String, dynamic> _$ToqueIngredienteToJson(ToqueIngrediente instance) =>
    <String, dynamic>{
      'ingrediente': _$IngredienteEnumMap[instance.ingrediente]!,
      'runtimeType': instance.$type,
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

ToqueBasura _$ToqueBasuraFromJson(Map<String, dynamic> json) =>
    ToqueBasura($type: json['runtimeType'] as String?);

Map<String, dynamic> _$ToqueBasuraToJson(ToqueBasura instance) =>
    <String, dynamic>{'runtimeType': instance.$type};

ToquePlato _$ToquePlatoFromJson(Map<String, dynamic> json) => ToquePlato(
  (json['plato'] as num).toInt(),
  $type: json['runtimeType'] as String?,
);

Map<String, dynamic> _$ToquePlatoToJson(ToquePlato instance) =>
    <String, dynamic>{'plato': instance.plato, 'runtimeType': instance.$type};

ToqueCliente _$ToqueClienteFromJson(Map<String, dynamic> json) => ToqueCliente(
  (json['clienteId'] as num).toInt(),
  $type: json['runtimeType'] as String?,
);

Map<String, dynamic> _$ToqueClienteToJson(ToqueCliente instance) =>
    <String, dynamic>{
      'clienteId': instance.clienteId,
      'runtimeType': instance.$type,
    };

ToquePowerUp _$ToquePowerUpFromJson(Map<String, dynamic> json) => ToquePowerUp(
  $enumDecode(_$PowerUpEnumMap, json['powerUp']),
  $type: json['runtimeType'] as String?,
);

Map<String, dynamic> _$ToquePowerUpToJson(ToquePowerUp instance) =>
    <String, dynamic>{
      'powerUp': _$PowerUpEnumMap[instance.powerUp]!,
      'runtimeType': instance.$type,
    };

const _$PowerUpEnumMap = {
  PowerUp.congelarPaciencia: 'congelarPaciencia',
  PowerUp.coccionInstantanea: 'coccionInstantanea',
  PowerUp.propinaDoble: 'propinaDoble',
  PowerUp.chefTurbo: 'chefTurbo',
};
