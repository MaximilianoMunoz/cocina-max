/// Las piezas del equipo sueltas, con el mismo arte de la partida, para sus
/// tarjetas en Equipo y para ver la cocina completa por dentro.
library;

import '../../../../features/partida/domain/ingrediente.dart';
import '../arte_comida.dart';
import '../arte_comun.dart';
import '../svg_cocina.dart' show cuerpoAdorno;
import '../svg_hamburguesa.dart';
import '../svg_ingrediente.dart';
import 'perspectiva.dart';
import 'svg_aguas.dart';
import 'svg_barra.dart';
import 'svg_freidora.dart';
import 'svg_plancha.dart';
import 'svg_trastes.dart';

/// Lo que se está dorando en cada lugar: qué tan cocido (0–2) o `null`.
String _enLaPlancha(List<Punto> lugares, List<double?> puntos) {
  final b = StringBuffer();
  for (var i = 0; i < puntos.length && i < lugares.length; i++) {
    final punto = puntos[i];
    if (punto == null) continue;
    final t = i < 2 ? 64.0 : 70.0;
    b
      ..write(
        incrustar(
          svgIngrediente(Ingrediente.carne, punto: punto),
          lugares[i].x - t / 2,
          lugares[i].y - t * .55,
          t,
          t,
        ),
      )
      ..write(vapor(lugares[i].x, lugares[i].y - 14, .3 + i * .23, tam: .8));
  }
  return b.toString();
}

/// La plancha de [pieza] con carne dorándose.
String svgPiezaPlancha(int pieza) {
  final m = const Perspectiva(centro: 110);
  const u0 = 10.0, u1 = 210.0;
  return documento(
    '0 -6 220 176',
    cuerpoPlanchaMesa(pieza, m, u0, u1, abiertos: pieza >= 3 ? 4 : 3) +
        _enLaPlancha(lugaresPlanchaMesa(m, u0, u1), [
          .4,
          1,
          .9,
          if (pieza >= 3) 1,
        ]),
  );
}

String _freidoraEnUso(
  int pieza,
  Perspectiva m,
  double u0,
  double u1,
  Ingrediente cosa,
) {
  final tina = tinaMesa(pieza, m, u0, u1);
  final u = (u0 + u1) / 2;
  const caja = cajaCanastilla;
  return cuerpoFreidoraMesa(pieza, m, u0, u1) +
      incrustar(
        svgCanastillaMesa(
          cosa,
          .9,
          ancho: tina.ancho,
          alto: tina.alto,
          inclina: m.p(u, .9).x - m.p(u, .17).x,
          enCazo: pieza <= 1,
        ),
        tina.c.x + caja.x,
        tina.c.y + caja.y + 2,
        caja.ancho,
        caja.alto,
      ) +
      vapor(tina.c.x - 14, tina.c.y - 30, .3) +
      vapor(tina.c.x + 16, tina.c.y - 34, .6);
}

/// La freidora de [pieza] friendo papas.
String svgPiezaFreidora(int pieza) => documento(
  '0 -6 170 176',
  _freidoraEnUso(
    pieza,
    const Perspectiva(centro: 85),
    22,
    148,
    Ingrediente.papas,
  ),
);

String _aguasServidas(int pieza, Perspectiva m, double u0, double u1) {
  const aguas = [Ingrediente.horchata, Ingrediente.jamaica];
  final b = StringBuffer(
    cuerpoAguasMesa(pieza, [for (final a in aguas) a.name], m, u0, u1),
  );
  for (var i = 0; i < aguas.length; i++) {
    final c = vasoMesa(m, u0, u1, aguas.length, i);
    b.write(
      incrustar(
        svgIngrediente(aguas[i], llenado: 1),
        c.x - tamVasoMesa / 2,
        c.y - tamVasoMesa / 2,
        tamVasoMesa,
        tamVasoMesa,
      ),
    );
  }
  return b.toString();
}

/// Los recipientes de aguas de [pieza], con sus vasos servidos.
String svgPiezaAguas(int pieza) => documento(
  '0 -6 200 176',
  _aguasServidas(pieza, const Perspectiva(centro: 100), 14, 186),
);

/// La cocina por dentro como sale en la partida (viewBox 560×280): la mesa
/// en su estilo, el equipo, y los adornos puestos (`pared` a la izquierda,
/// `barra` a la derecha y `techo` colgando). Para "Mi truck" y las visitas.
String svgCocinaPorDentro({
  required String estilo,
  Map<String, String> adornos = const {},
  int plancha = 3,
  int freidora = 3,
  int aguas = 3,
}) {
  const ancho = 560.0;
  const arriba = 44.0;
  final m = const Perspectiva(centro: ancho / 2);
  final mesa =
      StringBuffer(_freidoraEnUso(freidora, m, 84, 176, Ingrediente.papas))
        ..write(cuerpoPlanchaMesa(plancha, m, 186, 340, abiertos: 4))
        ..write(
          _enLaPlancha(lugaresPlanchaMesa(m, 186, 340), const [1, .4, null, 1]),
        )
        ..write(_aguasServidas(aguas, m, 350, 476));
  // La repisa: ingredientes y algo ya listo.
  for (final (i, u) in const [
    (Ingrediente.lechuga, 142.0),
    (Ingrediente.jitomate, 212.0),
    (Ingrediente.catsup, 270.0),
  ]) {
    final p = repisaMesa(m, u);
    mesa.write(mover(p.x, p.y + 2, .78, cuerpoTraste(i)));
  }
  final p = repisaMesa(m, 372);
  final h = svgHamburguesa(const [
    Ingrediente.panArriba,
    Ingrediente.queso,
    Ingrediente.lechuga,
    Ingrediente.carne,
    Ingrediente.panAbajo,
  ]);
  mesa
    ..write(incrustar(svgPlato(null), p.x - 48, p.y - 8, 96, 38))
    ..write(
      incrustar(h.svg, p.x - 30, p.y + 20 - .6 * h.alto, 60, .6 * h.alto),
    );
  final b = StringBuffer(
    // La calle por la ventanilla.
    '<rect width="560" height="60" fill="#8ED5DC"/>'
    '<path d="M0 60V26h70v34zM150 60V20h84v40zM330 60V24h74v36z" fill="#F2B7C6"/>'
    '<path d="M70 60V14h80v46zM404 60V16h86v44z" fill="#F8D08E"/>'
    '<path d="M234 60V28h96v32zM490 60V22h70v38z" fill="#A9DBC8"/>'
    '${incrustar(svgBarra(estilo, ancho: ancho), 0, arriba, ancho, altoZona)}'
    '${mover(0, arriba, 1, mesa.toString())}',
  );
  void adorno(String? id, double x, double y, double tam) {
    if (id == null) return;
    b
      ..write(sombraSuave(x, y, tam * .42, 4))
      ..write(
        incrustar(
          documento('0 0 40 40', cuerpoAdorno(id)),
          x - tam / 2,
          y - tam,
          tam,
          tam,
        ),
      );
  }

  adorno(adornos['pared'], 60, 142, 58);
  adorno(adornos['barra'], 500, 142, 58);
  final techo = adornos['techo'];
  if (techo != null) {
    for (var x = 34.0; x < ancho - 20; x += 82) {
      b.write(
        incrustar(documento('0 0 40 40', cuerpoAdorno(techo)), x, 2, 40, 40),
      );
    }
  }
  return documento('0 0 560 280', b.toString());
}
