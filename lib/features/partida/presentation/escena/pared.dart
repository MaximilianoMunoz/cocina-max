import 'package:flutter/material.dart';

import '../../../../app/tema/colores.dart';
import 'geometria.dart';
import 'zona_calle.dart' show cambioAFiesta;

/// Los colores de la pared de la cocina: oscuros y tranquilos a propósito,
/// para que la comida resalte (pedido del usuario, 2026-12-20).
typedef _Pared = ({Color arriba, Color abajo, Color dibujo, Color junta});

const _talavera = (
  arriba: Color(0xFF1C6A67),
  abajo: Color(0xFF13504F),
  dibujo: Color(0x8C2A8580),
  junta: Color(0x8C0F4746),
);
const _cantina = (
  arriba: Color(0xFF8A3E2A),
  abajo: Color(0xFF63281B),
  dibujo: Color(0x66B0573D),
  junta: Color(0x99501E14),
);
const _neon = (
  arriba: Color(0xFF33204A),
  abajo: Color(0xFF1F1230),
  dibujo: Color(0x40FF5FB0),
  junta: Color(0x33FF5FB0),
);
const _fiesta = (
  arriba: Color(0xFF5B1C78),
  abajo: Color(0xFF3B0F57),
  dibujo: Color(0x8C7A2C98),
  junta: Color(0x8C2E0A45),
);

/// La pared de atrás en su estilo (talavera, cantina o neón), con luz cálida
/// de arriba, y la barra de madera enfrente. En la Hora de fiesta la pared
/// se pinta de morado.
class ParedYBarra extends StatelessWidget {
  const ParedYBarra({
    super.key,
    required this.g,
    this.estilo = 'talavera',
    this.fiesta = false,
  });

  final GeometriaPartida g;
  final String estilo;
  final bool fiesta;

  @override
  Widget build(BuildContext context) => Stack(
    fit: StackFit.expand,
    children: [
      RepaintBoundary(
        child: CustomPaint(painter: _PintaPared(g, estilo, fiesta: false)),
      ),
      AnimatedOpacity(
        opacity: fiesta ? 1 : 0,
        duration: cambioAFiesta,
        child: RepaintBoundary(
          child: CustomPaint(painter: _PintaPared(g, estilo, fiesta: true)),
        ),
      ),
      RepaintBoundary(child: CustomPaint(painter: _PintaBarra(g))),
    ],
  );
}

class _PintaPared extends CustomPainter {
  _PintaPared(this.g, this.estilo, {required this.fiesta});

  final GeometriaPartida g;
  final String estilo;
  final bool fiesta;

  @override
  void paint(Canvas canvas, Size size) {
    final e = g.e;
    final colores = fiesta
        ? _fiesta
        : switch (estilo) {
            'cantina' => _cantina,
            'neon' => _neon,
            _ => _talavera,
          };
    final alto = g.topDelantera - g.finCalle;
    final pared = Rect.fromLTWH(0, 0, size.width, alto);
    canvas.drawRect(
      pared,
      Paint()
        ..shader = LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [colores.arriba, colores.abajo],
        ).createShader(pared),
    );
    final junta = Paint()
      ..color = colores.junta
      ..strokeWidth = 1.2 * e;
    if (estilo == 'cantina' && !fiesta) {
      _ladrillos(canvas, pared, colores, junta, e);
    } else if (estilo == 'neon' && !fiesta) {
      _tubos(canvas, pared, junta, e);
    } else {
      _azulejos(canvas, pared, colores, junta, e);
    }

