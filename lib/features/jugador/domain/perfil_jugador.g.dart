// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'perfil_jugador.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_AjustesJugador _$AjustesJugadorFromJson(Map<String, dynamic> json) =>
    _AjustesJugador(
      vibracion: json['vibracion'] as bool? ?? true,
      musica: json['musica'] as bool? ?? true,
      efectos: json['efectos'] as bool? ?? true,
    );

Map<String, dynamic> _$AjustesJugadorToJson(_AjustesJugador instance) =>
    <String, dynamic>{
      'vibracion': instance.vibracion,
      'musica': instance.musica,
      'efectos': instance.efectos,
    };

_PerfilJugador _$PerfilJugadorFromJson(Map<String, dynamic> json) =>
    _PerfilJugador(
      uid: json['uid'] as String,
      nombre: json['nombre'] as String? ?? 'Max',
      apariencia: json['apariencia'] == null
          ? const AparienciaChef()
          : AparienciaChef.fromJson(json['apariencia'] as Map<String, dynamic>),
      monedas: (json['monedas'] as num?)?.toInt() ?? 300,
      xp: (json['xp'] as num?)?.toInt() ?? 0,
      estrellas:
          (json['estrellas'] as Map<String, dynamic>?)?.map(
            (k, e) => MapEntry(k, (e as num).toInt()),
          ) ??
          const <String, int>{},
      mejoras:
          (json['mejoras'] as Map<String, dynamic>?)?.map(
            (k, e) =>
                MapEntry($enumDecode(_$MejoraEnumMap, k), (e as num).toInt()),
          ) ??
          const <Mejora, int>{},
      equipo:
          (json['equipo'] as Map<String, dynamic>?)?.map(
            (k, e) =>
                MapEntry($enumDecode(_$EquipoEnumMap, k), (e as num).toInt()),
          ) ??
          const <Equipo, int>{},
      chiles: (json['chiles'] as num?)?.toInt() ?? 0,
      menus:
          (json['menus'] as List<dynamic>?)?.map((e) => e as String).toList() ??
          const <String>['hamburguesas'],
      pruebas:
          (json['pruebas'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const <String>[],
      truck: json['truck'] == null
          ? const AparienciaTruck()
          : AparienciaTruck.fromJson(json['truck'] as Map<String, dynamic>),
      cosmeticos:
          (json['cosmeticos'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const <String>[],
      sinAnuncios: json['sinAnuncios'] as bool? ?? false,
      anunciosHoy:
          (json['anunciosHoy'] as Map<String, dynamic>?)?.map(
            (k, e) => MapEntry(k, (e as num).toInt()),
          ) ??
          const <String, int>{},
      powerUps:
          (json['powerUps'] as Map<String, dynamic>?)?.map(
            (k, e) =>
                MapEntry($enumDecode(_$PowerUpEnumMap, k), (e as num).toInt()),
          ) ??
          const <PowerUp, int>{
            PowerUp.congelarPaciencia: 1,
            PowerUp.coccionInstantanea: 1,
          },
      partidasJugadas: (json['partidasJugadas'] as num?)?.toInt() ?? 0,
      recordRapida: (json['recordRapida'] as num?)?.toInt() ?? 0,
      ajustes: json['ajustes'] == null
          ? const AjustesJugador()
          : AjustesJugador.fromJson(json['ajustes'] as Map<String, dynamic>),
      chefCreado: json['chefCreado'] as bool? ?? false,
    );

Map<String, dynamic> _$PerfilJugadorToJson(
  _PerfilJugador instance,
) => <String, dynamic>{
  'uid': instance.uid,
  'nombre': instance.nombre,
  'apariencia': instance.apariencia.toJson(),
  'monedas': instance.monedas,
  'xp': instance.xp,
  'estrellas': instance.estrellas,
  'mejoras': instance.mejoras.map((k, e) => MapEntry(_$MejoraEnumMap[k]!, e)),
  'equipo': instance.equipo.map((k, e) => MapEntry(_$EquipoEnumMap[k]!, e)),
  'chiles': instance.chiles,
  'menus': instance.menus,
  'pruebas': instance.pruebas,
  'truck': instance.truck.toJson(),
  'cosmeticos': instance.cosmeticos,
  'sinAnuncios': instance.sinAnuncios,
  'anunciosHoy': instance.anunciosHoy,
  'powerUps': instance.powerUps.map(
    (k, e) => MapEntry(_$PowerUpEnumMap[k]!, e),
  ),
  'partidasJugadas': instance.partidasJugadas,
  'recordRapida': instance.recordRapida,
  'ajustes': instance.ajustes.toJson(),
  'chefCreado': instance.chefCreado,
};

const _$MejoraEnumMap = {
  Mejora.plancha: 'plancha',
  Mejora.freidora: 'freidora',
  Mejora.bebidas: 'bebidas',
  Mejora.lugarPlancha: 'lugarPlancha',
  Mejora.toldo: 'toldo',
  Mejora.letrero: 'letrero',
};

const _$EquipoEnumMap = {
  Equipo.plancha: 'plancha',
  Equipo.freidora: 'freidora',
  Equipo.aguas: 'aguas',
  Equipo.toldo: 'toldo',
  Equipo.letrero: 'letrero',
};

const _$PowerUpEnumMap = {
  PowerUp.congelarPaciencia: 'congelarPaciencia',
  PowerUp.coccionInstantanea: 'coccionInstantanea',
  PowerUp.propinaDoble: 'propinaDoble',
  PowerUp.fuegoRapido: 'chefTurbo',
};
