/// La freidora sobre la mesa, vista desde arriba como la plancha (pedido
/// del usuario, 2026-12-08): 1 cazo de cobre en su parrilla, 2 freidora de
/// acero y 3 freidora de lujo. La canastilla va aparte, para que baje al
/// aceite y suba con lo frito.
library;

import 'dart:math' as math;

import '../../../../features/partida/domain/ingrediente.dart';
import '../arte_comida.dart';
import '../arte_comun.dart';
import 'perspectiva.dart';
import 'svg_plancha.dart' show perilla;

const _alto = 13.0;

/// Orillas de la tina de aceite en la mesa.
const _v0 = .17;
const _v1 = .9;

/// Centro (en pantalla) de la tina, su ancho y su alto.
({Punto c, double ancho, double alto}) tinaMesa(
  int pieza,
  Perspectiva m,
  double u0,
  double u1,
) {
  if (pieza <= 1) {
    final o = _cazo(m, u0, u1);
    return (c: (x: o.c.x, y: o.c.y + 5), ancho: o.rx * 1.66, alto: o.ry * 1.6);
  }
  final a = m.p((u0 + u1) / 2, _v1, _alto);
  final z = m.p((u0 + u1) / 2, _v0, _alto);
  return (
    c: (x: (a.x + z.x) / 2, y: (a.y + z.y) / 2 + 2),
    ancho: (u1 - u0 - 24) * m.escala(.5),
    alto: z.y - a.y - 6,
  );
}

/// La freidora sin la canastilla.
String cuerpoFreidoraMesa(int pieza, Perspectiva m, double u0, double u1) {
  final b = StringBuffer();
  if (pieza <= 1) {
    _cazoDeCobre(b, m, u0, u1);
  } else {
    _tina(b, m, u0, u1, lujo: pieza >= 3);
  }
  return b.toString();
}

void _tina(
  StringBuffer b,
  Perspectiva m,
  double u0,
  double u1, {
  required bool lujo,
}) {
  final linea = lujo ? '#4A2A0C' : '#3F4D55';
  b
    ..write(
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
    )
    ..write(
      '<path d="${m.losa(u0 + 2.5, u1 - 2.5, .035, .955, z: _alto, r: 7)}" fill="none" stroke="#FFFFFF" stroke-width="1.500" opacity=".85"/>',
    );
  final h0 = u0 + 9;
  final h1 = u1 - 9;
  final hueco = m.losa(h0, h1, _v0 - .035, _v1 + .02, z: _alto, r: 9);
  final aceite = m.losa(h0 + 3, h1 - 3, _v0 - .05, _v1 - .04, z: 5, r: 8);
  b.write(
    // Las paredes de la tina y, más abajo, el aceite.
    '<clipPath id="tina"><path d="$hueco"/></clipPath><g clip-path="url(#tina)">'
    '<path d="$hueco" fill="url(#paredTina)"/>'
    '<path d="$aceite" fill="url(#aceiteHondo)" stroke="#A8620A" stroke-width="1.400"/>'
    '<path d="M${pt(m.p(h0 + 8, _v1 - .06, 5))}L${pt(m.p(h1 - 8, _v1 - .06, 5))}" stroke="#FFF6C4" stroke-width="2.400" stroke-linecap="round" opacity=".85"/></g>'
    '<path d="${m.losa(h0, h1, _v0 - .035, _v1 + .02, z: _alto, r: 9)}" fill="none" stroke="${lujo ? '#8A5A14' : '#4B5A62'}" stroke-width="2.200"/>',
  );
  if (lujo) {
    b.write(
      '<path d="${m.losa(h0 - 2, h1 + 2, _v0 - .05, _v1 + .035, z: _alto, r: 10)}" fill="none" stroke="#FFD24A" stroke-width="1.700"/>',
    );
  }
  b.write(
    _brillosDeAceite(m, h0 + 8, h1 - 8, const [
      (.1, .78, 3.0),
      (.88, .66, 3.6),
      (.84, .2, 3.0),
      (.12, .3, 3.8),
      (.5, .84, 2.2),
    ], 5),
  );
  // El frente.
  final f = m.p(u0, .015, _alto / 2);
  final g = m.p(u1, .015, _alto / 2);
  final w = g.x - f.x;
  b.write(
    trazo(
      'M${n(f.x + 7)} ${n(f.y - 4)}H${n(g.x - 7)}',
      '#FFFFFF',
      1.8,
      ' opacity=".5"',
    ),
  );
  if (lujo) {
    b.write(
      '<rect x="${n(f.x + w * .1)}" y="${n(f.y - 4.2)}" width="26" height="8.600" rx="2.600" fill="#12201C" stroke="#3A150A" stroke-width="1"/>'
      '${trazo('M${n(f.x + w * .1 + 4)} ${n(f.y)}h12', '#8EE04A', 2.4)}<circle cx="${n(f.x + w * .1 + 21)}" cy="${n(f.y)}" r="1.500" fill="#8EE04A"/>',
    );
  } else {
    b.write(
      '<circle cx="${n(f.x + w * .15)}" cy="${n(f.y)}" r="3" fill="#FFC229" stroke="#6E2A00" stroke-width="1"/>',
    );
  }
  b.write(
    perilla(f.x + w * .86, f.y + .4, 5.4, lujo ? '#FFE6A6' : '#FFF3D6', 36),
  );
}

