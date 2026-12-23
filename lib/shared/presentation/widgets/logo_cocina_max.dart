import 'package:flutter/material.dart';

import 'package:flutter_svg/flutter_svg.dart';

import '../../../app/tema/colores.dart';
import '../../../app/tema/tonos.dart';

import '../arte/svg_logo.dart';
import 'relieve.dart';
import 'texto_contorno.dart';

/// Logo "Cocina Max" (concepto A del canvas: la hamburguesa, con el pan de
/// arriba en dos jorobas, hace la "M" de "MAX").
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
                  child: ListonCocina(tamano: 26 * e),
                ),
                SizedBox(height: 2 * e),
                Row(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    SvgPicture.string(
                      svgHamburguesaM,
                      width: 84 * e,
                      height: 84 * e * .92,
                    ),
                    SizedBox(width: 2 * e),
                    TextoContorno(
                      'AX',
                      tamano: 74 * e,
                      color: CocinaColores.amarilloMostaza,
                      borde: const Color(0xFF6B1408),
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

/// El letrero rosa de "Cocina", arriba de "MAX".
class ListonCocina extends StatelessWidget {
  const ListonCocina({super.key, required this.tamano});

  final double tamano;

  @override
  Widget build(BuildContext context) => Relieve(
    tonos: Tonos.rosa,
    radio: tamano * .5,
    child: Padding(
      padding: EdgeInsets.fromLTRB(
        tamano * .7,
        tamano * .12,
        tamano * .7,
        tamano * .2,
      ),
      child: TextoContorno(
        'Cocina',
        tamano: tamano,
        color: Colors.white,
        borde: Tonos.rosa.linea,
      ),
    ),
  );
}
