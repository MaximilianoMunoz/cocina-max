/// Lo de madera, loza y acero que va en la mesa y en la repisa de enfrente:
/// la tabla de los platos, las charolas, los trastes de los ingredientes y
/// el bote.
library;

import 'dart:math' as math;

import '../../../../features/partida/domain/ingrediente.dart';
import '../arte_comida.dart';
import '../arte_comun.dart';
import '../degradados.dart';
import '../svg_ingrediente.dart';
import '../svg_pastor.dart';
import 'perspectiva.dart';

/// Alto de la tabla de los platos.
const altoTabla = 9.0;

/// Centro (en pantalla) de cada plato: dos atrás y dos enfrente.
List<Punto> platosMesa(Perspectiva m, double u0, double u1) => [
  for (final (f, v) in const [(.26, .6), (.755, .6), (.255, .15), (.755, .15)])
    m.p(u0 + (u1 - u0) * f, v, altoTabla),
];

/// La tabla de madera de los platos.
String cuerpoTablaMesa(Perspectiva m, double u0, double u1) {
  final b = StringBuffer(
    m.caja(
      u0,
      u1,
      .015,
      .975,
      z1: altoTabla,
      r: 12,
      lado: '#8A4E22',
      frente: 'url(#tablaFrente)',
      tapa: 'url(#tablaClara)',
      linea: '#6B3413',
    ),
  );
  // Tablones y vetas, hacia la fuga.
  final w = u1 - u0;
  for (final (f, o) in const [(.2, .1), (.6, .13)]) {
    b.write(
      '<path d="${m.losa(u0 + w * f, u0 + w * (f + .2), .03, .96, z: altoTabla)}" fill="#7A3E14" opacity="$o"/>',
    );
  }
  final juntas = StringBuffer();
  for (final f in const [.2, .4, .6, .8]) {
    juntas.write(m.raya(u0 + w * f, .02, u0 + w * f, .97, altoTabla));
  }
  final vetas = StringBuffer();
  for (final (f, v0, v1) in const [
    (.07, .15, .5),
    (.13, .5, .9),
    (.27, .3, .8),
    (.34, .08, .34),
    (.47, .55, .94),
    (.53, .1, .52),
    (.67, .4, .88),
    (.74, .06, .3),
    (.87, .2, .62),
    (.94, .56, .92),
  ]) {
    final a = m.p(u0 + w * f, v0, altoTabla);
    final z = m.p(u0 + w * f, v1, altoTabla);
    vetas.write(
      'M${pt(a)}Q${n((a.x + z.x) / 2 + 2.6)} ${n((a.y + z.y) / 2)} ${pt(z)}',
    );
  }
  b
    ..write(trazo('$juntas', '#9A5A28', 1.4, ' opacity=".7"'))
    ..write(trazo('$vetas', '#A8642C', 1.2, ' opacity=".55"'))
    ..write(
      '<path d="${m.losa(u0 + 5, u1 - 5, .05, .94, z: altoTabla, r: 9)}" fill="none" stroke="#8A4E22" stroke-width="1.600" opacity=".55"/>'
      '<path d="${m.losa(u0 + 2.2, u1 - 2.2, .03, .96, z: altoTabla, r: 11)}" fill="none" stroke="#FFEBC4" stroke-width="1.500" opacity=".8"/>',
    );
  return b.toString();
}

/// La base de acero donde gira el trompo.
String cuerpoBaseTrompo(Perspectiva m, double u0, double u1) {
  final b =
      StringBuffer(
        m.caja(
          u0,
          u1,
          .015,
          .975,
          z1: altoTabla,
          r: 9,
          lado: '#74858E',
          frente: 'url(#esmalte)',
          tapa: 'url(#aceroTapa)',
          linea: '#3F4D55',
        ),
      )..write(
        '<path d="${m.losa(u0 + 2.5, u1 - 2.5, .035, .955, z: altoTabla, r: 7)}" fill="none" stroke="#FFFFFF" stroke-width="1.500" opacity=".85"/>'
        '<path d="${m.losa(u0 + 8, u1 - 8, .1, .9, z: altoTabla, r: 7)}" fill="url(#huecoAcero)" stroke="#5F7079" stroke-width="1.400"/>',
      );
  final c = m.p((u0 + u1) / 2, .22, altoTabla);
  b.write(
    '<ellipse cx="${n(c.x)}" cy="${n(c.y)}" rx="${n((u1 - u0) * .4)}" ry="13" fill="#7A3A14" opacity=".35"/>',
  );
  return b.toString();
}

