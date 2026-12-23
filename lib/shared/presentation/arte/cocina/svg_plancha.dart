/// La plancha sobre la mesa: 1 comal en su brasero de barro, 2 parrilla de
/// fonda y 3 parrilla de lujo. Todas ocupan el mismo lugar de la mesa.
library;

import 'dart:math' as math;

import '../arte_comun.dart';
import 'perspectiva.dart';

/// Alto de la plancha sobre la mesa.
const _alto = 13.0;

/// Centro (en pantalla) de cada lugar: atrás izquierda, atrás derecha,
/// enfrente izquierda y enfrente derecha.
List<Punto> lugaresPlanchaMesa(Perspectiva m, double u0, double u1) {
  final w = u1 - u0;
  return [
    for (final (f, v) in const [(.275, .7), (.725, .7), (.27, .27), (.73, .27)])
      m.p(u0 + w * f, v, _alto + 2),
  ];
}

/// La plancha completa, en las unidades de la mesa. Los lugares desde
/// [abiertos] llevan su tapa con candado.
String cuerpoPlanchaMesa(
  int pieza,
  Perspectiva m,
  double u0,
  double u1, {
  int abiertos = 4,
}) {
  final b = StringBuffer();
  switch (pieza) {
    case 1:
      _comal(b, m, u0, u1);
    case 2:
      _parrilla(b, m, u0, u1, lujo: false);
    default:
      _parrilla(b, m, u0, u1, lujo: true);
  }
  final puntos = lugaresPlanchaMesa(m, u0, u1);
  for (var i = abiertos; i < puntos.length; i++) {
    b.write(_tapaConCandado(puntos[i], (u1 - u0) * .4, comal: pieza == 1));
  }
  return b.toString();
}

/// Tapa sobre el lugar que todavía no se abre.
String _tapaConCandado(Punto c, double ancho, {required bool comal}) {
  final rx = ancho / 2;
  final ry = rx * .56;
  final cuerpo = comal
      ? '<ellipse cx="${n(c.x)}" cy="${n(c.y + 5)}" rx="${n(rx)}" ry="${n(ry)}" fill="#12100F" opacity=".6"/>'
            '<ellipse cx="${n(c.x)}" cy="${n(c.y)}" rx="${n(rx)}" ry="${n(ry)}" fill="url(#acero)" stroke="#45545C" stroke-width="1.700"/>'
            '<ellipse cx="${n(c.x)}" cy="${n(c.y - 1)}" rx="${n(rx * .78)}" ry="${n(ry * .74)}" fill="none" stroke="#FFFFFF" stroke-width="1.600" opacity=".7"/>'
      : '<rect x="${n(c.x - rx)}" y="${n(c.y - ry * .95 + 4)}" width="${n(ancho)}" height="${n(ry * 1.9)}" rx="7" fill="#12100F" opacity=".6"/>'
            '<rect x="${n(c.x - rx)}" y="${n(c.y - ry * .95)}" width="${n(ancho)}" height="${n(ry * 1.9)}" rx="7" fill="url(#acero)" stroke="#45545C" stroke-width="1.700"/>'
            '<rect x="${n(c.x - rx + 5)}" y="${n(c.y - ry * .95 + 5)}" width="${n(ancho - 10)}" height="${n(ry * 1.9 - 10)}" rx="4" fill="none" stroke="#FFFFFF" stroke-width="1.500" opacity=".7"/>';
  return '$cuerpo'
      '${trazo('M${n(c.x - 6)} ${n(c.y - 3)}V${n(c.y - 8)}a6 6 0 0 1 12 0V${n(c.y - 3)}', '#5B3A0A', 5.4)}'
      '${trazo('M${n(c.x - 6)} ${n(c.y - 3)}V${n(c.y - 8)}a6 6 0 0 1 12 0V${n(c.y - 3)}', '#FFE08A', 2.6)}'
      '<rect x="${n(c.x - 10)}" y="${n(c.y - 4)}" width="20" height="16" rx="4" fill="url(#queso)" stroke="#5B3A0A" stroke-width="1.600"/>'
      '<circle cx="${n(c.x)}" cy="${n(c.y + 3)}" r="2.400" fill="#5B3A0A"/>${trazo('M${n(c.x)} ${n(c.y + 3)}V${n(c.y + 7.5)}', '#5B3A0A', 2)}';
}

