import 'dart:ui';

import '../../../jugador/domain/apariencia_chef.dart';
import '../../domain/cocina.dart';
import '../../domain/ingrediente.dart';

/// Medidas de la escena en pantalla, proporcionales al tamaño disponible
/// (diseño base 844 × 390, horizontal). Las posiciones a lo ancho usan la
/// misma escala 0–1 que `DisposicionCocina`, así el chef camina a donde se
/// dibuja cada estación.
class GeometriaPartida {
  GeometriaPartida(Size tamano) : ancho = tamano.width, alto = tamano.height;

  final double ancho;
  final double alto;

  /// Los 40 px laterales del diseño: ahí no va nada que se toque (notch).
  double get margen => ancho * .048;

  double x(double normal) => margen + normal * (ancho - 2 * margen);

  double get finCalle => alto * .47;
  double get finMostrador => alto * .585;
  double get inicioEstaciones => alto * .70;
  double get altoEstaciones => alto - inicioEstaciones;
  double get altoChef => alto * .32;
  double get altoCliente => alto * .3;

  /// Escala respecto al diseño base, para letras y bordes.
  double get escala => alto / 390;
}

/// Qué hace cada toque en la escena. Solo, cooperativo y versus arman la
/// suya con su propio controller; la escena no sabe de cuál viene.
class AccionesPartida {
  const AccionesPartida({
    required this.plancha,
    required this.freidora,
    required this.bebida,
    required this.ingrediente,
    required this.basura,
    required this.plato,
    required this.cliente,
    required this.powerUp,
  });

  final void Function(int lugar) plancha;
  final void Function(int lugar) freidora;
  final void Function(int lugar) bebida;
  final void Function(Ingrediente ingrediente) ingrediente;
  final void Function() basura;
  final void Function(int plato) plato;
  final void Function(int clienteId) cliente;
  final void Function(PowerUp powerUp) powerUp;
}

/// Cómo se ve cada chef de la partida (uno por jugador).
class ChefEnEscena {
  const ChefEnEscena({required this.apariencia, this.nombre, this.jugador});

  final AparienciaChef apariencia;
  final String? nombre;

  /// 1 o 2 en el modo en pareja (color turquesa o rosa); `null` en solo.
  final int? jugador;
}
