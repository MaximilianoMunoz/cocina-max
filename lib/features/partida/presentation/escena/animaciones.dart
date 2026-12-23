import 'dart:math' as math;

import 'package:flutter/material.dart';

/// Un reloj que da vueltas y repinta [pintor]: lo comparten el hervor, las
/// chispas, la lumbre y los chorros.
class EnMovimiento extends StatefulWidget {
  const EnMovimiento({
    super.key,
    required this.dura,
    required this.pintor,
    this.tamano = Size.infinite,
  });

  final Duration dura;
  final CustomPainter Function(Animation<double> t) pintor;
  final Size tamano;

  @override
  State<EnMovimiento> createState() => _EnMovimientoState();
}

class _EnMovimientoState extends State<EnMovimiento>
    with SingleTickerProviderStateMixin {
  late final _c = AnimationController(vsync: this, duration: widget.dura)
    ..repeat();

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => IgnorePointer(
    child: CustomPaint(size: widget.tamano, painter: widget.pintor(_c)),
  );
}

/// Azar fijo: el mismo número siempre da lo mismo.
double _azar(int k) {
  final v = math.sin(k * 127.1 + 311.7) * 43758.5453;
  return v - v.floorToDouble();
}

/// El calor de la plancha: la brasa que respira y, en la parrilla, chispitas
/// que suben. En el comal son las lengüitas de fuego de la orilla.
class PintorBrasas extends CustomPainter {
  PintorBrasas(this.t, {required this.comal}) : super(repaint: t);

  final Animation<double> t;
  final bool comal;

  @override
  void paint(Canvas canvas, Size size) {
    if (comal) {
      _lumbre(canvas, size);
      return;
    }
    for (var k = 0; k < 6; k++) {
      final late_ = .5 + .5 * math.sin((t.value + _azar(k)) * math.pi * 2);
      final c = Offset(
        size.width * (.14 + .72 * _azar(k + 20)),
        size.height * (.18 + .66 * _azar(k + 40)),
      );
      final r = size.width * (.12 + .05 * _azar(k + 60));
      canvas.drawCircle(
        c,
        r,
        Paint()
          ..blendMode = BlendMode.plus
          ..shader = RadialGradient(
            colors: [
              Color.fromRGBO(255, 150, 40, .34 * late_),
              const Color.fromRGBO(255, 90, 20, 0),
            ],
          ).createShader(Rect.fromCircle(center: c, radius: r)),
      );
    }
    final chispa = Paint();
    for (var k = 0; k < 7; k++) {
      final fase = (t.value * (1 + k % 2) + _azar(k + 80)) % 1;
      final x =
          size.width * (.1 + .8 * _azar(k + 100)) + math.sin(fase * 9 + k) * 4;
      final y = size.height * (.85 - .95 * fase * (.6 + .4 * _azar(k + 120)));
      chispa.color = Color.fromRGBO(255, 214, 120, (1 - fase) * .95);
      canvas.drawCircle(Offset(x, y), 1.5 * (1 - fase * .5), chispa);
    }
  }

  /// La lumbre que lame la orilla de abajo del comal: lengüitas que se
  /// deshacen hacia la punta.
  void _lumbre(Canvas canvas, Size size) {
    final cx = size.width / 2;
    final cy = size.height / 2;
    for (var k = 0; k < 17; k++) {
      final a = math.pi * (.1 + .8 * k / 16);
      final x = cx + math.cos(a) * size.width * .488;
      final y = cy + math.sin(a) * size.height * .494 + 1.5;
      final late_ =
          .5 +
          .5 *
              math.sin((t.value * (k.isEven ? 2 : 3) + _azar(k)) * math.pi * 2);
      final alto = 5 + 6 * late_;
      final dx = math.cos(a) * 2.4;
      final flama = Path()
        ..moveTo(x - 4.6, y)
        ..quadraticBezierTo(x - 4.4 + dx, y - alto * .55, x + dx, y - alto)
        ..quadraticBezierTo(x + 4.4 + dx, y - alto * .55, x + 4.6, y)
        ..quadraticBezierTo(x, y + 2.6, x - 4.6, y)
        ..close();
      canvas.drawPath(
        flama,
        Paint()
          ..shader = const LinearGradient(
            begin: Alignment.bottomCenter,
            end: Alignment.topCenter,
            stops: [0, .45, 1],
            colors: [Color(0xF2FFE88A), Color(0xD9FF9A2B), Color(0x00FF5A14)],
          ).createShader(Rect.fromLTWH(x - 6, y - alto, 12, alto + 2)),
      );
    }
  }

  @override
  bool shouldRepaint(PintorBrasas old) => old.comal != comal;
}

/// Gotitas de grasa que brincan de la orilla de lo que se está dorando.
class PintorChisporroteo extends CustomPainter {
  PintorChisporroteo(this.t) : super(repaint: t);

  final Animation<double> t;

  @override
  void paint(Canvas canvas, Size size) {
    final cx = size.width / 2;
    final cy = size.height * .56;
    final gota = Paint();
    for (var k = 0; k < 8; k++) {
      final fase = (t.value + _azar(k + 7)) % 1;
      if (fase > .62) continue;
      final f = fase / .62;
      final a = math.pi * 2 * _azar(k + 31);
      final lejos = 1 + .34 * f;
      final x = cx + math.cos(a) * size.width * .46 * lejos;
      final y =
          cy +
          math.sin(a) * size.height * .22 * lejos -
          math.sin(f * math.pi) * size.height * .26;
      gota.color = Color.fromRGBO(255, 236, 170, 1 - f * f);
      canvas.drawCircle(
        Offset(x, y),
        size.width * (.012 + .012 * _azar(k + 61)),
        gota,
      );
    }
  }

