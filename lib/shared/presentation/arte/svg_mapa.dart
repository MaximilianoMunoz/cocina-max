import 'arte_comun.dart';

/// El mapa de la aventura: cada colonia es un cuadro de [anchoColonia] ×
/// [altoMapa] con su suelo, sus cosas y su tramo del camino. Los cuadros van
/// uno junto al otro y el camino pasa de largo.
const anchoColonia = 690.0;
const altoMapa = 390.0;

/// Lo que mide la última, que todavía no se puede visitar.
const anchoProxima = 430.0;

/// Dónde van los seis niveles de cada colonia, dentro de su cuadro.
const nodosMapa = <List<(double, double)>>[
  [(100, 286), (180, 186), (310, 290), (430, 214), (560, 188), (640, 306)],
  [(96, 222), (196, 306), (308, 214), (420, 300), (530, 206), (632, 292)],
  [(92, 206), (188, 292), (300, 196), (414, 288), (524, 300), (628, 206)],
  [(88, 296), (184, 204), (300, 292), (408, 206), (520, 292), (624, 208)],
];

const _suelos = [
  ('#A9D98A', '#8FCB74', '#6FB052'),
  ('#FFE3A6', '#F7D389', '#DDB05E'),
  ('#93D6B4', '#7AC79F', '#4FA67C'),
  ('#E6BFE3', '#D8A9D6', '#B77FBB'),
  ('#FFE7B4', '#F9D793', '#E0B66A'),
];

final _cuadros = <int, String>{};

/// El cuadro de la colonia [i] (de 0 a 4; la 4 es la que viene).
String svgColonia(int i) => _cuadros.putIfAbsent(i, () {
  final w = i < nodosMapa.length ? anchoColonia : anchoProxima;
  final (suelo, sombra, pasto) = _suelos[i];
  final b = StringBuffer(
    '<rect width="${n(w)}" height="390" fill="$suelo"/>'
    '<path d="M0 0H${n(w)}V92Q${n(w * .78)} 128 ${n(w * .6)} 96T${n(w * .26)} 110T0 92z" fill="$sombra"/>'
    '<path d="M0 390V346Q${n(w * .22)} 326 ${n(w * .45)} 354T${n(w * .82)} 350T${n(w)} 346V390z" fill="$sombra"/>',
  );
  final motas = StringBuffer();
  for (var k = 0; k < 40; k++) {
    motas.write(
      'M${n((k * 83.0) % (w - 60) + 20)} ${n((k * 131.0) % 372 + 8)}l3 -6 3 6',
    );
  }
  b.write(trazo(motas.toString(), pasto, 1.8));
  // La orilla con la colonia de al lado, partida entre los dos cuadros.
  const orilla = 'C24 80 -30 160 10 220S-2 330 34 400';
  // Cada pedazo ajeno lleva también sus franjas, para que no se note dónde
  // se juntan los cuadros.
  String pedazo(int c, String id, String forma) =>
      '<clipPath id="$id"><path d="$forma"/></clipPath><g clip-path="url(#$id)"><rect x="-80" y="-10" width="180" height="420" fill="${_suelos[c].$1}"/>'
      '<rect x="-80" y="-10" width="180" height="102" fill="${_suelos[c].$2}"/><rect x="-80" y="346" width="180" height="60" fill="${_suelos[c].$2}"/></g>';
  if (i > 0) {
    b.write(
      '${pedazo(i - 1, 'antes', 'M0 -10${orilla}H-80V-10z')}'
      '${trazo('M0 -10$orilla', _suelos[i].$2, 5, ' opacity=".8"')}',
    );
  }
  if (i + 1 < _suelos.length) {
    b.write(
      '<g transform="translate(${n(w)} 0)">${pedazo(i + 1, 'sigue', 'M0 -10${orilla}H100V-10z')}'
      '${trazo('M0 -10$orilla', _suelos[i + 1].$2, 5, ' opacity=".8"')}</g>',
    );
  }
  b
    ..write(_atras[i])
    ..write(_camino(i))
    ..write(_adelante[i]);
  return documento('0 0 ${n(w)} 390', b.toString());
});

