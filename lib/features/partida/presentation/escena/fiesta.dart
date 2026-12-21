import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../app/tema/colores.dart';
import '../../../../shared/presentation/arte/svg_fiesta.dart';
import '../../../../shared/presentation/widgets/texto_contorno.dart';
import '../../domain/reglas_partida.dart';
import 'estaciones.dart';

/// El color del letrero de un combo: cada vez más encendido.
Color colorDeCombo(int combo) => switch (combo) {
  <= 2 => const Color(0xFFFFF1D6),
  3 => CocinaColores.amarilloMostaza,
  4 => const Color(0xFFFF9A3D),
  _ => const Color(0xFFFF6FB5),
};

/// La piñata que cuelga junto a las aguas: cada entrega prende picos y, con
/// los siete, brilla y se mece hasta que le pegan. Abajo lleva el combo.
class Pinata extends StatefulWidget {
  const Pinata({
    super.key,
    required this.picos,
    required this.combo,
    required this.fiesta,
    required this.e,
    required this.alTocar,
  });

  final int picos;
  final int combo;

  /// En la fiesta ya está rota: no se ve.
  final bool fiesta;
  final double e;
  final VoidCallback alTocar;

  @override
  State<Pinata> createState() => _PinataState();
}

class _PinataState extends State<Pinata> with SingleTickerProviderStateMixin {
  late final _mece = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 850),
  );

  bool get _llena => widget.picos >= ReglasPartida.picosPinata;

  @override
  void initState() {
    super.initState();
    if (_llena) _mece.repeat();
  }

  @override
  void didUpdateWidget(Pinata old) {
    super.didUpdateWidget(old);
    if (_llena && !_mece.isAnimating) {
      _mece.repeat();
    } else if (!_llena && _mece.isAnimating) {
      _mece
        ..stop()
        ..value = 0;
    }
  }

  @override
  void dispose() {
    _mece.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final llena = _llena;
    const total = ReglasPartida.picosPinata;
    return Tocable(
      etiqueta: widget.fiesta
          ? 'Hora de fiesta'
          : llena
          ? 'La piñata está llena: pégale'
          : 'Piñata: ${widget.picos} de $total picos',
      alTocar: widget.alTocar,
      child: LayoutBuilder(
        builder: (context, caja) {
          final centro = caja.maxHeight * centroPinata / altoPinata;
          return Stack(
            clipBehavior: Clip.none,
            alignment: Alignment.topCenter,
            children: [
              if (llena && !widget.fiesta)
                Positioned(
                  left: -caja.maxWidth * .1,
                  right: -caja.maxWidth * .1,
                  top: centro - caja.maxWidth * .6,
                  height: caja.maxWidth * 1.2,
                  child: SvgPicture.string(svgResplandor),
                ),
              if (!widget.fiesta)
                Positioned.fill(
                  child: AnimatedBuilder(
                    animation: _mece,
                    builder: (context, child) => Transform.rotate(
                      angle: math.sin(_mece.value * math.pi * 2) * .12,
                      alignment: Alignment.topCenter,
                      child: child,
                    ),
                    // Rebota cada vez que se le prende un pico.
                    child: TweenAnimationBuilder<double>(
                      key: ValueKey(widget.picos),
                      tween: Tween(begin: widget.picos == 0 ? 1 : 1.16, end: 1),
                      duration: const Duration(milliseconds: 320),
                      curve: Curves.easeOutBack,
                      builder: (context, escala, child) => Transform.scale(
                        scale: escala,
                        alignment: const Alignment(
                          0,
                          centroPinata / altoPinata * 2 - 1,
                        ),
                        child: child,
                      ),
                      child: SvgPicture.string(
                        svgPinata(widget.picos.clamp(0, total)),
                      ),
                    ),
                  ),
                ),
              // Llena manda el "¡Pégale!": quien va empezando no sabe qué hacer.
              if (llena && !widget.fiesta)
                Positioned(
                  bottom: -6 * widget.e,
                  child: TextoContorno(
                    '¡Pégale!',
                    tamano: 19 * widget.e,
                    color: CocinaColores.amarilloMostaza,
                  ),
                )
              else if (widget.combo > 1)
                Positioned(
                  bottom: -10 * widget.e,
                  child: LetreroCombo(combo: widget.combo, e: widget.e),
                ),
            ],
          );
        },
      ),
    );
  }
}

/// "x4": entra de golpe con cada entrega y crece con el combo.
class LetreroCombo extends StatelessWidget {
  const LetreroCombo({super.key, required this.combo, required this.e});

  final int combo;
  final double e;

  @override
  Widget build(BuildContext context) => TweenAnimationBuilder<double>(
    key: ValueKey(combo),
    tween: Tween(begin: 1.7, end: 1),
    duration: const Duration(milliseconds: 300),
    curve: Curves.easeOutBack,
    builder: (context, escala, child) => Transform.rotate(
      angle: -.08 * (2 - escala),
      child: Transform.scale(scale: escala, child: child),
    ),
    child: TextoContorno(
      'Combo x$combo',
      tamano: (15 + 1.6 * combo.clamp(2, 6)) * e,
      color: colorDeCombo(combo),
    ),
  );
}

