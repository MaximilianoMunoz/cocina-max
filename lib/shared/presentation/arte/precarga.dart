import 'package:flutter_svg/flutter_svg.dart';

import '../../../features/partida/domain/ingrediente.dart';
import '../../../features/partida/domain/nivel.dart';
import '../../../features/partida/domain/reglas_partida.dart';
import 'arte_comida.dart';
import 'svg_cliente.dart';
import 'svg_equipo.dart';
import 'svg_fiesta.dart';
import 'svg_ingrediente.dart';

/// Cuántos dibujos SVG ya leídos se guardan. Una partida usa unos 300 (cada
/// cliente con sus caras, la carne en cada punto…): con los 100 de fábrica
/// se tiraban y se volvían a leer a media partida.
const dibujosGuardados = 700;

/// Lee antes de empezar los dibujos que van a salir en la partida de
/// [nivel], para que nada aparezca un instante tarde la primera vez. Va de
/// uno en uno y se detiene si [sigue] dice que ya no hace falta.
Future<void> precargarPartida(
  Nivel nivel, {
  required bool Function() sigue,
}) async {
  final dibujos = <String>{
    for (final tipo in nivel.clientes)
      for (final cara in ExpresionCliente.values) ...[
        svgCliente(tipo, cara),
        ?svgManosCliente(tipo, cara),
      ],
    for (final i in nivel.ingredientes)
      if (i.estacion == Estacion.bebidas)
        for (var k = 0; k <= 10; k++) svgIngrediente(i, llenado: k / 10)
      else if (i.estacion == Estacion.plancha ||
          i.estacion == Estacion.freidora)
        for (var k = 0; k <= 2 * pasosDeCoccion; k++) ...[
          svgIngrediente(i, punto: k / pasosDeCoccion),
          if (i.estacion == Estacion.freidora) ...[
            svgCanastilla(i, k / pasosDeCoccion),
            svgCanastilla(i, k / pasosDeCoccion, enCazo: true),
          ],
        ]
      else
        svgIngrediente(i),
    for (var k = 0; k <= ReglasPartida.picosPinata; k++) svgPinata(k),
    for (var k = 0; k < 8; k++) ...[svgDulce(k), svgPedazo(k)],
    for (final aro in const [null, 'listo', 'elegido']) svgPlato(aro),
    svgCalle(fiesta: true),
    svgPapelPicado,
    svgFoquitos,
    svgEstallido,
    svgResplandor,
    svgMoneda,
  };
  for (final d in dibujos) {
    if (!sigue()) return;
    await SvgStringLoader(d).loadBytes(null);
  }
}
