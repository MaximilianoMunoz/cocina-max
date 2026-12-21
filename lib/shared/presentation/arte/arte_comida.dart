import 'dart:math' as math;

import 'arte_comun.dart';
import 'degradados.dart';

/// La comida en vista 3/4 (con volumen, brillo y el contorno en el tono
/// oscuro de su propio color), centrada en (0, 0). Es el arte del tablero
/// "La partida nueva" del canvas.

const _lineaPan = '#6B2C0E';

/// Pasos con los que se dibuja la cocción (para no generar un SVG por
/// frame): lo comparten todos los que se doran.
const pasosDeCoccion = 12;

int pasoDeCoccion(double punto) =>
    (punto.clamp(0.0, 2.0) * pasosDeCoccion).round();

/// Cilindro bajito en 3/4: costado y tapa.
String _disco(
  double rx,
  double ry,
  double alto,
  String lado,
  String tapa,
  String linea, [
  double w = 1.8,
]) =>
    '<path d="M${n(-rx)} 0v${n(alto)}C${n(-rx)} ${n(alto + ry * .72)} ${n(-rx * .55)} ${n(alto + ry)} 0 ${n(alto + ry)}'
    'S${n(rx)} ${n(alto + ry * .72)} ${n(rx)} ${n(alto)}V0z" fill="$lado" stroke="$linea" stroke-width="$w" stroke-linejoin="round"/>'
    '<ellipse rx="${n(rx)}" ry="${n(ry)}" fill="$tapa" stroke="$linea" stroke-width="${n(w * .7)}"/>';