/// El camino completo como una curva que pasa por todos los niveles; en
/// cada cuadro solo se ve su tramo.
String _camino(int i) {
  final puntos = <(double, double)>[(-90, 318)];
  for (var c = 0; c < nodosMapa.length; c++) {
    for (final (x, y) in nodosMapa[c]) {
      puntos.add((x + c * anchoColonia, y));
    }
  }
  final fin = nodosMapa.length * anchoColonia;
  puntos
    ..add((fin + 100, 288))
    ..add((fin + 210, 214))
    ..add((fin + 330, 250));
  final d = StringBuffer('M${n(puntos[0].$1)} ${n(puntos[0].$2)}');
  for (var k = 0; k + 1 < puntos.length; k++) {
    final p0 = puntos[k == 0 ? 0 : k - 1];
    final p1 = puntos[k];
    final p2 = puntos[k + 1];
    final p3 = puntos[k + 2 < puntos.length ? k + 2 : k + 1];
    const t = .19;
    d.write(
      'C${n(p1.$1 + (p2.$1 - p0.$1) * t)} ${n(p1.$2 + (p2.$2 - p0.$2) * t)} '
      '${n(p2.$1 - (p3.$1 - p1.$1) * t)} ${n(p2.$2 - (p3.$2 - p1.$2) * t)} ${n(p2.$1)} ${n(p2.$2)}',
    );
  }
  final x = n(-i * anchoColonia);
  return '<g transform="translate($x 4)">${trazo('$d', '#7A5A34', 35, ' opacity=".25"')}</g>'
      '<g transform="translate($x 0)">${trazo('$d', '#D9B27A', 33)}${trazo('$d', '#F6E0B8', 27)}'
      '${trazo('$d', '#FFFFFF', 3, ' stroke-dasharray="9 11" opacity=".9"')}</g>';
}

// ----------------------------------------------------------------------
// Las cosas del mapa
// ----------------------------------------------------------------------

String _sombra(double rx, double ry) =>
    '<ellipse cx="3" cy="3" rx="${n(rx)}" ry="${n(ry)}" fill="#4A2A10" opacity=".2"/>';

String _arbol(
  double x,
  double y, [
  double s = 1,
  String luz = '#8AD04F',
  String base = '#5DA838',
]) => mover(
  x,
  y,
  s,
  '${_sombra(18, 5)}<rect x="-3" y="-14" width="6" height="16" rx="2" fill="#8A4A22"/><circle cx="-9" cy="-20" r="11" fill="$base"/><circle cx="9" cy="-20" r="11" fill="$base"/><circle cy="-30" r="14" fill="$base"/>'
  '<circle cx="-4" cy="-33" r="8" fill="$luz"/><circle cx="-11" cy="-22" r="5" fill="$luz"/>',
);

String _jacaranda(double x, double y, [double s = 1]) =>
    _arbol(x, y, s, '#D9A6F0', '#A66BD0');

String _palma(double x, double y, [double s = 1]) => mover(
  x,
  y,
  s,
  '${_sombra(20, 5)}${trazo('M0 0Q8 -24 2 -48', '#A9682F', 6)}${trazo('M0 -8h5M3 -20h5M4 -32h4', '#7A4319', 1.6)}'
  '<g fill="#4FA63A" stroke="#22600F" stroke-width="1.2" stroke-linejoin="round"><path d="M2 -48Q-22 -62 -30 -40Q-14 -50 2 -48zM2 -48Q26 -62 34 -40Q18 -50 2 -48zM2 -48Q-14 -76 -30 -62Q-12 -62 2 -48zM2 -48Q20 -76 34 -62Q16 -62 2 -48z"/></g>'
  '<circle cx="-2" cy="-45" r="3.6" fill="#8A4A22"/><circle cx="6" cy="-45" r="3.6" fill="#8A4A22"/>',
);

