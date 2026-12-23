import 'package:flutter/widgets.dart';

import '../../../shared/presentation/arte/svg_truck.dart';
import '../../../shared/presentation/widgets/truck_figura.dart';
import '../domain/apariencia_truck.dart';
import '../domain/reglas_truck.dart';

/// El truck de un jugador tal como lo arregló (pintura, toldo, letrero y
/// nombre).
class TruckDelJugador extends StatelessWidget {
  const TruckDelJugador({
    super.key,
    required this.truck,
    this.ancho = 300,
    this.noche = false,
  });

  final AparienciaTruck truck;
  final double ancho;
  final bool noche;

  @override
  Widget build(BuildContext context) {
    final colores = ReglasTruck.colores(truck);
    return TruckFigura(
      cuerpo: colores.cuerpo,
      toldoA: colores.toldoA,
      toldoB: colores.toldoB,
      mascota: mascotaTruck(truck.mascota),
      nombre: truck.nombre,
      ancho: ancho,
      noche: noche,
    );
  }
}

/// La mascota del letrero según su id guardado.
MascotaTruck mascotaTruck(String id) => switch (id) {
  'hotDog' => MascotaTruck.hotDog,
  'taco' => MascotaTruck.taco,
  _ => MascotaTruck.hamburguesa,
};