    // Luz cálida que baja de tres lámparas y la sombra de abajo.
    for (final x in const [.18, .5, .82]) {
      final luz = Rect.fromCenter(
        center: Offset(size.width * x, 10 * e),
        width: size.width * .42,
        height: 200 * e,
      );
      canvas.drawRect(
        luz.intersect(pared),
        Paint()
          ..shader = RadialGradient(
            stops: const [0, .55, 1],
            colors: fiesta
                ? const [
                    Color(0x80FF9AE0),
                    Color(0x24FF6FC8),
                    Color(0x00FF6FC8),
                  ]
                : const [
                    Color(0x6BFFE9B0),
                    Color(0x24FFE0A0),
                    Color(0x00FFE0A0),
                  ],
          ).createShader(luz),
      );
    }
    final pie = Rect.fromLTWH(0, alto - 42 * e, size.width, 42 * e);
    canvas.drawRect(
      pie,
      Paint()
        ..shader = const LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Color(0x001A0A05), Color(0x521A0A05)],
        ).createShader(pie),
    );
    _cenefa(canvas, size.width, e);
  }

  void _azulejos(
    Canvas canvas,
    Rect pared,
    _Pared colores,
    Paint junta,
    double e,
  ) {
    final lado = 30 * e;
    final hoja = Paint()..color = colores.dibujo;
    for (var x = 0.0; x < pared.width; x += lado) {
      canvas.drawLine(Offset(x, 0), Offset(x, pared.height), junta);
      for (var y = 11 * e; y < pared.height; y += lado) {
        final c = Offset(x + lado / 2, y + lado / 2);
        for (final d in const [
          Offset(0, -.2),
          Offset(.2, 0),
          Offset(0, .2),
          Offset(-.2, 0),
        ]) {
          canvas.drawCircle(c + d * lado, lado * .12, hoja);
        }
      }
    }
    for (var y = 11 * e; y < pared.height; y += lado) {
      canvas.drawLine(Offset(0, y), Offset(pared.width, y), junta);
    }
  }

  void _ladrillos(
    Canvas canvas,
    Rect pared,
    _Pared colores,
    Paint junta,
    double e,
  ) {
    final alto = 17 * e;
    final ancho = 38 * e;
    final claro = Paint()..color = colores.dibujo;
    var fila = 0;
    for (var y = 11 * e; y < pared.height; y += alto, fila++) {
      canvas.drawLine(Offset(0, y), Offset(pared.width, y), junta);
      var k = 0;
      for (
        var x = fila.isEven ? 0.0 : -ancho / 2;
        x < pared.width;
        x += ancho, k++
      ) {
        if ((k * 3 + fila * 5) % 4 == 0) {
          canvas.drawRect(
            Rect.fromLTWH(x + 1.5, y + 1.5, ancho - 3, alto - 3),
            claro,
          );
        }
        canvas.drawLine(Offset(x, y), Offset(x, y + alto), junta);
      }
    }
  }

  void _tubos(Canvas canvas, Rect pared, Paint junta, double e) {
    for (var x = 0.0; x < pared.width; x += 28 * e) {
      canvas.drawLine(Offset(x, 0), Offset(x, pared.height), junta);
    }
    for (final (y, color) in [
      (26.0 * e, const Color(0xFF3FE0D0)),
      (36.0 * e, const Color(0xFFFF5FB0)),
    ]) {
      final a = Offset(pared.width * .04, y);
      final b = Offset(pared.width * .96, y);
      canvas
        ..drawLine(
          a,
          b,
          Paint()
            ..color = color.withValues(alpha: .28)
            ..strokeWidth = 9 * e
            ..strokeCap = StrokeCap.round,
        )
        ..drawLine(
          a,
          b,
          Paint()
            ..color = Color.lerp(color, Colors.white, .5)!
            ..strokeWidth = 2.4 * e
            ..strokeCap = StrokeCap.round,
        );
    }
  }

  /// La tira de talavera de colores, justo abajo de la barra de los
  /// clientes.
  void _cenefa(Canvas canvas, double ancho, double e) {
    final y = 11 * e;
    final alto = 13 * e;
    final paso = 22 * e;
    canvas.drawRect(
      Rect.fromLTWH(0, y, ancho, alto),
      Paint()..color = const Color(0xFFFFF6E2),
    );
    final azul = Paint()..color = const Color(0xFF2D8FB5);
    final rosa = Paint()..color = CocinaColores.rosaMexicano;
    final oro = Paint()..color = CocinaColores.amarilloMostaza;
    final cy = y + alto / 2;
    for (var x = 0.0; x < ancho + paso; x += paso) {
      canvas
        ..drawCircle(Offset(x, cy), 2.6 * e, rosa)
        ..drawPath(
          Path()
            ..moveTo(x + paso / 2, cy - 5.5 * e)
            ..lineTo(x + paso / 2 + 6 * e, cy)
            ..lineTo(x + paso / 2, cy + 5.5 * e)
            ..lineTo(x + paso / 2 - 6 * e, cy)
            ..close(),
          azul,
        )
        ..drawCircle(Offset(x + paso / 2, cy), 2 * e, oro);
    }
    final sombra = Rect.fromLTWH(0, y, ancho, 9 * e);
    canvas
      ..drawRect(
        sombra,
        Paint()
          ..shader = const LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0x662A0D08), Color(0x002A0D08)],
          ).createShader(sombra),
      )
      ..drawRect(
        Rect.fromLTWH(0, y + alto, ancho, 1.5 * e),
        Paint()..color = const Color(0x591A0A05),
      );
  }

  @override
  bool shouldRepaint(_PintaPared old) =>
      old.g.ancho != g.ancho ||
      old.g.alto != g.alto ||
      old.estilo != estilo ||
      old.fiesta != fiesta;
}

/// La orilla de madera donde están las charolas y los tazones.
class _PintaBarra extends CustomPainter {
  _PintaBarra(this.g);

  final GeometriaPartida g;

  @override
  void paint(Canvas canvas, Size size) {
    final e = g.e;
    final top = g.topDelantera - g.finCalle - 8 * e;
    final madera = Rect.fromLTWH(0, top, size.width, size.height - top);
    canvas.drawRect(
      madera,
      Paint()
        ..shader = const LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          stops: [0, .12, 1],
          colors: [Color(0xFFE0A060), Color(0xFFC98245), Color(0xFF8E4E22)],
        ).createShader(madera),
    );
    canvas.drawLine(
      Offset(0, top + 1.2 * e),
      Offset(size.width, top + 1.2 * e),
      Paint()
        ..color = const Color(0xE6FFE0AE)
        ..strokeWidth = 2.2 * e,
    );
    final veta = Paint()
      ..color = const Color(0x667A3F1A)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.2 * e;
    for (var y = top + 30 * e; y < size.height; y += 30 * e) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), veta);
    }
    for (final (x, y, w) in const [
      (.07, 15.0, .24),
      (.5, 45.0, .33),
      (.18, 76.0, .17),
      (.66, 80.0, .16),
    ]) {
      canvas.drawPath(
        Path()
          ..moveTo(size.width * x, top + y * e)
          ..quadraticBezierTo(
            size.width * (x + w / 2),
            top + (y + 6) * e,
            size.width * (x + w),
            top + y * e,
          ),
        veta,
      );
    }
  }

  @override
  bool shouldRepaint(_PintaBarra old) =>
      old.g.ancho != g.ancho || old.g.alto != g.alto;
}
