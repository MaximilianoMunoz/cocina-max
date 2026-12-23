import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../app/tema/tema.dart';
import '../../../features/jugador/domain/apariencia_chef.dart';
import '../arte/svg_chef.dart';
import '../arte/svg_truck.dart';

/// El food truck por fuera con su nombre en el letrero (la letra se achica
/// para que siempre quepa). [ancho] manda; el alto sale de la proporción.
/// [chef] se asoma por la ventanilla y [noche] prende el faro.
class TruckFigura extends StatelessWidget {
  const TruckFigura({
    super.key,
    required this.cuerpo,
    required this.toldoA,
    required this.toldoB,
    required this.mascota,
    required this.nombre,
    this.ancho = 300,
    this.chef,
    this.noche = false,
  });

  final String cuerpo;
  final String toldoA;
  final String toldoB;
  final MascotaTruck mascota;
  final String nombre;
  final double ancho;
  final AparienciaChef? chef;
  final bool noche;

  static final _cache = <(String, AparienciaChef?), String>{};

  @override
  Widget build(BuildContext context) {
    final llave = '$cuerpo$toldoA$toldoB${mascota.name}$noche';
    final texto = nombre.trim().isEmpty ? 'Mi truck' : nombre.trim();
    final chef = this.chef;
    return Semantics(
      label: 'Food truck $texto',
      excludeSemantics: true,
      child: SizedBox(
        width: ancho,
        height: ancho * tamanoTruck.height / tamanoTruck.width,
        child: FittedBox(
          child: SizedBox.fromSize(
            size: tamanoTruck,
            child: Stack(
              children: [
                Positioned.fill(
                  child: SvgPicture.string(
                    _cache.putIfAbsent(
                      (llave, chef),
                      () => svgTruck(
                        cuerpo: cuerpo,
                        toldoA: toldoA,
                        toldoB: toldoB,
                        mascota: mascota,
                        noche: noche,
                        dentro: chef == null
                            ? ''
                            : cuerpoChef(chef, PoseChef.saluda),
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
                        style: CocinaTexto.display(22)
                            .copyWith(color: const Color(0xFFA3200F)),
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
