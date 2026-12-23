import 'package:flutter/widgets.dart';

import '../arte/svg_iconos.dart';

/// Chile de oro: la moneda que también se compra con dinero.
class ChileDeOro extends StatelessWidget {
  const ChileDeOro({super.key, this.tam = 24});

  final double tam;

  @override
  Widget build(BuildContext context) => IconoJuego(Icono.chile, tam: tam);
}