String _brillosDeAceite(
  Perspectiva m,
  double u0,
  double u1,
  List<(double, double, double)> donde,
  double z,
) {
  final b = StringBuffer();
  for (final (f, v, r) in donde) {
    final o = m.p(u0 + (u1 - u0) * f, v, z);
    b.write(
      '<ellipse cx="${n(o.x)}" cy="${n(o.y)}" rx="${n(r)}" ry="${n(r * .7)}" fill="#FFF3B0" opacity=".55"/>'
      '<ellipse cx="${n(o.x)}" cy="${n(o.y)}" rx="${n(r)}" ry="${n(r * .7)}" fill="none" stroke="#FFFBE0" stroke-width=".900" opacity=".9"/>',
    );
  }
  return b.toString();
}

({Punto c, double rx, double ry}) _cazo(Perspectiva m, double u0, double u1) {
  final v = m.profundidad(m.enfrente * .5 + 2);
  final c = m.p((u0 + u1) / 2, v);
  return (c: (x: c.x, y: c.y - 8), rx: (u1 - u0) * .47, ry: 45);
}

/// El cazo de cobre sobre su parrilla negra de gas.
void _cazoDeCobre(StringBuffer b, Perspectiva m, double u0, double u1) {
  b.write(
    m.caja(
      u0 + 2,
      u1 - 2,
      .02,
      .95,
      z1: 9,
      r: 10,
      lado: '#1C1716',
      frente: 'url(#fierroOrilla)',
      tapa: 'url(#fierro)',
      linea: '#120E0D',
    ),
  );
  final f = m.p(u0, .02, 4.6);
  final g = m.p(u1, .02, 4.6);
  b
    ..write(perilla(f.x + (g.x - f.x) * .32, f.y, 4.6, '#FFF3D6', 10))
    ..write(perilla(f.x + (g.x - f.x) * .68, f.y, 4.6, '#FFF3D6', 60));
  final (:c, :rx, :ry) = _cazo(m, u0, u1);
  // La flama azul que asoma debajo.
  b.write(
    '<ellipse cx="${n(c.x)}" cy="${n(c.y + 20)}" rx="${n(rx * .93)}" ry="${n(ry * .86)}" fill="#0B1E3A"/>'
    '<ellipse cx="${n(c.x)}" cy="${n(c.y + 19)}" rx="${n(rx * .9)}" ry="${n(ry * .84)}" fill="url(#aroGas)"/>',
  );
  // Las asas.
  for (final s in const [-1, 1]) {
    final x = c.x + s * rx;
    final d =
        'M${n(x - s * 8)} ${n(c.y - 12)}C${n(x + s * 8)} ${n(c.y - 15)} ${n(x + s * 8)} ${n(c.y + 9)} ${n(x - s * 6)} ${n(c.y + 9)}';
    b.write('${trazo(d, '#5A2A0C', 7.4)}${trazo(d, '#F0AE6E', 3.4)}');
  }
  b.write(
    // La panza y la orilla.
    '<path d="M${n(c.x - rx)} ${n(c.y)}C${n(c.x - rx)} ${n(c.y + ry * .95)} ${n(c.x - rx * .62)} ${n(c.y + ry + 13)} ${n(c.x)} ${n(c.y + ry + 13)}'
    'S${n(c.x + rx)} ${n(c.y + ry * .95)} ${n(c.x + rx)} ${n(c.y)}Z" fill="url(#cobre)" stroke="#5A2A0C" stroke-width="1.900" stroke-linejoin="round"/>'
    '<ellipse cx="${n(c.x)}" cy="${n(c.y)}" rx="${n(rx)}" ry="${n(ry)}" fill="url(#cobreOrilla)" stroke="#5A2A0C" stroke-width="1.900"/>'
    '<ellipse cx="${n(c.x)}" cy="${n(c.y + .5)}" rx="${n(rx - 5)}" ry="${n(ry - 5)}" fill="url(#cobreAdentro)" stroke="#6E3210" stroke-width="1.300"/>'
    // El aceite, más abajo que la orilla.
    '<ellipse cx="${n(c.x)}" cy="${n(c.y + 5.5)}" rx="${n(rx - 8.5)}" ry="${n(ry - 10)}" fill="url(#aceiteHondo)" stroke="#A8620A" stroke-width="1.300"/>'
    '${trazo('M${n(c.x - rx * .6)} ${n(c.y - ry * .36)}C${n(c.x - rx * .3)} ${n(c.y - ry * .6)} ${n(c.x + rx * .2)} ${n(c.y - ry * .64)} ${n(c.x + rx * .46)} ${n(c.y - ry * .46)}', '#FFF8D0', 2.4, ' opacity=".8"')}'
    '${trazo('M${n(c.x - rx * .95)} ${n(c.y - ry * .2)}C${n(c.x - rx * .82)} ${n(c.y - ry * .76)} ${n(c.x - rx * .36)} ${n(c.y - ry * .97)} ${n(c.x + rx * .1)} ${n(c.y - ry * .97)}', '#FFFFFF', 2.4, ' opacity=".8"')}'
    '${trazo('M${n(c.x - rx * .78)} ${n(c.y + ry * .72)}C${n(c.x - rx * .62)} ${n(c.y + ry + 1)} ${n(c.x - rx * .4)} ${n(c.y + ry + 7)} ${n(c.x - rx * .2)} ${n(c.y + ry + 8.5)}', '#FFE3C4', 3, ' opacity=".7"')}',
  );
  for (final (x, y, r) in const [
    (-.5, .3, 3.0),
    (.56, .16, 3.4),
    (.1, .58, 2.6),
    (-.2, -.4, 2.4),
  ]) {
    b.write(
      '<ellipse cx="${n(c.x + rx * x)}" cy="${n(c.y + 5 + ry * y)}" rx="$r" ry="${n(r * .7)}" fill="#FFF3B0" opacity=".6"/>',
    );
  }
}

final _canastillas = <String, String>{};

/// Tamaño del dibujo de la canastilla. La tina queda al centro (0, 0).
const cajaCanastilla = (x: -60.0, y: -58.0, ancho: 120.0, alto: 136.0);

/// La canastilla con lo que se fríe, para una tina de [ancho] × [alto]
/// inclinada [inclina] (cuánto se corre lo de atrás respecto a lo de
/// enfrente). Sin [cosa], va vacía. [enCazo]: sin canastilla, solo flota.
String svgCanastillaMesa(
  Ingrediente? cosa,
  double punto, {
  required double ancho,
  required double alto,
  double inclina = 0,
  bool enCazo = false,
}) {
  final clave =
      '${cosa?.name}|${pasoDeCoccion(punto)}|${ancho.round()}|${alto.round()}|${inclina.round()}|$enCazo';
  return _canastillas.putIfAbsent(clave, () {
    final c = cajaCanastilla;
    return documento(
      '${n(c.x)} ${n(c.y)} ${n(c.ancho)} ${n(c.alto)}',
      _canastilla(cosa, punto, ancho, alto, inclina, enCazo),
    );
  });
}

String _canastilla(
  Ingrediente? cosa,
  double punto,
  double ancho,
  double alto,
  double inclina,
  bool enCazo,
) {
  final b = StringBuffer();
  final w = ancho / 2 - (enCazo ? 6 : 5);
  final h = alto / 2 - (enCazo ? 4 : 4);
  double x(double u, double v) => u * w + inclina / 2 * v;
  double y(double v) => -v * h;
  String q(double u, double v, [double dy = 0]) =>
      '${n(x(u, v))} ${n(y(v) + dy)}';

  if (!enCazo) {
    // El fondo de malla, hundido.
    b.write(
      '<path d="M${q(-1, 1, 5)}L${q(1, 1, 5)}L${q(1, -1, 3)}L${q(-1, -1, 3)}Z" fill="#7A4A08" opacity=".28"/>',
    );
    final malla = StringBuffer();
    for (var i = 1; i < 7; i++) {
      final u = -1 + 2 * i / 7;
      malla.write('M${q(u, .96, 5)}L${q(u, -.96, 3)}');
    }
    for (var i = 1; i < 7; i++) {
      final v = -1 + 2 * i / 7;
      malla.write('M${q(-.97, v, 4)}L${q(.97, v, 4)}');
    }
    b.write(trazo('$malla', '#8E7A4E', 1.3, ' opacity=".6"'));
  }
  if (cosa != null) {
    final e = math.min(w / 36, h / 37);
    if (cosa == Ingrediente.aros) {
      b
        ..write(mover(inclina * .2, -h * .34, 1.06 * e, cuerpoAros(punto)))
        ..write(mover(-inclina * .15, h * .36, 1.12 * e, cuerpoAros(punto)));
    } else {
      b
        ..write(
          mover(
            -w * .3 + inclina * .2,
            -h * .2,
            1.02 * e,
            cuerpoPapasSueltas(punto),
            -14,
          ),
        )
        ..write(
          mover(
            w * .32 + inclina * .2,
            -h * .16,
            1.02 * e,
            cuerpoPapasSueltas(punto),
            16,
          ),
        )
        ..write(
          mover(-inclina * .1, h * .5, 1.12 * e, cuerpoPapasSueltas(punto), -3),
        );
    }
  }
  if (enCazo) return b.toString();
  // El aro de alambre y el mango hacia el cocinero.
  final aro = redondeado([
    (x: x(-1, 1), y: y(1)),
    (x: x(1, 1), y: y(1)),
    (x: x(1, -1), y: y(-1)),
    (x: x(-1, -1), y: y(-1)),
  ], 9);
  final lados = StringBuffer();
  for (var i = 1; i < 6; i++) {
    final u = -1 + 2 * i / 6;
    lados.write('M${q(u, -1)}v-6M${q(u, 1)}v6');
  }
  b
    ..write(trazo('$lados', '#D7E1E5', 1.3, ' opacity=".8"'))
    ..write(
      '<path d="$aro" fill="none" stroke="#45545C" stroke-width="5.400"/><path d="$aro" fill="none" stroke="#E9F0F3" stroke-width="3"/>',
    );
  final my = y(-1);
  final mx = x(0, -1);
  b.write(
    '${trazo('M${n(mx - 9)} ${n(my)}L${n(mx - 3.5)} ${n(my + 12)}M${n(mx + 9)} ${n(my)}L${n(mx + 3.5)} ${n(my + 12)}', '#45545C', 5)}'
    '${trazo('M${n(mx - 9)} ${n(my)}L${n(mx - 3.5)} ${n(my + 12)}M${n(mx + 9)} ${n(my)}L${n(mx + 3.5)} ${n(my + 12)}', '#E9F0F3', 2.4)}'
    '<rect x="${n(mx - 7.5)}" y="${n(my + 9)}" width="15" height="25" rx="7" fill="url(#esmalte)" stroke="#6E120A" stroke-width="1.700"/>'
    '${trazo('M${n(mx - 3.4)} ${n(my + 14)}V${n(my + 27)}', '#FFFFFF', 2.2, ' opacity=".65"')}',
  );
  return b.toString();
}
