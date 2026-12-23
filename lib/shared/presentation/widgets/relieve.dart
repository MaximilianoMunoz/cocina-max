import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../../app/tema/tonos.dart';

/// Superficie con volumen: contorno delgado en su tono oscuro, luz arriba,
/// sombra dura abajo. Es el cuerpo de los botones y de lo que se toca.
/// [hundido] la baja hasta su sombra.
class Relieve extends StatelessWidget {
  const Relieve({
    super.key,
    required this.tonos,
    this.radio,
    this.hundido = false,
    this.redondo = false,
    this.child,
  });

  final Tonos tonos;

  /// Sin él sale del alto, como en el diseño.
  final double? radio;
  final bool hundido;
  final bool redondo;
  final Widget? child;

  @override
  Widget build(BuildContext context) => CustomPaint(
    painter: _PintorRelieve(tonos, redondo ? 999 : radio, hundido),
    child: Transform.translate(
      offset: Offset(0, hundido ? 3 : 0),
      child: child,
    ),
  );
}

class _PintorRelieve extends CustomPainter {
  const _PintorRelieve(this.t, this.radio, this.hundido);

  final Tonos t;
  final double? radio;
  final bool hundido;

  @override
  void paint(Canvas canvas, Size size) {
    final r = math.min(
      radio ?? math.min(20, size.height / 2.6),
      size.shortestSide / 2,
    );
    final caja = RRect.fromRectAndRadius(
      Offset.zero & size,
      Radius.circular(r.toDouble()),
    );
    final cuerpo = hundido ? caja.shift(const Offset(0, 3)) : caja;
    final dentro = cuerpo.deflate(2);
    canvas
      ..drawRRect(
        caja.shift(const Offset(0, 6)),
        Paint()
          ..color = const Color(0x401A0A05)
          ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 4),
      )
      ..drawRRect(caja.shift(const Offset(0, 4)), Paint()..color = t.linea)
      ..drawRRect(cuerpo, Paint()..color = t.linea)
      ..drawRRect(
        dentro,
        Paint()
          ..shader = LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [t.luz, t.base, t.base, t.sombra],
            stops: const [0, .46, .78, 1],
          ).createShader(dentro.outerRect),
      )
      ..drawDRRect(
        dentro,
        _orilla(dentro, 2, 0),
        Paint()..color = const Color(0x8CFFFFFF),
      )
      ..drawDRRect(dentro, _orilla(dentro, 0, 3), Paint()..color = t.sombra);
  }

  /// La caja de adentro menos una orilla de [arriba] o de [abajo]: lo que
  /// sobra es el brillo o la sombra, con la curva de las esquinas.
  RRect _orilla(RRect r, double arriba, double abajo) =>
      RRect.fromLTRBAndCorners(
        r.left,
        r.top + arriba,
        r.right,
        r.bottom - abajo,
        topLeft: r.tlRadius,
        topRight: r.trRadius,
        bottomLeft: r.blRadius,
        bottomRight: r.brRadius,
      );

  @override
  bool shouldRepaint(_PintorRelieve old) =>
      old.t != t || old.radio != radio || old.hundido != hundido;
}

/// Algo que se presiona: avisa a [builder] mientras está hundido. Sin
/// [alPresionar] no responde.
class Presionable extends StatefulWidget {
  const Presionable({
    super.key,
    required this.alPresionar,
    required this.builder,
    this.etiqueta,
    this.elegido,
  });

  final VoidCallback? alPresionar;
  final Widget Function(BuildContext context, bool hundido) builder;

  /// Lo que lee el lector de pantalla en lugar de lo de adentro.
  final String? etiqueta;
  final bool? elegido;

  @override
  State<Presionable> createState() => _PresionableState();
}

class _PresionableState extends State<Presionable> {
  // Estado visual del gesto, no de la app: no va en un provider.
  bool _hundido = false;

  void _hundir(bool valor) {
    if (_hundido != valor) setState(() => _hundido = valor);
  }

  @override
  Widget build(BuildContext context) {
    final activo = widget.alPresionar != null;
    final cuerpo = widget.builder(context, _hundido && activo);
    return Semantics(
      button: true,
      enabled: activo,
      selected: widget.elegido,
      label: widget.etiqueta,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTapDown: activo ? (_) => _hundir(true) : null,
        onTapUp: activo ? (_) => _hundir(false) : null,
        onTapCancel: activo ? () => _hundir(false) : null,
        onTap: widget.alPresionar,
        child: widget.etiqueta == null
            ? cuerpo
            : ExcludeSemantics(child: cuerpo),
      ),
    );
  }
}
