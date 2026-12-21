/// Los degradados del arte, con nombre: un dibujo los usa con `url(#id)` y
/// `documento` mete solo los que aparecen. Todo lo que hay aquí lo pinta
/// flutter_svg (sin filtros ni desenfoques).
library;

/// Degradado recto de ([x1], [y1]) a ([x2], [y2]). Cada parada es
/// (posición, color, opacidad).
String lineal(
  String id,
  List<(double, String, double)> paradas, {
  double x1 = 0,
  double y1 = 0,
  double x2 = 0,
  double y2 = 1,
}) =>
    '<linearGradient id="$id" x1="$x1" y1="$y1" x2="$x2" y2="$y2">'
    '${_paradas(paradas)}</linearGradient>';

/// Degradado redondo con centro en ([cx], [cy]) y radio [r].
String redondo(
  String id,
  List<(double, String, double)> paradas, {
  double cx = .5,
  double cy = .5,
  double r = .5,
}) =>
    '<radialGradient id="$id" cx="$cx" cy="$cy" r="$r">'
    '${_paradas(paradas)}</radialGradient>';

String _paradas(List<(double, String, double)> paradas) => [
  for (final (o, c, a) in paradas)
    '<stop offset="$o" stop-color="$c"${a == 1 ? '' : ' stop-opacity="$a"'}/>',
].join();

String _v(String id, String arriba, String abajo) =>
    lineal(id, [(0, arriba, 1), (1, abajo, 1)]);

/// Volumen: luz arriba a la izquierda, color al centro y sombra en la orilla.
String _bola(
  String id,
  String luz,
  String medio,
  String sombra, {
  double cx = .4,
  double cy = .3,
  double r = .8,
}) => redondo(
  id,
  [(0, luz, 1), (.6, medio, 1), (1, sombra, 1)],
  cx: cx,
  cy: cy,
  r: r,
);

