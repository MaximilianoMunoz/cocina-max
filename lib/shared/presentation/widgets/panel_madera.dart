import 'package:flutter/material.dart';

import '../../../app/tema/colores.dart';
import 'texto_contorno.dart';

/// Panel crema con marco de madera y, opcional, el título en un listón rojo
/// que se sale por arriba (modales de pausa, resultados, etc.).
class PanelMadera extends StatelessWidget {
  const PanelMadera({
    super.key,
    required this.child,
    this.titulo,
    this.ancho,
    this.colorListon = CocinaColores.rojoJitomate,
  });

  final Widget child;
  final String? titulo;
  final double? ancho;
  final Color colorListon;

  @override
  Widget build(BuildContext context) {
    final titulo = this.titulo;
    return Stack(
      clipBehavior: Clip.none,
      alignment: Alignment.topCenter,
      children: [
        Container(
          width: ancho,
          padding: EdgeInsets.fromLTRB(20, titulo == null ? 16 : 30, 20, 16),
          decoration: BoxDecoration(
            color: CocinaColores.cremaTortilla,
            borderRadius: BorderRadius.circular(22),
            border: Border.all(color: CocinaColores.maderaCajeta, width: 6),
            boxShadow: const [
              BoxShadow(color: CocinaColores.tintaMole, spreadRadius: 3),
              BoxShadow(
                color: CocinaColores.tintaMole,
                offset: Offset(0, 8),
                spreadRadius: 3,
              ),
            ],
          ),
          child: child,
        ),
        if (titulo != null)
          Positioned(
            top: -24,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 26, vertical: 2),
              decoration: BoxDecoration(
                color: colorListon,
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: CocinaColores.tintaMole, width: 3),
                boxShadow: const [
                  BoxShadow(
                    color: CocinaColores.tintaMole,
                    offset: Offset(0, 3),
                  ),
                ],
              ),
              child: TextoContorno(titulo, tamano: 24, color: Colors.white),
            ),
          ),
      ],
    );
  }
}