/// Azar fijo, para que las brasas salgan siempre igual.
double _azar(int k) {
  final v = math.sin(k * 127.1 + 311.7) * 43758.5453;
  return v - v.floorToDouble();
}

/// Carbones encendidos regados en un pedazo de la mesa.
String _carbones(
  Perspectiva m,
  double u0,
  double u1,
  double v0,
  double v1,
  double z, {
  bool Function(double u, double v)? dentro,
}) {
  final b = StringBuffer();
  const filas = 6;
  final columnas = ((u1 - u0) / 15).round();
  var k = 0;
  for (var f = filas - 1; f >= 0; f--) {
    for (var c = 0; c < columnas; c++, k++) {
      final u = u0 + (u1 - u0) * (c + .5 + (_azar(k) - .5) * .6) / columnas;
      final v = v0 + (v1 - v0) * (f + .5 + (_azar(k + 900) - .5) * .5) / filas;
      if (dentro != null && !dentro(u, v)) continue;
      final o = m.p(u, v, z);
      final r = 6.4 + _azar(k + 50) * 3.4;
      final d = StringBuffer();
      for (var i = 0; i < 6; i++) {
        final a = i * math.pi / 3 + _azar(k * 7 + i) * .7;
        final q = r * (.78 + _azar(k * 3 + i) * .34);
        d.write(
          '${i == 0 ? 'M' : 'L'}${n(o.x + q * math.cos(a))} ${n(o.y + q * math.sin(a) * .78)}',
        );
      }
      final caliente = _azar(k + 333);
      b.write(
        '<path d="${d}Z" fill="${caliente > .62
            ? 'url(#ascua)'
            : caliente > .25
            ? 'url(#ascuaMedia)'
            : '#3B1712'}" stroke="#2A0A05" stroke-width="1" stroke-linejoin="round"/>',
      );
    }
  }
  return b.toString();
}