/// La piñata al romperse: el estallido, los pedazos y los dulces que salen
/// volando. [edad] va de 0 a 1.2 segundos.
class PinataRota extends StatelessWidget {
  const PinataRota({
    super.key,
    required this.edad,
    required this.centro,
    required this.e,
  });

  final double edad;
  final Offset centro;
  final double e;

  static const _piezas = 15;

  @override
  Widget build(BuildContext context) {
    final t = (edad / 1.2).clamp(0.0, 1.0);
    final estallido = (edad / .5).clamp(0.0, 1.0);
    final w = 260 * e;
    return Positioned(
      left: centro.dx - w / 2,
      top: centro.dy - w / 2,
      width: w,
      height: w,
      child: IgnorePointer(
        child: Stack(
          clipBehavior: Clip.none,
          alignment: Alignment.center,
          children: [
            if (estallido < 1)
              Opacity(
                opacity: 1 - estallido * estallido,
                child: Transform.scale(
                  scale: .3 + 1.3 * Curves.easeOutCubic.transform(estallido),
                  child: SvgPicture.string(svgEstallido, width: w),
                ),
              ),
            for (var i = 0; i < _piezas; i++) _pieza(i, t),
          ],
        ),
      ),
    );
  }

  /// Cada pedazo sale hacia su lado y cae.
  Widget _pieza(int i, double t) {
    final angulo = -math.pi / 2 + (i - _piezas / 2) * .42;
    final lejos = (70 + 46 * ((i * 7) % 5) / 4) * e;
    final sale = Curves.easeOutCubic.transform(t);
    return Transform.translate(
      offset: Offset(
        math.cos(angulo) * lejos * 1.7 * sale,
        math.sin(angulo) * lejos * sale + 190 * e * t * t,
      ),
      child: Transform.rotate(
        angle: t * (i.isEven ? 7 : -6) + i,
        child: Opacity(
          opacity: (3 - t * 3).clamp(0.0, 1.0),
          child: i.isEven
              ? SvgPicture.string(svgDulce(i ~/ 2), width: 34 * e)
              : SvgPicture.string(svgPedazo(i ~/ 2), width: 24 * e),
        ),
      ),
    );
  }
}

/// Confeti que cae mientras dura la fiesta. Con "reducir movimiento" se
/// queda quieto.
class LluviaDeFiesta extends StatefulWidget {
  const LluviaDeFiesta({super.key, required this.activa, required this.e});

  final bool activa;
  final double e;

  @override
  State<LluviaDeFiesta> createState() => _LluviaDeFiestaState();
}

class _LluviaDeFiestaState extends State<LluviaDeFiesta>
    with SingleTickerProviderStateMixin {
  late final _c = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 2600),
  );

  void _acomodar() {
    final quieto = MediaQuery.disableAnimationsOf(context);
    if (widget.activa && !quieto) {
      if (!_c.isAnimating) _c.repeat();
    } else if (_c.isAnimating) {
      _c.stop();
    }
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _acomodar();
  }

  @override
  void didUpdateWidget(LluviaDeFiesta old) {
    super.didUpdateWidget(old);
    _acomodar();
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => IgnorePointer(
    child: AnimatedOpacity(
      opacity: widget.activa ? 1 : 0,
      duration: const Duration(milliseconds: 400),
      child: RepaintBoundary(
        child: CustomPaint(painter: _Papelitos(_c, widget.e)),
      ),
    ),
  );
}

class _Papelitos extends CustomPainter {
  _Papelitos(this.t, this.e) : super(repaint: t);

  final Animation<double> t;
  final double e;

  static const _colores = [
    CocinaColores.rosaMexicano,
    CocinaColores.amarilloMostaza,
    CocinaColores.turquesaTalavera,
    CocinaColores.naranjaPapaya,
    Color(0xFF9B5BD6),
    CocinaColores.verdeAguacate,
  ];

  @override
  void paint(Canvas canvas, Size size) {
    final pintura = Paint();
    for (final (i, p) in confeti.indexed) {
      final y = (p.y + t.value) % 1 * (size.height + 40) - 20;
      final x = p.x * size.width + math.sin(t.value * math.pi * 4 + i) * 9 * e;
      canvas
        ..save()
        ..translate(x, y)
        ..rotate(p.giro + t.value * math.pi * (i.isEven ? 4 : -4));
      pintura.color = _colores[p.color];
      final w = p.tam * 2 * e;
      if (i % 3 == 0) {
        canvas.drawCircle(Offset.zero, w * .36, pintura);
      } else {
        canvas.drawRect(
          Rect.fromCenter(center: Offset.zero, width: w, height: w * .5),
          pintura,
        );
      }
      canvas.restore();
    }
  }

  @override
  bool shouldRepaint(_Papelitos old) => old.e != e;
}
