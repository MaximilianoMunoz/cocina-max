import '../../../features/partida/domain/ingrediente.dart';
import 'arte_comida.dart';
import 'arte_comun.dart';
import 'svg_hotdog.dart';
import 'svg_pastor.dart';

final _cache = <(Ingrediente, int, int), String>{};

/// SVG del ingrediente (viewBox 64×64). [punto] es qué tan cocido va lo que
/// se asa o se fríe: 0 crudo, 1 en su punto, 2 quemado (sin valor = en su
/// punto). [llenado] (0 a 1) es lo lleno del vaso en las bebidas.
String svgIngrediente(Ingrediente i, {double? punto, double llenado = 1}) {
  final p = pasoDeCoccion(punto ?? 1);
  final nivel = (llenado.clamp(0.0, 1.0) * 10).round();
  return _cache.putIfAbsent((
    i,
    p,
    nivel,
  ), () => documento('0 0 64 64', _cuerpo(i, p / pasosDeCoccion, nivel / 10)));
}

/// Solo el dibujo (sin `<svg>`), para meterlo en otro: la carne en la
/// plancha, las papas en la canastilla…
String cuerpoIngrediente(Ingrediente i, {double? punto, double llenado = 1}) =>
    _cuerpo(i, (punto ?? 1).clamp(0.0, 2.0), llenado.clamp(0.0, 1.0));

String _cuerpo(Ingrediente i, double e, double llenado) => switch (i) {
  Ingrediente.carne => mover(32, 31, .86, cuerpoCarne(e)),
  Ingrediente.salchicha => cuerpoSalchicha(e),
  Ingrediente.tortilla => cuerpoTortilla(e),
  Ingrediente.carnePastor => cuerpoCarnePastor(),
  Ingrediente.panHotDog => cuerpoPanHotDog(),
  Ingrediente.pina => cuerpoPina(),
  Ingrediente.cilantro => cuerpoCilantro(),
  Ingrediente.salsaVerde => cuerpoSalsa(verde: true),
  Ingrediente.salsaRoja => cuerpoSalsa(verde: false),
  Ingrediente.panArriba => mover(32, 42, .82, cuerpoPanArriba()),
  Ingrediente.panAbajo => mover(32, 28, .86, cuerpoPanAbajo()),
  Ingrediente.queso => mover(32, 32, 1.5, cuerpoRebanadaQueso()),
  Ingrediente.lechuga => mover(33, 33, .96, cuerpoHojaLechuga()),
  Ingrediente.jitomate => mover(32, 31, 1.4, cuerpoRodajaJitomate()),
  Ingrediente.cebolla => mover(31, 32, 1.05, cuerpoAnillosCebolla()),
  Ingrediente.jalapeno => mover(31, 31, 1.18, cuerpoJalapeno()),
  Ingrediente.aguacate => mover(32, 33, 1.22, cuerpoMitadAguacate()),
  Ingrediente.catsup => _botella('catsup', '#D7261E', '#FFF3D6', '#6E0F08'),
  Ingrediente.mostaza => _botella('mostaza', '#F2AE00', '#E8412C', '#8A5A00'),
  Ingrediente.chipotle => _botella('chipotle', '#8E3A12', '#FFC229', '#4A1806'),
  Ingrediente.mayonesa => _botella('mayonesa', '#17B2A6', '#17B2A6', '#8C7A4A'),
  Ingrediente.papas => mover(32, 37, .96, cuerpoPapasEnCono(e)),
  Ingrediente.aros => mover(32, 33, .94, cuerpoAros(e)),
  Ingrediente.horchata => _vaso('horchata', '#17B2A6', llenado),
  Ingrediente.jamaica => _vaso('jamaica', '#E4157A', llenado),
  Ingrediente.refresco => _vaso('refresco', '#E8412C', llenado),
};

String _botella(String salsa, String punto, String tapa, String linea) =>
    mover(32, 37, .95, cuerpoBotella(salsa, punto, tapa, linea));

String _vaso(String liquido, String tapa, double llenado) =>
    mover(32, 35, .96, cuerpoVaso(liquido, tapa, llenado));
