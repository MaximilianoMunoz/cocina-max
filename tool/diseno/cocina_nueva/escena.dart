// Arma la zona de preparación completa con el arte de la app, para verla en
// el navegador sin abrir el juego:
//   dart run tool/diseno/cocina_nueva/escena.dart carpeta/
import 'dart:io';

import 'package:cocina_max/features/partida/domain/ingrediente.dart';
import 'package:cocina_max/shared/presentation/arte/arte_comida.dart';
import 'package:cocina_max/shared/presentation/arte/arte_comun.dart';
import 'package:cocina_max/shared/presentation/arte/cocina/perspectiva.dart';
import 'package:cocina_max/shared/presentation/arte/cocina/svg_aguas.dart';
import 'package:cocina_max/shared/presentation/arte/cocina/svg_barra.dart';
import 'package:cocina_max/shared/presentation/arte/cocina/svg_freidora.dart';
import 'package:cocina_max/shared/presentation/arte/cocina/svg_plancha.dart';
import 'package:cocina_max/shared/presentation/arte/cocina/svg_trastes.dart';
import 'package:cocina_max/shared/presentation/arte/svg_hamburguesa.dart';
import 'package:cocina_max/shared/presentation/arte/svg_ingrediente.dart';

const w = 844.0;
final m = const Perspectiva(centro: w / 2);
final capas = <String>[];

void svg(String s, double x, double y, double ancho, double alto) => capas.add(
  '<div style="position:absolute;left:${x}px;top:${y}px;width:${ancho}px;height:${alto}px">${s.replaceFirst('<svg ', '<svg style="overflow:visible;display:block" width="$ancho" height="$alto" ')}</div>',
);

void mesa(String cuerpo) =>
    svg(documento('0 0 $w $altoZona', cuerpo), 0, 154, w, altoZona);

void main(List<String> args) {
  final carpeta = args.first;
  for (final (nombre, pieza, estilo, frito, abiertos) in const [
    ('fonda', 2, 'talavera', Ingrediente.papas, 3),
    ('comal', 1, 'talavera', Ingrediente.aros, 3),
    ('lujo', 3, 'talavera', Ingrediente.aros, 4),
    ('cantina', 2, 'cantina', Ingrediente.papas, 3),
    ('neon', 3, 'neon', Ingrediente.papas, 4),
    ('fiesta', 2, 'fiesta', Ingrediente.papas, 3),
  ]) {
    capas.clear();
    _escena(pieza, estilo, frito, abiertos);
    File('$carpeta/$nombre.html').writeAsStringSync(
      '<!doctype html><meta charset=utf8><body style="margin:0;background:#8fd3dd"><div style="position:relative;width:${w}px;height:390px;overflow:hidden">'
      '<img src="hoy.png" style="position:absolute;left:0;top:0;width:${w}px;height:390px">${capas.join()}</div>',
    );
  }
}

