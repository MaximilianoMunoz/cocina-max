import 'package:flutter/material.dart';

import '../../../../app/tema/colores.dart';
import '../../../../app/tema/tema.dart';

/// Lugar de la cocina (estaciones y chef). Se construye en la siguiente fase.
class CocinaPendiente extends StatelessWidget {
  const CocinaPendiente({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.fromLTRB(40, 4, 40, 12),
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: CocinaColores.maderaCajeta,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: CocinaColores.tintaMole, width: 3),
      ),
      child: Text(
        'Aquí van las estaciones y el chef',
        style: CocinaTexto.ui(tamano: 16, color: CocinaColores.cremaTortilla),
      ),
    );
  }
}
