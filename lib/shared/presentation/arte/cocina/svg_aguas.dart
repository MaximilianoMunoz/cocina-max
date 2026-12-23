/// Las aguas frescas sobre la mesa: un recipiente grande por agua (1 olla
/// de barro, 2 vitrolero y 3 despachador con hielo) y enfrente el lugar de
/// su vaso, que va aparte porque se llena con el tiempo.
library;

import '../arte_comun.dart';
import 'perspectiva.dart';

/// Alto de la base donde van los recipientes.
const _alto = 7.0;

/// Qué tan atrás van los recipientes: que la tapa no tape a los clientes.
const _vRecipiente = .5;

/// Tamaño del vaso en la mesa (el dibujo de 64 × 64).
const tamVasoMesa = 64.0;

/// Centro del dibujo del vaso [i] de [aguas].
Punto vasoMesa(Perspectiva m, double u0, double u1, int aguas, int i) {
  final o = m.p(u0 + (u1 - u0) * (i + .5) / aguas, .14, _alto);
  return (x: o.x, y: o.y - 25);
}

/// De dónde sale el chorro del agua [i]: la punta de la llave.
Punto llaveMesa(Perspectiva m, double u0, double u1, int aguas, int i) {
  final o = m.p(u0 + (u1 - u0) * (i + .5) / aguas, _vRecipiente, _alto);
  return (x: o.x, y: o.y + 5);
}

/// La estación de aguas. [aguas] son los degradados de cada una
/// ('horchata', 'jamaica' o 'refresco').
String cuerpoAguasMesa(
  int pieza,
  List<String> aguas,
  Perspectiva m,
  double u0,
  double u1,
) {
  final cuantas = aguas.isEmpty ? 1 : aguas.length;
  final (lado, frente, tapa, linea) = switch (pieza) {
    1 => ('#7A3E1A', 'url(#repisa)', 'url(#maderaClara)', '#5A2A0C'),
    2 => ('#74858E', 'url(#turquesaFrente)', 'url(#aceroTapa)', '#0A4F4A'),
    _ => ('#7A4418', 'url(#cobreV)', 'url(#aceroTapa)', '#4A2A0C'),
  };
  final b =
      StringBuffer(
        m.caja(
          u0,
          u1,
          .015,
          .97,
          z1: _alto,
          r: 9,
          lado: lado,
          frente: frente,
          tapa: tapa,
          linea: linea,
        ),
      )..write(
        '<path d="${m.losa(u0 + 2.5, u1 - 2.5, .035, .95, z: _alto, r: 7)}" fill="none" stroke="#FFFFFF" stroke-width="1.400" opacity="${pieza == 1 ? '.45' : '.85'}"/>',
      );
  // La rejilla donde gotea, con el lugar de cada vaso.
  if (pieza > 1) {
    final rejilla = m.losa(u0 + 7, u1 - 7, .06, .4, z: _alto, r: 6);
    b.write(
      '<path d="$rejilla" fill="#33434B" stroke="#22303A" stroke-width="1.400"/>',
    );
    final rayas = StringBuffer();
    final k = ((u1 - u0 - 18) / 7).round();
    for (var i = 0; i <= k; i++) {
      final u = u0 + 10 + (u1 - u0 - 20) * i / k;
      rayas.write(m.raya(u, .08, u, .38, _alto));
    }
    b.write(trazo('$rayas', '#93A6B0', 1.8, ' opacity=".85"'));
  }
  for (var i = 0; i < aguas.length; i++) {
    final u = u0 + (u1 - u0) * (i + .5) / cuantas;
    final v = m.p(u, .14, _alto);
    if (pieza == 1) {
      b.write(
        '<ellipse cx="${n(v.x)}" cy="${n(v.y - 1)}" rx="21" ry="9" fill="#5A2A0C" opacity=".35"/>'
        '<ellipse cx="${n(v.x)}" cy="${n(v.y - 2.4)}" rx="20" ry="8.400" fill="#17B2A6" stroke="#0A5A54" stroke-width="1.400"/>'
        '<ellipse cx="${n(v.x)}" cy="${n(v.y - 2.8)}" rx="14.500" ry="5.800" fill="none" stroke="#FFF3D6" stroke-width="1.500" stroke-dasharray="3 2.600"/>',
      );
    } else {
      b.write(
        '<ellipse cx="${n(v.x)}" cy="${n(v.y - 1)}" rx="19" ry="7.600" fill="#0E181D" opacity=".5"/>',
      );
    }
    final o = m.p(u, _vRecipiente, _alto);
    final e =
        (((u1 - u0) / cuantas) / 70).clamp(.8, 1.02) * m.escala(_vRecipiente);
    b.write(
      '${sombraSuave(o.x + 3, o.y, 34 * e, 9 * e)}'
      '<g transform="translate(${n(o.x)} ${n(o.y)}) scale(${e.toStringAsFixed(3)})">${cuerpoRecipienteMesa(pieza, aguas[i])}</g>',
    );
  }
  return b.toString();
}

