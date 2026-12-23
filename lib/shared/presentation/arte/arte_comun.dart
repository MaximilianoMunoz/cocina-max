/// Lo que comparten los dibujos SVG del juego: el color del contorno, las
/// mezclas de color de la cocción y formas que se repiten (fuego, vapor y
/// destellos).
library;

import 'dart:math' as math;

import 'cocina/degradados_cocina.dart';
import 'degradados.dart';
import 'degradados_menu.dart';

/// Contorno oscuro del arte (tinta mole). En la partida cada cosa lleva el
/// contorno en el tono oscuro de su propio color (2026-12-20).
const tinta = '#3B1F14';

/// Número corto para escribir coordenadas.
String n(double v) => v.toStringAsFixed(1);

/// Color entre [crudo] (punto 0), [listo] (1) y [quemado] (2).
String mezclaPunto(double punto, int crudo, int listo, int quemado) {
  final p = punto.clamp(0.0, 2.0);
  final (a, b, t) = p <= 1 ? (crudo, listo, p) : (listo, quemado, p - 1);
  int canal(int c, int d) => (c + (d - c) * t).round().clamp(0, 255);
  final r = canal(a >> 16 & 0xFF, b >> 16 & 0xFF);
  final g = canal(a >> 8 & 0xFF, b >> 8 & 0xFF);
  final bl = canal(a & 0xFF, b & 0xFF);
  return '#${((r << 16) | (g << 8) | bl).toRadixString(16).padLeft(6, '0')}';
}

/// Oscurece un color `#RRGGBB` en [f] (0 a 1).
String oscuro(String hex, double f) => _hacia(hex, 0, f);

/// Qué tan claro es un color `#RRGGBB` (0 a 255).
double luzDe(String hex) {
  final v = int.parse(hex.substring(1), radix: 16);
  return (v >> 16 & 0xFF) * .3 + (v >> 8 & 0xFF) * .59 + (v & 0xFF) * .11;
}

/// Aclara un color `#RRGGBB` en [f] (0 a 1).
String claro(String hex, double f) => _hacia(hex, 255, f);

String _hacia(String hex, int destino, double f) {
  final v = int.parse(hex.substring(1), radix: 16);
  int c(int x) => (x + (destino - x) * f).round().clamp(0, 255);
  final r = c(v >> 16 & 0xFF);
  final g = c(v >> 8 & 0xFF);
  final b = c(v & 0xFF);
  return '#${((r << 16) | (g << 8) | b).toRadixString(16).padLeft(6, '0')}';
}

/// Una lengua de fuego: naranja por fuera, amarilla por dentro y azul en la
/// base.
String llama(double x, double base, double alto, double ancho) {
  final w = ancho / 2;
  String forma(double h, double a) =>
      'M${n(x - a)} ${n(base)}'
      'C${n(x - a)} ${n(base - h * .5)} ${n(x - a * .15)} ${n(base - h * .62)} ${n(x)} ${n(base - h)}'
      'C${n(x + a * .35)} ${n(base - h * .6)} ${n(x + a)} ${n(base - h * .5)} ${n(x + a)} ${n(base)}Z';
  return '<path d="${forma(alto, w)}" fill="url(#flama)" stroke="#C23A0C" stroke-width="1.2" stroke-linejoin="round"/>'
      '<path d="${forma(alto * .62, w * .55)}" fill="#FFF0A8"/>'
      '<ellipse cx="${n(x)}" cy="${n(base - 1)}" rx="${n(w * .55)}" ry="2" fill="#3FA9F5"/>';
}

/// Una fila de llamas entre [x0] y [x1] que se mueven con [fase] (0 a 1).
String filaDeLlamas(
  double x0,
  double x1,
  double base,
  double alto,
  double fase, {
  int cuantas = 6,
}) {
  final b = StringBuffer();
  final paso = (x1 - x0) / (cuantas - 1);
  for (var i = 0; i < cuantas; i++) {
    final vaiven = ((fase * 2 + i * .37) % 1);
    final h = alto * (.78 + .32 * (vaiven < .5 ? vaiven * 2 : 2 - vaiven * 2));
    b.write(llama(x0 + paso * i, base, h, paso * .95));
  }
  return b.toString();
}

