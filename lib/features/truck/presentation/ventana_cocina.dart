import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../app/tema/colores.dart';
import '../../../shared/presentation/arte/cocina/svg_piezas.dart';
import '../domain/apariencia_truck.dart';

/// La cocina de un truck por dentro, enmarcada como la ventanilla: la mesa
/// en su estilo y los adornos en su lugar.
class VentanaCocina extends StatelessWidget {
  const VentanaCocina({
    super.key,
    required this.truck,
    this.plancha = 3,
    this.freidora = 3,
    this.aguas = 3,
  });

  final AparienciaTruck truck;

  /// Las piezas del equipo (1 a 3).
  final int plancha;
  final int freidora;
  final int aguas;

  @override
  Widget build(BuildContext context) => Semantics(
    label: 'La cocina por dentro',
    image: true,
    child: AspectRatio(
      aspectRatio: 2,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: const Color(0xFFA9622F),
          borderRadius: BorderRadius.circular(22),
          border: Border.all(color: const Color(0xFF4E250D), width: 2),
          boxShadow: const [
            BoxShadow(
              color: Color(0x731A0A05),
              blurRadius: 18,
              offset: Offset(0, 10),
            ),
          ],
        ),
        child: Padding(
          padding: const EdgeInsets.all(7),
          child: DecoratedBox(
            position: DecorationPosition.foreground,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: CocinaColores.orillaDorada, width: 2),
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(14),
              child: SvgPicture.string(
                svgCocinaPorDentro(
                  estilo: truck.estilo,
                  adornos: truck.adornos,
                  plancha: plancha,
                  freidora: freidora,
                  aguas: aguas,
                ),
                fit: BoxFit.cover,
              ),
            ),
          ),
        ),
      ),
    ),
  );
}