/// Un recipiente con la base en (0, 0): mide unos 62 de ancho y 76 de alto.
String cuerpoRecipienteMesa(int pieza, String liquido) => switch (pieza) {
  1 => _olla(liquido),
  2 => _vitrolero(liquido),
  _ => _despachador(liquido),
};

String _olla(String liquido) =>
    // Asas.
    '${trazo('M-24 -50C-37 -52 -37 -32 -27 -31M24 -50C37 -52 37 -32 27 -31', '#6E2E12', 7.4)}'
    '${trazo('M-24 -50C-37 -52 -37 -32 -27 -31M24 -50C37 -52 37 -32 27 -31', '#DE8C58', 3.8)}'
    '<path d="M-17 -64C-17 -58 -19 -56 -23 -51C-30 -43 -31 -30 -28 -19C-25 -7 -14 3 0 3S25 -7 28 -19C31 -30 30 -43 23 -51C19 -56 17 -58 17 -64Z" fill="url(#barro)" stroke="#6E2E12" stroke-width="1.900" stroke-linejoin="round"/>'
    // Grecas pintadas.
    '${trazo('M-29.5 -34Q0 -24 29.5 -34', '#FFF3D6', 2.6)}${trazo('M-27.5 -17Q0 -6 27.5 -17', '#FFF3D6', 2.6)}'
    '<g fill="#FFC229" stroke="#8A4B00" stroke-width=".700"><circle cx="-19" cy="-22" r="3"/><circle cx="19" cy="-22" r="3"/></g>'
    '<g fill="#17B2A6"><path d="M-9.500 -25l3.600 4.600l-3.600 4.600l-3.600 -4.600zM9.500 -25l3.600 4.600l-3.600 4.600l-3.600 -4.600z"/></g>'
    '${trazo('M-22 -40C-20 -46 -17 -49 -15 -51', '#FFFFFF', 3.6, ' opacity=".6"')}'
    // La boca con el agua.
    '<ellipse cy="-64" rx="20" ry="8" fill="url(#cobreOrilla)" stroke="#6E2E12" stroke-width="1.800"/>'
    '<ellipse cy="-63.500" rx="15.500" ry="5.600" fill="#6E2E12"/><ellipse cy="-62" rx="14.500" ry="4.400" fill="url(#$liquido)"/>'
    '${_llave('#8E4320', '#5E2610', '#FFC229')}';