void _parrilla(
  StringBuffer b,
  Perspectiva m,
  double u0,
  double u1, {
  required bool lujo,
}) {
  final linea = lujo ? '#4A2A0C' : '#3F4D55';
  b.write(
    m.caja(
      u0,
      u1,
      .015,
      .975,
      z1: _alto,
      r: 9,
      lado: lujo ? '#7A4418' : '#74858E',
      frente: lujo ? 'url(#cobreV)' : 'url(#esmalte)',
      tapa: 'url(#aceroTapa)',
      linea: linea,
    ),
  );
  // El filo de la orilla.
  b.write(
    '<path d="${m.losa(u0 + 2.5, u1 - 2.5, .035, .955, z: _alto, r: 7)}" fill="none" stroke="#FFFFFF" stroke-width="1.500" opacity=".85"/>',
  );
  // El hueco con la brasa.
  const v0 = .125;
  const v1 = .915;
  final h0 = u0 + 9;
  final h1 = u1 - 9;
  final hueco = m.losa(h0, h1, v0, v1, z: _alto, r: 6);
  b.write(
    '<clipPath id="hueco"><path d="$hueco"/></clipPath><g clip-path="url(#hueco)">'
    '<path d="$hueco" fill="url(#${lujo ? 'fondoBrasaLujo' : 'fondoBrasa'})"/>'
    '${_carbones(m, h0 + 5, h1 - 5, v0 + .02, v1 - .09, 2)}'
    // La pared de atrás del hueco y la sombra de los lados.
    '<path d="M${pt(m.p(h0, v1, _alto))}L${pt(m.p(h1, v1, _alto))}L${pt(m.p(h1 - 3, v1, 1))}L${pt(m.p(h0 + 3, v1, 1))}Z" fill="#1E0E0A"/>'
    '<path d="M${pt(m.p(h0 + 4, v1, 1.5))}L${pt(m.p(h1 - 4, v1, 1.5))}" stroke="#FF8A2B" stroke-width="1.600" opacity=".7"/>'
    '<path d="$hueco" fill="none" stroke="#1A0A06" stroke-width="9" opacity=".4"/></g>',
  );
  // Las barras, hacia la fuga.
  final cuantas = ((h1 - h0) / 13).round();
  final barra = lujo ? '#4A3428' : '#2B2322';
  final luz = lujo ? '#FFD9A0' : '#C9BDB6';
  final sombras = StringBuffer();
  final cuerpo = StringBuffer();
  final luces = StringBuffer();
  for (var i = 1; i < cuantas; i++) {
    final u = h0 + (h1 - h0) * i / cuantas;
    sombras.write(m.raya(u + 1.5, v0 + .005, u + 1.5, v1 - .02, _alto - 4));
    cuerpo.write(m.raya(u, v0 + .005, u, v1 - .005, _alto));
    luces.write(m.raya(u - 1.1, v0 + .01, u - 1.1, v1 - .01, _alto + .4));
  }
  for (final v in const [.2, .52, .84]) {
    cuerpo.write(m.raya(h0 + 2, v, h1 - 2, v, _alto));
    luces.write(m.raya(h0 + 4, v, h1 - 4, v, _alto + 1.2));
  }
  b
    ..write(
      '<g clip-path="url(#hueco)">${trazo('$sombras', '#1A0604', 3.6, ' opacity=".45"')}</g>',
    )
    ..write(trazo('$cuerpo', '#120807', 5))
    ..write(trazo('$cuerpo', barra, 3.4))
    ..write(trazo('$luces', luz, 1, ' opacity=".75"'))
    ..write(
      '<path d="$hueco" fill="none" stroke="${lujo ? '#8A5A14' : '#2A3439'}" stroke-width="2.200"/>',
    );
  if (lujo) {
    b.write(
      '<path d="${m.losa(h0 - 1.6, h1 + 1.6, v0 - .012, v1 + .012, z: _alto, r: 7)}" fill="none" stroke="#FFD24A" stroke-width="1.700"/>',
    );
  }
  // El frente: perillas y su letrero.
  final f = m.p(u0, .015, _alto / 2);
  final g = m.p(u1, .015, _alto / 2);
  b.write(
    trazo(
      'M${n(f.x + 7)} ${n(f.y - 4)}H${n(g.x - 7)}',
      '#FFFFFF',
      1.8,
      ' opacity=".5"',
    ),
  );
  final perillas = lujo ? 4 : 3;
  for (var i = 0; i < perillas; i++) {
    final x = f.x + (g.x - f.x) * (.32 + .36 * i / (perillas - 1));
    b.write(perilla(x, f.y + .4, 5.4, lujo ? '#FFE6A6' : '#FFF3D6', i * 28.0));
  }
  if (lujo) {
    final x = f.x + (g.x - f.x) * .12;
    b.write(
      '<circle cx="${n(x)}" cy="${n(f.y)}" r="6" fill="#FFFFFF" stroke="$linea" stroke-width="1.600"/>'
      '<path d="M${n(x - 3.6)} ${n(f.y + 1.4)}A4 4 0 0 1 ${n(x + 3.6)} ${n(f.y + 1.4)}" stroke="#6CBF3A" stroke-width="1.800" fill="none"/>'
      '${trazo('M${n(x)} ${n(f.y + .6)}L${n(x + 2.8)} ${n(f.y - 3)}', '#E8412C', 1.5)}',
    );
  }
}

/// Perilla de un equipo, vista de frente.
String perilla(double x, double y, double r, String color, double giro) =>
    '<circle cx="${n(x)}" cy="${n(y + 1)}" r="${n(r + .6)}" fill="#2A0D08" opacity=".5"/>'
    '<circle cx="${n(x)}" cy="${n(y)}" r="${n(r)}" fill="$color" stroke="#3A150A" stroke-width="1.300"/>'
    '<g transform="rotate(${n(giro - 24)} ${n(x)} ${n(y)})">${trazo('M${n(x)} ${n(y)}V${n(y - r + 1.4)}', '#C42A18', 2.2)}</g>'
    '${trazo('M${n(x - r * .55)} ${n(y - r * .35)}A${n(r * .7)} ${n(r * .7)} 0 0 1 ${n(x)} ${n(y - r * .68)}', '#FFFFFF', 1.1, ' opacity=".9"')}';

/// El óvalo del comal: su centro y sus radios.
({Punto c, double rx, double ry}) ovaloComal(
  Perspectiva m,
  double u0,
  double u1,
) {
  final a = m.y(.975) - 15;
  final z = m.y(.085) - 15;
  final c = m.p((u0 + u1) / 2, m.profundidad((a + z) / 2));
  return (c: c, rx: (u1 - u0) * .45, ry: (z - a) / 2);
}

