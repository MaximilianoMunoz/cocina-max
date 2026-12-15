import '../../../features/partida/domain/ingrediente.dart';

const _t = '#3B1F14';
final _cache = <String, ({String svg, double alto})>{};

/// Alto de cada capa (con 100 de ancho) y cuánto se enciman. Lo que va
/// encima de la carne va grueso a propósito, para que se distinga en el
/// plato aunque se vea chiquito (pedido del usuario, 2026-12-15).
double _alto(Ingrediente i) => switch (i) {
  Ingrediente.panArriba => 30,
  Ingrediente.panAbajo => 17,
  Ingrediente.carne => 15,
  Ingrediente.queso => 9,
  Ingrediente.lechuga => 12,
  Ingrediente.jitomate => 11,
  Ingrediente.cebolla => 10,
  Ingrediente.jalapeno => 10,
  Ingrediente.aguacate => 11,
  _ => 8,
};

const _encima = 3.0;

/// SVG de una hamburguesa armada, con [capas] de arriba hacia abajo (como
/// `Pedido.capas`). Mide 100 de ancho y [alto] de alto: cada ingrediente
/// tiene su forma (la lechuga ondulada, el jitomate en rodajas, el queso
/// escurriendo) para que se distinga qué lleva aunque se vea chiquita.
({String svg, double alto}) svgHamburguesa(
  List<Ingrediente> capas,
) => _cache.putIfAbsent(capas.map((c) => c.index).join(','), () {
  final ys = <double>[];
  var y = 3.0;
  for (final c in capas) {
    ys.add(y);
    y += _alto(c) - _encima;
  }
  final alto = y + _encima + 4;
  final b = StringBuffer(
    '<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 100 ${alto.toStringAsFixed(1)}">',
  );
  // De abajo hacia arriba: cada capa tapa la orilla de la de abajo.
  for (var k = capas.length - 1; k >= 0; k--) {
    b.write(_capa(capas[k], ys[k]));
  }
  b.write('</svg>');
  return (svg: b.toString(), alto: alto);
});

String _n(double v) => v.toStringAsFixed(1);