/// Torta de carne de radio [rx]: rosita con su marmoleado cuando está
/// cruda, dorada con marcas de la parrilla y negra al quemarse. [punto] va
/// de 0 a 2.
String cuerpoCarne(double punto, {double rx = 33}) {
  final p = pasoDeCoccion(punto);
  final k = p / pasosDeCoccion;
  String c(int crudo, int listo, int quemado) =>
      mezclaPunto(k, crudo, listo, quemado);
  final ry = rx * .33;
  final crudo = (1 - k * 1.6).clamp(0.0, 1.0);
  final marcas = k > 1.85 ? 0.0 : ((k - .3) / .6).clamp(0.0, 1.0) * .6;
  final brillo = k <= 1 ? .7 : (.7 - (k - 1) * .45);
  final b = StringBuffer(
    '<defs>'
    '${redondo('carneT$p', [(0, c(0xFFB7AE, 0xB9683A, 0x5A4238), 1), (.58, c(0xF0908C, 0x8F4825, 0x36261F), 1), (1, c(0xD96F72, 0x6C3118, 0x241814), 1)], cx: .4, cy: .3, r: .8)}'
    '${lineal('carneL$p', [(0, c(0xD66A6A, 0x7E3A1B, 0x33211B), 1), (1, c(0xA84450, 0x4A1D0D, 0x17100D), 1)])}'
    '</defs>'
    '${_disco(rx, ry, 8, 'url(#carneL$p)', 'url(#carneT$p)', c(0x8E2F3C, 0x3A150A, 0x0E0806))}'
    '<g transform="scale(${(rx / 33).toStringAsFixed(3)})">',
  );
  if (crudo > 0) {
    b.write(
      '<g fill="#FFE3DC" opacity="${n2(crudo * .75)}"><ellipse cx="-12" cy="-2" rx="4" ry="1.3"/>'
      '<ellipse cx="6" cy="3" rx="5" ry="1.4"/><ellipse cx="15" cy="-3" rx="3.4" ry="1.1"/></g>',
    );
  }
  if (marcas > 0) {
    b.write(
      trazo(
        'M-20 3L-6 -6M-7 6.5L9 -6.5M8 6L20 -3.5',
        '#3D170B',
        2.6,
        ' opacity="${n2(marcas)}"',
      ),
    );
  }
  b.write(
    '</g>${trazo('M${n(-rx * .72)} ${n(-ry * .35)}C${n(-rx * .5)} ${n(-ry * .8)} ${n(-rx * .1)} ${n(-ry * .9)} ${n(rx * .2)} ${n(-ry * .82)}', '#FFFFFF', 2, ' opacity="${n2(brillo)}"')}',
  );
  return b.toString();
}

/// Opacidades con dos decimales.
String n2(double v) => v.toStringAsFixed(2);

String cuerpoPanAbajo() =>
    '${_disco(32, 10, 7, 'url(#panLado)', 'url(#miga)', _lineaPan)}'
    '${trazo('M-29 8C-24 14 -10 16 4 15.5', '#FFD08A', 2, ' opacity=".7"')}';

String cuerpoPanArriba() {
  final b = StringBuffer(
    '<path d="M-35 0C-36 -20 -21 -31 0 -31S36 -20 35 0C35 6 20 10 0 10S-35 6 -35 0z" fill="url(#pan)" stroke="$_lineaPan" stroke-width="1.9" stroke-linejoin="round"/>'
    '<path d="M-33.5 1C-30 6 -17 8.5 0 8.5S30 6 33.5 1C32 -3 28 -1 0 1.5S-32 -3 -33.5 1z" fill="#A8500F" opacity=".28"/>'
    '${trazo('M-25 -12C-20 -21 -10 -25.5 0 -26', '#FFFFFF', 4.6, ' opacity=".6"')}',
  );
  for (final (x, y, giro) in const [
    (-17.0, -12.0, -25.0),
    (-6.0, -20.0, -10.0),
    (7.0, -21.0, 8.0),
    (18.0, -13.0, 24.0),
    (-9.0, -9.0, -8.0),
    (5.0, -11.0, 6.0),
    (14.0, -5.0, 18.0),
    (-22.0, -4.0, -30.0),
    (-2.0, -3.0, 1.0),
  ]) {
    b.write(
      mover(
        x,
        y,
        1,
        '<ellipse cx=".5" cy=".9" rx="2.9" ry="1.7" fill="#A8500F" opacity=".45"/>'
        '<ellipse rx="2.8" ry="1.6" fill="#FFF6DC"/>',
        giro,
      ),
    );
  }
  return b.toString();
}

/// Orilla ondulada (la lechuga vista en 3/4).
String _holan(double rx, double ry, int ondas, double a, [double dy = 0]) {
  final d = StringBuffer();
  for (var k = 0; k <= 72; k++) {
    final t = k / 72 * math.pi * 2;
    final m = 1 + a * math.sin(ondas * t);
    final my = 1 + a * 2.4 * math.sin(ondas * t + .8);
    d.write(
      '${k == 0 ? 'M' : 'L'}${n(rx * m * math.cos(t))} ${n(dy + ry * my * math.sin(t))}',
    );
  }
  return '${d}z';
}

final _capaLechuga =
    '<path d="${_holan(38, 12, 13, .045, 4.5)}" fill="#3F9023" stroke="#24590F" stroke-width="1.6" stroke-linejoin="round"/>'
    '<path d="${_holan(37.5, 11.5, 13, .045)}" fill="url(#lechuga)" stroke="#3B8420" stroke-width="1"/>'
    '${trazo('M-30 4C-20 9 -8 10 0 9.5S24 8 31 3', '#E3FFB4', 1.6, ' opacity=".8"')}';

String _rodajaJitomate(double x, double y) => mover(
  x,
  y,
  1,
  '<ellipse cy="3.2" rx="19" ry="7.5" fill="#A81C14" stroke="#7A100B" stroke-width="1.4"/>'
  '<ellipse rx="19" ry="7.2" fill="url(#jitomate)" stroke="#9E1A12" stroke-width="1"/>'
  '<ellipse rx="14.5" ry="5" fill="#FF9A7C" opacity=".8"/>'
  '<g fill="#D8301F" opacity=".75"><ellipse cx="-6" rx="4.5" ry="2.4"/><ellipse cx="5" cy="-1.2" rx="4.5" ry="2.2"/><ellipse cx="1" cy="2.4" rx="4" ry="1.5"/></g>'
  '${trazo('M-13 -3.5C-8 -6 -2 -6.3 3 -6', '#FFFFFF', 1.5, ' opacity=".7"')}',
);

String _aroCebolla(double x, double y) => mover(
  x,
  y,
  1,
  '<ellipse cy="2" rx="15" ry="6" fill="none" stroke="#7E3F93" stroke-width="4.6"/>'
  '<ellipse rx="15" ry="6" fill="none" stroke="#6B3380" stroke-width="5.4"/>'
  '<ellipse rx="15" ry="6" fill="none" stroke="#E6C6EF" stroke-width="3.4"/>'
  '<ellipse rx="8.5" ry="3" fill="none" stroke="#9A55AE" stroke-width="3.4"/>'
  '<ellipse rx="8.5" ry="3" fill="none" stroke="#FBF0FD" stroke-width="2"/>',
);

String _rodajaJalapeno(double x, double y) => mover(
  x,
  y,
  1,
  '<ellipse cy="2.4" rx="9.5" ry="5" fill="#1F5E1A" stroke="#174A12" stroke-width="1.3"/>'
  '<ellipse rx="9.5" ry="4.8" fill="url(#jalapeno)" stroke="#1F5E1A" stroke-width="1.2"/>'
  '<ellipse rx="6" ry="2.8" fill="#E2F5BC"/><g fill="#FFFDF0" stroke="#9BC46A" stroke-width=".6"><ellipse cx="-2.4" rx="1.4" ry=".9"/><ellipse cx="2" cy="-.8" rx="1.4" ry=".9"/><ellipse cx=".6" cy="1.2" rx="1.4" ry=".9"/></g>',
);

String _gajoAguacate(double x, double y) => mover(
  x,
  y,
  1,
  '<path d="M-10 4C-12 -5 -2 -9 8 -6C14 -3 13 5 5 8C-1 10 -8 9 -10 4z" fill="url(#aguacate)" stroke="#3E6B1C" stroke-width="1.7" stroke-linejoin="round"/>'
  '${trazo('M-9 5.5C-5 9.5 3 9.5 9 5', '#2F5516', 2.4)}'
  '${trazo('M-5 -2C-2 -5 3 -5.5 7 -4', '#FFFFFF', 1.5, ' opacity=".7"')}',
);

const _capaQueso =
    '<path d="M-38 0Q-19 -8 2 -11Q22 -8 39 0L36 8Q32 13 29 6L10 11Q5 22 -1 12L-26 6Q-31 13 -36 7z" fill="url(#queso)" stroke="#B56E00" stroke-width="1.7" stroke-linejoin="round"/>'
    '<path d="M-33 1Q-18 6 0 9" stroke="#FFF3B8" stroke-width="2" fill="none" stroke-linecap="round" opacity=".9"/>';

/// Salsa: zigzag arriba y chorritos que escurren por enfrente (así se ve
/// aunque lleve el pan puesto).
String _capaSalsa(String id, String linea, String luz) {
  const zigzag = 'M-26 0q5 -6 9 0t9 0 9 0 9 0 9 0 7 -1';
  const orilla = 'M-32 3Q-16 12 0 12.5T32 3M-19 9V15M3 12V19M20 9.5V14';
  return '${trazo(orilla, linea, 5.4)}${trazo(orilla, 'url(#$id)', 3.6)}'
      '${trazo(zigzag, linea, 6.6)}${trazo(zigzag, 'url(#$id)', 4.6)}'
      '${trazo('M-25 -1.6q5 -5 8 0', luz, 1.3)}';
}

/// Cada capa de la hamburguesa: cuánto sube lo que va encima y su dibujo.
({double sube, String dibujo})? capaHamburguesa(String cual) => switch (cual) {
  'carne' => (sube: 10, dibujo: cuerpoCarne(1)),
  'queso' => (sube: 3, dibujo: _capaQueso),
  'lechuga' => (sube: 6, dibujo: _capaLechuga),
  'jitomate' => (
    sube: 6,
    dibujo:
        _rodajaJitomate(-13, -1) +
        _rodajaJitomate(14, -1) +
        _rodajaJitomate(0, 3),
  ),
  'cebolla' => (
    sube: 5,
    dibujo: _aroCebolla(-15, -1) + _aroCebolla(15, -1) + _aroCebolla(0, 3.5),
  ),
  'jalapeno' => (
    sube: 5,
    dibujo: [
      for (final (x, y) in const [
        (-20.0, .5),
        (18.0, -1.0),
        (-3.0, -3.5),
        (6.0, 4.5),
        (-12.0, 5.0),
        (24.0, 4.0),
      ])
        _rodajaJalapeno(x, y),
    ].join(),
  ),
  'aguacate' => (
    sube: 6,
    dibujo:
        _gajoAguacate(-21, .5) +
        _gajoAguacate(-8, 1.5) +
        _gajoAguacate(5, .5) +
        _gajoAguacate(18, 1.5),
  ),
  'mostaza' => (sube: 2.5, dibujo: _capaSalsa('mostaza', '#9A6200', '#FFF9D2')),
  'catsup' => (sube: 2.5, dibujo: _capaSalsa('catsup', '#6E0F08', '#FFC2B4')),
  'chipotle' => (
    sube: 2.5,
    dibujo: _capaSalsa('chipotle', '#4A1806', '#F0B088'),
  ),
  'mayonesa' => (
    sube: 2.5,
    dibujo: _capaSalsa('mayonesa', '#9C8650', '#FFFFFF'),
  ),
  _ => null,
};

/// Papas fritas sueltas ([punto] de 0 a 2), como se ven en la canastilla.
String cuerpoPapasSueltas(double punto) {
  final p = pasoDeCoccion(punto);
  final k = p / pasosDeCoccion;
  String c(int a, int b, int q) => mezclaPunto(k, a, b, q);
  final linea = c(0xC9A25C, 0xA86408, 0x1E120A);
  final b = StringBuffer(
    '<defs>${lineal('papa$p', [(0, c(0xFFF8DC, 0xFFE58A, 0x5E4030), 1), (.6, c(0xF9EBC0, 0xFFC83A, 0x42291A), 1), (1, c(0xE8D49A, 0xEFA31C, 0x2A190F), 1)], x2: 1, y2: 0)}</defs>',
  );
  for (final (x, y, giro) in const [
    (-17.0, -9.0, -16.0),
    (-9.0, -15.0, -7.0),
    (0.0, -18.0, 2.0),
    (9.0, -14.0, 9.0),
    (17.0, -8.0, 18.0),
    (-13.0, -3.0, -26.0),
    (-4.0, -7.0, -4.0),
    (6.0, -6.0, 12.0),
    (13.0, -1.0, 24.0),
  ]) {
    b.write(
      mover(
        x,
        y,
        1,
        '<rect x="-3.2" y="-13" width="6.4" height="26" rx="1.8" fill="url(#papa$p)" stroke="$linea" stroke-width="1.3"/>'
        '<path d="M-1.3 -10v18" stroke="#FFF6CF" stroke-width="1.3" stroke-linecap="round" opacity="${k <= 1 ? '.8' : '.25'}"/>',
        giro,
      ),
    );
  }
  return b.toString();
}

/// Papas en su cono, listas para entregar.
String cuerpoPapasEnCono(double punto) =>
    '${mover(0, -6, 1, cuerpoPapasSueltas(punto))}'
    '<path d="M-20 -3Q0 7 20 -3L16 24Q0 28 -16 24z" fill="url(#cono)" stroke="#8C1A0E" stroke-width="1.8" stroke-linejoin="round"/>'
    '<path d="M-9 2.5L-7 25.5M9 2.5L7 25.5" stroke="#FFF3D6" stroke-width="4" opacity=".9"/>'
    '${trazo('M-17 1L-14 21', '#FFFFFF', 2, ' opacity=".45"')}';

/// Un aro de cebolla empanizado, en 3/4.
String _aroFrito(double x, double y, double punto, double giro) {
  final k = pasoDeCoccion(punto) / pasosDeCoccion;
  final color = mezclaPunto(k, 0xF7E6B8, 0xF7B52C, 0x4A3020);
  final linea = mezclaPunto(k, 0xBE9A56, 0x9A5A0E, 0x1A0F08);
  return mover(
    x,
    y,
    1,
    '<ellipse cy="2.4" rx="14" ry="9" fill="none" stroke="$linea" stroke-width="10.4"/>'
    '<ellipse rx="14" ry="9" fill="none" stroke="$linea" stroke-width="10.4"/>'
    '<ellipse cy=".8" rx="14" ry="9" fill="none" stroke="${oscuro(color, .16)}" stroke-width="7.4"/>'
    '<ellipse cy="-.6" rx="14" ry="9" fill="none" stroke="$color" stroke-width="6"/>'
    '<ellipse rx="14" ry="9" fill="none" stroke="${oscuro(color, .28)}" stroke-width="1.6" stroke-dasharray="1.4 4.6" stroke-linecap="round"/>'
    '${trazo('M-12 -5.5C-8 -9 -2 -10.6 4 -10', '#FFFFFF', 1.8, ' opacity="${k <= 1 ? '.75' : '.2'}"')}',
    giro,
  );
}

/// Aros de cebolla (tres, encimados). [punto] de 0 a 2.
String cuerpoAros(double punto) =>
    _aroFrito(-12, 5, punto, -10) +
    _aroFrito(13, 4, punto, 12) +
    _aroFrito(1, -9, punto, 0);

/// Vaso con popote y tapa: [lleno] va de 0 a 1.
String cuerpoVaso(String liquido, String tapa, double lleno) {
  final y = 26 - 40 * lleno;
  final w = 13.5 + (26 - y) / 40 * 4.5;
  return '<path d="M-18 -14H18L13.5 26Q0 29 -13.5 26z" fill="#EAF7FA" opacity=".62"/>'
      '${lleno <= 0 ? '' : '<path d="M${n(-w + .6)} ${n(y)}Q0 ${n(y + 3)} ${n(w - .6)} ${n(y)}L13 25.5Q0 28 -13 25.5z" fill="url(#$liquido)"/>'}'
      '${lleno < .8 ? '' : '<g fill="#FFFFFF" opacity=".5"><rect x="-10" y="-7" width="8" height="7.5" rx="1.8" transform="rotate(-12 -6 -3)"/><rect x="2" y="-4" width="8" height="7.5" rx="1.8" transform="rotate(14 6 0)"/></g>'}'
      '<path d="M-18 -14H18L13.5 26Q0 29 -13.5 26z" fill="none" stroke="#4A2130" stroke-width="1.7" stroke-linejoin="round"/>'
      '${trazo('M-13 -9L-10 20', '#FFFFFF', 3, ' opacity=".75"')}'
      '${trazo('M4 -17L11 -33', '#7A3A00', 5.4)}${trazo('M4 -17L11 -33', '#FFC229', 3.2)}'
      '<rect x="-20.5" y="-19" width="41" height="6.5" rx="3" fill="$tapa" stroke="#4A1420" stroke-width="1.6"/>'
      '${trazo('M-16 -16.8h15', '#FFFFFF', 1.6, ' opacity=".7"')}';
}

/// Botella de salsa para apretar.
String cuerpoBotella(String salsa, String punto, String tapa, String linea) =>
    '<path d="M-6 -24L-3 -36H3L6 -24z" fill="$tapa" stroke="${oscuro(tapa, .5)}" stroke-width="1.7" stroke-linejoin="round"/>'
    '<rect x="-15" y="-25" width="30" height="52" rx="8" fill="url(#$salsa)" stroke="$linea" stroke-width="1.9"/>'
    '<rect x="-15" y="-6" width="30" height="16" fill="#FFF6DC" stroke="$linea" stroke-width="1.4"/><circle cy="2" r="4.5" fill="$punto"/>'
    '${trazo('M-9.5 -19V20', '#FFFFFF', 3, ' opacity=".6"')}';

String cuerpoHojaLechuga() =>
    '<path d="M-28 8C-32 -2 -24 -8 -20 -8C-18 -17 -8 -18 -4 -15C2 -21 14 -18 15 -11C24 -12 30 -4 27 3C30 10 20 15 14 12C8 17 -4 16 -8 12C-16 16 -26 14 -28 8z" fill="url(#lechuga)" stroke="#2C6A14" stroke-width="1.9" stroke-linejoin="round"/>'
    '${trazo('M-20 5C-10 0 8 -2 21 0M-6 1L-9 -8M3 -1L6 -10M1 0L4 8M-9 3L-10 9', '#EDFFC9', 1.9, ' opacity=".85"')}'
    '${trazo('M-22 -4C-19 -10 -12 -13 -7 -12', '#FFFFFF', 2.4, ' opacity=".6"')}';

String cuerpoMitadAguacate() =>
    '<path d="M0 -24C9 -24 11 -12 15 -3C20 9 13 22 0 22S-20 9 -15 -3C-11 -12 -9 -24 0 -24z" fill="#35631B" stroke="#1E3D0D" stroke-width="1.9"/>'
    '<path d="M0 -20C6.5 -20 8.5 -10 11.5 -2C15.5 8 10 18 0 18S-15.5 8 -11.5 -2C-8.5 -10 -6.5 -20 0 -20z" fill="url(#aguacate)"/>'
    '<circle cy="6" r="7.8" fill="#8A4A1E" stroke="#54280C" stroke-width="1.5"/><circle cx="-2.5" cy="3.5" r="2.4" fill="#E3A873" opacity=".9"/>'
    '${trazo('M-7.5 -8C-6 -13 -4 -16 -1 -17', '#FFFFFF', 2.2, ' opacity=".7"')}';

String cuerpoRodajaJitomate() =>
    '<circle cy="1" r="18" fill="#A81C14"/><circle r="17.5" fill="url(#jitomate)" stroke="#9E1A12" stroke-width="1.5"/><circle r="13" fill="#FF9A7C" opacity=".75"/>'
    '<g fill="#D8301F" opacity=".8"><ellipse cx="-5.5" cy="-4" rx="3.6" ry="4.6" transform="rotate(-40 -5.5 -4)"/><ellipse cx="5.5" cy="-4" rx="3.6" ry="4.6" transform="rotate(40 5.5 -4)"/><ellipse cy="6" rx="4.6" ry="3.6"/></g>'
    '<g fill="#FFE7A8"><ellipse cx="-5.5" cy="-4" rx="1" ry="1.6" transform="rotate(-40 -5.5 -4)"/><ellipse cx="5.5" cy="-4" rx="1" ry="1.6" transform="rotate(40 5.5 -4)"/><ellipse cy="6" rx="1.6" ry="1"/></g>'
    '${trazo('M-11 -9C-7 -13.5 -2 -15 3 -14.5', '#FFFFFF', 2.2, ' opacity=".75"')}';

String cuerpoRebanadaQueso() =>
    '<path d="M-17 4L8 -13C14 -11 17 -5 17 3V14H-17z" fill="#FFB21C" stroke="#B56E00" stroke-width="1.5" stroke-linejoin="round"/>'
    '<path d="M-17 4L8 -13C14 -11 17 -5 17 3z" fill="#FFE070" stroke="#B56E00" stroke-width="1.3" stroke-linejoin="round"/>'
    '<g fill="#E39400"><circle cx="-8" cy="9" r="2.6"/><circle cx="4" cy="10" r="1.9"/><circle cx="12" cy="8" r="2.3"/></g>'
    '${trazo('M-9 .5L6 -9.5', '#FFF8D0', 1.8, ' opacity=".9"')}';

String cuerpoAnillosCebolla() =>
    '<ellipse cx="-6" cy="5" rx="16" ry="13" fill="none" stroke="#6B3380" stroke-width="7.6"/>'
    '<ellipse cx="-6" cy="5" rx="16" ry="13" fill="none" stroke="#B774CC" stroke-width="5"/>'
    '<ellipse cx="-6" cy="4.5" rx="14.6" ry="11.6" fill="none" stroke="#F8E6FC" stroke-width="1.8"/>'
    '<ellipse cx="-6" cy="5" rx="8.5" ry="6.6" fill="none" stroke="#7E3F93" stroke-width="5.4"/>'
    '<ellipse cx="-6" cy="5" rx="8.5" ry="6.6" fill="none" stroke="#F3DDF8" stroke-width="3.4"/>'
    '<ellipse cx="11" cy="-7" rx="12.5" ry="10" fill="none" stroke="#6B3380" stroke-width="7.2"/>'
    '<ellipse cx="11" cy="-7" rx="12.5" ry="10" fill="none" stroke="#C78AD8" stroke-width="4.6"/>'
    '<ellipse cx="11" cy="-7.4" rx="11.2" ry="8.8" fill="none" stroke="#FBEFFD" stroke-width="1.6"/>';

String cuerpoJalapeno() =>
    '<path d="M-20 19C-24 7 -16 -8 2 -12C10 -14 17 -11 16 -5C15 -1 11 0 6 1C-4 4 -8 11 -10 19C-11 23 -17 24 -20 19z" fill="url(#jalapeno)" stroke="#1B5216" stroke-width="1.9" stroke-linejoin="round"/>'
    '${trazo('M-15 11C-13 3 -7 -4 3 -7', '#E2F7B8', 2.8, ' opacity=".85"')}'
    '<path d="M8 -12C9 -16 14 -17 18 -15L17 -9C15 -12 11 -13 8 -12z" fill="#3B8A2C" stroke="#1B5216" stroke-width="1.6" stroke-linejoin="round"/>'
    '${trazo('M15 -14C18 -18 21 -20 25 -20', '#4E3A14', 4.6)}${trazo('M15 -14C18 -18 21 -20 25 -20', '#9A7A34', 2.4)}';

/// Plato de talavera con su sombra (96 de ancho). [aro]: `null`, 'listo'
/// (verde) o 'elegido' (mostaza).
String cuerpoPlato([String? aro]) {
  final color = switch (aro) {
    'listo' => '#6CBF3A',
    'elegido' => '#FFC229',
    _ => null,
  };
  return '${sombraSuave(0, 13, 54, 13, .9)}'
      '${color == null ? '' : '<ellipse cy="5" rx="56" ry="19" fill="url(#${aro == 'listo' ? 'verde' : 'oro'})"/>'}'
      '<ellipse cy="6" rx="45" ry="14.5" fill="#B9A98B"/>'
      '<ellipse cy="3" rx="45" ry="14.5" fill="url(#plato)" stroke="${color ?? '#8C7A5C'}" stroke-width="${color == null ? 1.4 : 3}"/>'
      '<ellipse cy="3" rx="39.5" ry="12" fill="none" stroke="#2D8FB5" stroke-width="1.8" stroke-dasharray="3.2 3.8" opacity=".75"/>'
      '<ellipse cy="4" rx="30" ry="8.5" fill="#EFE6D3" opacity=".9"/>'
      '${trazo('M-37 -1C-28 -7 -14 -9.5 -2 -9.8', '#FFFFFF', 2)}';
}

final _platos = <String?, String>{};

/// El plato solo (120×48), ver [cuerpoPlato].
String svgPlato([String? aro]) => _platos.putIfAbsent(
  aro,
  () => documento('-60 -18 120 48', cuerpoPlato(aro)),
);

/// Moneda de radio [r] con su brillo.
String cuerpoMoneda([double r = 14]) =>
    '<circle cy="${n(r * .14)}" r="${n(r)}" fill="#B97400"/>'
    '<circle r="${n(r)}" fill="#FFC229" stroke="#C07C00" stroke-width="${n(r * .12)}"/><circle r="${n(r * .72)}" fill="#FFD967"/>'
    // El signo de pesos, dibujado (flutter_svg no trae las fuentes).
    '${trazo('M${n(r * .24)} ${n(-r * .26)}C${n(r * .12)} ${n(-r * .42)} ${n(-r * .3)} ${n(-r * .42)} ${n(-r * .28)} ${n(-r * .17)}C${n(-r * .26)} ${n(r * .06)} ${n(r * .28)} ${n(-r * .06)} ${n(r * .28)} ${n(r * .2)}C${n(r * .28)} ${n(r * .43)} ${n(-r * .16)} ${n(r * .43)} ${n(-r * .28)} ${n(r * .27)}M0 ${n(-r * .54)}V${n(r * .54)}', '#B26E00', r * .17)}'
    '${trazo('M${n(-r * .6)} ${n(-r * .35)}A${n(r * .72)} ${n(r * .72)} 0 0 1 ${n(-r * .05)} ${n(-r * .72)}', '#FFFFFF', r * .16)}';

final svgMoneda = documento('-16 -16 32 34', cuerpoMoneda());
