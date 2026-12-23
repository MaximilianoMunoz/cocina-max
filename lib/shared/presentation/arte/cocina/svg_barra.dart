/// La mesa donde se prepara todo: la cubierta clara en perspectiva, su
/// orilla y la repisa de enfrente donde van los ingredientes. Cambia con el
/// estilo de cocina del jugador (talavera, cantina o neón) y en la fiesta.
library;

import '../arte_comun.dart';
import '../degradados.dart';
import 'perspectiva.dart';

/// Alto de la zona de preparación, de la orilla de la ventanilla abajo.
const altoZona = 236.0;

/// Los colores de un estilo de cocina.
class EstiloCocina {
  const EstiloCocina({
    required this.cubierta,
    required this.junta,
    required this.dibujo,
    required this.canto,
    required this.lineaCanto,
    required this.repisa,
    required this.lado,
    required this.lineaLado,
    required this.brillo,
  });

  /// Cubierta: atrás y enfrente.
  final (String, String) cubierta;
  final String junta;

  /// Los dos colores de las flores de la loseta.
  final (String, String) dibujo;

  /// La orilla redonda de la mesa: luz y sombra.
  final (String, String) canto;
  final String lineaCanto;

  /// La repisa de enfrente: arriba y abajo.
  final (String, String) repisa;

  /// Las paredes del truck a los lados: luz y sombra.
  final (String, String) lado;
  final String lineaLado;
  final double brillo;
}

const estilosCocina = <String, EstiloCocina>{
  'talavera': EstiloCocina(
    cubierta: ('#F3DDB4', '#FFF6E1'),
    junta: '#DDBE8C',
    dibujo: ('#3E8FC4', '#F0B02A'),
    canto: ('#F0B878', '#B26A33'),
    lineaCanto: '#6B3413',
    repisa: ('#0D5350', '#17807A'),
    lado: ('#2CC4B8', '#0E7F77'),
    lineaLado: '#07504B',
    brillo: .55,
  ),
  'cantina': EstiloCocina(
    cubierta: ('#D98A55', '#F2B27C'),
    junta: '#B4683A',
    dibujo: ('#A8431F', '#FFD79A'),
    canto: ('#B5703E', '#6E3616'),
    lineaCanto: '#43200B',
    repisa: ('#4A1D12', '#7E3623'),
    lado: ('#C5583C', '#7C2A1B'),
    lineaLado: '#4C150B',
    brillo: .4,
  ),
  'neon': EstiloCocina(
    cubierta: ('#4A2F78', '#6E4BA8'),
    junta: '#8B62CC',
    dibujo: ('#FF6FC0', '#4FE6D8'),
    canto: ('#FF8FD0', '#C22F86'),
    lineaCanto: '#5E0F40',
    repisa: ('#1B0F2E', '#33204F'),
    lado: ('#4B2F7E', '#25123F'),
    lineaLado: '#12071F',
    brillo: .35,
  ),
  'fiesta': EstiloCocina(
    cubierta: ('#C779E0', '#F3BDF6'),
    junta: '#B565D2',
    dibujo: ('#FFFFFF', '#FFE27A'),
    canto: ('#FFD96A', '#D98A12'),
    lineaCanto: '#7A4300',
    repisa: ('#4B1768', '#7D2FA3'),
    lado: ('#E8479C', '#9C1B62'),
    lineaLado: '#5E0A38',
    brillo: .6,
  ),
};

