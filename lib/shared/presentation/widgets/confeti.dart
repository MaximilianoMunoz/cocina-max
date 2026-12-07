import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';

import '../../../app/tema/colores.dart';

/// Confeti de fiesta: dos cañonazos desde las esquinas de abajo y después
/// una lluvia que no para. Todo sale del tiempo transcurrido (sin estado
/// por papelito), así que cuesta poco.
class Confeti extends StatefulWidget {
  const Confeti({super.key, this.cantidad = 140});

  final int cantidad;

  @override
  State<Confeti> createState() => _ConfetiState();
}

class _ConfetiState extends State<Confeti> with SingleTickerProviderStateMixin {
  final _segundos = ValueNotifier(0.0);
  late final Ticker _ticker = createTicker(
    (t) => _segundos.value = t.inMicroseconds / 1e6,
  );
  late final List<_Papelito> _papelitos = _Papelito.crear(widget.cantidad);

  @override
  void initState() {
    super.initState();
    _ticker.start();
  }

  @override
  void dispose() {
    _ticker.dispose();
    _segundos.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => IgnorePointer(
    child: RepaintBoundary(
      child: CustomPaint(
        painter: _PintaConfeti(_papelitos, _segundos),
        size: Size.infinite,
      ),
    ),
  );
}

class _Papelito {
  _Papelito({
    required this.canon,
    required this.x0,
    required this.vx,
    required this.vy,
    required this.retraso,
    required this.giro,
    required this.vaiven,
    required this.color,
    required this.redondo,
    required this.tam,
  });

  /// `true` = sale de un cañón; `false` = cae de arriba.
  final bool canon;
  final double x0;
  final double vx;
  final double vy;
  final double retraso;
  final double giro;
  final double vaiven;
  final Color color;
  final bool redondo;
  final double tam;

  static const _colores = [
    CocinaColores.rojoJitomate,
    CocinaColores.amarilloMostaza,
    CocinaColores.turquesaTalavera,
    CocinaColores.rosaMexicano,
    CocinaColores.verdeAguacate,
    CocinaColores.naranjaPapaya,
    CocinaColores.cremaTortilla,
  ];

  static List<_Papelito> crear(int n) {
    final azar = math.Random(7);
    double entre(double a, double b) => a + azar.nextDouble() * (b - a);
    return [
      for (var i = 0; i < n; i++)
        if (i < n * .45)
          _Papelito(
            canon: true,
            x0: i.isEven ? .02 : .98,
            vx: (i.isEven ? 1 : -1) * entre(.15, .55),
            vy: -entre(1.1, 1.9),
            retraso: entre(0, .25),
            giro: entre(-9, 9),
            vaiven: entre(0, .02),
            color: _colores[i % _colores.length],
            redondo: azar.nextDouble() < .25,
            tam: entre(6, 11),
          )
        else
          _Papelito(
            canon: false,
            x0: entre(0, 1),
            vx: 0,
            vy: entre(.16, .3),
            retraso: entre(.4, 4.4),
            giro: entre(-6, 6),
            vaiven: entre(.01, .04),
            color: _colores[i % _colores.length],
            redondo: azar.nextDouble() < .25,
            tam: entre(6, 10),
          ),
    ];
  }
}

class _PintaConfeti extends CustomPainter {
  _PintaConfeti(this.papelitos, this.segundos) : super(repaint: segundos);

  final List<_Papelito> papelitos;
  final ValueNotifier<double> segundos;

  static const _gravedad = 1.6;

  /// La lluvia se repite cada tantos segundos.
  static const _ciclo = 4.4;

  @override
  void paint(Canvas canvas, Size size) {
    final ahora = segundos.value;
    final pintura = Paint();
    for (final p in papelitos) {
      var t = ahora - p.retraso;
      if (t < 0) continue;
      double x;
      double y;
      if (p.canon) {
        if (t > 4.5) continue;
        x =
            p.x0 +
            p.vx * math.min(t, 1.2) +
            math.sin(t * 3 + p.giro) * p.vaiven;
        y = 1 + p.vy * t + _gravedad * t * t / 2;
        // Ya bajando, flota como papel.
        if (t > .8) y = math.min(y, 1 + p.vy * .8 + .5 + (t - .8) * .25);
      } else {
        t %= _ciclo;
        x = p.x0 + math.sin(t * 3 + p.x0 * 10) * p.vaiven;
        y = -.05 + p.vy * t;
      }
      if (y > 1.1 || x < -.1 || x > 1.1) continue;
      pintura.color = p.color;
      canvas
        ..save()
        ..translate(x * size.width, y * size.height)
        ..rotate(t * p.giro);
      if (p.redondo) {
        canvas.drawCircle(Offset.zero, p.tam * .4, pintura);
      } else {
        // El coseno del giro simula que el papelito voltea.
        final ancho = p.tam * math.cos(t * p.giro * .7).abs().clamp(.25, 1);
        canvas.drawRect(
          Rect.fromCenter(
            center: Offset.zero,
            width: ancho,
            height: p.tam * .5,
          ),
          pintura,
        );
      }
      canvas.restore();
    }
  }

  @override
  bool shouldRepaint(_PintaConfeti old) => false;
}