/// Orillas de la repisa de enfrente, donde van las charolas.
const _r0 = -.42;
const _r1 = -.055;
const _zRepisa = -8.0;

/// Centro (en pantalla) de lo que va en la repisa a esa [u].
Punto repisaMesa(Perspectiva m, double u) => m.p(u, (_r0 + _r1) / 2, _zRepisa);

/// Charola de la repisa: de acero o de madera, con su hueco.
String cuerpoCharolaMesa(
  Perspectiva m,
  double u0,
  double u1, {
  required bool madera,
  int lugares = 0,
}) {
  final linea = madera ? '#5A2A0C' : '#3F4D55';
  final b = StringBuffer(
    m.caja(
      u0,
      u1,
      _r0,
      _r1,
      z0: _zRepisa - 9,
      z1: _zRepisa,
      r: 9,
      lado: madera ? '#7A3E1A' : '#74858E',
      frente: madera ? 'url(#tablaFrente)' : 'url(#acero)',
      tapa: madera ? 'url(#maderaClara)' : 'url(#aceroTapa)',
      linea: linea,
    ),
  );
  final hueco = m.losa(
    u0 + 6,
    u1 - 6,
    _r0 + .035,
    _r1 - .03,
    z: _zRepisa,
    r: 7,
  );
  b.write(
    '<path d="$hueco" fill="url(#${madera ? 'huecoMadera' : 'huecoAcero'})" stroke="$linea" stroke-width="1.400"/>'
    '<path d="${m.losa(u0 + 2.2, u1 - 2.2, _r0 + .014, _r1 - .01, z: _zRepisa, r: 8)}" fill="none" stroke="#FFFFFF" stroke-width="1.400" opacity="${madera ? '.45' : '.9'}"/>',
  );
  if (!madera && lugares > 0) {
    // La rejilla del escurridor.
    final rejas = StringBuffer();
    final k = ((u1 - u0 - 16) / 8).round();
    for (var i = 0; i <= k; i++) {
      final u = u0 + 9 + (u1 - u0 - 18) * i / k;
      rejas.write(m.raya(u, _r0 + .05, u, _r1 - .045, _zRepisa - 1));
    }
    b
      ..write(trazo('$rejas', '#5F7079', 2.6))
      ..write(trazo('$rejas', '#EEF4F6', 1.3));
  }
  if (madera) {
    for (var i = 0; i < lugares; i++) {
      final c = repisaMesa(m, u0 + 6 + (u1 - u0 - 12) * (i + .5) / lugares);
      b.write(
        '<ellipse cx="${n(c.x)}" cy="${n(c.y + 15)}" rx="19" ry="8.500" fill="#17B2A6" stroke="#0A5A54" stroke-width="1.300"/>'
        '<ellipse cx="${n(c.x)}" cy="${n(c.y + 14.6)}" rx="13.500" ry="5.600" fill="none" stroke="#FFF3D6" stroke-width="1.400" stroke-dasharray="3 2.600"/>',
      );
    }
  }
  return b.toString();
}