void _comal(StringBuffer b, Perspectiva m, double u0, double u1) {
  // El brasero de barro.
  b.write(
    m.caja(
      u0 + 4,
      u1 - 4,
      .02,
      .93,
      z1: 9,
      r: 14,
      lado: '#8A3D1D',
      frente: 'url(#barroFrente)',
      tapa: 'url(#barroTapa)',
      linea: '#5E2610',
    ),
  );
  final f = m.p(u0 + 4, .02, 4.6);
  final g = m.p(u1 - 4, .02, 4.6);
  final rombos = StringBuffer();
  final puntos = StringBuffer();
  final paso = (g.x - f.x) / 12;
  for (var i = 1; i < 12; i++) {
    final x = f.x + paso * i;
    if (i.isOdd) {
      rombos.write('M${n(x)} ${n(f.y - 3.2)}l4 3.200l-4 3.200l-4 -3.200z');
    } else {
      puntos.write('<circle cx="${n(x)}" cy="${n(f.y)}" r="1.700"/>');
    }
  }
  b.write('<path d="$rombos" fill="#FFE3AE"/><g fill="#FFC229">$puntos</g>');

  final (:c, :rx, :ry) = ovaloComal(m, u0, u1);
  // La lumbre que asoma alrededor.
  b.write(
    '<ellipse cx="${n(c.x)}" cy="${n(c.y + 9)}" rx="${n(rx * 1.0)}" ry="${n(ry * .99)}" fill="#5A1C0A"/>'
    '<ellipse cx="${n(c.x)}" cy="${n(c.y + 8)}" rx="${n(rx * .985)}" ry="${n(ry * .985)}" fill="url(#aroLumbre)"/>',
  );
  // Las asas.
  for (final s in const [-1, 1]) {
    final x = c.x + s * rx;
    final d =
        'M${n(x - s * 5)} ${n(c.y - 10)}C${n(x + s * 9)} ${n(c.y - 12)} ${n(x + s * 9)} ${n(c.y + 12)} ${n(x - s * 5)} ${n(c.y + 10)}';
    b.write('${trazo(d, '#17110F', 6.4)}${trazo(d, '#7D716B', 2.6)}');
  }
  // El disco de fierro.
  b.write(
    '<path d="M${n(c.x - rx)} ${n(c.y)}A${n(rx)} ${n(ry)} 0 0 0 ${n(c.x + rx)} ${n(c.y)}v5A${n(rx)} ${n(ry)} 0 0 1 ${n(c.x - rx)} ${n(c.y + 5)}Z" fill="#120E0D" stroke="#0B0807" stroke-width="1.600"/>'
    '<ellipse cx="${n(c.x)}" cy="${n(c.y)}" rx="${n(rx)}" ry="${n(ry)}" fill="url(#fierroOrilla)" stroke="#120E0D" stroke-width="1.800"/>'
    '<ellipse cx="${n(c.x)}" cy="${n(c.y + 1.4)}" rx="${n(rx - 6)}" ry="${n(ry - 5)}" fill="url(#fierro)" stroke="#1A1513" stroke-width="1.400"/>'
    '<ellipse cx="${n(c.x)}" cy="${n(c.y + 6)}" rx="${n(rx * .74)}" ry="${n(ry * .7)}" fill="url(#calor)"/>',
  );
  // Las vueltas del martillado y el brillo.
  for (final (e, o) in const [(.8, .16), (.6, .13), (.4, .1)]) {
    b.write(
      '<ellipse cx="${n(c.x)}" cy="${n(c.y + 1.4)}" rx="${n(rx * e)}" ry="${n(ry * e)}" fill="none" stroke="#D8C8BE" stroke-width="1.200" opacity="$o"/>',
    );
  }
  b.write(
    '${trazo('M${n(c.x - rx * .94)} ${n(c.y - ry * .28)}C${n(c.x - rx * .78)} ${n(c.y - ry * .8)} ${n(c.x - rx * .3)} ${n(c.y - ry * .98)} ${n(c.x + rx * .16)} ${n(c.y - ry * .955)}', '#FFFFFF', 2.6, ' opacity=".5"')}'
    '${trazo('M${n(c.x - rx * .78)} ${n(c.y - ry * .3)}C${n(c.x - rx * .62)} ${n(c.y - ry * .66)} ${n(c.x - rx * .36)} ${n(c.y - ry * .76)} ${n(c.x - rx * .1)} ${n(c.y - ry * .78)}', '#FFFFFF', 4.6, ' opacity=".12"')}',
  );
}