/// La zona de preparación vacía, de [ancho] × [altoZona]: lo que se pinta
/// una sola vez detrás de las estaciones.
String svgBarra(String estilo, {required double ancho}) {
  final c = estilosCocina[estilo] ?? estilosCocina['talavera']!;
  final m = Perspectiva(centro: ancho / 2);
  final b = StringBuffer(
    '<defs>'
    '${lineal('cub', [(0, c.cubierta.$1, 1), (.55, c.cubierta.$2, 1), (1, c.cubierta.$2, 1)])}'
    '${lineal('rep', [(0, oscuro(c.repisa.$1, .35), 1), (.2, c.repisa.$1, 1), (1, c.repisa.$2, 1)])}'
    '${lineal('can', [(0, claro(c.canto.$1, .35), 1), (.35, c.canto.$1, 1), (1, c.canto.$2, 1)])}'
    '${lineal('lad', [(0, c.lado.$1, 1), (1, c.lado.$2, 1)], x2: 1, y2: 0)}'
    '${lineal('ladD', [(0, c.lado.$2, 1), (1, c.lado.$1, 1)], x2: 1, y2: 0)}'
    '</defs>',
  );

  // La cubierta de losetas.
  b.write(
    '<path d="M0 18H${n(ancho)}V${n(m.enfrente + 2)}H0Z" fill="url(#cub)"/>',
  );
  const loseta = 58.0;
  const filas = 3;
  final desde = -3 * loseta;
  final columnas = ((ancho + 6 * loseta) / loseta).ceil();
  final u0 = ancho / 2 - (columnas / 2).ceil() * loseta;
  // Una que otra loseta más clara o con flor, como en las cocinas de verdad.
  for (var f = 0; f < filas; f++) {
    for (var k = 0; k <= columnas; k++) {
      final u = u0 + k * loseta;
      if (u < desde) continue;
      final v0 = f / filas;
      final v1 = (f + 1) / filas;
      final que = (k * 7 + f * 5) % 6;
      if (que == 1 || que == 4) {
        b.write(
          '<path d="${m.losa(u + 1, u + loseta - 1, v0 + .006, v1 - .006)}" fill="#FFFFFF" opacity="${que == 1 ? .22 : .12}"/>',
        );
      }
      if ((k + f) % 2 == 0) b.write(_flor(m, u, loseta, v0, v1, c));
    }
  }
  final juntas = StringBuffer();
  for (var k = 0; k <= columnas; k++) {
    juntas.write(m.raya(u0 + k * loseta, 0, u0 + k * loseta, 1.02));
  }
  for (var f = 1; f < filas; f++) {
    juntas.write('M0 ${n(m.y(f / filas))}H${n(ancho)}');
  }
  b
    ..write(trazo('$juntas', c.junta, 1.5))
    ..write(
      '<g transform="translate(.9 1.1)">${trazo('$juntas', '#FFFFFF', .8, ' opacity="${c.brillo}"')}</g>',
    );
  // Reflejos largos de la ventanilla en la cubierta.
  for (final (u, w) in [
    (ancho * .16, 46.0),
    (ancho * .16 + 58, 14.0),
    (ancho * .64, 60.0),
    (ancho * .64 + 74, 16.0),
  ]) {
    b.write(
      '<path d="M${pt(m.p(u + 60, 1))}L${pt(m.p(u + 60 + w, 1))}L${pt(m.p(u + w, 0))}L${pt(m.p(u, 0))}Z" fill="#FFFFFF" opacity="${n2(c.brillo * .45)}"/>',
    );
  }
  // La sombra de la barra de los clientes.
  b
    ..write(
      '<defs>${lineal('som', const [(0, '#3A1606', .5), (1, '#3A1606', 0)])}</defs>'
      '<rect y="22" width="${n(ancho)}" height="24" fill="url(#som)"/>',
    )
    ..write(cenefa(0, 9, ancho, 14))
    ..write(
      '<rect y="9" width="${n(ancho)}" height="8" fill="url(#som)" opacity=".8"/>'
      '<path d="M0 23.200H${n(ancho)}" stroke="#7A4A1E" stroke-width="1.400" opacity=".55"/>',
    );

  // La orilla de la mesa y la repisa de enfrente.
  b.write(
    '<rect y="${n(m.enfrente + 6)}" width="${n(ancho)}" height="${n(altoZona - m.enfrente - 6)}" fill="url(#rep)"/>',
  );
  for (var k = -2; k <= columnas; k += 2) {
    final u = u0 + k * loseta + loseta / 2;
    b.write(
      trazo(
        'M${pt(m.p(u, -.02, -10))}L${pt(m.p(u, -.6, -10))}',
        oscuro(c.repisa.$1, .3),
        2,
        ' opacity=".55"',
      ),
    );
    b.write(
      trazo(
        'M${n(m.p(u, -.02, -10).x + 1.8)} ${n(m.enfrente + 10)}L${n(m.p(u, -.6, -10).x + 1.8)} ${n(m.y(-.6) + 10)}',
        '#FFFFFF',
        1,
        ' opacity=".13"',
      ),
    );
  }
  b.write(
    '<rect y="${n(m.enfrente + 10)}" width="${n(ancho)}" height="16" fill="url(#som)"/>'
    '<rect x="-4" y="${n(m.enfrente - 2)}" width="${n(ancho + 8)}" height="13" rx="5" fill="url(#can)" stroke="${c.lineaCanto}" stroke-width="1.800"/>'
    '${trazo('M0 ${n(m.enfrente + 1.5)}H${n(ancho)}', '#FFFFFF', 1.8, ' opacity=".6"')}',
  );

  // Las paredes del truck a los lados, que enmarcan la mesa.
  for (final izquierda in const [true, false]) {
    double x(double v) => izquierda ? v : ancho - v;
    final arriba = m.p(4, 1).x;
    b.write(
      '<path d="M${n(x(-4))} 8L${n(x(arriba * .56))} 8L${n(x(13))} ${n(m.enfrente)}V240H${n(x(-4))}Z" fill="#3A1606" opacity=".22" transform="translate(${izquierda ? 6 : -6} 2)"/>'
      '<path d="M${n(x(-4))} 8L${n(x(arriba * .56))} 8L${n(x(13))} ${n(m.enfrente)}L${n(x(9))} 240H${n(x(-4))}Z" fill="url(#${izquierda ? 'lad' : 'ladD'})" stroke="${c.lineaLado}" stroke-width="1.800" stroke-linejoin="round"/>'
      '${trazo('M${n(x(arriba * .56 - 4))} 12L${n(x(9.5))} ${n(m.enfrente - 2)}', '#FFFFFF', 2, ' opacity=".5"')}',
    );
    for (final (y, dx) in [(40.0, .42), (82.0, .3), (124.0, .18)]) {
      b.write(
        '<circle cx="${n(x(arriba * dx))}" cy="${n(y)}" r="3" fill="#FFF3D6" stroke="${c.lineaLado}" stroke-width="1"/>'
        '<circle cx="${n(x(arriba * dx))}" cy="${n(y)}" r="1.200" fill="#E4157A"/>',
      );
    }
  }
  return documento('0 0 ${n(ancho)} ${n(altoZona)}', b.toString());
}