/// Lo crudo que se toma para la plancha: carne o salchichas sobre hielo y
/// hojas, o las tortillas en su tortillero.
String cuerpoCrudoMesa(Perspectiva m, double u0, double u1, Ingrediente i) {
  final b = StringBuffer(cuerpoCharolaMesa(m, u0, u1, madera: false));
  final c = repisaMesa(m, (u0 + u1) / 2);
  final w = u1 - u0;
  if (i == Ingrediente.tortilla) {
    b.write(
      '${sombraSuave(c.x, c.y + 14, 40, 10)}'
      '<g transform="translate(${n(c.x - 38)} ${n(c.y - 46)}) scale(1.190)">${cuerpoTortillero()}</g>',
    );
    return b.toString();
  }
  // El hielo.
  for (final (f, y, g) in const [
    (.13, -12.0, -12.0),
    (.3, -17.0, 9.0),
    (.5, -18.0, -4.0),
    (.7, -17.0, 14.0),
    (.87, -11.0, -9.0),
    (.1, 6.0, 8.0),
    (.9, 7.0, 16.0),
    (.24, 17.0, -8.0),
    (.76, 17.0, 6.0),
  ]) {
    b.write(
      '<g transform="translate(${n(c.x - w / 2 + w * f)} ${n(c.y + y)}) rotate($g)"><rect x="-7" y="-5.500" width="14" height="11" rx="3" fill="url(#hielo)" stroke="#8FB9C8" stroke-width="1"/>${trazo('M-4 -2.500h5', '#FFFFFF', 1.6)}</g>',
    );
  }
  for (final (f, y, g, e) in const [
    (.2, 2.0, -28.0, .72),
    (.8, 3.0, 150.0, .72),
  ]) {
    b.write(mover(c.x - w / 2 + w * f, c.y + y, e, cuerpoHojaLechuga(), g));
  }
  if (i == Ingrediente.salchicha) {
    for (final (dx, dy) in const [(-2.0, -31.0), (2.0, -20.0), (-1.0, -8.0)]) {
      b.write(
        '<g transform="translate(${n(c.x - 40 + dx)} ${n(c.y - 24 + dy + 14)}) scale(1.250 .950)">${cuerpoIngrediente(i, punto: 0)}</g>',
      );
    }
    return b.toString();
  }
  for (final (dx, dy) in const [(-22.0, -7.0), (22.0, -7.0), (0.0, 5.0)]) {
    b.write(
      '${sombraSuave(c.x + dx, c.y + dy + 9, 29, 8, .7)}${mover(c.x + dx, c.y + dy, .84, cuerpoCarne(0))}',
    );
  }
  return b.toString();
}

/// Lo crudo en su propio dibujo (se hunde al tocarlo): el documento y el
/// cuadro que ocupa en la mesa.
({String svg, double x, double y, double ancho, double alto}) svgCrudoMesa(
  Perspectiva m,
  double u0,
  double u1,
  Ingrediente i,
) {
  final x = math.min(m.p(u0, _r0).x, m.p(u0, _r1).x) - 6;
  final ancho = math.max(m.p(u1, _r0).x, m.p(u1, _r1).x) + 8 - x;
  const y = 146.0;
  const alto = 236 - y;
  return (
    svg: documento(
      '${n(x)} $y ${n(ancho)} $alto',
      cuerpoCrudoMesa(m, u0, u1, i),
    ),
    x: x,
    y: y,
    ancho: ancho,
    alto: alto,
  );
}

/// Cómo se acomoda cada ingrediente en su traste: varias piezas encimadas
/// (x, y, tamaño y giro), de atrás para adelante.
List<(double, double, double, double)> _monton(Ingrediente i) => switch (i) {
  Ingrediente.lechuga => const [
    (-15, -10, .78, -18),
    (15, -11, .78, 196),
    (0, -17, .82, 4),
    (-3, -3, .86, -6),
  ],
  Ingrediente.jitomate => const [
    (-18, -8, .66, 0),
    (18, -8, .66, 40),
    (0, -15, .7, 80),
    (-10, -1, .72, 20),
    (11, -1, .72, 110),
  ],
  Ingrediente.cebolla => const [
    (-12, -9, .82, 8),
    (13, -10, .8, 170),
    (0, -2, .86, 0),
  ],
  Ingrediente.queso => const [
    (3, -17, 1.16, 0),
    (-2, -10, 1.22, 0),
    (2, -2, 1.28, 0),
  ],
  Ingrediente.aguacate => const [
    (-16, -11, .82, -24),
    (16, -11, .82, 22),
    (0, -7, .92, 0),
  ],
  Ingrediente.jalapeno => const [
    (-14, -9, .82, -20),
    (13, -11, .82, 32),
    (-1, -4, .9, 6),
  ],
  _ => const [(0, -8, 1.14, 0)],
};

String _pieza(Ingrediente i) => switch (i) {
  Ingrediente.lechuga => cuerpoHojaLechuga(),
  Ingrediente.jitomate => cuerpoRodajaJitomate(),
  Ingrediente.cebolla => cuerpoAnillosCebolla(),
  Ingrediente.queso => cuerpoRebanadaQueso(),
  Ingrediente.aguacate => cuerpoMitadAguacate(),
  Ingrediente.jalapeno => cuerpoJalapeno(),
  _ => '<g transform="translate(-32 -32)">${cuerpoIngrediente(i)}</g>',
};

