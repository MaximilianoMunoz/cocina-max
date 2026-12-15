import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../../../app/tema/colores.dart';
import '../../../../shared/presentation/arte/figuras.dart';
import '../../../../shared/presentation/arte/svg_hamburguesa.dart';
import '../../domain/ingrediente.dart';
import '../../domain/pedido.dart';
import 'estaciones.dart';

/// Tabla de talavera con los platos de armado. Cada plato ya trae su pan de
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
      padding: EdgeInsets.symmetric(horizontal: 4 * e),
      decoration: BoxDecoration(
        color: CocinaColores.cremaTortilla,
        borderRadius: BorderRadius.circular(14 * e),
        border: Border.all(color: CocinaColores.tintaMole, width: 3),
        boxShadow: const [
          BoxShadow(color: CocinaColores.tintaMole, offset: Offset(0, 4)),
        ],
      ),
      child: Stack(
        children: [
          const Positioned.fill(child: CustomPaint(painter: _AzulejosTabla())),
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
    : Plato(
        relleno: plato.relleno.sublist(
          0,
          (plato.relleno.length - capas).clamp(0, plato.relleno.length),
        ),
      );

/// Cenefa de talavera en la orilla de la tabla.
class _AzulejosTabla extends CustomPainter {
  const _AzulejosTabla();

  @override
  void paint(Canvas canvas, Size size) {
    final azul = Paint()..color = CocinaColores.turquesaTalavera;
    final morado = Paint()..color = CocinaColores.moradoJamaica;
    const paso = 16.0;
    for (final y in [6.0, size.height - 6]) {
      for (var x = paso / 2; x < size.width; x += paso) {
        canvas.drawCircle(Offset(x, y), 3.4, azul);
        canvas.drawCircle(Offset(x + paso / 2, y), 1.6, morado);
      }
    }
  }

  @override
  bool shouldRepaint(_AzulejosTabla old) => false;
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
            // Cabe a lo ancho y también a lo alto (son dos filas).
            final ancho = math.min(caja.maxWidth * .9, caja.maxHeight * 1.3);
            final capas = menu == Menu.hamburguesas
                ? plato.capas(cerrada: listo)
                : plato.relleno;
            final piso = caja.maxHeight * .1 + ancho * .12;
            // La hamburguesa alta (doble y con todo) se angosta para no
            // salirse por arriba.
            final hamburguesa = menu == Menu.hamburguesas
                ? math.min(
                    ancho * .66,
                    (caja.maxHeight * .98 - piso) *
                        100 /
                        svgHamburguesa(capas).alto,
                  )
                : ancho * .66;
            final lleva = conQueVa(menu, plato.relleno);
            // Caben tres fichas a lo alto (cuatro, si va doble y con tres
            // cosas: entonces más chicas).
            final ficha = math.min(
              ancho * .3,
              caja.maxHeight * .94 / math.max(3, lleva.length),
            );
            final aro = seleccionado
                ? CocinaColores.amarilloMostaza
                : listo
                ? CocinaColores.verdeAguacate
                : null;
            return Stack(
              alignment: Alignment.bottomCenter,
              clipBehavior: Clip.none,
              children: [
                Positioned(
                  bottom: caja.maxHeight * .1,
                  child: Container(
                    width: ancho,
                    height: ancho * .34,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.all(
                        Radius.elliptical(ancho / 2, ancho * .17),
                      ),
                      color: Colors.white,
                      border: Border.all(
                        color: aro ?? CocinaColores.tintaMole,
                        width: aro == null ? 2.5 : 4,
                      ),
                      boxShadow: [
                        if (aro != null)
                          BoxShadow(
                            color: aro.withValues(alpha: .8),
                            blurRadius: 14,
                            spreadRadius: 2,
                          ),
                        const BoxShadow(
                          color: CocinaColores.tintaMole,
                          offset: Offset(0, 3),
                        ),
                      ],
                    ),
                    child: Center(
                      child: Container(
                        width: ancho * .62,
                        height: ancho * .17,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.all(
                            Radius.elliptical(ancho * .31, ancho * .085),
                          ),
                          border: Border.all(
                            color: const Color(0xFFE3DCCD),
                            width: 2,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                Positioned(
                  bottom: piso,
                  child: _Rebote(
                    activo: listo,
                    child: _Recibe(
                      capas: plato.relleno.length,
                      child: ComidaApilada(
                        menu: menu,
                        capas: capas,
                        ancho: menu == Menu.tacos ? ancho * .84 : hamburguesa,
                      ),
                    ),
                  ),
                ),
                // Lo que ya lleva, con las mismas fichas que la burbuja del
                // pedido, apiladas en la orilla del plato como se puso
                // (lo primero abajo): así se sabe qué tiene aunque en el
                // dibujo no se alcance a ver.
                if (lleva.isNotEmpty)
                  Positioned(
                    left: (caja.maxWidth - ancho) / 2 - ficha * .5,
                    bottom: caja.maxHeight * .04,
                    child: Column(
                      verticalDirection: VerticalDirection.up,
                      children: [
                        for (final (i, n) in lleva)
                          Padding(
                            padding: EdgeInsets.only(top: ficha * .02),
                            child: Aparece(
                              key: ValueKey('$i$n'),
                              child: FichaIngrediente(
                                ingrediente: i,
                                veces: n,
                                tam: ficha,
                              ),
                            ),
                          ),
                      ],
                    ),
                  ),
                if (listo)
                  Positioned(
                    right: caja.maxWidth * .02,
                    top: caja.maxHeight * .06,
                    child: Palomita(tam: 22 * e),
                  ),
                // Elegido: lo siguiente que se toque cae aquí.
                if (seleccionado)
                  Positioned(
                    top: caja.maxHeight * .02,
                    child: Container(
                      width: 24 * e,
                      height: 24 * e,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: CocinaColores.amarilloMostaza,
                        border: Border.all(
                          color: CocinaColores.tintaMole,
                          width: 2,
                        ),
                      ),
                      child: Icon(
                        Icons.arrow_downward_rounded,
                        size: 16 * e,
                        color: CocinaColores.tintaMole,
                      ),
                    ),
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
