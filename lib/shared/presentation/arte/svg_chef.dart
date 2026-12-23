import '../../../features/jugador/domain/apariencia_chef.dart';
import 'arte_comun.dart';
import 'degradados.dart';
import 'svg_cliente.dart';

/// Cómo está parado el chef: saludando con su espátula, festejando con los
/// brazos arriba, esperando con las manos al frente o triste porque no
/// alcanzó la meta.
enum PoseChef { saluda, festeja, espera, triste }

/// Tamaño del dibujo del chef; pisa en y = 170.
const anchoChef = 124.0;
const altoChef = 180.0;

final _cache = <(AparienciaChef, PoseChef, int?), String>{};
final _retratos = <AparienciaChef, String>{};

String _hex(int argb) =>
    '#${(argb & 0xFFFFFF).toRadixString(16).padLeft(6, '0').toUpperCase()}';

/// El contorno de lo blanco (filipina y gorro).
const _blanco = '#6F7B93';

/// SVG del chef de pie (viewBox de [anchoChef] × [altoChef]), con la misma
/// cara, manos y volumen que los clientes. [jugador] 1 o 2 pone la tarima
/// de su color bajo los pies (modo en pareja).
String svgChef(AparienciaChef a, PoseChef pose, {int? jugador}) =>
    _cache.putIfAbsent(
      (a, pose, jugador),
      () => documento(
        '-62 -170 $anchoChef $altoChef',
        '${jugador == null ? '' : _tarima(jugador)}${cuerpoChef(a, pose)}',
      ),
    );

/// Solo la cara, para el avatar (cuadrado; se recorta en círculo).
String svgRetratoChef(AparienciaChef a) => _retratos.putIfAbsent(
  a,
  () => documento('-32 -139 64 64', cuerpoChef(a, PoseChef.espera)),
);

/// Dos chefs juntos, para el acceso a Amigos.
final svgAmigos = () {
  final chefs = AparienciaChef.ejemplos.values.toList();
  return documento(
    '-26 -24 52 46',
    '<clipPath id="pie"><rect x="-26" y="-26" width="52" height="47"/></clipPath><g clip-path="url(#pie)">'
        '${mover(10, 58, .5, cuerpoChef(chefs[2], PoseChef.espera))}${mover(-9, 62, .52, cuerpoChef(chefs[0], PoseChef.espera))}</g>',
  );
}();

/// Los dos chefs de En pareja, de la cintura para arriba (164×100): juntos
/// en cooperativo y con un rayo en medio en versus.
String svgDueto({required bool versus}) {
  final chefs = AparienciaChef.ejemplos.values.toList();
  final pose = versus ? PoseChef.espera : PoseChef.saluda;
  final x = versus ? 42.0 : 36.0;
  return documento(
    '-82 -136 164 100',
    '${mover(-x, 0, .84, cuerpoChef(chefs[1], pose))}${mover(x, 0, .84, cuerpoChef(chefs[2], pose))}'
        '${versus ? '<path d="M10 -96L-16 -60H-2L-9 -36L16 -71H3z" fill="#FFC229" stroke="#6B3E00" stroke-width="2.4" stroke-linejoin="round"/>' : ''}',
  );
}

/// El mandil de cerca, para escoger su dibujo.
String svgMandilChef(AparienciaChef a) => _mandiles.putIfAbsent(
  a,
  () => documento('-40 -60 80 56', cuerpoChef(a, PoseChef.festeja)),
);

final _mandiles = <AparienciaChef, String>{};

String _tarima(int jugador) {
  final (tapa, lado) = jugador == 2
      ? ('#E4157A', '#8A0E4B')
      : ('#17B2A6', '#0A5A54');
  return '<ellipse cy="3" rx="58" ry="11" fill="$lado"/><ellipse cy="-1" rx="58" ry="11" fill="$tapa"/>'
      '${trazo('M-46 -4Q-30 -10 -8 -10.5', '#FFFFFF', 2, ' opacity=".6"')}';
}