/// Tamaño del dibujo de un traste.
const cajaTraste = (x: -44.0, y: -46.0, ancho: 88.0, alto: 80.0);

final _trastes = <Ingrediente, String>{};

/// El traste de un ingrediente, bien servido: cazuela de talavera para lo
/// que se pone con la mano, molcajete para las salsas de molcajete y la
/// botella en su platito.
String svgTraste(Ingrediente i) => _trastes.putIfAbsent(i, () {
  final c = cajaTraste;
  return documento(
    '${n(c.x)} ${n(c.y)} ${n(c.ancho)} ${n(c.alto)}',
    cuerpoTraste(i),
  );
});

String cuerpoTraste(Ingrediente i) => switch (i) {
  Ingrediente.salsaVerde => _molcajete('salsaVerde', '#2F6E1E'),
  Ingrediente.salsaRoja => _molcajete('salsaRoja', '#7E1810'),
  Ingrediente.catsup ||
  Ingrediente.mostaza ||
  Ingrediente.chipotle ||
  Ingrediente.mayonesa =>
    '${sombraSuave(2, 24, 34, 9)}'
        '<ellipse cy="22" rx="27" ry="10" fill="#B9A98B" stroke="#7A5A2A" stroke-width="1.500"/><ellipse cy="19.500" rx="27" ry="10" fill="url(#plato)" stroke="#8C7A5C" stroke-width="1.500"/>'
        '<ellipse cy="19.500" rx="21.500" ry="7.400" fill="none" stroke="#2D8FB5" stroke-width="1.600" stroke-dasharray="3 3" opacity=".8"/>'
        '<ellipse cy="20" rx="17" ry="5.600" fill="#3A1606" opacity=".28"/>'
        '<g transform="translate(-39.500 -49.500) scale(1.220)">${cuerpoIngrediente(i)}</g>',
  _ => _cazuela(i),
};

String _cazuela(Ingrediente i) {
  final b = StringBuffer(
    '${sombraSuave(2, 25, 40, 9)}'
    // Orilla de atrás y adentro.
    '<path d="M-39 -2C-38 14 -26 28 0 28S38 14 39 -2Z" fill="url(#lozaLado)" stroke="#0E4F7A" stroke-width="1.900" stroke-linejoin="round"/>'
    '<ellipse cy="-2" rx="39" ry="15" fill="#FFFFFF" stroke="#0E4F7A" stroke-width="1.900"/>'
    '<ellipse cy="-1.500" rx="34" ry="11.500" fill="#C8B490"/><ellipse cy="1" rx="32" ry="9" fill="#8C7A5C" opacity=".5"/>',
  );
  for (final (x, y, e, g) in _monton(i)) {
    b.write(mover(x, y, e, _pieza(i), g));
  }
  // La orilla de enfrente tapa un poco lo servido.
  b.write(
    '<path d="M-39 -2C-34 8.500 -18 13 0 13S34 8.500 39 -2C38 14 26 28 0 28S-38 14 -39 -2Z" fill="url(#lozaLado)" stroke="#0E4F7A" stroke-width="1.900" stroke-linejoin="round"/>'
    '${trazo('M-36.5 2.5C-30 11.500 -16 15.500 0 15.500S30 11.500 36.500 2.500', '#2D8FC4', 3)}'
    '<g fill="#2D8FC4"><path d="M-20 15.500l3.600 4l-3.600 4l-3.600 -4zM0 18l3.800 4.200l-3.800 4.200l-3.800 -4.200zM20 15.500l3.600 4l-3.600 4l-3.600 -4z"/></g>'
    '<g fill="#F0B02A"><circle cx="-10.500" cy="21" r="2"/><circle cx="10.500" cy="21" r="2"/><circle cx="-28.500" cy="13.500" r="1.900"/><circle cx="28.500" cy="13.500" r="1.900"/></g>'
    '${trazo('M-35 5C-32 13 -27 19 -21 22.500', '#FFFFFF', 2.6, ' opacity=".85"')}',
  );
  return b.toString();
}

