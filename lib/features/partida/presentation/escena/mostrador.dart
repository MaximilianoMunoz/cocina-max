import 'package:flutter/material.dart';

import '../../../../app/tema/colores.dart';
import '../../../../shared/presentation/arte/figuras.dart';
import '../../domain/cocina.dart';
import '../../domain/pedido.dart';
import 'geometria.dart';

/// Barra de talavera de la ventanilla con los 3 platos de armado.
class Mostrador extends StatelessWidget {
  const Mostrador({
    super.key,
    required this.g,
    required this.platos,
    required this.seleccionado,
    required this.alTocarPlato,
  });

  final GeometriaPartida g;
  final List<Plato> platos;
  final int? seleccionado;
  final void Function(int plato) alTocarPlato;

  @override
  Widget build(BuildContext context) {
    final alto = g.finMostrador - g.finCalle;
    return SizedBox(
      width: g.ancho,
      height: alto,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Positioned.fill(
            child: Column(
              children: [
                Container(
                  height: alto * .38,
                  decoration: const BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        Color(0xFF63D6CC),
                        CocinaColores.turquesaTalavera,
                      ],
                    ),
                    border: Border.symmetric(
                      horizontal: BorderSide(
                        color: CocinaColores.tintaMole,
                        width: 3,
                      ),
                    ),
                  ),
                ),
                const Expanded(child: _Talavera()),
              ],
            ),
          ),
          for (var i = 0; i < platos.length; i++)
            PlatoDeArmado(
              key: ValueKey('plato$i'),
              g: g,
              indice: i,
              plato: platos[i],
              seleccionado: seleccionado == i,
              alTocar: () => alTocarPlato(i),
            ),
        ],
      ),
    );
  }
}

class _Talavera extends StatelessWidget {
  const _Talavera();

  @override
  Widget build(BuildContext context) {
    return const DecoratedBox(
      decoration: BoxDecoration(color: CocinaColores.cremaTortilla),
      child: CustomPaint(painter: _PuntosTalavera(), size: Size.infinite),
    );
  }
}

class _PuntosTalavera extends CustomPainter {
  const _PuntosTalavera();

  @override
  void paint(Canvas canvas, Size size) {
    final azul = Paint()..color = CocinaColores.turquesaTalavera;
    final morado = Paint()..color = CocinaColores.moradoJamaica;
    const paso = 18.0;
    for (var x = paso / 2; x < size.width; x += paso) {
      for (var y = paso / 2; y < size.height + paso; y += paso) {
        canvas.drawCircle(Offset(x, y), 4, azul);
        canvas.drawCircle(Offset(x + paso / 2, y + paso / 2), 2, morado);
      }
    }
  }

  @override
  bool shouldRepaint(_PuntosTalavera old) => false;
}

class PlatoDeArmado extends StatelessWidget {
  const PlatoDeArmado({
    super.key,
    required this.g,
    required this.indice,
    required this.plato,
    required this.seleccionado,
    required this.alTocar,
  });

  final GeometriaPartida g;
  final int indice;
  final Plato plato;
  final bool seleccionado;
  final VoidCallback alTocar;

  @override
  Widget build(BuildContext context) {
    final ancho = g.ancho * .095;
    final centro = g.x(DisposicionCocina.platos[indice]);
    final alto = g.alto * .26;
    return Positioned(
      left: centro - ancho / 2,
      bottom: (g.finMostrador - g.finCalle) * .45,
      width: ancho,
      height: alto,
      child: Semantics(
        button: true,
        selected: seleccionado,
        label: plato.vacio
            ? 'Plato ${indice + 1}, vacío'
            : 'Plato ${indice + 1}',
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: alTocar,
          child: Stack(
            alignment: Alignment.bottomCenter,
            clipBehavior: Clip.none,
            children: [
              Container(
                width: ancho,
                height: ancho * .24,
                decoration: BoxDecoration(
                  shape: BoxShape.rectangle,
                  borderRadius: BorderRadius.all(
                    Radius.elliptical(ancho / 2, ancho * .12),
                  ),
                  color: Colors.white,
                  border: Border.all(
                    color: seleccionado
                        ? CocinaColores.amarilloMostaza
                        : CocinaColores.tintaMole,
                    width: seleccionado ? 4 : 2.5,
                  ),
                  boxShadow: seleccionado
                      ? [
                          BoxShadow(
                            color: CocinaColores.amarilloMostaza.withValues(
                              alpha: .8,
                            ),
                            blurRadius: 12,
                            spreadRadius: 2,
                          ),
                        ]
                      : null,
                ),
              ),
              Positioned(
                bottom: ancho * .14,
                child: HamburguesaApilada(
                  capas: plato.capas,
                  ancho: ancho * .72,
                ),
              ),
              if (plato.extras.isNotEmpty)
                Positioned(
                  right: -ancho * .32,
                  bottom: 0,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      for (final x in plato.extras)
                        IngredienteIcono(ingrediente: x, tam: ancho * .4),
                    ],
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