String _casita(
  double x,
  double y,
  String color, [
  String techo = '#D9632E',
  double w = 34,
  double h = 26,
]) => mover(
  x,
  y,
  1,
  '${_sombra(w * .7, 6)}<rect x="${n(-w / 2)}" y="${n(-h)}" width="${n(w)}" height="${n(h)}" fill="$color"/><rect x="${n(w / 2 - 7)}" y="${n(-h)}" width="7" height="${n(h)}" fill="#5A1E3A" opacity=".14"/>'
  '<path d="M${n(-w / 2 - 4)} ${n(-h)}L${n(-w / 2 + 5)} ${n(-h - 13)}H${n(w / 2 - 5)}L${n(w / 2 + 4)} ${n(-h)}z" fill="$techo"/>${trazo('M${n(-w / 2 - 4)} ${n(-h)}H${n(w / 2 + 4)}', '#7A2A0C', 1.6, ' opacity=".6"')}'
  '<path d="M-4 0v-10a4 4 0 0 1 8 0v10z" fill="#6B3A22"/><rect x="${n(-w / 2 + 4)}" y="${n(-h + 7)}" width="7" height="8" rx="2" fill="#FFF6E2"/><rect x="${n(w / 2 - 14)}" y="${n(-h + 7)}" width="7" height="8" rx="2" fill="#FFF6E2"/>',
);

String _parroquia(double x, double y, double s) => mover(
  x,
  y,
  s,
  '${_sombra(66, 10)}<path d="M-56 0V-70l13 -16 13 16V0zM30 0V-70l13 -16 13 16V0z" fill="#FFD9A8" stroke="#B0703A" stroke-width="1.5"/><path d="M-30 0V-52Q0 -92 30 -52V0z" fill="#FFE9C4" stroke="#B0703A" stroke-width="1.5"/>'
  '<path d="M-26 -54Q0 -88 26 -54z" fill="#F28A4E" stroke="#A8481C" stroke-width="1.5"/>${trazo('M0 -76v-16M-5 -87h10', '#B0703A', 2.6)}<path d="M-58 -70l15 -18 15 18zM28 -70l15 -18 15 18z" fill="#F28A4E" stroke="#A8481C" stroke-width="1.5" stroke-linejoin="round"/>'
  '<circle cy="-38" r="8" fill="#5FB3C9" stroke="#FFFFFF" stroke-width="2.6"/><path d="M-9 0v-16a9 9 0 0 1 18 0v16z" fill="#7A3F1A"/><path d="M-49 -44v-10a6 6 0 0 1 12 0v10zM37 -44v-10a6 6 0 0 1 12 0v10z" fill="#5A3A2A"/><circle cx="-43" cy="-50" r="3" fill="#FFC229"/><circle cx="43" cy="-50" r="3" fill="#FFC229"/>',
);

String _kiosko(double x, double y) => mover(
  x,
  y,
  1,
  '${_sombra(30, 8)}<ellipse cy="-3" rx="26" ry="7" fill="#F3DDB8" stroke="#B08A5A" stroke-width="1.4"/>${trazo('M-20 -4V-26M-8 -1V-26M8 -1V-26M20 -4V-26', '#FFF6E2', 3.4)}'
  '<path d="M-27 -26Q0 -34 27 -26L6 -44H-6z" fill="#17B2A6" stroke="#0A4F4A" stroke-width="1.5" stroke-linejoin="round"/><circle cy="-47" r="3.4" fill="#FFC229" stroke="#8A5A00" stroke-width="1"/>',
);

/// Un puesto con toldo de [color] y lo que vende.
String _puesto(double x, double y, String color, List<String> frutas) => mover(
  x,
  y,
  1,
  '${_sombra(28, 6)}<rect x="-23" y="-20" width="46" height="20" rx="2" fill="#B5703A" stroke="#6B3A16" stroke-width="1.4"/>${trazo('M-23 -13H23M-23 -6H23', '#6B3A16', 1, ' opacity=".5"')}${trazo('M-22 -20V-44M22 -20V-44', '#6B3A16', 2.6)}'
  '${[for (final (i, c) in frutas.indexed) '<circle cx="${n(-16 + (i % 6) * 6.4)}" cy="${n(-22.0 - i ~/ 6 * 4)}" r="3.6" fill="$c"/>'].join()}'
  '${[for (var i = 0; i < 6; i++) '<path d="M${n(-28 + i * 9.33)} -52h9.33v9a4.66 4.66 0 0 1 -9.33 0z" fill="${i.isOdd ? '#FFF6E2' : color}"/>'].join()}'
  '${trazo('M-28 -52H28', '#4A2A10', 1.8)}',
);

