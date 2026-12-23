/// La mesa de la cocina en perspectiva: todo lo que va encima se dibuja con
/// las mismas líneas de fuga, para que se vea como una sola mesa vista
/// desde el lado del cocinero (rediseño del 2026-12-23).
library;

import 'dart:math' as math;

import '../arte_comun.dart';

/// Un punto en la pantalla (en las unidades del diseño).
typedef Punto = ({double x, double y});

/// Pasa de la mesa a la pantalla. Un lugar de la mesa se da con [u] (a lo
/// ancho, medido en la orilla de enfrente), `v` (0 la orilla de enfrente, 1
/// la de atrás; negativo, la repisa de abajo) y `z` (alto sobre la mesa).
class Perspectiva {
  const Perspectiva({
    required this.centro,
    this.fondo = .86,
    this.atras = 21,
    this.enfrente = 152,
  });

  /// La x a donde se juntan las líneas (el centro de la pantalla).
  final double centro;

  /// Qué tan chico se ve lo de hasta atrás respecto a lo de enfrente.
  final double fondo;

  /// La y de la orilla de atrás y de la de enfrente.
  final double atras;
  final double enfrente;

  double get _fuga => (atras - enfrente * fondo) / (1 - fondo);

  /// Escala de lo que está a esa profundidad.
  double escala(double v) => 1 / (1 + (1 / fondo - 1) * v);

  double y(double v) => _fuga + (enfrente - _fuga) * escala(v);

  Punto p(double u, double v, [double z = 0]) {
    final s = escala(v);
    return (x: centro + (u - centro) * s, y: y(v) - z * s);
  }

  /// La profundidad `v` que cae en la [y] de la pantalla.
  double profundidad(double y) {
    final s = (y - _fuga) / (enfrente - _fuga);
    return (1 / s - 1) / (1 / fondo - 1);
  }

  /// Rectángulo acostado en la mesa (a la altura [z]) con esquinas de
  /// radio [r], como `d` de un `<path>`.
  String losa(
    double u0,
    double u1,
    double v0,
    double v1, {
    double z = 0,
    double r = 0,
  }) => redondeado([p(u0, v1, z), p(u1, v1, z), p(u1, v0, z), p(u0, v0, z)], r);

  /// Raya de la mesa entre dos puntos.
  String raya(double u0, double v0, double u1, double v1, [double z = 0]) =>
      'M${pt(p(u0, v0, z))}L${pt(p(u1, v1, z))}';

  /// Caja acostada en la mesa, de [z0] a [z1] de alto: su sombra, los lados
  /// que se alcanzan a ver ([lado]), el frente ([frente]) y la tapa
  /// ([tapa]), con el contorno en [linea].
  String caja(
    double u0,
    double u1,
    double v0,
    double v1, {
    double z0 = 0,
    required double z1,
    double r = 8,
    required String lado,
    required String frente,
    required String tapa,
    required String linea,
    double grosor = 1.8,
    bool sombra = true,
  }) {
    final b = StringBuffer();
    if (sombra) b.write(sombraDe(u0, u1, v0, v1, z: z0));
    final borde =
        'stroke="$linea" stroke-width="$grosor" stroke-linejoin="round"';
    // El cuerpo: la misma losa abajo y arriba, unidas por los costados; solo
    // asoma el que da al centro.
    b.write(
      '<path d="${losa(u0, u1, v0, v1, z: z0, r: r)}" fill="$lado" $borde/>',
    );
    for (final u in [u0, u1]) {
      b.write(
        '<path d="M${pt(p(u, v0 + .06, z0))}L${pt(p(u, v1 - .06, z0))}L${pt(p(u, v1 - .06, z1))}L${pt(p(u, v0 + .06, z1))}Z" fill="$lado"/>',
      );
    }
    // El frente sigue la curva de las esquinas de la tapa.
    final a = p(u0, v0, z1);
    final c = p(u1, v0, z1);
    final h = p(u0, v0, z0).y - a.y;
    final ri = _hacia(a, p(u0, v1, z1), r);
    final rd = _hacia(c, p(u1, v1, z1), r);
    b
      ..write(
        '<path d="M${pt(ri)}Q${pt(a)} ${n(a.x + r)} ${n(a.y)}H${n(c.x - r)}Q${pt(c)} ${pt(rd)}V${n(rd.y + h)}Q${n(c.x)} ${n(c.y + h)} ${n(c.x - r)} ${n(c.y + h)}H${n(a.x + r)}Q${n(a.x)} ${n(a.y + h)} ${n(ri.x)} ${n(ri.y + h)}Z" fill="$frente" $borde/>',
      )
      ..write(
        '<path d="${losa(u0, u1, v0, v1, z: z1, r: r)}" fill="$tapa" $borde/>',
      );
    return b.toString();
  }

  /// La sombra que deja algo sobre la mesa: un poco más grande y corrida
  /// hacia abajo a la derecha (la luz viene de la ventanilla).
  String sombraDe(
    double u0,
    double u1,
    double v0,
    double v1, {
    double z = 0,
    double fuerza = 1,
  }) => [
    for (final (crece, o) in const [(9.0, .07), (6.0, .09), (3.0, .12)])
      '<path d="${losa(u0 - crece * .5, u1 + crece, v0 - crece / 150, v1, z: z, r: 11)}" fill="#3A1606" opacity="${(o * fuerza).toStringAsFixed(2)}"/>',
  ].join();
}

String pt(Punto a) => '${n(a.x)} ${n(a.y)}';

/// Polígono cerrado con las esquinas redondas de radio [r].
String redondeado(List<Punto> puntos, double r) {
  if (r <= 0) return 'M${puntos.map(pt).join('L')}Z';
  final b = StringBuffer();
  for (var i = 0; i < puntos.length; i++) {
    final c = puntos[i];
    final antes = _hacia(c, puntos[(i - 1 + puntos.length) % puntos.length], r);
    final luego = _hacia(c, puntos[(i + 1) % puntos.length], r);
    b.write('${i == 0 ? 'M' : 'L'}${pt(antes)}Q${pt(c)} ${pt(luego)}');
  }
  return '${b}Z';
}

Punto _hacia(Punto a, Punto b, double r) {
  final largo = math.sqrt(math.pow(b.x - a.x, 2) + math.pow(b.y - a.y, 2));
  final t = largo == 0 ? 0.0 : math.min(.5, r / largo);
  return (x: a.x + (b.x - a.x) * t, y: a.y + (b.y - a.y) * t);
}