String _brazo(String d) =>
    '${trazo(d, _blanco, 17.4)}${trazo(d, '#EEF2F8', 14)}'
    '${trazo(d, '#FFFFFF', 5, ' opacity=".7" transform="translate(-2 -1)"')}';

final _espatula =
    '${trazo('M0 4V-22', '#5A2A0C', 5.5)}${trazo('M0 3V-16', '#C8763A', 3)}'
    '<path d="M0 -20V-30" stroke="#5C6B75" stroke-width="3.6"/>'
    '<path d="M-8 -30H8L10 -50Q0 -54 -10 -50z" fill="url(#aceroVivo)" stroke="#4B5C66" stroke-width="1.7" stroke-linejoin="round"/>'
    '${trazo('M-4 -34L-5 -46M0 -34V-47M4 -34L5 -46', '#6E7F89', 1.7)}';

/// El chef con los pies en (0, 0), para meterlo en otro dibujo.
String cuerpoChef(AparienciaChef a, PoseChef pose) {
  final color = _hex(a.piel);
  final tono = color.substring(1);
  final piel = (
    id: 'piel$tono',
    clara: claro(color, .2),
    media: color,
    linea: oscuro(color, .58),
  );
  final pelo = _hex(a.colorPelo);
  final idPelo = 'pelo${pelo.substring(1)}';
  final lineaPelo = oscuro(pelo, .62);
  final mandil = _hex(a.mandil);
  final idMandil = 'mandil${mandil.substring(1)}';
  final lineaMandil = oscuro(mandil, .58);
  final defs =
      '<defs>${redondo(piel.id, [(0, piel.clara, 1), (.6, color, 1), (1, oscuro(color, .26), 1)], cx: .4, cy: .32, r: .8)}'
      '${lineal(idPelo, [(0, claro(pelo, .2), 1), (1, oscuro(pelo, .35), 1)])}'
      '${lineal(idMandil, [(0, claro(mandil, .2), 1), (1, oscuro(mandil, .28), 1)])}</defs>';

  final (cara, giro) = switch (pose) {
    PoseChef.saluda => (ExpresionCliente.contento, -4.0),
    PoseChef.festeja => (ExpresionCliente.bailando, 4.0),
    PoseChef.espera => (ExpresionCliente.contento, 0.0),
    PoseChef.triste => (ExpresionCliente.triste, 5.0),
  };
  final (atras, frente) = switch (pose) {
    PoseChef.saluda => (
      _brazo('M20 -70Q36 -66 38 -88') + manoDe(39, -99, piel, -10),
      _brazo('M-21 -69Q-38 -58 -33 -44') +
          mover(-33, -40, 1, _espatula, -16) +
          manoDe(-32, -40, piel, 20),
    ),
    PoseChef.festeja => (
      _brazo('M-20 -70Q-40 -78 -37 -100') +
          mover(-37, -112, 1, _espatula, -10) +
          manoDe(-37, -111, piel, 10) +
          _brazo('M20 -70Q40 -78 37 -100') +
          manoDe(37, -111, piel, -10),
      '',
    ),
    PoseChef.espera => (
      '',
      _brazo('M-21 -69Q-36 -52 -20 -42') +
          _brazo('M21 -69Q36 -52 20 -42') +
          manoDe(-16, -41, piel, 40) +
          manoDe(16, -41, piel, -40),
    ),
    PoseChef.triste => (
      '',
      _brazo('M-21 -69Q-34 -54 -31 -36') +
          manoDe(-31, -28, piel, 6) +
          _brazo('M21 -69Q34 -54 31 -36') +
          manoDe(31, -28, piel, -6),
    ),
  };

  final botones = [
    for (final (x, y) in const [(-6, -62), (-6, -54), (10, -62), (10, -54)])
      '<circle cx="$x" cy="$y" r="2" fill="#3A4258"/><circle cx="${x - .6}" cy="${y - .7}" r=".7" fill="#C9D2E4"/>',
  ].join();
  final cuerpo =
      '${sombraSuave(0, 1, 40, 7)}'
      // Piernas y zapatos.
      '<path d="M-16 -34H-1.5V-7H-15zM16 -34H1.5V-7H15z" fill="url(#pantalonChef)" stroke="#15131F" stroke-width="1.6" stroke-linejoin="round"/>'
      '<path d="M-1 -1C-1 -8 -7 -9 -12 -9C-19 -8 -21 -3 -20 1H-1zM1 -1C1 -8 7 -9 12 -9C19 -8 21 -3 20 1H1z" fill="#2B1F2E" stroke="#120B14" stroke-width="1.5" stroke-linejoin="round"/>'
      '${trazo('M-16 -5Q-13 -7 -9 -7M9 -7Q13 -7 16 -5', '#8D7A95', 1.7)}'
      '$atras${cuelloDe(7, -84, piel)}'
      // Filipina.
      '<path d="M-25 -28C-29 -52 -27 -70 -16 -75L-7 -78Q0 -70 7 -78L16 -75C27 -70 29 -52 25 -28Q0 -22 -25 -28z" fill="url(#filipina)" stroke="$_blanco" stroke-width="1.7" stroke-linejoin="round"/>'
      '<path d="M-7 -79L-13 -70L-1 -68zM7 -79L13 -70L1 -68z" fill="#FFFFFF" stroke="$_blanco" stroke-width="1.5" stroke-linejoin="round"/>'
      '${trazo('M5 -67C7 -60 7 -54 6 -48', '#B3BDCE', 1.5)}$botones'
      '${a.accesorio == AccesorioChef.paliacate ? '<path d="M-15 -79Q0 -71 15 -79L4 -62Q0 -57 -4 -62z" fill="url(#capa)" stroke="#5E0C06" stroke-width="1.6" stroke-linejoin="round"/><g fill="#FFFFFF"><circle cx="-6" cy="-72" r="1.3"/><circle cx="6" cy="-72" r="1.3"/><circle cy="-66" r="1.3"/></g>' : ''}'
      // Mandil con su estampado y la bolsa con la comanda.
      '<path d="M-27.5 -47Q0 -41 27.5 -47L25 -13Q0 -6 -25 -13z" fill="url(#$idMandil)" stroke="$lineaMandil" stroke-width="1.7" stroke-linejoin="round"/>'
      '${_estampado(a.estampado)}'
      '<path d="M-28 -49Q0 -43 28 -49V-43Q0 -37 -28 -43z" fill="$lineaMandil" opacity=".55"/>'
      '<path d="M-12 -32Q0 -29 12 -32V-20Q0 -17 -12 -20z" fill="url(#$idMandil)"/><path d="M-12 -32Q0 -29 12 -32V-20Q0 -17 -12 -20z" fill="#FFFFFF" opacity=".22"/>'
      '${trazo('M-12 -32Q0 -29 12 -32V-20Q0 -17 -12 -20V-32', lineaMandil, 1.3, ' opacity=".7"')}'
      '<path d="M4 -31L15 -32L16 -17L5 -16z" fill="#FFF8E8" stroke="#B9A98B" stroke-width="1.2" stroke-linejoin="round"/>${trazo('M6 -20L15.5 -21', '#E8412C', 1.6)}'
      '${trazo('M-20 -40C-21 -30 -20 -22 -19 -17', '#FFFFFF', 2, ' opacity=".4"')}'
      '$frente';

  // Cabeza: pelo de atrás, cara, pelo de enfrente, lentes y gorro.
  final gorro = a.gorro;
  final b = StringBuffer();
  if (a.pelo == PeloChef.chongo && gorro != GorroChef.alto) {
    b.write(
      '<circle cy="-32" r="10.5" fill="url(#$idPelo)" stroke="$lineaPelo" stroke-width="1.6"/>'
      '${trazo('M-5 -36Q0 -40 6 -36', claro(pelo, .45), 2)}',
    );
  }
  if (a.pelo == PeloChef.rizado) b.write(_rizos(idPelo, lineaPelo));
  if (a.pelo == PeloChef.largo) {
    b.write(
      '<path d="M-22 -6C-26 -30 26 -30 22 -6C22 8 27 18 26 26Q18 31 10 25V4H-10V25Q-18 31 -26 26C-27 18 -22 8 -22 -6z" fill="url(#$idPelo)" stroke="$lineaPelo" stroke-width="1.6" stroke-linejoin="round"/>',
    );
  }
  b
    ..write(cabezaDe(19.5, 21, piel, 1.05))
    ..write(
      mover(
        0,
        .5,
        1,
        caraDe(
          cara,
          piel,
          ex: 8.2,
          k: 1.02,
          boca: 10.5,
          ceja: luzDe(pelo) > 150 ? oscuro(pelo, .3) : lineaPelo,
        ),
      ),
    );
  if (a.accesorio == AccesorioChef.bigote) {
    b.write(
      '<path d="M0 8.5C-4 5.5 -11 6 -14 11C-9 12.5 -4 12 0 10C4 12 9 12.5 14 11C11 6 4 5.5 0 8.5z" fill="url(#$idPelo)" stroke="$lineaPelo" stroke-width="1"/>',
    );
  }
  b.write(switch (a.pelo) {
    PeloChef.corto =>
      '<path d="M-20 1C-23 -14 -16 -25 0 -25S23 -14 20 1C18 -7 16 -11 13 -14C6 -11 -6 -11 -13 -14C-16 -11 -18 -7 -20 1z" fill="url(#$idPelo)" stroke="$lineaPelo" stroke-width="1.5" stroke-linejoin="round"/>',
    PeloChef.chongo =>
      '<path d="M-20 2C-24 -14 -15 -25 0 -25S24 -14 20 2C17 -8 9 -13 0 -13S-17 -8 -20 2z" fill="url(#$idPelo)" stroke="$lineaPelo" stroke-width="1.5" stroke-linejoin="round"/>',
    PeloChef.largo =>
      '<path d="M-20 4C-24 -14 -15 -25 0 -25S24 -14 20 4C18 -6 10 -10 3 -18C-2 -10 -14 -8 -20 4z" fill="url(#$idPelo)" stroke="$lineaPelo" stroke-width="1.5" stroke-linejoin="round"/>',
    PeloChef.rapado =>
      '<path d="M-19 -5C-20 -18 -12 -22 0 -22S20 -18 19 -5C15 -13 8 -15.500 0 -15.500S-15 -13 -19 -5z" fill="$pelo" opacity=".55"/>',
    PeloChef.rizado => '',
  });
  if (a.accesorio == AccesorioChef.lentes) {
    b.write(
      '<g fill="#EAF7FF" fill-opacity=".1" stroke="#2A1840" stroke-width="2.2"><circle cx="-8.5" cy=".5" r="8"/><circle cx="8.5" cy=".5" r="8"/></g>'
      '<path d="M-1 -.5Q0 -2 1 -.5M-16.500 0L-19 -1M16.500 0L19 -1" stroke="#2A1840" stroke-width="2" fill="none"/>'
      '${trazo('M-12 -4L-10 -6M5 -4L7 -6', '#FFFFFF', 1.7)}',
    );
  }
  b.write(_gorro(gorro, idMandil, lineaMandil));
  return '$defs$cuerpo${mover(0, -98, 1, b.toString(), giro)}';
}

