import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../app/tema/colores.dart';
import '../../../app/tema/tema.dart';
import '../arte/fondo_calle.dart';
import '../arte/svg_logo.dart';
import 'texto_contorno.dart';

/// Turquesa de la pantalla de arranque: el mismo de `flutter_native_splash`
/// (flutter_native_splash.yaml) para que no haya salto de color.
const colorArranque = Color(0xFF17B2A6);

/// Sigue a la pantalla de arranque nativa: la hamburguesa-M queda donde la
/// dejó el sistema, se recorre a la izquierda, llegan el "AX" y el listón
/// "Cocina" (el logo completo), cae el papel picado y todo se desvanece
/// hacia la app. Mientras dura no deja tocar nada.
class ArranqueAnimado extends StatefulWidget {
  const ArranqueAnimado({super.key, required this.child});

  final Widget child;

  static const duracion = Duration(milliseconds: 2000);

  @override
  State<ArranqueAnimado> createState() => _ArranqueAnimadoState();
}

class _ArranqueAnimadoState extends State<ArranqueAnimado>
    with SingleTickerProviderStateMixin {
  late final _c = AnimationController(
    vsync: this,
    duration: ArranqueAnimado.duracion,
  )..forward().whenComplete(() => setState(() => _listo = true));

  bool _listo = false;

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        widget.child,
        if (!_listo)
          // Va fuera del Navigator (en `MaterialApp.builder`): sin este
          // Material los textos salen con el subrayado amarillo de error.
          Positioned.fill(
            child: AbsorbPointer(
              child: Material(
                type: MaterialType.transparency,
                child: PantallaArranque(t: _c),
              ),
            ),
          ),
      ],
    );
  }
}

/// La animación del logo; [t] va de 0 a 1 en [ArranqueAnimado.duracion].
class PantallaArranque extends StatelessWidget {
  const PantallaArranque({super.key, required this.t});

  final Animation<double> t;

  static double _tramo(double t, double inicio, double fin) =>
      ((t - inicio) / (fin - inicio)).clamp(0.0, 1.0);

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, caja) {
        // La hamburguesa mide lo mismo que en el arranque nativo (175 dp).
        final w = math.min(175.0, caja.maxHeight * .42);
        return AnimatedBuilder(
          animation: t,
          builder: (context, _) {
            final v = t.value;
            final rebote = _tramo(v, 0, .18);
            final recorre = Curves.easeInOutCubic.transform(
              _tramo(v, .15, .42),
            );
            final letras = Curves.elasticOut.transform(_tramo(v, .3, .62));
            final liston = Curves.easeOutBack.transform(_tramo(v, .38, .6));
            final adorno = _tramo(v, .3, .55);
            final salida = Curves.easeIn.transform(_tramo(v, .82, 1));

            // Lo que mide el logo completo, para centrarlo.
            final anchoLetras = w * .78;
            final corrimiento = (w + anchoLetras) / 2 - w / 2;
            final alturaListon = w * .42;

            return Opacity(
              opacity: 1 - salida,
              child: ColoredBox(
                color: colorArranque,
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    Positioned.fill(
                      child: Opacity(
                        opacity: adorno,
                        child: const CustomPaint(painter: _Rayos()),
                      ),
                    ),
                    Positioned(
                      left: 0,
                      right: 0,
                      top: -40 * (1 - adorno),
                      child: Opacity(
                        opacity: adorno,
                        child: const PapelPicado(alto: 26, banderas: 20),
                      ),
                    ),
                    // "AX" a la derecha de la hamburguesa.
                    Transform.translate(
                      offset: Offset(
                        w / 2 + anchoLetras / 2 - corrimiento * recorre,
                        alturaListon / 2 * recorre + w * .06,
                      ),
                      child: Opacity(
                        opacity: letras.clamp(0.0, 1.0),
                        child: Transform.scale(
                          scale: letras,
                          child: TextoContorno(
                            'AX',
                            tamano: w * .62,
                            color: CocinaColores.amarilloMostaza,
                          ),
                        ),
                      ),
                    ),
                    // La hamburguesa-M: empieza al centro (donde la dejó el
                    // arranque nativo) y se recorre para hacerle lugar.
                    Transform.translate(
                      offset: Offset(
                        -corrimiento * recorre,
                        alturaListon / 2 * recorre,
                      ),
                      child: Transform.scale(
                        scale: 1 + .08 * math.sin(math.pi * rebote),
                        child: SvgPicture.string(
                          svgHamburguesaM,
                          width: w,
                          height: w * .9,
                        ),
                      ),
                    ),
                    // Listón "Cocina" que cae de arriba.
                    Transform.translate(
                      offset: Offset(0, -w * .47 - 80 * (1 - liston)),
                      child: Opacity(
                        opacity: liston.clamp(0.0, 1.0),
                        child: Transform.rotate(
                          angle: -.07,
                          child: Container(
                            padding: EdgeInsets.symmetric(
                              horizontal: w * .13,
                              vertical: w * .01,
                            ),
                            decoration: BoxDecoration(
                              color: CocinaColores.rosaMexicano,
                              borderRadius: BorderRadius.circular(w * .08),
                              border: Border.all(
                                color: CocinaColores.tintaMole,
                                width: 3.5,
                              ),
                              boxShadow: const [
                                BoxShadow(
                                  color: CocinaColores.tintaMole,
                                  offset: Offset(0, 4),
                                ),
                              ],
                            ),
                            child: TextoContorno(
                              'Cocina',
                              tamano: w * .26,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ),
                    ),
                    Positioned(
                      bottom: caja.maxHeight * .1,
                      child: Opacity(
                        opacity: _tramo(v, .55, .7),
                        child: Text(
                          'Food truck · Hecho al momento',
                          style: CocinaTexto.ui(
                            tamano: 15,
                            peso: FontWeight.w700,
                            color: CocinaColores.cremaTortilla,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }
}

/// Rayos suaves desde el centro, como en el ícono.
class _Rayos extends CustomPainter {
  const _Rayos();

  @override
  void paint(Canvas canvas, Size size) {
    final centro = size.center(Offset.zero);
    final radio = size.longestSide;
    final pintura = Paint()..color = Colors.white.withValues(alpha: .08);
    const rayos = 16;
    for (var i = 0; i < rayos; i += 2) {
      final a1 = i * 2 * math.pi / rayos;
      final a2 = (i + 1) * 2 * math.pi / rayos;
      canvas.drawPath(
        Path()
          ..moveTo(centro.dx, centro.dy)
          ..lineTo(
            centro.dx + math.cos(a1) * radio,
            centro.dy + math.sin(a1) * radio,
          )
          ..lineTo(
            centro.dx + math.cos(a2) * radio,
            centro.dy + math.sin(a2) * radio,
          )
          ..close(),
        pintura,
      );
    }
  }

  @override
  bool shouldRepaint(_Rayos old) => false;
}
