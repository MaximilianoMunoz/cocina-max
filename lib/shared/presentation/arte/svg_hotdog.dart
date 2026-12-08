import 'arte_comun.dart';

/// Lo que se le puede poner a un hot dog (además de la salchicha).
enum ToppingHotDog { cebolla, jitomate, jalapeno, mostaza, catsup, mayonesa }

/// Salchicha sola en 3/4 (dibujo de 64×64): rosita cruda, dorada con
/// marcas de la plancha y negra al quemarse. [punto] va de 0 a 2.
String cuerpoSalchicha(double punto) => _salchicha(6, 27, 52, 16, punto);

String _salchicha(double x, double y, double w, double h, double punto) {
  final arriba = mezclaPunto(punto, 0xF4A3A0, 0xC8553D, 0x2A1610);
  final lado = oscuro(arriba, .28);
  final crudo = (1 - punto * 1.5).clamp(0.0, 1.0);
  final marcas = ((punto - .35) / .6).clamp(0.0, 1.0) * .6;
  final r = h / 2;
  final b = StringBuffer(
    '<rect x="${n(x)}" y="${n(y)}" width="${n(w)}" height="${n(h)}" rx="${n(r)}" fill="$lado" stroke="$tinta" stroke-width="2.5"/>'
    '<rect x="${n(x + 2)}" y="${n(y + 1.5)}" width="${n(w - 4)}" height="${n(h * .5)}" rx="${n(h * .25)}" fill="$arriba"/>',
  );
  if (crudo > 0) {
    b.write(
      '<g fill="#FFE5E2" opacity="${crudo.toStringAsFixed(2)}">'
      '<circle cx="${n(x + w * .2)}" cy="${n(y + h * .5)}" r="1.1"/><circle cx="${n(x + w * .45)}" cy="${n(y + h * .62)}" r="1"/>'
      '<circle cx="${n(x + w * .7)}" cy="${n(y + h * .48)}" r="1.1"/><circle cx="${n(x + w * .85)}" cy="${n(y + h * .65)}" r=".9"/></g>',
    );
  }
  if (marcas > 0 && punto < 1.85) {
    final m = StringBuffer();
    for (var k = 1; k <= 4; k++) {
      final mx = x + w * k / 5;
      m.write('M${n(mx + 2)} ${n(y + 1.5)}l${n(-4)} ${n(h - 3)}');
    }
    b.write(
      '<path d="$m" stroke="#2A1610" stroke-width="2.6" stroke-linecap="round" opacity="${marcas.toStringAsFixed(2)}"/>',
    );
  }
  if (punto > 1.2) {
    b.write(
      '<g fill="#140B08" opacity="${((punto - 1.2) / .8).clamp(0.0, 1.0).toStringAsFixed(2)}">'
      '<circle cx="${n(x + w * .3)}" cy="${n(y + h * .4)}" r="1.6"/><circle cx="${n(x + w * .62)}" cy="${n(y + h * .55)}" r="1.4"/></g>',
    );
  }
  b.write(
    '<path d="M${n(x + r)} ${n(y + 3.2)}H${n(x + w * .7)}" stroke="#FFFFFF" stroke-width="2" stroke-linecap="round" opacity=".45"/>',
  );
  return b.toString();
}

/// Pan de hot dog abierto, listo para recibir la salchicha (64×64).
String cuerpoPanHotDog() => _panAtras() + _panFrente();

String _panAtras() =>
    '<path d="M7 35C7 27 13 24 20 24H44C51 24 57 27 57 35Z" fill="#E39B4F" stroke="$tinta" stroke-width="2.5" stroke-linejoin="round"/>'
    '<path d="M14 28.5c2-1.5 5-2 8-2h14" stroke="#FFD49A" stroke-width="2.6" fill="none" stroke-linecap="round"/>'
    '<path d="M9 35C16 31.5 48 31.5 55 35C48 38.5 16 38.5 9 35Z" fill="#FBE3B0" stroke="$tinta" stroke-width="2"/>';

String _panFrente() =>
    '<path d="M6 37C6 45 12 48 20 48H44C52 48 58 45 58 37C50 42 14 42 6 37Z" fill="#F2C27B" stroke="$tinta" stroke-width="2.5" stroke-linejoin="round"/>'
    '<path d="M14 44.5c3 1 6 1.2 10 1.2h12" stroke="#D99A55" stroke-width="2.4" fill="none" stroke-linecap="round" opacity=".7"/>';