String _estampado(EstampadoMandil e) => switch (e) {
  EstampadoMandil.liso => '',
  EstampadoMandil.rayas => trazo(
    'M-19 -43L-17.500 -13M-9.500 -42L-9 -11M0 -41.500V-10.500M9.500 -42L9 -11M19 -43L17.500 -13',
    '#FFFFFF',
    2.6,
    ' opacity=".45"',
  ),
  EstampadoMandil.talavera =>
    '<g fill="#FFF3D6"><circle cx="-18.500" cy="-35" r="3"/><circle cx="18.500" cy="-35" r="3"/><circle cx="-17.500" cy="-19" r="3"/><circle cx="18" cy="-19" r="3"/><circle cy="-12.500" r="2.600"/><circle cx="-9" cy="-37.500" r="1.500"/><circle cx="9" cy="-37.500" r="1.500"/><circle cx="-10" cy="-14" r="1.500"/><circle cx="10" cy="-14" r="1.500"/></g>'
        '<g fill="#6A2C8F"><circle cx="-18.500" cy="-35" r="1.200"/><circle cx="18.500" cy="-35" r="1.200"/><circle cx="-17.500" cy="-19" r="1.200"/><circle cx="18" cy="-19" r="1.200"/><circle cy="-12.500" r="1"/></g>',
};