/// Dos hilos de vapor que suben desde ([x], [y]); [fase] (0 a 1) los mueve.
String vapor(double x, double y, double fase, {double tam = 1}) {
  final b = StringBuffer();
  for (var k = 0; k < 2; k++) {
    final f = (fase + k * .5) % 1;
    final yy = y - f * 20 * tam;
    final op = (1 - f) * .75;
    final xx = x + (k == 0 ? -6 : 6) * tam;
    b.write(
      '<path d="M${n(xx)} ${n(yy)}c${n(-5 * tam)} ${n(-5 * tam)} ${n(5 * tam)} ${n(-9 * tam)} 0 ${n(-15 * tam)}" '
      'fill="none" stroke="#FFFFFF" stroke-width="${n(3.2 * tam)}" stroke-linecap="round" opacity="${op.toStringAsFixed(2)}"/>',
    );
  }
  return b.toString();
}

/// Destello de cuatro picos (brillo de metal nuevo).
String destello(double x, double y, double r) =>
    '<path d="M${n(x)} ${n(y - r)}Q${n(x)} ${n(y)} ${n(x + r)} ${n(y)}Q${n(x)} ${n(y)} ${n(x)} ${n(y + r)}'
    'Q${n(x)} ${n(y)} ${n(x - r)} ${n(y)}Q${n(x)} ${n(y)} ${n(x)} ${n(y - r)}Z" fill="#FFFFFF"/>';

/// Coloca un dibujo de 64×64 (los ingredientes) con su centro en ([x],
/// [y]) y escala [e].
String colocar(String cuerpo64, double x, double y, double e) =>
    '<g transform="translate(${n(x - 32 * e)} ${n(y - 36 * e)}) scale(${e.toStringAsFixed(3)})">$cuerpo64</g>';

/// Documento SVG completo. Los degradados con nombre que use el dibujo
/// (`url(#…)`, ver `degradados.dart`) se agregan solos.
String documento(String viewBox, String cuerpo) {
  final usados = {for (final m in _conUrl.allMatches(cuerpo)) m[1]!};
  final defs = [
    for (final id in usados)
      ?(degradados[id] ?? degradadosCocina[id] ?? degradadosMenu[id]),
  ].join();
  return '<svg xmlns="http://www.w3.org/2000/svg" viewBox="$viewBox">'
      '${defs.isEmpty ? '' : '<defs>$defs</defs>'}$cuerpo</svg>';
}

final _conUrl = RegExp(r'url\(#(\w+)\)');

/// Pone [dibujo] en ([x], [y]) con escala [s] y giro en grados.
String mover(double x, double y, double s, String dibujo, [double giro = 0]) =>
    '<g transform="translate(${n(x)} ${n(y)})'
    '${giro == 0 ? '' : ' rotate(${n(giro)})'}'
    '${s == 1 ? '' : ' scale(${s.toStringAsFixed(3)})'}">$dibujo</g>';

/// Mete un dibujo ya hecho (con su `<svg>`) dentro de otro, en el cuadro
/// ([x], [y]) de [ancho] × [alto].
String incrustar(String svg, double x, double y, double ancho, double alto) {
  final caja = _viewBox.firstMatch(svg)![1]!.split(' ').map(double.parse);
  final [x0, y0, w, h] = caja.toList();
  final cuerpo = svg.substring(svg.indexOf('>') + 1, svg.lastIndexOf('</svg>'));
  return '<g transform="translate(${n(x)} ${n(y)}) '
      'scale(${(ancho / w).toStringAsFixed(4)} ${(alto / h).toStringAsFixed(4)}) '
      'translate(${n(-x0)} ${n(-y0)})">$cuerpo</g>';
}

final _viewBox = RegExp('viewBox="([^"]+)"');

