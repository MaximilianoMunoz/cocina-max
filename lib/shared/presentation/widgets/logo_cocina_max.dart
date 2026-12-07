import 'package:flutter/material.dart';

import '../../../app/tema/colores.dart';
import '../../../features/partida/domain/ingrediente.dart';
import '../arte/figuras.dart';
import 'texto_contorno.dart';

/// Logo "Cocina Max" (concepto A del canvas: la hamburguesa hace de M).
class LogoCocinaMax extends StatelessWidget {
  const LogoCocinaMax({super.key, this.alto = 140});

  final double alto;

  @override
  Widget build(BuildContext context) {
    final e = alto / 140;
    return Semantics(
      label: 'Cocina Max',
      child: ExcludeSemantics(
        child: SizedBox(
          height: alto,
          // Encoge un poco el logo si el espacio no le alcanza.
          child: FittedBox(
            fit: BoxFit.scaleDown,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Transform.rotate(
                  angle: -.07,
                  child: Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: 18 * e,
                      vertical: 2 * e,
                    ),
                    decoration: BoxDecoration(
                      color: CocinaColores.rosaMexicano,
                      borderRadius: BorderRadius.circular(12 * e),
                      border: Border.all(
                        color: CocinaColores.tintaMole,
                        width: 3.5 * e,
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: CocinaColores.tintaMole,
                          offset: Offset(0, 4 * e),
                        ),
                      ],
                    ),
                    child: TextoContorno(
                      'Cocina',
                      tamano: 30 * e,
                      color: Colors.white,
                    ),
                  ),
                ),
                SizedBox(height: 2 * e),
                Row(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    HamburguesaApilada(
                      capas: const [
                        Ingrediente.panArriba,
                        Ingrediente.lechuga,
                        Ingrediente.queso,
                        Ingrediente.carne,
                        Ingrediente.panAbajo,
                      ],
                      ancho: 70 * e,
                    ),
                    SizedBox(width: 4 * e),
                    TextoContorno(
                      'AX',
                      tamano: 74 * e,
                      color: CocinaColores.amarilloMostaza,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