String _rizos(String id, String linea) => [
  for (final (x, y, r) in const [
    (-20.0, 2.0, 7.0),
    (-23.0, -7.0, 7.0),
    (-19.0, -16.0, 7.5),
    (-10.0, -23.0, 8.0),
    (1.0, -25.0, 8.0),
    (12.0, -22.0, 8.0),
    (20.0, -15.0, 7.5),
    (23.0, -6.0, 7.0),
    (20.0, 3.0, 7.0),
  ])
    '<circle cx="${n(x)}" cy="${n(y)}" r="${n(r)}" fill="url(#$id)" stroke="$linea" stroke-width="1.3"/>',
].join();

String _gorro(GorroChef g, String idMandil, String lineaMandil) => switch (g) {
  GorroChef.alto =>
    '<path d="M-17 -15C-30 -17 -31 -36 -17 -37C-14 -47 14 -47 17 -37C31 -36 30 -17 17 -15z" fill="url(#gorroChef)" stroke="$_blanco" stroke-width="1.7" stroke-linejoin="round"/>'
        '${trazo('M-8 -20C-10 -27 -9 -32 -8 -35M8 -20C10 -27 9 -32 8 -35M0 -20V-34', '#B9C3D4', 1.8)}'
        '<path d="M-19 -18Q0 -24 19 -18V-9Q0 -15 -19 -9z" fill="#FFFFFF" stroke="$_blanco" stroke-width="1.7" stroke-linejoin="round"/>'
        '${trazo('M-20 -32C-18 -37 -14 -38 -10 -40', '#FFFFFF', 2.6)}',
  GorroChef.bandana =>
    '<path d="M19 -10L31 -19Q34 -13 30 -9Q35 -5 31 0L19 -6z" fill="url(#$idMandil)" stroke="$lineaMandil" stroke-width="1.5" stroke-linejoin="round"/>'
        '<path d="M-21.500 -5C-23 -22 -12 -28 0 -28S23 -22 21.500 -5Q0 -17 -21.500 -5z" fill="url(#$idMandil)" stroke="$lineaMandil" stroke-width="1.7" stroke-linejoin="round"/>'
        '<g fill="#FFFFFF"><circle cx="-12" cy="-17" r="1.900"/><circle cy="-21" r="1.900"/><circle cx="12" cy="-17" r="1.900"/><circle cx="-6" cy="-24" r="1.900"/><circle cx="6" cy="-24" r="1.900"/></g>'
        '${trazo('M-15 -20C-11 -24 -7 -25.500 -3 -26', '#FFFFFF', 2.2, ' opacity=".5"')}',
  GorroChef.gorra =>
    '<path d="M-20.500 -7C-22 -24 -11 -28 0 -28S22 -24 20.500 -7Q0 -15 -20.500 -7z" fill="url(#capa)" stroke="#5E0C06" stroke-width="1.7" stroke-linejoin="round"/>'
        '<path d="M10 -13C22 -14 34 -9 36 -4C26 -5 16 -6 8 -10z" fill="#C8301F" stroke="#5E0C06" stroke-width="1.7" stroke-linejoin="round"/><circle cy="-28" r="2.600" fill="#FFC229" stroke="#8A5A00" stroke-width="1"/>'
        '${trazo('M-14 -20C-10 -24 -6 -25 -2 -25.500', '#FFB9A6', 2.2, ' opacity=".8"')}',
  GorroChef.ninguno => '',
};