/// Toldo de rayas de ([x0], [y0]) a ([x1], [y1]) con sus ondas abajo: los
/// colores [a] y [b] se alternan, con luz arriba y el contorno en el tono
/// oscuro del color más fuerte.
String toldoDeRayas(
  double x0,
  double x1,
  double y0,
  double y1,
  int franjas,
  String a,
  String b, {
  double onda = 9,
}) {
  final paso = (x1 - x0) / franjas;
  final linea = oscuro(luzDe(a) < luzDe(b) ? a : b, .55);
  final s = StringBuffer();
  final orilla = StringBuffer('M${n(x0)} ${n(y0)}H${n(x1)}V${n(y1)}');
  for (var i = 0; i < franjas; i++) {
    s.write(
      '<path d="M${n(x0 + paso * i)} ${n(y0)}h${n(paso)}V${n(y1)}q${n(-paso / 2)} ${n(onda)} ${n(-paso)} 0Z" fill="${i.isEven ? a : b}"/>',
    );
    orilla.write('q${n(-paso / 2)} ${n(onda)} ${n(-paso)} 0');
  }
  s.write(
    '<path d="${orilla}Z" fill="url(#volumen)" stroke="$linea" stroke-width="2.2" stroke-linejoin="round"/>'
    '${trazo('M${n(x0)} ${n(y0)}H${n(x1)}', linea, 3.4)}',
  );
  return s.toString();
}

/// Tira de talavera de ([x], [y]), de [ancho] × [alto]: rombos azules con
/// puntos rosas y amarillos. Va dibujada figura por figura porque un
/// `<pattern>` sale pixelado.
String cenefa(double x, double y, double ancho, double alto) {
  final cy = y + alto / 2;
  final r = alto * .4;
  final cuantos = (ancho / (alto * 1.65)).round();
  final paso = ancho / cuantos;
  final rombos = StringBuffer();
  final rosas = StringBuffer();
  final oros = StringBuffer();
  String punto(double cx, double radio) =>
      'M${n(cx - radio)} ${n(cy)}a${n(radio)} ${n(radio)} 0 1 0 ${n(radio * 2)} 0a${n(radio)} ${n(radio)} 0 1 0 ${n(-radio * 2)} 0z';
  for (var i = 0; i < cuantos; i++) {
    final cx = x + paso * (i + .5);
    rombos.write(
      'M${n(cx)} ${n(cy - r)}l${n(r)} ${n(r)}l${n(-r)} ${n(r)}l${n(-r)} ${n(-r)}z',
    );
    oros.write(punto(cx, alto * .14));
    if (i > 0) rosas.write(punto(x + paso * i, alto * .18));
  }
  return '<rect x="${n(x)}" y="${n(y)}" width="${n(ancho)}" height="${n(alto)}" fill="#FFF6E2"/>'
      '<path d="$rombos" fill="#2D8FB5"/><path d="$oros" fill="#FFC229"/><path d="$rosas" fill="#E4157A"/>';
}

/// Un trazo sin relleno, con las puntas redondas.
String trazo(String d, String color, double grosor, [String extra = '']) =>
    '<path d="$d" fill="none" stroke="$color" stroke-width="$grosor" '
    'stroke-linecap="round" stroke-linejoin="round"$extra/>';

/// Sombra suave en el piso (sin desenfoque: un degradado que se apaga).
String sombraSuave(double x, double y, double rx, double ry, [double o = 1]) =>
    '<ellipse cx="${n(x)}" cy="${n(y)}" rx="${n(rx)}" ry="${n(ry)}" fill="url(#sombra)" opacity="$o"/>';

/// Rayos que salen del centro (celebraciones).
String rayos(double r1, double r2, int cuantos, String color, [double o = 1]) {
  final d = StringBuffer();
  for (var i = 0; i < cuantos * 2; i++) {
    final a = i * math.pi / cuantos;
    final r = i.isOdd ? r1 : r2;
    d.write(
      '${i == 0 ? 'M' : 'L'}${n(r * math.cos(a))} ${n(r * math.sin(a) * .72)}',
    );
  }
  return '<path d="${d}z" fill="$color" opacity="$o"/>';
}