String _estadio(double x, double y, double s) => mover(
  x,
  y,
  s,
  '${_sombra(88, 14)}<path d="M-84 -6V-46Q-84 -78 0 -78T84 -46V-6Q60 10 0 10T-84 -6z" fill="#F4F1EA" stroke="#5C6E7A" stroke-width="1.8" stroke-linejoin="round"/>'
  '<ellipse cy="-46" rx="84" ry="30" fill="#2F8FC0" stroke="#174A66" stroke-width="1.8"/><ellipse cy="-43" rx="62" ry="20" fill="#5DB52E" stroke="#FFFFFF" stroke-width="2.4"/>${trazo('M0 -62V-24M-14 -43a14 6 0 0 0 28 0a14 6 0 0 0 -28 0', '#FFFFFF', 1.6)}'
  '<g fill="#17B2A6"><path d="M-66 6v-24h14v28zM-32 9v-26h16v27zM16 10v-27h16v26zM52 10v-28h14v24z"/></g>'
  '${[
    for (final (px, c) in const [(-78.0, '#E8412C'), (-30.0, '#FFC229'), (30.0, '#E4157A'), (78.0, '#E8412C')]) '${trazo('M${n(px)} -58v-30', '#5C6E7A', 2.4)}<path d="M${n(px)} -88l16 5 -16 6z" fill="$c"/>',
  ].join()}',
);

String _porteria(double x, double y) => mover(
  x,
  y,
  1,
  '${_sombra(26, 5)}${trazo('M-22 0V-26H22V0', '#FFFFFF', 3.4)}${trazo('M-14 -24V0M-6 -24V0M2 -24V0M10 -24V0M-20 -17H20M-20 -9H20', '#FFFFFF', 1, ' opacity=".7"')}<circle cx="26" cy="-4" r="5" fill="#FFFFFF" stroke="#3A3036" stroke-width="1.2"/><circle cx="26" cy="-4" r="1.8" fill="#3A3036"/>',
);

String _rueda(double x, double y, double s) {
  final rayos = StringBuffer();
  const p = [
    (0.0, -44.0),
    (31.1, -31.1),
    (44.0, 0.0),
    (31.1, 31.1),
    (0.0, 44.0),
    (-31.1, 31.1),
    (-44.0, 0.0),
    (-31.1, -31.1),
  ];
  const colores = ['#E8412C', '#FFC229', '#17B2A6', '#E4157A'];
  final canastas = StringBuffer();
  for (final (i, (px, py)) in p.indexed) {
    rayos.write('M0 -62L${n(px)} ${n(py - 62)}');
    canastas.write(
      '<path d="M${n(px - 7)} ${n(py - 60)}h14l-2 9h-10z" fill="${colores[i % 4]}" stroke="#4E0428" stroke-width="1.2" stroke-linejoin="round"/>',
    );
  }
  return mover(
    x,
    y,
    s,
    '${_sombra(40, 8)}${trazo('M0 -62L-24 0M0 -62L24 0', '#7D3BB0', 5)}${trazo('$rayos', '#FFFFFF', 2)}'
    '<circle cy="-62" r="44" fill="none" stroke="#FF7DBB" stroke-width="4"/><circle cy="-62" r="6" fill="#FFC229" stroke="#8A4B00" stroke-width="1.4"/>$canastas',
  );
}

String _carpa(double x, double y, double s, String a, String b) => mover(
  x,
  y,
  s,
  '${_sombra(46, 8)}<path d="M-40 0V-30L0 -66L40 -30V0z" fill="$a" stroke="#4E0428" stroke-width="1.6" stroke-linejoin="round"/><path d="M-24 0V-30L0 -66L-10 -30V0zM10 0V-30L0 -66L24 -30V0z" fill="$b"/>'
  '<path d="M-10 0Q-4 -14 0 -26Q4 -14 10 0z" fill="#4E0428"/>${trazo('M-42 -30H42', '#4E0428', 1.6)}${trazo('M0 -66v-12', '#4E0428', 2)}<path d="M0 -78l14 4 -14 5z" fill="#FFC229"/>',
);