  @override
  bool shouldRepaint(PintorChisporroteo old) => false;
}

/// El aceite hirviendo: burbujas que nacen en la superficie, crecen y
/// revientan, con más espuma junto a lo que se fríe.
class PintorHervor extends CustomPainter {
  PintorHervor(this.t, {this.inclina = 0, this.redondo = false})
    : super(repaint: t);

  final Animation<double> t;

  /// Cuánto se corre a la derecha lo de atrás (la tina en perspectiva).
  final double inclina;

  /// El cazo es redondo; la tina, casi cuadrada.
  final bool redondo;

  @override
  void paint(Canvas canvas, Size size) {
    final cx = size.width / 2;
    final cy = size.height / 2;
    final relleno = Paint();
    final orilla = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1;
    for (var k = 0; k < 26; k++) {
      final fase = (t.value * (k % 3 == 0 ? 2 : 1) + _azar(k)) % 1;
      // Más cerca de la orilla, donde se ve el aceite.
      final a = math.pi * 2 * _azar(k + 50);
      final r = .58 + .38 * _azar(k + 90);
      double x;
      double y;
      if (redondo) {
        x = math.cos(a) * r;
        y = math.sin(a) * r;
      } else {
        final m = math.max(math.cos(a).abs(), math.sin(a).abs());
        x = math.cos(a) / m * r;
        y = math.sin(a) / m * r;
      }
      final px = cx + x * cx - y * inclina / 2;
      final py = cy + y * cy;
      final tam = (1.6 + 3.4 * _azar(k + 130)) * math.sqrt(fase);
      final o = fase > .8 ? (1 - fase) / .2 : 1.0;
      relleno.color = Color.fromRGBO(255, 244, 190, .55 * o);
      orilla.color = Color.fromRGBO(255, 253, 236, .95 * o);
      final caja = Rect.fromCenter(
        center: Offset(px, py),
        width: tam * 2,
        height: tam * 1.6,
      );
      canvas
        ..drawOval(caja, relleno)
        ..drawOval(caja, orilla);
    }
  }

  @override
  bool shouldRepaint(PintorHervor old) =>
      old.inclina != inclina || old.redondo != redondo;
}

/// El chorro del agua: de la llave al nivel del vaso, con sus gotitas.
class PintorChorro extends CustomPainter {
  PintorChorro(this.t, this.color) : super(repaint: t);

  final Animation<double> t;
  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final cx = size.width / 2;
    final h = size.height;
    if (h <= 1) return;
    final chorro = Path()..moveTo(cx - 2, 0);
    double ancho(double f) =>
        1.9 + .7 * math.sin((f * 2 - t.value * 3) * math.pi * 2);
    for (var i = 0; i <= 8; i++) {
      final f = i / 8;
      chorro.lineTo(cx - ancho(f), h * f);
    }
    for (var i = 8; i >= 0; i--) {
      final f = i / 8;
      chorro.lineTo(cx + ancho(f), h * f);
    }
    chorro.close();
    canvas
      ..drawPath(chorro, Paint()..color = color)
      ..drawLine(
        Offset(cx - .7, 1),
        Offset(cx - .7, h),
        Paint()
          ..color = const Color(0x99FFFFFF)
          ..strokeWidth = 1,
      );
    final gota = Paint()..color = color;
    for (var k = 0; k < 4; k++) {
      final f = (t.value * 2 + k / 4) % 1;
      final lado = k.isEven ? 1 : -1;
      canvas.drawCircle(
        Offset(cx + lado * (2 + 7 * f), h - math.sin(f * math.pi) * 6),
        1.5 * (1 - f * .6),
        gota,
      );
    }
  }

  @override
  bool shouldRepaint(PintorChorro old) => old.color != color;
}

/// Vapor en nubecitas suaves que suben, crecen y se deshacen.
class PintorVapor extends CustomPainter {
  PintorVapor(this.t, {this.color = const Color(0xFFFFFFFF)})
    : super(repaint: t);

  final Animation<double> t;
  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    for (var k = 0; k < 5; k++) {
      final fase = (t.value + k / 5) % 1;
      final x =
          size.width * (.3 + .4 * _azar(k + 3)) +
          math.sin((fase + _azar(k)) * math.pi * 2) * size.width * .09;
      final y = size.height * (1 - fase * .92);
      final r = size.width * (.1 + .2 * fase);
      final o = math.sin(fase * math.pi) * .5;
      canvas.drawCircle(
        Offset(x, y),
        r,
        Paint()
          ..shader = RadialGradient(
            colors: [
              color.withValues(alpha: o),
              color.withValues(alpha: 0),
            ],
          ).createShader(Rect.fromCircle(center: Offset(x, y), radius: r)),
      );
    }
  }

  @override
  bool shouldRepaint(PintorVapor old) => old.color != color;
}

/// Da la vuelta en el aire cuando [volteada] pasa a verdadero (la carne a
/// la mitad de la cocción).
class Volteo extends StatelessWidget {
  const Volteo({
    super.key,
    required this.volteada,
    required this.alto,
    required this.child,
  });

  final bool volteada;

  /// Qué tanto brinca.
  final double alto;
  final Widget child;

  @override
  Widget build(BuildContext context) => TweenAnimationBuilder<double>(
    key: ValueKey(volteada),
    tween: Tween(begin: volteada ? 0 : 1, end: 1),
    duration: const Duration(milliseconds: 380),
    curve: Curves.easeInOut,
    builder: (context, t, child) {
      if (t >= 1) return child!;
      return Transform.translate(
        offset: Offset(0, -math.sin(t * math.pi) * alto),
        child: Transform.scale(
          scaleY: math.max(.12, math.cos(t * math.pi).abs()),
          child: child,
        ),
      );
    },
    child: child,
  );
}