String _molcajete(String salsa, String linea) =>
    '${sombraSuave(2, 27, 40, 8)}'
    '<path d="M-27 14L-24 29H-14L-12 18zM27 14L24 29H14L12 18zM-6 20L-5 31H5L6 20z" fill="#4C4A50" stroke="#1F1D22" stroke-width="1.700" stroke-linejoin="round"/>'
    '<path d="M-39 -6C-39 12 -24 24 0 24S39 12 39 -6Z" fill="url(#piedra)" stroke="#1F1D22" stroke-width="1.900" stroke-linejoin="round"/>'
    '<ellipse cy="-6" rx="39" ry="16" fill="#8E8B94" stroke="#1F1D22" stroke-width="1.900"/>'
    '<ellipse cy="-5.500" rx="32.500" ry="12" fill="#3B383F"/><ellipse cy="-4" rx="31" ry="10.400" fill="url(#$salsa)" stroke="$linea" stroke-width="1.300"/>'
    '${trazo('M-22 -7C-15 -11.500 -5 -12.500 4 -12', '#FFFFFF', 2.4, ' opacity=".7"')}'
    '<g fill="#FFF3C8" opacity=".9"><ellipse cx="-9" cy="-2" rx="2" ry="1.200"/><ellipse cx="7" cy="1.500" rx="2" ry="1.200"/><ellipse cx="17" cy="-4" rx="1.800" ry="1.100"/><ellipse cx="-19" cy="1" rx="1.700" ry="1"/></g>'
    '<g fill="#2A282D" opacity=".6"><circle cx="-24" cy="8" r="1.700"/><circle cx="-14" cy="15" r="2"/><circle cx="2" cy="13" r="1.600"/><circle cx="14" cy="17" r="1.900"/><circle cx="26" cy="7" r="1.700"/><circle cx="-31" cy="2" r="1.400"/></g>'
    // La cuchara de madera.
    '${trazo('M12 -5L33 -36', '#5A2A0C', 7.4)}${trazo('M12 -5L33 -36', '#E0A060', 4.4)}${trazo('M20 -18L31 -34', '#FFE0AE', 1.4)}';

/// Tamaño del dibujo del bote.
const cajaBote = (x: -34.0, y: -46.0, ancho: 68.0, alto: 80.0);

/// El bote de basura, sin la tapa.
final svgBoteMesa = documento(
  '${n(cajaBote.x)} ${n(cajaBote.y)} ${n(cajaBote.ancho)} ${n(cajaBote.alto)}',
  '${sombraSuave(2, 28, 31, 7)}'
      '<path d="M-26 -22L-20 24C-19 30 -9 32 0 32S19 30 20 24L26 -22Z" fill="url(#aceroH)" stroke="#3F4D55" stroke-width="1.900" stroke-linejoin="round"/>'
      '${trazo('M-14 -8L-11 25M0 -6V27M14 -8L11 25', '#6C7D87', 2.2, ' opacity=".8"')}'
      '${trazo('M-12.300 -8L-9.300 25M1.700 -6V27M15.700 -8L12.700 25', '#FFFFFF', 1.2, ' opacity=".8"')}'
      '<ellipse cy="-22" rx="27" ry="10" fill="url(#aceroTapa)" stroke="#3F4D55" stroke-width="1.900"/><ellipse cy="-21.500" rx="22.500" ry="7.200" fill="#26323A"/>',
);

/// La tapa del bote: verde o, si hay algo que tirar, roja.
String svgTapaBoteMesa({required bool roja}) {
  final (luz, color, linea) = roja
      ? ('#FF8A70', '#DE3524', '#6E120A')
      : ('#A6E26A', '#5FB733', '#245A0F');
  return documento(
    '${n(cajaBote.x)} ${n(cajaBote.y)} ${n(cajaBote.ancho)} ${n(cajaBote.alto)}',
    '<defs>${lineal('t', [(0, luz, 1), (1, color, 1)], x2: .6)}</defs>'
        '<path d="M-29 -24C-29 -36 -16 -41 0 -41S29 -36 29 -24C29 -17 16 -13 0 -13S-29 -17 -29 -24Z" fill="url(#t)" stroke="$linea" stroke-width="1.900"/>'
        '<path d="M-29 -24C-26 -18 -14 -15.500 0 -15.500S26 -18 29 -24" fill="none" stroke="$linea" stroke-width="1.300" opacity=".5"/>'
        '<rect x="-8" y="-45" width="16" height="7" rx="3.500" fill="$color" stroke="$linea" stroke-width="1.700"/>'
        '${trazo('M-21 -30C-17 -35 -9 -37.500 -2 -37.500', '#FFFFFF', 2.6, ' opacity=".7"')}',
  );
}