String _capa(Ingrediente i, double y) => switch (i) {
  Ingrediente.panArriba =>
    '<path d="M4 ${_n(y + 27)}c0-16 20-27 46-27s46 11 46 27c0 2-2 3-4 3H8c-2 0-4-1-4-3z" fill="#F0A443" stroke="$_t" stroke-width="3" stroke-linejoin="round"/>'
        '<path d="M6 ${_n(y + 26)}c10 3 26 3 44 3s34 0 44-3" stroke="#D9842A" stroke-width="3" fill="none"/>'
        '<path d="M16 ${_n(y + 17)}c6-8 16-12 26-12" stroke="#FFD99A" stroke-width="4" fill="none" stroke-linecap="round"/>'
        '<g fill="#FFF3D6"><ellipse cx="30" cy="${_n(y + 13)}" rx="3" ry="1.7"/><ellipse cx="50" cy="${_n(y + 8)}" rx="3" ry="1.7"/><ellipse cx="68" cy="${_n(y + 12)}" rx="3" ry="1.7"/><ellipse cx="40" cy="${_n(y + 19)}" rx="3" ry="1.7"/><ellipse cx="60" cy="${_n(y + 19)}" rx="3" ry="1.7"/><ellipse cx="22" cy="${_n(y + 21)}" rx="2.6" ry="1.5"/><ellipse cx="78" cy="${_n(y + 20)}" rx="2.6" ry="1.5"/></g>',
  Ingrediente.panAbajo =>
    '<path d="M5 ${_n(y)}h90v6c0 6-6 10-12 10H17c-6 0-12-4-12-10z" fill="#E79A3C" stroke="$_t" stroke-width="3" stroke-linejoin="round"/>'
        '<path d="M7 ${_n(y + 3)}h86" stroke="#FFDDA6" stroke-width="3"/>',
  Ingrediente.carne =>
    '<rect x="3" y="${_n(y)}" width="94" height="15" rx="7.5" fill="#7A3B1E" stroke="$_t" stroke-width="3"/>'
        '<path d="M10 ${_n(y + 4)}h80" stroke="#A65A30" stroke-width="2.5" stroke-linecap="round"/>'
        '<g fill="#5A2A14"><circle cx="18" cy="${_n(y + 9)}" r="1.6"/><circle cx="34" cy="${_n(y + 10)}" r="1.4"/><circle cx="52" cy="${_n(y + 8.5)}" r="1.7"/><circle cx="68" cy="${_n(y + 10)}" r="1.4"/><circle cx="83" cy="${_n(y + 9)}" r="1.6"/></g>',
  Ingrediente.queso =>
    '<path d="M4 ${_n(y)}h92v6l-7 8-5-8H63l-6 10-6-10H30l-5 7-5-7H4z" fill="#FFC229" stroke="$_t" stroke-width="2.6" stroke-linejoin="round"/>'
        '<path d="M8 ${_n(y + 2.6)}h30" stroke="#FFF3B0" stroke-width="2.4" stroke-linecap="round"/>',
  Ingrediente.lechuga =>
    '<path d="M1 ${_n(y + 4)}q4-4 8 0t8 0 8 0 8 0 8 0 8 0 8 0 8 0 8 0 8 0 8 0 8 0 8 0v5q-4 4-8 0t-8 0-8 0-8 0-8 0-8 0-8 0-8 0-8 0-8 0-8 0-8 0-8 0z" fill="#4FA82A" stroke="$_t" stroke-width="2.6" stroke-linejoin="round"/>'
        '<path d="M6 ${_n(y + 6)}q4-2 8 0t8 0 8 0 8 0 8 0 8 0 8 0 8 0 8 0 8 0 8 0" stroke="#A5E07E" stroke-width="2" fill="none"/>',
  Ingrediente.jitomate => _rodajas(y, '#E8412C', '#F57A65', 3, 30, 11),
  Ingrediente.cebolla => [
    for (final x in const [20.0, 50.0, 80.0])
      '<ellipse cx="$x" cy="${_n(y + 5)}" rx="15" ry="5" fill="#F1DDF6" stroke="$_t" stroke-width="2.4"/>'
          '<ellipse cx="$x" cy="${_n(y + 5)}" rx="9" ry="2.6" fill="none" stroke="#B565C8" stroke-width="2"/>',
  ].join(),
  Ingrediente.jalapeno => [
    for (final x in const [15.0, 33.0, 51.0, 69.0, 87.0])
      '<circle cx="$x" cy="${_n(y + 5)}" r="7" fill="#3E9E35" stroke="$_t" stroke-width="2.2"/>'
          '<circle cx="$x" cy="${_n(y + 5)}" r="3.6" fill="#C8EFA0"/>'
          '<circle cx="$x" cy="${_n(y + 5)}" r="1.2" fill="#FFF3D6"/>',
  ].join(),
  // Gajos con la cáscara oscura abajo: no se confunden con la lechuga.
  Ingrediente.aguacate => [
    for (final x in const [6.0, 36.0, 66.0])
      '<path d="M$x ${_n(y + 1.5)}q14-3 28 0v6q-14 4-28 0z" fill="#E4EE9C" stroke="$_t" stroke-width="2.3" stroke-linejoin="round"/>'
          '<path d="M${x + 1.5} ${_n(y + 7.6)}q12.5 3.4 25 0" stroke="#2F5E22" stroke-width="3" fill="none" stroke-linecap="round"/>'
          '<path d="M${x + 4} ${_n(y + 4)}q10-1.6 20 0" stroke="#A9CC4E" stroke-width="2.4" fill="none" stroke-linecap="round"/>',
  ].join(),
  Ingrediente.catsup => _salsa(y, '#D7261E'),
  Ingrediente.mostaza => _salsa(y, '#F2B807'),
  Ingrediente.chipotle => _salsa(y, '#8E3A12'),
  _ => '',
};

/// Rodajas redondas (jitomate) vistas de lado.
String _rodajas(
  double y,
  String piel,
  String pulpa,
  int cuantas,
  double ancho,
  double alto,
) {
  final paso = 94 / cuantas;
  return [
    for (var k = 0; k < cuantas; k++)
      () {
        final x = 3 + paso * k + (paso - ancho) / 2;
        return '<rect x="${_n(x)}" y="${_n(y)}" width="${_n(ancho)}" height="${_n(alto)}" rx="${_n(alto / 2)}" fill="$piel" stroke="$_t" stroke-width="2.4"/>'
            '<rect x="${_n(x + 3)}" y="${_n(y + 2)}" width="${_n(ancho - 6)}" height="${_n(alto - 4)}" rx="${_n((alto - 4) / 2)}" fill="$pulpa"/>'
            '<g fill="#FFE7B0"><circle cx="${_n(x + ancho * .3)}" cy="${_n(y + alto / 2)}" r="1.1"/><circle cx="${_n(x + ancho * .5)}" cy="${_n(y + alto / 2)}" r="1.1"/><circle cx="${_n(x + ancho * .7)}" cy="${_n(y + alto / 2)}" r="1.1"/></g>';
      }(),
  ].join();
}

/// Un chorro de salsa que se sale por las orillas y escurre.
String _salsa(double y, String color) {
  final d = 'M2 ${_n(y + 3)}q6 4 12 0t12 0 12 0 12 0 12 0 12 0 12 0 12 0';
  final gotas = [
    for (final x in const [19.0, 47.0, 79.0]) 'M$x ${_n(y + 5)}v4',
  ].join();
  return '<path d="$d$gotas" stroke="$_t" stroke-width="9" fill="none" stroke-linecap="round"/>'
      '<path d="$d$gotas" stroke="$color" stroke-width="5.6" fill="none" stroke-linecap="round"/>';
}