final degradados = <String, String>{
  // Luces y sombras.
  'sombra': redondo('sombra', const [
    (0, '#1A0A05', .55),
    (.6, '#1A0A05', .28),
    (1, '#1A0A05', 0),
  ]),
  // Luz arriba y sombra abajo, encima de cualquier color.
  'volumen': lineal('volumen', const [
    (0, '#FFFFFF', .42),
    (.32, '#FFFFFF', 0),
    (.62, '#2A0D08', 0),
    (1, '#2A0D08', .3),
  ]),
  'luzCalida': redondo('luzCalida', const [
    (0, '#FFE9B0', .5),
    (.55, '#FFE0A0', .16),
    (1, '#FFE0A0', 0),
  ]),
  'vidrio': lineal('vidrio', const [(0, '#EAFBFF', 1), (1, '#8CD0E4', 1)]),
  'paredTalavera': _v('paredTalavera', '#1C6A67', '#13504F'),
  'paredCantina': _v('paredCantina', '#8A3E2A', '#63281B'),
  'paredNeon': _v('paredNeon', '#33204A', '#1F1230'),
  'oro': redondo('oro', const [
    (0, '#FFF6C2', .95),
    (.45, '#FFD53D', .6),
    (1, '#FFB400', 0),
  ]),
  'verde': redondo('verde', const [
    (0, '#D9FF9E', .9),
    (.5, '#8EE04A', .5),
    (1, '#6CBF3A', 0),
  ]),
  'foco': redondo('foco', const [
    (0, '#FFFDE8', 1),
    (.25, '#FFE27A', .75),
    (1, '#FFC229', 0),
  ]),
  // Pan.
  'pan': redondo(
    'pan',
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
  'panLado': _v('panLado', '#F2A846', '#C8701F'),
  'miga': _bola(
    'miga',
    '#FFF1CF',
    '#FBD997',
    '#EDB763',
    cx: .45,
    cy: .35,
    r: .7,
  ),
  // Verduras, quesos y salsas.
  'lechuga': _v('lechuga', '#A6E26A', '#5FB733'),
  'jitomate': _v('jitomate', '#FF7A5C', '#DE3524'),
  'aguacate': lineal('aguacate', const [
    (0, '#F3F5A9', 1),
    (.6, '#CBE36F', 1),
    (1, '#8FC043', 1),
  ], x2: 1),
  'queso': _v('queso', '#FFE070', '#FFB21C'),
  'cebolla': _v('cebolla', '#F3DDF8', '#D3A3E0'),
  'jalapeno': _v('jalapeno', '#7CCB4A', '#2F8A2A'),
  'pina': _v('pina', '#FFE98C', '#F5B51E'),
  'mostaza': _v('mostaza', '#FFE155', '#F2AE00'),
  'catsup': _v('catsup', '#FF5A42', '#BE1C12'),
  'chipotle': _v('chipotle', '#C8602C', '#7A2C0C'),
  'mayonesa': _v('mayonesa', '#FFFDF2', '#EBDCB4'),
  'salsaVerde': _v('salsaVerde', '#7CC24A', '#3C8A2A'),
  'salsaRoja': _v('salsaRoja', '#E8573A', '#9E1E12'),
  'pastor': _v('pastor', '#EE7A36', '#B23C14'),
  'papa': lineal(
    'papa',
    const [(0, '#FFE58A', 1), (.6, '#FFC83A', 1), (1, '#EFA31C', 1)],
    x2: 1,
    y2: 0,
  ),
  'cono': _v('cono', '#FF5A42', '#D02A18'),
  // Bebidas.
  'horchata': _v('horchata', '#FFF7E4', '#E7D2A8'),
  'jamaica': _v('jamaica', '#E0407A', '#8C1147'),
  'refresco': _v('refresco', '#8A4A24', '#3F1A0A'),
  // Loza, barro, metal y madera.
  'plato': redondo(
    'plato',
    const [(0, '#FFFFFF', 1), (.6, '#FBF6EA', 1), (1, '#DCCFB6', 1)],
    cx: .4,
    cy: .25,
    r: .9,
  ),
  'barro': _bola('barro', '#F0A06A', '#CB6F3C', '#8E4320', cx: .35),
  'cobre': lineal(
    'cobre',
    const [(0, '#9C4C20', 1), (.3, '#F2A868', 1), (1, '#A4531F', 1)],
    x2: 1,
    y2: 0,
  ),
  'cobreV': _v('cobreV', '#F0AE6E', '#A85E28'),
  'acero': lineal('acero', const [
    (0, '#F7FBFC', 1),
    (.5, '#C6D2D8', 1),
    (1, '#8696A0', 1),
  ]),
  'aceroH': lineal(
    'aceroH',
    const [
      (0, '#8FA0AA', 1),
      (.2, '#EEF4F6', 1),
      (.7, '#C2CED5', 1),
      (1, '#83939D', 1),
    ],
    x2: 1,
    y2: 0,
  ),
  'hierro': _bola(
    'hierro',
    '#6A5F5B',
    '#403835',
    '#241E1C',
    cx: .45,
    cy: .4,
    r: .7,
  ),
  'brasa': redondo(
    'brasa',
    const [
      (0, '#FF9A3D', 1),
      (.35, '#D9481C', 1),
      (.75, '#5E1B0E', 1),
      (1, '#2A0D08', 1),
    ],
    cy: .75,
    r: .8,
  ),
  'brasaLujo': redondo(
    'brasaLujo',
    const [
      (0, '#FFC46A', 1),
      (.35, '#F0641E', 1),
      (.8, '#7A2410', 1),
      (1, '#34110A', 1),
    ],
    cy: .75,
    r: .8,
  ),
  'esmalte': lineal('esmalte', const [
    (0, '#FF6A4D', 1),
    (.5, '#E23B26', 1),
    (1, '#A31F12', 1),
  ]),
  'aceite': redondo(
    'aceite',
    const [(0, '#FFF0A0', 1), (.5, '#FFC93C', 1), (1, '#D98A12', 1)],
    cx: .45,
    cy: .35,
    r: .8,
  ),
  'flama': _v('flama', '#FFD84A', '#FF6A1C'),
  'tabla': _v('tabla', '#8E4C28', '#5F2D14'),
  'repisa': _v('repisa', '#D08A50', '#8E4E22'),
  // Pieles: a clara, b apiñonada, c morena y d trigueña.
  'pielA': _bola('pielA', '#FFD9B0', '#F2B27E', '#C97F4C', cy: .32),
  'pielB': _bola('pielB', '#E9B07C', '#CB8650', '#96582C', cy: .32),
  'pielC': _bola('pielC', '#C68A5B', '#9C6038', '#6B3B1D', cy: .32),
  'pielD': _bola('pielD', '#F6C79A', '#DE9C68', '#A9683A', cy: .32),
  // Pelo y ropa de los clientes.
  'peloCafe': _v('peloCafe', '#5A3A28', '#22120B'),
  'peloNegro': _v('peloNegro', '#4A3550', '#170C1E'),
  'peloCana': _v('peloCana', '#F5F2F5', '#B3A8B8'),
  'peloCastano': _v('peloCastano', '#A8602A', '#5B2C10'),
  'camisa': _v('camisa', '#F4FAFF', '#A9C4E4'),
  'corbata': _v('corbata', '#F2503A', '#A61E14'),
  'mascara': _bola('mascara', '#A35BD6', '#6E2BA0', '#421263', cy: .25, r: .9),
  'capa': _v('capa', '#F2503A', '#94180F'),
  'vestido': _v('vestido', '#FFDE6B', '#EFA21A'),
  'vestidoVip': _v('vestidoVip', '#8F4FC4', '#48206F'),
  'boa': _bola('boa', '#FFB3DA', '#F0579F', '#B9256F'),
  'lentes': lineal('lentes', const [
    (0, '#7B5BB0', 1),
    (.45, '#2A1840', 1),
    (1, '#120820', 1),
  ], x2: 1),
  'rebozo': _v('rebozo', '#F0408F', '#A5125A'),
  'manta': _v('manta', '#FFF9EA', '#DCCBA8'),
  'sudadera': _v('sudadera', '#4CC78F', '#16785A'),
  'paja': _v('paja', '#FFE9A8', '#DDAE56'),
  'hawaiana': _v('hawaiana', '#2CC0C0', '#0E7F8C'),
  'gorro': _v('gorro', '#A6E26A', '#5FA833'),
};
