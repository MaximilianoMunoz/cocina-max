import 'package:freezed_annotation/freezed_annotation.dart';

import 'ingrediente.dart';
import 'pedido.dart';

part 'cocina.freezed.dart';
part 'cocina.g.dart';

enum EstadoCoccion { crudo, cocinando, listo, quemandose, quemado }

/// Algo que se está cocinando (carne, papas, aros) o llenando (bebida).
@freezed
abstract class Coccion with _$Coccion {
  const factory Coccion({
    required Ingrediente ingrediente,
    @Default(0.0) double segundos,
  }) = _Coccion;

  factory Coccion.fromJson(Map<String, dynamic> json) =>
      _$CoccionFromJson(json);
}

/// Lo que hay sobre las estaciones y el mostrador.
@freezed
abstract class Cocina with _$Cocina {
  const factory Cocina({
    /// Lugares de la plancha (`null` = vacío).
    required List<Coccion?> plancha,

    /// Una canastilla por ingrediente de freidora del nivel.
    required List<Coccion?> freidora,

    /// Un despachador por bebida del nivel (vaso llenándose o lleno).
    required List<Coccion?> bebidas,

    /// Los platos de armado del mostrador.
    required List<Plato> platos,
    int? platoSeleccionado,
  }) = _Cocina;

  factory Cocina.fromJson(Map<String, dynamic> json) => _$CocinaFromJson(json);
}

/// Un toque del jugador que el chef va a cumplir cuando llegue.
@freezed
sealed class AccionCocina with _$AccionCocina {
  /// Poner carne, sacarla lista o tirarla quemada.
  const factory AccionCocina.plancha(int lugar) = AccionPlancha;

  /// Igual que la plancha, para papas o aros.
  const factory AccionCocina.freidora(int lugar) = AccionFreidora;

  /// Empezar a llenar un vaso o servirlo lleno.
  const factory AccionCocina.bebida(int lugar) = AccionBebida;

  /// Pan, verduras, queso, salsas y postres: directo al plato.
  const factory AccionCocina.ingrediente(Ingrediente ingrediente) =
      AccionIngrediente;

  /// Tirar el plato seleccionado.
  const factory AccionCocina.basura() = AccionBasura;

  const factory AccionCocina.entregar({
    required int plato,
    required int clienteId,
  }) = AccionEntregar;

  factory AccionCocina.fromJson(Map<String, dynamic> json) =>
      _$AccionCocinaFromJson(json);
}

/// Un chef en la cocina: dónde está (0 = izquierda, 1 = derecha) y lo que le
/// falta por hacer, en orden.
@freezed
abstract class Chef with _$Chef {
  const factory Chef({
    @Default(.5) double x,
    @Default(<AccionCocina>[]) List<AccionCocina> cola,
  }) = _Chef;

  factory Chef.fromJson(Map<String, dynamic> json) => _$ChefFromJson(json);
}

enum PowerUp { congelarPaciencia, coccionInstantanea, propinaDoble, chefTurbo }

/// Lo que cambian las mejoras compradas (y el nivel) en una partida.
@freezed
abstract class Modificadores with _$Modificadores {
  const factory Modificadores({
    @Default(3) int lugaresPlancha,

    /// Multiplica la velocidad de cocción / llenado (1.15 = 15 % más rápido).
    @Default(1.0) double velocidadPlancha,
    @Default(1.0) double velocidadFreidora,
    @Default(1.0) double velocidadBebidas,
    @Default(1.0) double paciencia,
    @Default(1.0) double propina,
  }) = _Modificadores;

  factory Modificadores.fromJson(Map<String, dynamic> json) =>
      _$ModificadoresFromJson(json);
}

enum TipoEvento {
  cobro,
  propina,
  combo,
  quemado,
  basura,
  equivocado,
  seFue,
  sinPlato,
  powerUp,
}

/// Algo que la pantalla muestra flotando un momento ("+$25", "¡Se quemó!").
@freezed
abstract class EventoPartida with _$EventoPartida {
  const factory EventoPartida({
    required int id,
    required TipoEvento tipo,

    /// Dónde ocurrió, en la misma escala que `DisposicionCocina`.
    required double x,

    /// `true` = sobre la fila de clientes; `false` = en la cocina.
    @Default(false) bool enClientes,
    @Default(0) int valor,
    @Default(0.0) double edad,
  }) = _EventoPartida;

  factory EventoPartida.fromJson(Map<String, dynamic> json) =>
      _$EventoPartidaFromJson(json);
}

/// Dónde está cada cosa a lo ancho de la cocina (0 a 1). Las reglas lo usan
/// para saber cuánto camina el chef y la pantalla para dibujar en el mismo
/// lugar.
abstract final class DisposicionCocina {
  static const bebidas = (inicio: .05, fin: .17);
  static const freidora = (inicio: .19, fin: .31);
  static const plancha = (inicio: .33, fin: .55);
  static const pan = (inicio: .57, fin: .66);
  static const verduras = (inicio: .68, fin: .88);
  static const postres = (inicio: .89, fin: .95);
  static const basura = .975;

  /// Centros de los platos de armado sobre el mostrador.
  static const platos = [.38, .5, .62];

  /// Centro del lugar [i] de [n] repartidos en un tramo.
  static double centro(({double inicio, double fin}) tramo, int i, int n) {
    final ancho = (tramo.fin - tramo.inicio) / n;
    return tramo.inicio + ancho * (i + .5);
  }

  /// Centro del lugar [lugar] de la fila de [lugares] clientes.
  static double cliente(int lugar, int lugares) =>
      centro((inicio: .06, fin: .94), lugar, lugares);
}
