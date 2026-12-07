import 'dart:math' as math;
import 'dart:ui';

import '../../domain/cocina.dart';

/// Medidas de la escena en pantalla. El diseño base es 844 × 390
/// (horizontal): [e] es la escala respecto a él. La cocina va pegada abajo
/// con su alto de diseño; si sobra alto (iPad), la calle crece hacia
/// arriba. A lo ancho se usa la escala 0–1 de `DisposicionCocina`.
class GeometriaPartida {
  GeometriaPartida(Size tamano)
    : ancho = tamano.width,
      alto = tamano.height,
      e = math.min(tamano.width / 844, tamano.height / 390);

  final double ancho;
  final double alto;

  /// Escala respecto al diseño base, para tamaños, letras y bordes.
  final double e;

  /// Los 40 px laterales del diseño: ahí no va nada que se toque (notch).
  double get margen => ancho * .048;

  double x(double normal) => margen + normal * (ancho - 2 * margen);

  double anchoDe(Tramo tramo) => x(tramo.fin) - x(tramo.inicio);

  /// La cocina, de la orilla de la ventanilla hasta abajo.
  double get altoCocina => 236 * e;
  double get finCalle => alto - altoCocina;

  /// Fila de atrás (freidora, plancha, platos y bebidas) sobre la barra.
  double get topTrasera => finCalle + 12 * e;
  double get altoTrasera => 126 * e;

  /// Fila de enfrente (postres, carne cruda, verduras, salsas y basura) en
  /// la orilla de madera.
  double get topDelantera => finCalle + 146 * e;
  double get altoDelantera => 86 * e;

  double get altoCliente => 118 * e;
  double get altoBurbuja => 74 * e;

  /// La charola de espera, sobre el filo de la ventanilla, casi toda en la
  /// barra (más arriba le taparía la cara a los clientes bajitos).
  Rect get charola => Rect.fromLTWH(
    x(DisposicionCocina.charola.inicio),
    finCalle - 12 * e,
    anchoDe(DisposicionCocina.charola),
    40 * e,
  );

  /// La tabla de armado; con charola baja un poco para dejarle lugar.
  Rect tablaDeArmado({required bool conCharola}) {
    final r = trasera(DisposicionCocina.platos);
    return conCharola
        ? Rect.fromLTRB(r.left, r.top + 20 * e, r.right, r.bottom)
        : r;
  }

  /// Rectángulo de un tramo de la fila de atrás.
  Rect trasera(Tramo tramo) =>
      Rect.fromLTWH(x(tramo.inicio), topTrasera, anchoDe(tramo), altoTrasera);

  /// Rectángulo de un tramo de la fila de enfrente.
  Rect delantera(Tramo tramo) => Rect.fromLTWH(
    x(tramo.inicio),
    topDelantera,
    anchoDe(tramo),
    altoDelantera,
  );
}

/// Qué hace cada toque en la escena. Solo, cooperativo y versus arman la
/// suya con su propio controller; la escena no sabe de cuál viene.
class AccionesPartida {
  const AccionesPartida({required this.tocar, required this.powerUp});

  final void Function(AccionCocina accion) tocar;
  final void Function(PowerUp powerUp) powerUp;
}
