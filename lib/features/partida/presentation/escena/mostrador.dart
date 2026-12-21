import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../shared/presentation/arte/arte_comida.dart';
import '../../../../shared/presentation/arte/figuras.dart';
import '../../../../shared/presentation/arte/svg_hamburguesa.dart';
import '../../domain/ingrediente.dart';
import '../../domain/pedido.dart';
import 'estaciones.dart';

/// Tabla de madera con los platos de armado. Cada plato ya trae su pan de
/// abajo; cuando lo que tiene es lo que alguien pidió, se cierra con el pan
/// de arriba y brilla: un toque y se entrega.
class TablaDeArmado extends StatelessWidget {
  const TablaDeArmado({
    super.key,
    required this.platos,
    required this.listos,
    required this.seleccionado,
    required this.e,
    required this.alTocar,
    this.ocultarCapas = const {},
    this.menu = Menu.hamburguesas,
  });

  final Menu menu;
  final List<Plato> platos;

  /// Por plato: cuántas capas de arriba todavía van volando hacia él (no se
  /// dibujan hasta que llegan).
  final Map<int, int> ocultarCapas;

  /// Por plato: ya es la hamburguesa de alguien de la fila.
  final List<bool> listos;
  final int? seleccionado;
  final double e;
  final void Function(int plato) alTocar;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.fromLTRB(3 * e, 2 * e, 3 * e, 2 * e),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          stops: [0, .03, .031, 1],
          colors: [
            Color(0xFFD69561),
            Color(0xFFB87448),
            Color(0xFF8E4C28),
            Color(0xFF5F2D14),
          ],
        ),
        borderRadius: BorderRadius.circular(14 * e),
        border: Border.all(color: const Color(0xFF3B1A0B), width: 1.8 * e),
        boxShadow: [
          BoxShadow(
            color: const Color(0x661A0A05),
            blurRadius: 9 * e,
            offset: Offset(0, 4 * e),
          ),
        ],
      ),
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          const Positioned.fill(
            child: RepaintBoundary(child: CustomPaint(painter: _Vetas())),
          ),
          // Dos platos arriba y dos abajo.
          Column(
            children: [
              for (var fila = 0; fila * 2 < platos.length; fila++)
                Expanded(
                  child: Row(
                    children: [
                      for (var i = fila * 2; i < fila * 2 + 2; i++)
                        Expanded(
                          child: i < platos.length
                              ? PlatoDeArmado(
                                  key: ValueKey('plato$i'),
                                  indice: i,
                                  plato: _sinLoQueVuela(
                                    platos[i],
                                    ocultarCapas[i] ?? 0,
                                  ),
                                  listo: i < listos.length && listos[i],
                                  seleccionado: seleccionado == i,
                                  e: e,
                                  menu: menu,
                                  alTocar: () => alTocar(i),
                                )
                              : const SizedBox(),
                        ),
                    ],
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }
}

Plato _sinLoQueVuela(Plato plato, int capas) => capas <= 0
    ? plato
    : plato.copyWith(
        relleno: plato.relleno.sublist(
          0,
          (plato.relleno.length - capas).clamp(0, plato.relleno.length),
        ),
      );

/// Las tablas y las vetas de la madera.
class _Vetas extends CustomPainter {
  const _Vetas();

  @override
  void paint(Canvas canvas, Size size) {
    final junta = Paint()
      ..color = const Color(0x8C4A210D)
      ..strokeWidth = 1.2;
    for (final f in const [.25, .5, .75]) {
      canvas.drawLine(
        Offset(0, size.height * f),
        Offset(size.width, size.height * f),
        junta,
      );
    }
    final veta = Paint()
      ..color = const Color(0x664A210D)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.1;
    for (final (x, y, w) in const [
      (.08, .13, .3),
      (.55, .38, .32),
      (.14, .63, .36),
      (.5, .87, .4),
    ]) {
      canvas.drawPath(
        Path()
          ..moveTo(size.width * x, size.height * y)
          ..quadraticBezierTo(
            size.width * (x + w / 2),
            size.height * (y + .045),
            size.width * (x + w),
            size.height * y,
          ),
        veta,
      );
    }
  }

  @override
  bool shouldRepaint(_Vetas old) => false;
}

class PlatoDeArmado extends StatelessWidget {
  const PlatoDeArmado({
    super.key,
    required this.indice,
    required this.plato,
    required this.listo,
    required this.seleccionado,
    required this.e,
    required this.alTocar,
    this.menu = Menu.hamburguesas,
  });

  final Menu menu;
  final int indice;
  final Plato plato;
  final bool listo;
  final bool seleccionado;
  final double e;
  final VoidCallback alTocar;

  @override
  Widget build(BuildContext context) {
    final etiqueta = listo
        ? 'Plato ${indice + 1}: listo para entregar'
        : seleccionado
        ? 'Plato ${indice + 1}, elegido: lo siguiente va aquí'
        : plato.vacio
        ? 'Plato ${indice + 1}, solo con pan'
        : 'Plato ${indice + 1}';
    return Semantics(
      selected: seleccionado,
      child: Tocable(
        etiqueta: etiqueta,
        alTocar: alTocar,
        child: LayoutBuilder(
          builder: (context, caja) {
            // Pixeles por unidad del dibujo del plato (90 de ancho): cabe a
            // lo ancho y también a lo alto (son dos filas).
            final k = math.min(caja.maxWidth * .78, caja.maxHeight * 1.32) / 90;
            final centro = Offset(
              caja.maxWidth / 2 + 7 * k,
              caja.maxHeight * .66,
            );
            final capas = menu == Menu.hamburguesas
                ? plato.capas(cerrada: listo)
                : plato.relleno;
            // Cuánto baja la comida del centro del plato y qué tan ancha es.
            final (baja, ancho) = switch (menu) {
              Menu.hamburguesas => (
                17 * k,
                math.min(
                  (listo ? 70 : 74) * k,
                  // La hamburguesa alta (doble y con todo) se angosta para
                  // no salirse por arriba.
                  (centro.dy + 15 * k) * 100 / svgHamburguesa(capas).alto,
                ),
              ),
              Menu.hotDogs => (15 * k, 76 * k),
              Menu.tacos => (12 * k, 92 * k),
            };
            final lleva = conQueVa(menu, plato.relleno);
            // Caben tres fichas a lo alto (cuatro, si va doble y con tres
            // cosas: entonces más chicas).
            final ficha = math.min(
              26 * k,
              caja.maxHeight * .94 / math.max(3, lleva.length),
            );
            return Stack(
              clipBehavior: Clip.none,
              children: [
                Positioned(
                  left: centro.dx - 60 * k,
                  top: centro.dy - 18 * k,
                  width: 120 * k,
                  height: 48 * k,
                  child: SvgPicture.string(
                    svgPlato(
                      listo
                          ? 'listo'
                          : seleccionado
                          ? 'elegido'
                          : null,
                    ),
                  ),
                ),
                Positioned(
                  left: centro.dx - ancho / 2,
                  width: ancho,
                  bottom: caja.maxHeight - centro.dy - baja,
                  child: _Rebote(
                    activo: listo,
                    child: _Recibe(
                      capas: plato.relleno.length,
                      child: ComidaApilada(
                        menu: menu,
                        capas: capas,
                        ancho: ancho,
                      ),
                    ),
                  ),
                ),
                // Lo que ya lleva, con las mismas fichas que la burbuja del
                // pedido, apiladas en la orilla del plato como se puso (lo
                // primero abajo): así se sabe qué tiene aunque en el dibujo
                // no se alcance a ver.
                if (lleva.isNotEmpty)
                  Positioned(
                    left: centro.dx - 47 * k - ficha * .62,
                    bottom: caja.maxHeight * .05,
                    child: Column(
                      verticalDirection: VerticalDirection.up,
                      children: [
                        for (final (i, veces) in lleva)
                          Padding(
                            padding: EdgeInsets.only(top: ficha * .03),
                            child: Aparece(
                              key: ValueKey('$i$veces'),
                              child: FichaIngrediente(
                                ingrediente: i,
                                veces: veces,
                                tam: ficha,
                              ),
                            ),
                          ),
                      ],
                    ),
                  ),
                if (listo)
                  Positioned(
                    left: centro.dx + 24 * k,
                    top: caja.maxHeight * .05,
                    child: Aparece(child: Palomita(tam: 24 * k)),
                  ),
              ],
            );
          },
        ),
      ),
    );
  }
}

/// Se aplasta y rebota cada vez que le cae una capa nueva.
class _Recibe extends StatelessWidget {
  const _Recibe({required this.capas, required this.child});

  final int capas;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder<double>(
      key: ValueKey(capas),
      tween: Tween(begin: capas == 0 ? 1 : .82, end: 1),
      duration: const Duration(milliseconds: 280),
      curve: Curves.elasticOut,
      builder: (context, t, child) => Transform(
        alignment: Alignment.bottomCenter,
        transform: Matrix4.diagonal3Values(2 - t, t, 1),
        child: child,
      ),
      child: child,
    );
  }
}

/// Saltito al quedar lista la hamburguesa.
class _Rebote extends StatelessWidget {
  const _Rebote({required this.activo, required this.child});

  final bool activo;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 1, end: activo ? 1.12 : 1),
      duration: const Duration(milliseconds: 260),
      curve: Curves.elasticOut,
      builder: (context, escala, child) => Transform.scale(
        scale: escala,
        alignment: Alignment.bottomCenter,
        child: child,
      ),
      child: child,
    );
  }
}
