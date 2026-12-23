import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../shared/presentation/arte/arte_comida.dart';
import '../../../../shared/presentation/arte/figuras.dart';
import '../../../../shared/presentation/arte/svg_hamburguesa.dart';
import '../../domain/ingrediente.dart';
import '../../domain/pedido.dart';
import 'estaciones.dart';

/// Un plato de la tabla. Ya trae su pan de abajo; cuando lo que tiene es lo
/// que alguien pidió, se cierra con el pan de arriba y brilla: un toque y se
/// entrega.
class PlatoDeArmado extends StatelessWidget {
  const PlatoDeArmado({
    super.key,
    required this.indice,
    required this.plato,
    required this.listo,
    required this.seleccionado,
    required this.centro,
    required this.alTocar,
    this.menu = Menu.hamburguesas,
  });

  final Menu menu;
  final int indice;
  final Plato plato;
  final bool listo;
  final bool seleccionado;

  /// Centro del plato dentro de su zona.
  final Offset centro;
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
            // Unidades de la mesa por unidad del dibujo del plato (90 de
            // ancho): dos caben a lo ancho de la tabla, con sus fichas.
            final k = math.min(caja.maxWidth * .84, 94) / 90;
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
              caja.maxHeight * .96 / math.max(3, lleva.length),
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
                    bottom: 0,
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
                    left: centro.dx + 19 * k,
                    top: 1,
                    child: Aparece(child: Palomita(tam: 25 * k)),
                  ),
              ],
            );
          },
        ),
      ),
    );
  }
}

/// El plato sin las [capas] de arriba que todavía van volando hacia él.
Plato sinLoQueVuela(Plato plato, int capas) => capas <= 0
    ? plato
    : plato.copyWith(
        relleno: plato.relleno.sublist(
          0,
          (plato.relleno.length - capas).clamp(0, plato.relleno.length),
        ),
      );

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
