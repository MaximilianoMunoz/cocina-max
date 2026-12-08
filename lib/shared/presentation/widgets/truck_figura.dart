import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../app/tema/colores.dart';
import '../../../app/tema/tema.dart';
import '../arte/svg_truck.dart';

/// El food truck por fuera con su nombre en el letrero (la letra se achica
/// para que siempre quepa). [ancho] manda; el alto sale de la proporción.
class TruckFigura extends StatelessWidget {
  const TruckFigura({
    super.key,
    required this.cuerpo,
    required this.toldoA,
    required this.toldoB,
    required this.mascota,
    required this.nombre,
    this.ancho = 300,
  });

  final String cuerpo;
  final String toldoA;
  final String toldoB;
  final MascotaTruck mascota;
  final String nombre;
  final double ancho;

  static final _cache = <String, String>{};

  @override
  Widget build(BuildContext context) {
    final llave = '$cuerpo$toldoA$toldoB${mascota.name}';
    final texto = nombre.trim().isEmpty ? 'Mi truck' : nombre.trim();
    return Semantics(
      label: 'Food truck $texto',
      child: SizedBox(
        width: ancho,
        height: ancho * 230 / 360,
        child: FittedBox(
          child: SizedBox(
            width: 360,
            height: 230,
            child: Stack(
              children: [
                Positioned.fill(
                  child: SvgPicture.string(
                    _cache.putIfAbsent(
                      llave,
                      () => svgTruck(
                        cuerpo: cuerpo,
                        toldoA: toldoA,
                        toldoB: toldoB,
                        mascota: mascota,
                      ),
                    ),
                  ),
                ),
                Positioned.fromRect(
                  rect: letreroTruck,
                  child: Center(
                    child: FittedBox(
                      fit: BoxFit.scaleDown,
                      child: Text(
                        texto,
                        maxLines: 1,
                        style: CocinaTexto.display(24)
                            .copyWith(color: CocinaColores.tintaMole),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