String _globos(double x, double y) => mover(
  x,
  y,
  1,
  '${trazo('M0 0L-9 -34M0 0L1 -40M0 0L11 -33', '#7A5A6A', 1.2)}<g stroke="#4E0428" stroke-width="1"><ellipse cx="-10" cy="-42" rx="8" ry="10" fill="#E8412C"/><ellipse cx="12" cy="-41" rx="8" ry="10" fill="#FFC229"/><ellipse cx="1" cy="-50" rx="8.500" ry="10.500" fill="#17B2A6"/></g>'
  '<g fill="#FFFFFF" opacity=".7"><ellipse cx="-13" cy="-46" rx="2" ry="3"/><ellipse cx="9" cy="-45" rx="2" ry="3"/><ellipse cx="-2" cy="-54" rx="2" ry="3"/></g>',
);

String _sombrilla(double x, double y, String c) => mover(
  x,
  y,
  1,
  '${_sombra(24, 5)}${trazo('M0 0L4 -34', '#8A5A2A', 2.6)}<path d="M-22 -26Q-10 -52 12 -46Q30 -40 28 -18Q16 -28 4 -26Q-10 -30 -22 -26z" fill="$c" stroke="#5E0C06" stroke-width="1.4" stroke-linejoin="round"/><path d="M-6 -29Q-4 -44 12 -46Q10 -36 14 -25Q8 -27 4 -26z" fill="#FFFFFF"/>'
  '<path d="M12 0l22 -4 3 5 -22 4z" fill="#17B2A6"/>',
);

final _atras = [
  // El Centro.
  '${_jacaranda(36, 122, 1.05)}${_casita(84, 152, '#F7A8BC')}${_casita(250, 126, '#FFD079', '#C8502A', 38, 30)}${_arbol(30, 214)}${_arbol(212, 120, .9)}'
      '${_parroquia(336, 178, .98)}${_jacaranda(262, 196, .8)}${_casita(466, 122, '#C3A2E0')}${_casita(508, 112, '#FFB07C', '#C8502A', 38, 32)}${_arbol(620, 128, .95)}${_casita(660, 140, '#B5DD8A')}',
  // El Mercado.
  '${_puesto(196, 172, '#E8412C', const ['#E8412C', '#FF8A1F', '#E8412C', '#FFC229', '#6CBF3A', '#FF8A1F', '#FF8A1F', '#E8412C', '#FFC229', '#6CBF3A'])}${_puesto(262, 150, '#17B2A6', const ['#6CBF3A', '#FFC229', '#6CBF3A', '#E4157A', '#FFC229', '#6CBF3A', '#FFC229'])}'
      '${_arbol(328, 132, .9)}${_puesto(404, 176, '#E4157A', const ['#7D3BB0', '#7D3BB0', '#FF8A1F', '#FF8A1F', '#FFC229', '#FFC229', '#7D3BB0'])}${_casita(462, 146, '#7FD3C4')}${_puesto(616, 168, '#FF8A1F', const ['#6CBF3A', '#6CBF3A', '#E8412C', '#E8412C', '#FFC229', '#FFC229', '#E8412C'])}${_arbol(664, 216, .85)}',
  // El Estadio.
  '${_estadio(420, 186, .96)}${_arbol(244, 226)}${_casita(40, 232, '#FFD079')}${_puesto(560, 176, '#E8412C', const ['#FFC229', '#E8412C', '#FFC229', '#E8412C', '#FFC229'])}${_arbol(532, 124, .85)}',
  // La Feria.
  '${_rueda(356, 178, .94)}${_carpa(54, 236, .72, '#E4157A', '#FFF6E2')}${_globos(250, 210)}${_carpa(516, 196, .95, '#17B2A6', '#FFF6E2')}${_globos(450, 126)}${_jacaranda(580, 142, .9)}',
  // La Playa.
  '<path d="M250 -10Q220 80 268 150T260 280T320 400H440V-10z" fill="#5FC9D8"/>${trazo('M250 -10Q220 80 268 150T260 280T320 400', '#FFFFFF', 6, ' opacity=".85"')}'
      '${trazo('M320 90q10 -8 20 0t20 0M350 170q10 -8 20 0t20 0M326 300q10 -8 20 0t20 0', '#FFFFFF', 2.6, ' opacity=".7"')}${_palma(56, 226, 1.1)}${_palma(222, 170)}',
];

