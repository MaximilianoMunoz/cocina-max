/// Los degradados de los menús: el truck, el chef y los lugares de la
/// colonia. `documento` los busca aquí después de los de la partida.
library;

import 'degradados.dart';

String _v(String id, String arriba, String abajo) =>
    lineal(id, [(0, arriba, 1), (1, abajo, 1)]);

final degradadosMenu = <String, String>{
  // Truck.
  'cromo': lineal('cromo', const [
    (0, '#FFFFFF', 1),
    (.42, '#C9D4DA', 1),
    (.5, '#7D8D97', 1),
    (.62, '#DCE4E8', 1),
    (1, '#93A2AB', 1),
  ]),
  'techoTruck': _v('techoTruck', '#FFFDF4', '#D9CDB2'),
  'letreroRojo': _v('letreroRojo', '#FF6A4D', '#B4200F'),
  'vidrioTruck': lineal('vidrioTruck', const [
    (0, '#F2FDFF', 1),
    (.5, '#A9DFEC', 1),
    (1, '#5FB3C9', 1),
  ], x2: 1),
  'cocinaPrendida': lineal('cocinaPrendida', const [
    (0, '#FFD98A', 1),
    (.45, '#F2A24A', 1),
    (1, '#B65A22', 1),
  ]),
  'maderaTruck': lineal('maderaTruck', const [
    (0, '#F0BC7E', 1),
    (.4, '#C98245', 1),
    (1, '#8E4E22', 1),
  ]),
  'toldoLuz': lineal('toldoLuz', const [
    (0, '#FFFFFF', .35),
    (.5, '#FFFFFF', 0),
    (1, '#2A0D08', .22),
  ]),
  // Chef.
  'filipina': lineal('filipina', const [
    (0, '#FFFFFF', 1),
    (.55, '#F1F4FA', 1),
    (1, '#C4CDDD', 1),
  ]),
  'gorroChef': _v('gorroChef', '#FFFFFF', '#D8DFEB'),
  'pantalonChef': _v('pantalonChef', '#4A4660', '#262338'),
  'aceroVivo': lineal(
    'aceroVivo',
    const [(0, '#F7FBFC', 1), (.5, '#C6D2D8', 1), (1, '#8696A0', 1)],
    x2: 1,
    y2: 0,
  ),
  // Logo.
  'logoPan': redondo(
    'logoPan',
    const [
      (0, '#FFE0A0', 1),
      (.35, '#F8B552', 1),
      (.75, '#E58B2B', 1),
      (1, '#C46A1B', 1),
    ],
    cx: .36,
    cy: .22,
    r: .85,
  ),
  'logoPanB': _v('logoPanB', '#F2A846', '#C8701F'),
  'logoLechuga': _v('logoLechuga', '#A6E26A', '#5FB733'),
  'logoQueso': _v('logoQueso', '#FFE070', '#FFB21C'),
  'logoCarne': _v('logoCarne', '#8F4825', '#4A1D0D'),
  // Lugares.
  'cieloDia': lineal('cieloDia', const [
    (0, '#3FB4D6', 1),
    (.42, '#A5DDE0', 1),
    (.72, '#FFE3AE', 1),
    (1, '#FFC98A', 1),
  ]),
  'cieloNoche': lineal('cieloNoche', const [
    (0, '#1B1046', 1),
    (.5, '#5B2380', 1),
    (1, '#D7517F', 1),
  ]),
  'sol': redondo('sol', const [
    (0, '#FFFBE0', 1),
    (.25, '#FFEBA6', .7),
    (1, '#FFE3A0', 0),
  ]),
  'empedrado': _v('empedrado', '#B79A8C', '#8D7280'),
  'banqueta': _v('banqueta', '#F6E3C4', '#D9BE98'),
  'sombraAbajo': lineal('sombraAbajo', const [
    (0, '#2A1030', 0),
    (1, '#2A1030', .35),
  ]),
  'luzArriba': lineal('luzArriba', const [
    (0, '#FFFFFF', .4),
    (1, '#FFFFFF', 0),
  ]),
  'rayoLuz': lineal('rayoLuz', const [(0, '#FFFFFF', .32), (1, '#FFFFFF', 0)]),
  'focoLuz': redondo('focoLuz', const [
    (0, '#FFFDE8', 1),
    (.25, '#FFE27A', .75),
    (1, '#FFC229', 0),
  ]),
  'luzLugar': redondo('luzLugar', const [
    (0, '#FFE9B0', .5),
    (1, '#FFE9B0', 0),
  ]),
};
