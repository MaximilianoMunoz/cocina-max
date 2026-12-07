import 'dart:math';

import 'package:flutter/material.dart';

/// Espacio para el que están diseñadas todas las pantallas: un teléfono
/// horizontal común (iPhone 14, 844 × 390).
const tamanoDeDiseno = Size(844, 390);

/// En pantallas más chicas que [tamanoDeDiseno] (iPhone SE, Android chicos)
/// dibuja la app con al menos ese espacio y la encoge pareja, como hacen
/// los juegos: nada se desborda y todo guarda sus proporciones. En
/// pantallas iguales o más grandes no cambia nada.
class TamanoMinimo extends StatelessWidget {
  const TamanoMinimo({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final datos = MediaQuery.of(context);
    final real = datos.size;
    if (real.isEmpty) return child;
    final escala = min(
      1.0,
      min(
        real.width / tamanoDeDiseno.width,
        real.height / tamanoDeDiseno.height,
      ),
    );
    if (escala >= 1) return child;

    final tamano = real / escala;
    return FittedBox(
      fit: BoxFit.fill,
      alignment: Alignment.topLeft,
      child: SizedBox.fromSize(
        size: tamano,
        child: MediaQuery(
          data: datos.copyWith(
            size: tamano,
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