String _vitrolero(String liquido) =>
    '<path d="M-24 -61C-31 -56 -32 -50 -32 -44V-14C-32 -4 -26 1 -16 2H16C26 1 32 -4 32 -14V-44C32 -50 31 -56 24 -61Z" fill="#E6F7FA" opacity=".72"/>'
    '<path d="M-31.500 -45Q0 -37 31.500 -45V-14C31.500 -5 25 0 16 1H-16C-25 0 -31.500 -5 -31.500 -14Z" fill="url(#$liquido)"/>'
    '<ellipse cy="-45" rx="31.500" ry="7.500" fill="#FFFFFF" opacity=".38"/><ellipse cy="-45" rx="31.500" ry="7.500" fill="none" stroke="#FFFFFF" stroke-width="1.200" opacity=".7"/>'
    '${_hielos()}'
    '<path d="M-24 -61C-31 -56 -32 -50 -32 -44V-14C-32 -4 -26 1 -16 2H16C26 1 32 -4 32 -14V-44C32 -50 31 -56 24 -61Z" fill="none" stroke="#4F7884" stroke-width="1.800"/>'
    '${trazo('M-26 -47V-15', '#FFFFFF', 4.4, ' opacity=".8"')}${trazo('M-19.5 -42V-30', '#FFFFFF', 2.2, ' opacity=".55"')}${trazo('M27 -40V-12', '#FFFFFF', 2, ' opacity=".45"')}'
    // La tapa.
    '<path d="M-26 -67V-61C-26 -56 -14 -53 0 -53S26 -56 26 -61V-67Z" fill="url(#turquesaFrente)" stroke="#0A4F4A" stroke-width="1.700" stroke-linejoin="round"/>'
    '<ellipse cy="-67" rx="26" ry="8.500" fill="url(#turquesaTapa)" stroke="#0A4F4A" stroke-width="1.700"/>'
    '<ellipse cy="-68" rx="8" ry="3" fill="#0A6F68"/><ellipse cy="-71" rx="7" ry="3.400" fill="#FFC229" stroke="#8A4B00" stroke-width="1.300"/>'
    '${trazo('M-20 -69.5C-14 -73 -8 -74 -3 -74', '#FFFFFF', 1.8, ' opacity=".7"')}'
    '${_llave('url(#aceroH)', '#45545C', '#E8412C')}';

String _despachador(String liquido) =>
    '<path d="M-31 -58V-8Q-31 2 -21 2H21Q31 2 31 -8V-58Z" fill="#E6F7FA" opacity=".72"/>'
    '<path d="M-30.500 -50Q0 -42 30.500 -50V-8Q30.500 1 21 1H-21Q-30.500 1 -30.500 -8Z" fill="url(#$liquido)"/>'
    '<ellipse cy="-50" rx="30.500" ry="7" fill="#FFFFFF" opacity=".4"/>'
    // El corazón de hielo.
    '<rect x="-7" y="-52" width="14" height="42" rx="7" fill="#EAFBFF" opacity=".6"/>${trazo('M-3 -46V-18', '#FFFFFF', 2.6, ' opacity=".8"')}'
    '${_hielos()}'
    '<path d="M-31 -58V-8Q-31 2 -21 2H21Q31 2 31 -8V-58Z" fill="none" stroke="#4F7884" stroke-width="1.800"/>'
    '${trazo('M-25 -47V-10', '#FFFFFF', 4.4, ' opacity=".8"')}${trazo('M26 -42V-12', '#FFFFFF', 2, ' opacity=".5"')}'
    '<path d="M-33 -65V-58C-33 -52 -18 -49 0 -49S33 -52 33 -58V-65Z" fill="url(#cobreV)" stroke="#5A2A0C" stroke-width="1.700" stroke-linejoin="round"/>'
    '<ellipse cy="-65" rx="33" ry="9.500" fill="url(#cobreOrilla)" stroke="#5A2A0C" stroke-width="1.700"/>'
    '<ellipse cy="-66" rx="24" ry="6" fill="none" stroke="#FFF0DC" stroke-width="1.500" opacity=".8"/>'
    '<circle cy="-70" r="5" fill="url(#queso)" stroke="#8A4B00" stroke-width="1.400"/><circle cx="-1.600" cy="-71.600" r="1.500" fill="#FFFFFF"/>'
    '<path d="M-33 -4H33V2Q33 5 28 5H-28Q-33 5 -33 2Z" fill="url(#cobreV)" stroke="#5A2A0C" stroke-width="1.600" stroke-linejoin="round"/>'
    '${_llave('url(#cobreOrilla)', '#5A2A0C', '#E8412C')}'
    '${destello(24, -58, 4.6)}';

String _hielos() =>
    '<g fill="#FFFFFF" stroke="#FFFFFF" stroke-width=".800" opacity=".62"><rect x="-20" y="-42" width="12" height="10.500" rx="2.600" transform="rotate(-14 -14 -37)"/>'
    '<rect x="8" y="-39" width="12" height="10.500" rx="2.600" transform="rotate(13 14 -34)"/><rect x="-6" y="-33" width="10" height="9" rx="2.400" transform="rotate(5 -1 -29)"/></g>';

/// La llave de enfrente, de donde sale el agua.
String _llave(String cuerpo, String linea, String palanca) =>
    '<rect x="-7" y="-13" width="14" height="9" rx="3" fill="$cuerpo" stroke="$linea" stroke-width="1.500"/>'
    '<path d="M-4 -5H4V4Q4 6 2.500 6H-2.500Q-4 6 -4 4Z" fill="$cuerpo" stroke="$linea" stroke-width="1.500" stroke-linejoin="round"/>'
    '<rect x="-9" y="-18" width="18" height="6" rx="3" fill="$palanca" stroke="$linea" stroke-width="1.400"/>'
    '${trazo('M-5.5 -16h7', '#FFFFFF', 1.4, ' opacity=".8"')}';