/// Zigzag de aderezo sobre la salchicha.
String _chorrito(String color, double y, double desfase) {
  final p = StringBuffer('M${n(5 + desfase)} ${n(y)}');
  var arriba = true;
  for (var x = 5 + desfase + 5; x <= 59; x += 5) {
    p.write('L${n(x)} ${n(arriba ? y - 3.2 : y)}');
    arriba = !arriba;
  }
  return '<path d="$p" fill="none" stroke="$tinta" stroke-width="4.4" stroke-linecap="round" stroke-linejoin="round"/>'
      '<path d="$p" fill="none" stroke="$color" stroke-width="2.4" stroke-linecap="round" stroke-linejoin="round"/>';
}

String _cuadritos(
  String color,
  List<(double, double)> donde, {
  double tam = 4,
}) {
  final b = StringBuffer();
  for (final (x, y) in donde) {
    b.write(
      '<rect x="${n(x - tam / 2)}" y="${n(y - tam / 2)}" width="${n(tam)}" height="${n(tam * .85)}" rx="1" '
      'fill="$color" stroke="$tinta" stroke-width="1.2"/>',
    );
  }
  return b.toString();
}

/// Hot dog armado (64×64): pan, salchicha ([salchicha] es su punto; `null`
/// = todavía sin salchicha) y lo que lleve encima.
String cuerpoHotDog({
  double? salchicha = 1,
  Set<ToppingHotDog> toppings = const {},
}) {
  final b = StringBuffer(_panAtras());
  if (salchicha != null) b.write(_salchicha(1, 28, 62, 12, salchicha));
  b.write(_panFrente());
  if (toppings.contains(ToppingHotDog.cebolla)) {
    b.write(
      _cuadritos('#F6ECFA', const [
        (12, 28.5),
        (21, 27),
        (30, 29),
        (39, 27.5),
        (47, 29),
        (53, 27.5),
      ]),
    );
  }
  if (toppings.contains(ToppingHotDog.jitomate)) {
    b.write(
      _cuadritos('#E8412C', const [(17, 27.5), (34, 27), (50, 28)], tam: 4.6),
    );
  }
  if (toppings.contains(ToppingHotDog.jalapeno)) {
    for (final (x, y) in const [(21.0, 30.0), (42.0, 29.5)]) {
      b.write(
        '<circle cx="${n(x)}" cy="${n(y)}" r="3.6" fill="#3E9E35" stroke="$tinta" stroke-width="1.3"/>'
        '<circle cx="${n(x)}" cy="${n(y)}" r="1.8" fill="#C9EDA6"/>'
        '<circle cx="${n(x - .6)}" cy="${n(y - .3)}" r=".55" fill="#FFF3D6"/><circle cx="${n(x + .7)}" cy="${n(y + .4)}" r=".55" fill="#FFF3D6"/>',
      );
    }
  }
  var y = 32.0;
  var d = 0.0;
  for (final (t, color) in const [
    (ToppingHotDog.mostaza, '#F2B807'),
    (ToppingHotDog.catsup, '#D7261E'),
    (ToppingHotDog.mayonesa, '#FFF6E0'),
  ]) {
    if (!toppings.contains(t)) continue;
    b.write(_chorrito(color, y, d));
    y -= 2;
    d += 2.5;
  }
  return b.toString();
}

/// Charola de salchichas crudas (de donde se toman), 64×64.
String cuerpoSalchichasCrudas() =>
    '<path d="M9 22H55L60 40H4Z" fill="#DDE4E7" stroke="$tinta" stroke-width="2.5" stroke-linejoin="round"/>'
    '${_salchicha(14, 20, 38, 11, 0)}${_salchicha(8, 26, 40, 12, 0)}${_salchicha(16, 31, 40, 12, 0)}'
    '<path d="M4 40L10 56H54L60 40Z" fill="#C9D3D8" stroke="$tinta" stroke-width="2.5" stroke-linejoin="round"/>'
    '<path d="M10 44H54" stroke="#FFFFFF" stroke-width="1.8" stroke-linecap="round" opacity=".7"/>';
