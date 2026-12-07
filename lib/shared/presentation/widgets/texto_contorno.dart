import 'package:flutter/material.dart';

import '../../../app/tema/colores.dart';
import '../../../app/tema/tema.dart';

/// Texto Lilita One con contorno tinta-mole y sombra inferior, como en el
/// design system. El contorno mide ~1/6 del tamaño de la letra.
class TextoContorno extends StatelessWidget {
  const TextoContorno(
    this.texto, {
    super.key,
    this.tamano = 32,
    this.color = CocinaColores.cremaTortilla,
    this.textAlign,
  });

  final String texto;
  final double tamano;
  final Color color;
  final TextAlign? textAlign;

  @override
  Widget build(BuildContext context) {
    final base = CocinaTexto.display(tamano);
    final grosor = tamano / 6;
    final contorno = base.copyWith(
      foreground: Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = grosor
        ..strokeJoin = StrokeJoin.round
        ..color = CocinaColores.tintaMole,
    );
    return Semantics(
      label: texto,
      child: ExcludeSemantics(
        child: Stack(
          children: [
            Transform.translate(
              offset: Offset(0, grosor * .6),
              child: Text(texto, style: contorno, textAlign: textAlign),
            ),
            Text(texto, style: contorno, textAlign: textAlign),
            Text(
              texto,
              style: base.copyWith(color: color),
              textAlign: textAlign,
            ),
          ],
        ),
      ),
    );
  }
}