void _escena(int pieza, String estilo, Ingrediente frito, int abiertos) {
  svg(svgBarra(estilo, ancho: w), 0, 154, w, altoZona);
  // Columnas (en la orilla de enfrente).
  const f0 = 36.0, f1 = 146.0;
  const p0 = 157.0, p1 = 353.0;
  const t0 = 364.0, t1 = 580.0;
  const a0 = 591.0, a1 = 733.0;

  mesa(cuerpoFreidoraMesa(pieza, m, f0, f1));
  final tina = tinaMesa(pieza, m, f0, f1);
  final cx = tina.c.x;
  final caja = cajaCanastilla;
  svg(
    svgCanastillaMesa(
      frito,
      .8,
      ancho: tina.ancho,
      alto: tina.alto,
      inclina: m.p((f0 + f1) / 2, .9).x - m.p((f0 + f1) / 2, .17).x,
      enCazo: pieza == 1,
    ),
    cx + caja.x,
    154 + tina.c.y + caja.y,
    caja.ancho,
    caja.alto,
  );
  mesa(cuerpoPlanchaMesa(pieza, m, p0, p1, abiertos: abiertos));
  final lugares = lugaresPlanchaMesa(m, p0, p1);
  for (final (i, punto) in const [(0, .5), (1, 1.0), (2, 1.6)]) {
    final c = lugares[i];
    final t = i < 2 ? 64.0 : 70.0;
    svg(
      svgIngrediente(Ingrediente.carne, punto: punto),
      c.x - t / 2,
      154 + c.y - t * .55,
      t,
      t,
    );
  }
  mesa(cuerpoTablaMesa(m, t0, t1));
  final platos = platosMesa(m, t0, t1);
  const armados = [
    [
      Ingrediente.panArriba,
      Ingrediente.aguacate,
      Ingrediente.lechuga,
      Ingrediente.carne,
      Ingrediente.panAbajo,
    ],
    [
      Ingrediente.mostaza,
      Ingrediente.lechuga,
      Ingrediente.carne,
      Ingrediente.panAbajo,
    ],
    [Ingrediente.panAbajo],
    [
      Ingrediente.panArriba,
      Ingrediente.queso,
      Ingrediente.jitomate,
      Ingrediente.carne,
      Ingrediente.panAbajo,
    ],
  ];
  for (var i = 0; i < 4; i++) {
    final c = platos[i];
    final e = m.escala(i < 2 ? .6 : .15) * .98;
    svg(
      svgPlato(const ['listo', null, 'elegido', 'listo'][i]),
      c.x - 60 * e,
      154 + c.y - 21 * e,
      120 * e,
      48 * e,
    );
    final h = svgHamburguesa(armados[i]);
    final an = 70 * e;
    svg(
      h.svg,
      c.x - an / 2,
      154 + c.y + 13 * e - an * h.alto / 100,
      an,
      an * h.alto / 100,
    );
  }
  const aguas = ['horchata', 'jamaica'];
  mesa(cuerpoAguasMesa(pieza, aguas, m, a0, a1));
  for (var i = 0; i < 2; i++) {
    final c = vasoMesa(m, a0, a1, 2, i);
    svg(
      svgIngrediente(
        i == 0 ? Ingrediente.horchata : Ingrediente.jamaica,
        llenado: i == 0 ? .5 : 1,
      ),
      c.x - tamVasoMesa / 2,
      154 + c.y - tamVasoMesa / 2,
      tamVasoMesa,
      tamVasoMesa,
    );
  }
  // La repisa.
  mesa(cuerpoCharolaMesa(m, f0, f1, madera: false, lugares: 2));
  final esc = repisaMesa(m, f0 + (f1 - f0) * .27);
  svg(svgIngrediente(frito), esc.x - 29, 154 + esc.y - 36, 58, 58);
  mesa(cuerpoCrudoMesa(m, p0 + 28, p1 - 28, Ingrediente.carne));
  const ings = [Ingrediente.lechuga, Ingrediente.aguacate, Ingrediente.mostaza];
  for (var i = 0; i < 3; i++) {
    final c = repisaMesa(m, t0 + (t1 - t0) * (i + .5) / 3);
    final k = cajaTraste;
    const e = .86;
    svg(
      svgTraste(ings[i]),
      c.x + k.x * e,
      154 + c.y + k.y * e + 3,
      k.ancho * e,
      k.alto * e,
    );
  }
  mesa(cuerpoCharolaMesa(m, a0, a1, madera: true, lugares: 2));
  final ch = repisaMesa(m, a0 + 6 + (a1 - a0 - 12) * .25);
  svg(svgIngrediente(Ingrediente.jamaica), ch.x - 30, 154 + ch.y - 40, 60, 60);
  final bo = repisaMesa(m, 779);
  svg(
    svgBoteMesa,
    bo.x + cajaBote.x,
    154 + bo.y + cajaBote.y,
    cajaBote.ancho,
    cajaBote.alto,
  );
  svg(
    svgTapaBoteMesa(roja: false),
    bo.x + cajaBote.x,
    154 + bo.y + cajaBote.y,
    cajaBote.ancho,
    cajaBote.alto,
  );
}
