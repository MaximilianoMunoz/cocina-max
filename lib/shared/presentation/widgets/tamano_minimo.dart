import 'dart:math';

import 'package:flutter/material.dart';

/// Espacio para el que están diseñadas todas las pantallas: un teléfono
/// horizontal común (iPhone 14, 844 × 390).
const tamanoDeDiseno = Size(844, 390);

/// Dibuja la app con el espacio de [tamanoDeDiseno] y la agranda o la encoge
/// pareja a la pantalla, como hacen los juegos: nada se desborda y todo
/// guarda sus proporciones en un iPhone SE o en un iPad. Uno de los dos
/// lados mide lo del diseño; el otro puede sobrar.
class TamanoMinimo extends StatelessWidget {
  const TamanoMinimo({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final datos = MediaQuery.of(context);
    final real = datos.size;
    if (real.isEmpty) return child;
    final escala = min(
      real.width / tamanoDeDiseno.width,
      real.height / tamanoDeDiseno.height,
    );
    if (escala == 1) return child;

    final tamano = real / escala;
    return FittedBox(
      fit: BoxFit.fill,
      alignment: Alignment.topLeft,
      child: SizedBox.fromSize(
        size: tamano,
        child: MediaQuery(
          data: datos.copyWith(
            size: tamano,
            // Los dibujos que se guardan como imagen salen nítidos.
            devicePixelRatio: datos.devicePixelRatio * escala,
            padding: datos.padding / escala,
            viewPadding: datos.viewPadding / escala,
            viewInsets: datos.viewInsets / escala,
          ),
          child: child,
        ),
      ),
    );
  }
}
