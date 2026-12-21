import 'arte_comida.dart';
import 'arte_comun.dart';
import 'degradados.dart';

/// Lo que se le puede poner a un hot dog (además de la salchicha).
enum ToppingHotDog { cebolla, jitomate, jalapeno, mostaza, catsup, mayonesa }

const _lineaPan = '#6B2C0E';

/// Salchicha sola (dibujo de 64×64): rosita cruda, dorada con marcas de la
/// plancha y negra al quemarse. [punto] va de 0 a 2.
String cuerpoSalchicha(double punto) =>
    mover(32, 34, 1, _salchicha(28, 9, punto));

/// Salchicha centrada en (0, 0), de medio largo [l] y medio grueso [r].
String _salchicha(double l, double r, double punto) {
  final p = pasoDeCoccion(punto);
  final k = p / pasosDeCoccion;
  String c(int a, int b, int q) => mezclaPunto(k, a, b, q);
  final linea = c(0xA84450, 0x5C1A0C, 0x0E0806);
  final marcas = k > 1.85 ? 0.0 : ((k - .3) / .6).clamp(0.0, 1.0) * .6;
  final b = StringBuffer(
    '<defs>${lineal('salch$p', [(0, c(0xFFC9C2, 0xF0906A, 0x5A4238), 1), (.45, c(0xF29C98, 0xC8502C, 0x36261F), 1), (1, c(0xCB6A70, 0x7E2412, 0x1B120F), 1)])}</defs>'
    '<rect x="${n(-l)}" y="${n(-r)}" width="${n(l * 2)}" height="${n(r * 2)}" rx="${n(r)}" fill="url(#salch$p)" stroke="$linea" stroke-width="1.8"/>',
  );
  if (marcas > 0) {
    final d = StringBuffer();
    for (var i = -2; i <= 2; i++) {
      final x = i * l * .34;
      d.write('M${n(x - 3)} ${n(r * .7)}L${n(x + 3)} ${n(-r * .7)}');
    }
    b.write(trazo('$d', '#3D0F06', 2.6, ' opacity="${n2(marcas)}"'));
  }
  b.write(
    trazo(
      'M${n(-l + r * .9)} ${n(-r * .52)}H${n(l * .55)}',
      '#FFFFFF',
      2.2,
      ' opacity="${k <= 1 ? '.6' : '.2'}"',
    ),
  );
  return b.toString();
}

const _panAtras =
    '<path d="M-31 -1C-32 -12 -25 -16 -16 -16H16C25 -16 32 -12 31 -1C31 13 -31 13 -31 -1z" fill="url(#pan)" stroke="$_lineaPan" stroke-width="1.8" stroke-linejoin="round"/>'
    '<ellipse cy="-2.5" rx="28" ry="7" fill="url(#miga)"/>';

final _panFrente =
    '<path d="M-32 1C-33 12 -26 18 -16 18H16C26 18 33 12 32 1C22 8.5 -22 8.5 -32 1z" fill="url(#panLado)" stroke="$_lineaPan" stroke-width="1.8" stroke-linejoin="round"/>'
    '${trazo('M-27 8C-22 12.5 -12 13.5 0 13.5', '#FFD69A', 2.4, ' opacity=".8"')}';

/// Pan de hot dog abierto, listo para recibir la salchicha (64×64).
String cuerpoPanHotDog() => mover(32, 33, .92, '$_panAtras$_panFrente');

/// Zigzag de aderezo sobre la salchicha.
String _chorrito(String id, String linea, double y, double fase) {
  final d = StringBuffer('M${n(-27 + fase)} ${n(y)}');
  var arriba = true;
  for (var x = -27 + fase + 6; x <= 28; x += 6) {
    d.write('L${n(x)} ${n(arriba ? y - 5 : y)}');
    arriba = !arriba;
  }
  return trazo('$d', linea, 6.2) + trazo('$d', 'url(#$id)', 4.2);
}

String _cubitos(
  String color,
  String linea,
  List<(double, double, double)> donde,
) => [
  for (final (x, y, giro) in donde)
    mover(
      x,
      y,
      1,
      '<rect x="-3" y="-2.6" width="6" height="5.2" rx="1.4" fill="$color" stroke="$linea" stroke-width="1.1"/>'
      '<path d="M-1.4 -1h2" stroke="#FFFFFF" stroke-width="1" stroke-linecap="round" opacity=".8"/>',
      giro,
    ),
].join();

String _rodajaChile(double x, double y) => mover(
  x,
  y,
  1,
  '<ellipse cy="1.4" rx="5.4" ry="4" fill="#1F5E1A"/><ellipse rx="5.4" ry="4" fill="url(#jalapeno)" stroke="#1F5E1A" stroke-width="1.1"/>'
  '<ellipse rx="3" ry="2.1" fill="#E2F5BC"/><circle cx="-.9" r=".7" fill="#FFFDF0"/><circle cx="1" cy=".3" r=".7" fill="#FFFDF0"/>',
);

/// Hot dog armado, centrado en (0, 0) y de 72 de ancho: pan, salchicha
/// ([salchicha] es su punto; `null` = todavía sin salchicha) y lo que lleve
/// encima.
String cuerpoHotDog({
  double? salchicha = 1,
  Set<ToppingHotDog> toppings = const {},
}) {
  final b = StringBuffer(_panAtras);
  if (salchicha != null) {
    b.write(mover(0, -3.5, 1, _salchicha(34, 7.6, salchicha)));
  }
  b.write(_panFrente);
  var y = -1.0;
  var fase = 0.0;
  for (final (t, id, linea) in const [
    (ToppingHotDog.mostaza, 'mostaza', '#9A6200'),
    (ToppingHotDog.catsup, 'catsup', '#6E0F08'),
    (ToppingHotDog.mayonesa, 'mayonesa', '#9C8650'),
  ]) {
    if (!toppings.contains(t)) continue;
    b.write(_chorrito(id, linea, y, fase));
    y -= 2.6;
    fase += 3;
  }
  if (toppings.contains(ToppingHotDog.cebolla)) {
    b.write(
      _cubitos('#F8E9FC', '#8E5AA0', const [
        (-25, -8, -14),
        (-14, -10, 20),
        (-3, -7.5, -8),
        (8, -10, 16),
        (19, -8, -20),
        (27, -6, 8),
      ]),
    );
  }
  if (toppings.contains(ToppingHotDog.jitomate)) {
    b.write(
      _cubitos('#F0452E', '#7A100B', const [
        (-20, -5, 14),
        (-8, -11, -18),
        (3, -4.5, 10),
        (13.5, -7, -12),
        (24, -10, 18),
      ]),
    );
  }
  if (toppings.contains(ToppingHotDog.jalapeno)) {
    b.write(
      _rodajaChile(-17, -10) + _rodajaChile(0, -11.5) + _rodajaChile(17, -10),
    );
  }
  return b.toString();
}

/// Alto entre ancho del hot dog suelto.
const proporcionHotDog = 42 / 72;

/// El hot dog solo, sin plato.
String svgHotDog({
  required bool salchicha,
  Set<ToppingHotDog> toppings = const {},
}) => documento(
  '-36 -21 72 42',
  cuerpoHotDog(salchicha: salchicha ? 1 : null, toppings: toppings),
);