/// La flor de talavera de una loseta, acostada en la mesa.
String _flor(
  Perspectiva m,
  double u,
  double lado,
  double v0,
  double v1,
  EstiloCocina c,
) {
  final cu = u + lado / 2;
  final cv = (v0 + v1) / 2;
  final o = m.p(cu, cv);
  final s = m.escala(cv);
  final inclina = (m.p(cu, v1).x - m.p(cu, v0).x) / (m.y(v1) - m.y(v0));
  String petalo(double giro) =>
      '<path d="M0 -2C-4.500 -6 -3.500 -12 0 -14C3.500 -12 4.500 -6 0 -2Z" transform="rotate(${n(giro)})"/>';
  return '<g opacity=".34" transform="matrix(${s.toStringAsFixed(3)} 0 ${(inclina * .72).toStringAsFixed(3)} ${(s * .72).toStringAsFixed(3)} ${n(o.x)} ${n(o.y)})">'
      '<g fill="${c.dibujo.$1}">${petalo(0)}${petalo(90)}${petalo(180)}${petalo(270)}</g>'
      '<g fill="${c.dibujo.$2}"><circle r="3.200"/><circle cx="8.500" cy="8.500" r="2"/><circle cx="-8.500" cy="8.500" r="2"/><circle cx="8.500" cy="-8.500" r="2"/><circle cx="-8.500" cy="-8.500" r="2"/></g>'
      '</g>';
}

String n2(double v) => v.toStringAsFixed(2);
