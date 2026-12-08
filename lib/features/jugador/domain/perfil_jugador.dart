import 'package:freezed_annotation/freezed_annotation.dart';

import '../../partida/domain/cocina.dart';
import 'apariencia_chef.dart';
import '../../truck/domain/apariencia_truck.dart';
import 'equipo.dart';

part 'perfil_jugador.freezed.dart';
part 'perfil_jugador.g.dart';

/// Mejoras de antes (niveles 0 a 5). Ya no se compran: al abrir el perfil
/// se pasan a [Equipo] (`ReglasProgreso.migrar`).
enum Mejora {
  /// Cocina la carne más rápido.
  plancha,

  /// Fríe papas y aros más rápido.
  freidora,

  /// Llena los vasos más rápido.
  bebidas,

  /// Un lugar más en la plancha.
  lugarPlancha,

  /// Toldo más grande: los clientes aguantan más.
  toldo,

  /// Letrero de neón: más propina.
  letrero,
}

@freezed
abstract class AjustesJugador with _$AjustesJugador {
  const factory AjustesJugador({
    @Default(true) bool vibracion,
    @Default(true) bool musica,
    @Default(true) bool efectos,
  }) = _AjustesJugador;

  factory AjustesJugador.fromJson(Map<String, dynamic> json) =>
      _$AjustesJugadorFromJson(json);
}

/// Todo lo que el jugador acumula entre partidas.
@freezed
abstract class PerfilJugador with _$PerfilJugador {
  const factory PerfilJugador({
    required String uid,
    @Default('Max') String nombre,
    @Default(AparienciaChef()) AparienciaChef apariencia,

    /// Para gastar en mejoras y power-ups. Se empieza con algo para probar.
    @Default(300) int monedas,
    @Default(0) int xp,

    /// Mejor resultado por nivel (id del nivel → estrellas, 0 a 3).
    @Default(<String, int>{}) Map<String, int> estrellas,
    @Default(<Mejora, int>{}) Map<Mejora, int> mejoras,

    /// Pieza de cada equipo que se tiene (0, 1 o 2).
    @Default(<Equipo, int>{}) Map<Equipo, int> equipo,

    /// Chiles de oro: la moneda que también se compra con dinero.
    @Default(0) int chiles,

    /// Menús que tiene (nombres de `Menu`).
    @Default(<String>['hamburguesas']) List<String> menus,

    /// Menús que ya probó gratis (una partida de prueba cada uno).
    @Default(<String>[]) List<String> pruebas,

    /// Cómo se ve su truck por fuera y su cocina por dentro.
    @Default(AparienciaTruck()) AparienciaTruck truck,

    /// Cosméticos comprados (`pintura:dorada`, `adorno:pinata`…).
    @Default(<String>[]) List<String> cosmeticos,

    /// Ya no ve anuncios entre partidas (lo compró).
    @Default(false) bool sinAnuncios,

    /// Anuncios con recompensa vistos hoy: `{dia, monedas, chiles}`.
    @Default(<String, int>{}) Map<String, int> anunciosHoy,
    @Default(<PowerUp, int>{
      PowerUp.congelarPaciencia: 1,
      PowerUp.coccionInstantanea: 1,
    })
    Map<PowerUp, int> powerUps,
    @Default(0) int partidasJugadas,

    /// Récord de monedas en partida rápida.
    @Default(0) int recordRapida,
    @Default(AjustesJugador()) AjustesJugador ajustes,

    /// Ya pasó por el creador de chef (la primera vez se le manda ahí).
    @Default(false) bool chefCreado,
  }) = _PerfilJugador;

  factory PerfilJugador.fromJson(Map<String, dynamic> json) =>
      _$PerfilJugadorFromJson(json);
}