final _adelante = [
  '${_casita(200, 344, '#FFB07C')}${_casita(242, 358, '#F7A8BC', '#C8502A', 38, 28)}${_arbol(156, 366, .9)}${_arbol(40, 376, .9)}${_kiosko(396, 330)}${_casita(486, 338, '#7FD3C4')}${_casita(530, 354, '#FFD079', '#C8502A', 36, 28)}${_jacaranda(576, 344, .95)}${_arbol(448, 366, .9)}',
  '${_puesto(94, 352, '#FFC229', const ['#E8412C', '#E8412C', '#FF8A1F', '#FF8A1F', '#6CBF3A', '#6CBF3A'])}${_arbol(40, 330, .95)}${_casita(292, 336, '#FFB07C')}${_casita(334, 352, '#F7A8BC', '#C8502A', 38, 28)}${_arbol(252, 366, .85)}${_puesto(506, 348, '#17B2A6', const ['#FFC229', '#FFC229', '#FF8A1F', '#FF8A1F', '#E4157A', '#E4157A', '#FFC229'])}${_arbol(560, 330, .9)}${_casita(116, 288, '#C3A2E0')}',
  '${_porteria(82, 336)}${_arbol(34, 300, .95)}${_casita(292, 336, '#C3A2E0')}${_casita(334, 352, '#7FD3C4', '#C8502A', 38, 28)}${_arbol(252, 364, .9)}${_porteria(624, 338)}${_arbol(560, 366, .85)}${_arbol(672, 300, .85)}${_casita(132, 362, '#FFB07C')}',
  '${_puesto(196, 338, '#E8412C', const ['#FFC229', '#FFC229', '#FF8A1F', '#FF8A1F', '#FFC229'])}${_globos(152, 366)}${_jacaranda(40, 372, .9)}${_carpa(410, 366, .85, '#FFC229', '#FFF6E2')}${_globos(470, 362)}${_puesto(618, 344, '#17B2A6', const ['#E4157A', '#E4157A', '#7D3BB0', '#7D3BB0', '#E4157A'])}${_jacaranda(664, 372, .85)}',
  '${_sombrilla(90, 350, '#E8412C')}${_sombrilla(196, 338, '#FFC229')}',
];

/// Un nivel del mapa: redondo con volumen (centro en 60, 60 de 120 × 120).
/// [actual] brilla; [abierto] en gris y con candado si no.
String svgNodo({
  required bool abierto,
  required bool actual,
}) => _nodos.putIfAbsent((abierto, actual), () {
  final r = actual ? 27.0 : 22.0;
  final (luz, base, linea) = !abierto
      ? ('#EFE8E0', '#CFC3B8', '#5C4C42')
      : actual
      ? ('#FF8468', '#E8412C', '#5E0C06')
      : ('#4FE0D2', '#17B2A6', '#083F3B');
  return documento(
    '-60 -60 120 120',
    '${actual ? '<circle r="54" fill="url(#foco)" opacity=".9"/>' : ''}'
        '<ellipse cy="5" rx="${n(r)}" ry="${n(r)}" fill="$linea"/><circle r="${n(r)}" fill="$base" stroke="$linea" stroke-width="2"/>'
        '${trazo('M${n(-r * .7)} ${n(-r * .35)}A${n(r * .78)} ${n(r * .78)} 0 0 1 ${n(r * .35)} ${n(-r * .7)}', luz, 4)}'
        '${abierto ? '' : cuerpoCandado}',
  );
});

final _nodos = <(bool, bool), String>{};

/// Candado chico, para poner encima de lo que sigue cerrado.
const cuerpoCandado =
    '<path d="M-4.5 -1V-5a4.5 4.5 0 0 1 9 0v4" stroke="#6B5A4E" stroke-width="3" fill="none"/><rect x="-7.5" y="-2" width="15" height="11.5" rx="3" fill="#6B5A4E"/>';
