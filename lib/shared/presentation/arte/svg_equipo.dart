import 'dart:ui' show Offset, Rect, Size;

import '../../../features/partida/domain/ingrediente.dart';
import 'arte_comida.dart';
import 'arte_comun.dart';
import 'svg_hamburguesa.dart';
import 'svg_ingrediente.dart';

// ---------------------------------------------------------------------------
// Plancha: 1 comal de banqueta, 2 plancha de fonda y 3 plancha de lujo.
// Mide 150 de alto y el ancho que se le pida (de 200 a 320), para llenar
// su lugar en la cocina sin deformarse.
// ---------------------------------------------------------------------------

/// Tamaño del dibujo de la plancha de [ancho] (por omisión, el de las
/// tarjetas).
Size tamanoPlancha([double ancho = 300]) => Size(ancho, 150);

/// Ancho del dibujo de la plancha que mejor llena una caja de
/// [anchoCaja]×[altoCaja] (redondeado de 10 en 10, para no dibujar uno por
/// cada tamaño).
double anchoPlanchaPara(double anchoCaja, double altoCaja) =>
    ((150 * anchoCaja / altoCaja).clamp(200.0, 320.0) / 10).round() * 10.0;

/// Centro de cada lugar de la plancha de [ancho]: atrás izquierda, atrás
/// derecha, adelante izquierda y adelante derecha.
List<Offset> lugaresPlancha([double ancho = 300]) => [
  Offset(ancho * .285, 40),
  Offset(ancho * .715, 40),
  Offset(ancho * .28, 94),
  Offset(ancho * .72, 94),
];

/// Escala de lo que va en cada lugar (en las tarjetas de Equipo).
const escalasPlancha = [1.1, 1.1, 1.18, 1.18];

/// La plancha. [lugares] trae lo que hay en cada lugar (dibujo de 64×64,
/// como `cuerpoIngrediente`), `null` si está vacío; [vapores], de qué
/// lugares sale vapor.
String svgPlancha(
  int nivel, {
  double ancho = 300,
  List<String?> lugares = const [],
  Set<int> vapores = const {},
  double fase = 0,
}) {
  final w = ancho;
  final b = StringBuffer();
  switch (nivel) {
    case 1:
      _comal(b, w, fase);
    case 2:
      _planchaFonda(b, w, fase);
    default:
      _planchaLujo(b, w, fase);
  }
  final puntos = lugaresPlancha(w);
  for (var i = 0; i < lugares.length && i < puntos.length; i++) {
    final cosa = lugares[i];
    if (cosa == null) continue;
    b.write(colocar(cosa, puntos[i].dx, puntos[i].dy, escalasPlancha[i]));
  }
  for (final i in vapores) {
    if (i >= puntos.length) continue;
    b.write(
      vapor(puntos[i].dx, puntos[i].dy - 12, (fase + i * .23) % 1, tam: .8),
    );
  }
  if (nivel >= 3) {
    b.write(
      destello(w * .05, 14, 6) +
          destello(w * .95, 30, 5) +
          destello(w * .28, 134, 4),
    );
  }
  return documento('0 0 ${n(w)} 150', b.toString());
}

/// Comal de banqueta: el disco de fierro grande, con la lumbre asomando
/// abajo.
void _comal(StringBuffer b, double w, double fase) {
  final c = w / 2;
  final rx = c - 8;
  b.write(
    '${sombraSuave(c, 146, rx * .95, 7)}'
    '${trazo('M${n(c - rx * .5)} 108L${n(c - rx * .62)} 145M${n(c + rx * .5)} 108L${n(c + rx * .62)} 145', '#1A1412', 9)}'
    '${trazo('M${n(c - rx * .5)} 108L${n(c - rx * .62)} 145M${n(c + rx * .5)} 108L${n(c + rx * .62)} 145', '#7A706B', 4)}'
    '<ellipse cx="${n(c)}" cy="141" rx="${n(rx * .44)}" ry="6" fill="url(#hierro)" stroke="#1A1412" stroke-width="1.8"/>'
    '${filaDeLlamas(c - rx * .36, c + rx * .36, 141, 26, fase, cuantas: 7)}'
    '<path d="M8 66A${n(rx)} 56 0 0 0 ${n(w - 8)} 66V75A${n(rx)} 56 0 0 1 8 75Z" fill="#17110F" stroke="#0E0A08" stroke-width="1.8" stroke-linejoin="round"/>'
    '<ellipse cx="${n(c)}" cy="66" rx="${n(rx)}" ry="56" fill="url(#hierro)" stroke="#17110F" stroke-width="2"/>'
    '<ellipse cx="${n(c)}" cy="66" rx="${n(rx - 7)}" ry="50" fill="none" stroke="#8A7E78" stroke-width="1.4" opacity=".45"/>'
    '<ellipse cx="${n(c)}" cy="76" rx="${n(rx * .7)}" ry="32" fill="#FF7A1F" opacity=".13"/>'
    '<g fill="#17110F" opacity=".4"><ellipse cx="${n(c - rx * .82)}" cy="68" rx="7" ry="2.6"/><ellipse cx="${n(c + rx * .8)}" cy="62" rx="8" ry="2.8"/>'
    '<ellipse cx="${n(c)}" cy="112" rx="10" ry="2.6"/><ellipse cx="${n(c + 3)}" cy="24" rx="8" ry="2.2"/></g>'
    '${trazo('M${n(c - rx * .8)} 40C${n(c - rx * .5)} 14 ${n(c + rx * .1)} 13 ${n(c + rx * .4)} 20', '#FFFFFF', 3.4, ' opacity=".28"')}',
  );
}

/// Parrilla con sus barras y la brasa abajo (el trapecio en 3/4).
String _parrilla(double w, {required String brasa, required double grosor}) {
  final b = StringBuffer(
    '<path d="M${n(w * .1)} 11H${n(w * .9)}L${n(w * .945)} 114H${n(w * .055)}Z" fill="url(#$brasa)" stroke="#2A0D08" stroke-width="1.8" stroke-linejoin="round"/>',
  );
  final barras = (w / 18).round();
  for (var i = 0; i <= barras; i++) {
    final a = w * (.1 + .8 * i / barras);
    final z = w * (.055 + .89 * i / barras);
    b.write(
      '<path d="M${n(a)} 11L${n(z)} 114" stroke="#1B0E0A" stroke-width="$grosor"/>'
      '<path d="M${n(a - 1.1)} 12L${n(z - 1.2)} 113" stroke="#B7A79C" stroke-width="1.1" opacity=".7"/>',
    );
  }
  return b.toString();
}

/// Perillas repartidas en el frente, entre [desde] y [hasta].
String _perillas(double desde, double hasta, int cuantas, double y) {
  final b = StringBuffer();
  for (var i = 0; i < cuantas; i++) {
    final x = desde + (hasta - desde) * i / (cuantas - 1);
    b.write(
      '<circle cx="${n(x)}" cy="${n(y)}" r="6.6" fill="#2A1410"/>'
      '${trazo('M${n(x)} ${n(y)}V${n(y - 4.6)}', '#FFFFFF', 2.2)}',
    );
  }
  return b.toString();
}

void _planchaFonda(StringBuffer b, double w, double fase) {
  b.write(
    '${sombraSuave(w / 2, 147, w * .55, 8)}'
    '<path d="M${n(w * .07)} 2H${n(w * .93)}L${n(w * .988)} 121H${n(w * .012)}Z" fill="url(#acero)" stroke="#4B5C66" stroke-width="2" stroke-linejoin="round"/>'
    '${_parrilla(w, brasa: 'brasa', grosor: 4.4)}'
    '<path d="M${n(w * .012)} 121H${n(w * .988)}V138a9 9 0 0 1 -9 9H${n(w * .012 + 9)}a9 9 0 0 1 -9 -9z" fill="url(#esmalte)" stroke="#7A140A" stroke-width="2"/>'
    '${trazo('M${n(w * .05)} 126H${n(w * .95)}', '#FFC4B4', 2.4, ' opacity=".8"')}'
    '${_perillas(w * .32, w * .68, 3, 136)}',
  );
}

void _planchaLujo(StringBuffer b, double w, double fase) {
  b.write(
    '${sombraSuave(w / 2, 147, w * .55, 8)}'
    '<path d="M${n(w * .05)} 0H${n(w * .95)}L${n(w * .99)} 121H${n(w * .01)}Z" fill="url(#aceroH)" stroke="#3E4C55" stroke-width="2" stroke-linejoin="round"/>'
    '<path d="M${n(w * .07)} 3H${n(w * .93)}" stroke="#FFFFFF" stroke-width="2.4" stroke-linecap="round" opacity=".95"/>'
    '${_parrilla(w, brasa: 'brasaLujo', grosor: 4.8)}'
    '<path d="M${n(w * .1)} 11H${n(w * .9)}L${n(w * .945)} 114H${n(w * .055)}Z" fill="none" stroke="#FFC229" stroke-width="2" stroke-linejoin="round" opacity=".9"/>'
    '<path d="M${n(w * .01)} 121H${n(w * .99)}V138a9 9 0 0 1 -9 9H${n(w * .01 + 9)}a9 9 0 0 1 -9 -9z" fill="url(#cobreV)" stroke="#5A2A0C" stroke-width="2"/>'
    '${trazo('M${n(w * .05)} 126H${n(w * .95)}', '#FFE3B8', 2.4, ' opacity=".9"')}'
    '${_perillas(w * .38, w * .84, 4, 136)}'
    '<circle cx="${n(w * .17)}" cy="136" r="8" fill="#FFFFFF" stroke="#5A2A0C" stroke-width="1.8"/>'
    '<path d="M${n(w * .17 - 5)} 138A5.500 5.500 0 0 1 ${n(w * .17 + 5)} 138" stroke="#6CBF3A" stroke-width="2.2" fill="none"/>'
    '${trazo('M${n(w * .17)} 137L${n(w * .17 + 3.6)} 131.5', '#E8412C', 1.9)}',
  );
}

// ---------------------------------------------------------------------------
// Freidora: 1 cazo de cobre, 2 freidora de acero y 3 freidora de lujo. Solo
// se ve la parte de arriba, como la parrilla, y llena el alto de la fila de
// atrás (pedidos del usuario). Una sola tina: en cada nivel se fríe una sola
// cosa.
// ---------------------------------------------------------------------------

/// Tamaño del dibujo de la freidora.
const tamanoFreidora = Size(108, 126);

/// Zona de la tina (la canastilla y lo que se fríe).
Rect tinaFreidora(int nivel) => nivel <= 1
    ? const Rect.fromLTRB(20, 16, 88, 74)
    : const Rect.fromLTRB(14, 32, 94, 108);

/// La freidora sin la canastilla (va aparte, animada).
String svgFreidora(int nivel) => documento(
  '0 0 ${n(tamanoFreidora.width)} ${n(tamanoFreidora.height)}',
  _cuerpoFreidora(nivel),
);

String _cuerpoFreidora(int nivel) {
  final w = tamanoFreidora.width;
  final cx = w / 2;
  if (nivel <= 1) {
    // El cazo hondo de cobre, sin anafre.
    return '${sombraSuave(cx, 122, 46, 6)}'
        '${trazo('M9 40C-3 40 -3 62 10 60M${n(w - 9)} 40C${n(w + 3)} 40 ${n(w + 3)} 62 ${n(w - 10)} 60', '#5A2A0C', 8)}'
        '${trazo('M9 40C-3 40 -3 62 10 60M${n(w - 9)} 40C${n(w + 3)} 40 ${n(w + 3)} 62 ${n(w - 10)} 60', '#E09A5E', 4)}'
        '<path d="M5 42C5 92 24 122 $cx 122C${n(w - 24)} 122 ${n(w - 5)} 92 ${n(w - 5)} 42Z" fill="url(#cobre)" stroke="#5A2A0C" stroke-width="2" stroke-linejoin="round"/>'
        '<g fill="#FFD3A4" opacity=".4"><ellipse cx="26" cy="86" rx="6" ry="3.6"/><ellipse cx="44" cy="106" rx="6" ry="3.4"/><ellipse cx="68" cy="102" rx="6" ry="3.4"/><ellipse cx="84" cy="82" rx="6" ry="3.6"/></g>'
        '${trazo('M16 70C20 92 28 106 38 113', '#FFFFFF', 4, ' opacity=".45"')}'
        '<ellipse cx="$cx" cy="42" rx="49" ry="35" fill="url(#cobreV)" stroke="#5A2A0C" stroke-width="2"/>'
        '${trazo('M12 34C20 14 40 9 58 9', '#FFF0DC', 2.6, ' opacity=".8"')}'
        '<ellipse cx="$cx" cy="45" rx="40" ry="28" fill="#6E3A10"/><ellipse cx="$cx" cy="47" rx="38" ry="25.500" fill="url(#aceite)"/>'
        '${_burbujasQuietas(const [(28, 40, 2.6), (80, 44, 3.2), (36, 62, 2.8), (72, 62, 2.2), (54, 68, 2.6)])}';
  }
  final lujo = nivel >= 3;
  final b = StringBuffer(
    '${sombraSuave(cx, 122, 62, 7)}'
    '<rect x="2" y="5" width="${n(w - 4)}" height="117" rx="13" fill="url(#aceroH)" stroke="${lujo ? '#3E4C55' : '#4B5C66'}" stroke-width="2"/>'
    '<rect x="6" y="7.500" width="${n(w - 12)}" height="3" rx="1.500" fill="#FFFFFF" opacity=".9"/>',
  );
  if (lujo) {
    b.write(
      '<rect x="6" y="13" width="${n(w - 12)}" height="13" rx="4" fill="url(#cobreV)" stroke="#5A2A0C" stroke-width="1.4"/>'
      '<rect x="12" y="15.500" width="26" height="8" rx="2.500" fill="#12201C"/><path d="M15 19.500H30" stroke="#8EE04A" stroke-width="2.600" stroke-linecap="round"/><circle cx="34.500" cy="19.500" r="1.500" fill="#8EE04A"/>'
      '<circle cx="78" cy="19.500" r="3.400" fill="#FFC229" stroke="#5A2A0C" stroke-width="1"/><circle cx="90" cy="19.500" r="3.400" fill="#8EE04A" stroke="#5A2A0C" stroke-width="1"/>',
    );
  } else {
    b.write(
      '<circle cx="16" cy="19" r="4" fill="#F0B429" stroke="#8A5A00" stroke-width="1"/><circle cx="${n(w - 16)}" cy="19" r="4" fill="#8EE04A" stroke="#387A17" stroke-width="1"/>',
    );
  }
  b.write(
    '<rect x="10" y="29" width="${n(w - 20)}" height="84" rx="11" fill="#4E3A1C"/>'
    '<rect x="13" y="33" width="${n(w - 26)}" height="77" rx="9" fill="url(#aceite)"/>'
    '${_burbujasQuietas(const [(24, 47, 3), (85, 54, 4), (80, 100, 3), (27, 96, 4), (54, 104, 2.400), (89, 78, 2.200)])}',
  );
  if (lujo) {
    b.write(
      '<rect x="10" y="29" width="${n(w - 20)}" height="84" rx="11" fill="none" stroke="#FFC229" stroke-width="2" opacity=".9"/>'
      '${destello(9, 40, 5)}${destello(w - 8, 96, 4.500)}',
    );
  }
  return b.toString();
}

String _burbujasQuietas(List<(double, double, double)> donde) =>
    '<g fill="#FFF8CF" opacity=".85">${[for (final (x, y, r) in donde) '<circle cx="$x" cy="$y" r="$r"/>'].join()}</g>';

final _canastillas = <(Ingrediente?, int, bool), String>{};

/// Lo que va en la tina (viewBox de 80×76): la canastilla con lo que se
/// fríe adentro ([punto] de 0 a 2; sin [cosa], vacía). [enCazo]: sin
/// canastilla, solo flota.
String svgCanastilla(Ingrediente? cosa, double punto, {bool enCazo = false}) =>
    _canastillas.putIfAbsent(
      (cosa, pasoDeCoccion(punto), enCazo),
      () => documento(
        '0 0 80 76',
        _cuerpoCanastilla(cosa, punto, enCazo: enCazo),
      ),
    );

String _cuerpoCanastilla(
  Ingrediente? cosa,
  double punto, {
  required bool enCazo,
}) {
  final b = StringBuffer();
  if (cosa != null) {
    b.write(
      cosa == Ingrediente.aros
          ? mover(40, 42, enCazo ? 1.15 : 1.2, cuerpoAros(punto))
          : mover(40, 46, enCazo ? 1.15 : 1.25, cuerpoPapasSueltas(punto)),
    );
  }
  if (enCazo) return b.toString();
  b.write(
    '<g fill="none"><rect x="7" y="12" width="66" height="56" rx="9" stroke="#5C6C75" stroke-width="5"/><rect x="7" y="12" width="66" height="56" rx="9" stroke="#E6EEF1" stroke-width="3"/>'
    '<path d="M23.500 13V67M40 13V67M56.500 13V67M8 30.500H72M8 49.500H72" stroke="#EDF3F5" stroke-width="1.600" opacity=".85"/></g>'
    '${trazo('M40 12V-22', '#4B5C66', 8)}${trazo('M40 12V-22', '#DCE6EA', 4.5)}'
    '<rect x="32" y="-36" width="16" height="22" rx="7" fill="url(#esmalte)" stroke="#7A140A" stroke-width="1.600"/>${trazo('M36 -31V-21', '#FFFFFF', 2, ' opacity=".6"')}',
  );
  return b.toString();
}

/// Tarjeta de la freidora: con papas en el aceite.
String svgFreidoraEnUso(int nivel) {
  final t = tinaFreidora(nivel);
  return documento(
    '-26 0 160 126',
    '${_cuerpoFreidora(nivel)}<g transform="translate(${n(t.left)} ${n(t.top)}) scale(${(t.width / 80).toStringAsFixed(3)} ${(t.height / 76).toStringAsFixed(3)})">'
        '${_cuerpoCanastilla(Ingrediente.papas, 1, enCazo: nivel <= 1)}</g>',
  );
}

// ---------------------------------------------------------------------------
// Aguas frescas: el recipiente de cada agua (viewBox 64×64). 1 jarra de
// barro, 2 vitrolero y 3 despachador con hielo.
// ---------------------------------------------------------------------------

/// El recipiente de un agua fresca (64×64); [liquido] es el degradado del
/// agua ('horchata', 'jamaica' o 'refresco').
String cuerpoRecipienteAgua(int nivel, String liquido) => switch (nivel) {
  1 =>
    '${trazo('M48 26C60 22 63 40 50 44', '#6E2E12', 7)}${trazo('M48 26C60 22 63 40 50 44', '#D98550', 3.6)}'
        '<path d="M18 12h28c0 7-4 8-4 11 9 4 14 12 14 20 0 11-10 17-24 17S8 54 8 43c0-8 5-16 14-20 0-3-4-4-4-11z" fill="url(#barro)" stroke="#6E2E12" stroke-width="1.900" stroke-linejoin="round"/>'
        '<ellipse cx="32" cy="12" rx="14" ry="4.600" fill="#8E4320" stroke="#6E2E12" stroke-width="1.700"/><ellipse cx="32" cy="12.800" rx="11" ry="3" fill="url(#$liquido)"/>'
        '${trazo('M11 40q21 7 42 0', '#FFF3D6', 3)}<g fill="#FFC229"><circle cx="20" cy="49" r="2.400"/><circle cx="32" cy="51.500" r="2.400"/><circle cx="44" cy="49" r="2.400"/></g>'
        '${trazo('M14 36C15 31 18 28 22 26', '#FFFFFF', 3, ' opacity=".55"')}'
        '<path d="M29 57h6v5h-6z" fill="#8E4320" stroke="#6E2E12" stroke-width="1.200"/>',
  2 =>
    '<path d="M11 14Q6 18 6 25V46Q6 57 17 57H47Q58 57 58 46V25Q58 18 53 14z" fill="#E9F8FA" opacity=".6"/>'
        '<path d="M7 25Q32 29 57 25V46Q57 56 47 56H17Q7 56 7 46z" fill="url(#$liquido)"/><ellipse cx="32" cy="25.500" rx="25" ry="3.400" fill="#FFFFFF" opacity=".45"/>'
        '<g opacity=".7" fill="#FFFFFF"><rect x="18" y="29" width="9" height="8" rx="2" transform="rotate(-14 22 33)"/><rect x="36" y="33" width="9" height="8" rx="2" transform="rotate(12 40 37)"/></g>'
        '<path d="M11 14Q6 18 6 25V46Q6 57 17 57H47Q58 57 58 46V25Q58 18 53 14z" fill="none" stroke="#5A7F8A" stroke-width="1.700"/>${trazo('M12.5 21V46', '#FFFFFF', 3.8, ' opacity=".75"')}'
        '<rect x="10" y="4" width="44" height="11" rx="4.500" fill="#17B2A6" stroke="#0A5A54" stroke-width="1.500"/>${trazo('M16 8H34', '#FFFFFF', 1.9, ' opacity=".7"')}'
        '<rect x="28" y="54" width="8" height="10" rx="2" fill="url(#aceroH)" stroke="#4B5C66" stroke-width="1.200"/>',
  _ =>
    '<rect x="5" y="7" width="54" height="49" rx="12" fill="#E9F8FA" opacity=".6"/>'
        '<path d="M6 20H58V44Q58 55 47 55H17Q6 55 6 44z" fill="url(#$liquido)"/><ellipse cx="32" cy="20" rx="26" ry="3" fill="#FFFFFF" opacity=".45"/>'
        '<g fill="#FFFFFF" opacity=".72"><rect x="14" y="24" width="10" height="9" rx="2" transform="rotate(-12 19 28)"/><rect x="38" y="27" width="10" height="9" rx="2" transform="rotate(10 43 31)"/><rect x="26" y="37" width="9" height="8" rx="2"/></g>'
        '<rect x="5" y="7" width="54" height="49" rx="12" fill="none" stroke="#5A7F8A" stroke-width="1.700"/>${trazo('M11.5 18V44', '#FFFFFF', 3.8, ' opacity=".75"')}'
        '<rect x="8" y="1" width="48" height="10" rx="4" fill="url(#cobreV)" stroke="#5A2A0C" stroke-width="1.500"/>${trazo('M14 4.5H36', '#FFFFFF', 1.8, ' opacity=".7"')}'
        '<rect x="2" y="50" width="60" height="8" rx="3.500" fill="url(#acero)" stroke="#4B5C66" stroke-width="1.500"/>'
        '<rect x="28" y="56" width="8" height="8" rx="2" fill="url(#aceroH)" stroke="#4B5C66" stroke-width="1.200"/>${trazo('M27 57h10', '#E8412C', 3.4)}'
        '${destello(50, 13, 4)}',
};

/// Tarjeta de las aguas: la estación completa con sus vasos.
String svgAguas(int nivel) {
  const w = 190.0;
  const aguas = ['horchata', 'jamaica'];
  final b = StringBuffer(_cuerpoEstacionAguas(nivel, aguas, w));
  for (final (i, bebida) in const [
    (0, Ingrediente.horchata),
    (1, Ingrediente.jamaica),
  ]) {
    final c = vasoDeAguas(w, 2, i);
    b.write(
      '<g transform="translate(${n(c.dx - 30)} ${n(c.dy - 30)}) scale(.9375)">${cuerpoIngrediente(bebida, llenado: i == 0 ? .5 : 1)}</g>',
    );
  }
  return documento('0 0 190 150', b.toString());
}

// ---------------------------------------------------------------------------
// Toldo y letrero del truck (tarjetas, viewBox 160×100).
// ---------------------------------------------------------------------------

/// El toldo: 1 lona sencilla, 2 toldo de rayas y 3 toldo con ventilador.
String svgToldo(int nivel) {
  final b = StringBuffer(
    '${sombraSuave(80, 96, 72, 5)}'
    '${trazo('M16 28V94M144 28V94', '#5A2A0C', 7)}'
    '${trazo('M16 28V94M144 28V94', '#D08A50', 3.4)}',
  );
  if (nivel <= 1) {
    b.write(
      '${trazo('M14 44L6 60M146 44L154 60', '#8A6A3A', 2)}'
      '<path d="M10 26L80 14L150 26L146 46Q80 38 14 46Z" fill="url(#manta)" stroke="#7A6234" stroke-width="2.2" stroke-linejoin="round"/>'
      '${trazo('M80 15V40M44 21L42 41M116 21L118 41', '#B8A272', 1.4)}'
      '<rect x="92" y="24" width="18" height="12" rx="2" fill="#F5C77A" stroke="#8A5A2A" stroke-width="1.4" transform="rotate(7 101 30)"/>'
      '${trazo('M96 27l10 6M97 33l9-5', '#8A5A2A', 1.2)}',
    );
    return documento('0 0 160 100', b.toString());
  }
  b.write(
    toldoDeRayas(8, 152, 22, nivel >= 3 ? 52 : 44, 11, '#E8412C', '#FFF3D6'),
  );
  if (nivel >= 3) {
    b.write(trazo('M10 66Q80 80 150 66', '#4A2A1A', 1.6));
    const colores = ['#FFC229', '#FF6FB5', '#3FE0D0', '#8EE04A'];
    for (var i = 0; i < 7; i++) {
      final x = 20 + i * 20.0;
      final t = (x - 80) / 70;
      final y = 70 + 7 * (1 - t * t);
      b.write(
        '<circle cx="${n(x)}" cy="${n(y)}" r="8" fill="url(#foco)" opacity=".8"/>'
        '<circle cx="${n(x)}" cy="${n(y)}" r="3.4" fill="${colores[i % 4]}" stroke="#FFFFFF" stroke-width="1"/>',
      );
    }
    // El ventilador cuelga del poste.
    b.write(
      '${trazo('M144 62H128', '#4B5C66', 3)}'
      '<circle cx="118" cy="62" r="12" fill="#EAF6F8" stroke="#4B5C66" stroke-width="1.8"/>'
      '<g fill="#17B2A6" stroke="#0A5A54" stroke-width="1"><path d="M118 62q-10-2-8-7q6-3 8 7zM118 62q3-10 8-6q2 6-8 6zM118 62q8 6 3 9q-6 1-3-9z"/></g>'
      '<circle cx="118" cy="62" r="2.4" fill="#4B5C66"/>',
    );
  }
  return documento('0 0 160 100', b.toString());
}

/// El letrero: 1 cartulina a mano, 2 letrero pintado y 3 letrero de neón.
String svgLetrero(int nivel) {
  final b = StringBuffer(sombraSuave(80, 95, 66, 4));
  switch (nivel) {
    case 1:
      b.write(
        '<g transform="rotate(-4 80 50)">'
        '<rect x="22" y="18" width="116" height="64" rx="3" fill="#E2BC86" stroke="#7A5316" stroke-width="2"/>'
        '<rect x="22" y="18" width="116" height="64" rx="3" fill="url(#volumen)" opacity=".7"/>'
        '${trazo('M34 38q10-8 20 0t20 0 20 0 20 0M38 56q12-6 24 0t24 0 24 0', '#A61E14', 3.8)}'
        '${trazo('M52 70h56', '#5A2A0C', 3)}'
        '<rect x="68" y="11" width="24" height="11" fill="#FFFDF2" opacity=".85" transform="rotate(5 80 16)"/>'
        '</g>',
      );
    case 2:
      final h = svgHamburguesa(const [
        Ingrediente.panArriba,
        Ingrediente.queso,
        Ingrediente.lechuga,
        Ingrediente.carne,
        Ingrediente.panAbajo,
      ]);
      const ancho = 50.0;
      final alto = ancho * h.alto / 100;
      b.write(
        '${trazo('M44 6L56 20M116 6L104 20', '#5A2A0C', 2.4)}'
        '<rect x="14" y="18" width="132" height="70" rx="10" fill="url(#repisa)" stroke="#5A2A0C" stroke-width="2.2"/>'
        '<rect x="22" y="26" width="116" height="54" rx="7" fill="#FFF8E8" stroke="#8A4B00" stroke-width="1.6"/>'
        '<path d="M30 33h100M30 73h100" stroke="#E8412C" stroke-width="2.4" stroke-dasharray="6 4"/>'
        '${incrustar(h.svg, 80 - ancho / 2, 53 - alto / 2, ancho, alto)}'
        '${trazo('M32 48q7-6 14 0M32 58q7-6 14 0M114 48q7-6 14 0M114 58q7-6 14 0', '#17B2A6', 3)}',
      );
    default:
      b.write(
        '${trazo('M44 6L58 18M116 6L102 18', '#4B5C66', 2.4)}'
        '<rect x="12" y="16" width="136" height="74" rx="12" fill="url(#paredNeon)" stroke="#120820" stroke-width="2.4"/>'
        '<rect x="17" y="21" width="126" height="64" rx="8" fill="none" stroke="#6E2BA0" stroke-width="1.4"/>'
        '${trazo('M46 60Q46 32 80 32T114 60Z', '#FF5FB0', 10, ' opacity=".28"')}'
        '${trazo('M46 60Q46 32 80 32T114 60Z', '#FFC2E4', 3.2)}'
        '${trazo('M44 67q6 5 12 0t12 0 12 0 12 0 12 0 12 0', '#8EE04A', 9, ' opacity=".28"')}'
        '${trazo('M44 67q6 5 12 0t12 0 12 0 12 0 12 0 12 0', '#DDFFB0', 3)}'
        '${trazo('M46 77H114', '#3FE0D0', 9, ' opacity=".28"')}'
        '${trazo('M46 77H114', '#C2FFF8', 3.2)}',
      );
      for (final (x, y) in const [
        (22.0, 26.0),
        (138.0, 26.0),
        (22.0, 80.0),
        (138.0, 80.0),
      ]) {
        b.write(
          '<circle cx="$x" cy="$y" r="7" fill="url(#foco)"/><circle cx="$x" cy="$y" r="2.4" fill="#FFF3B0"/>',
        );
      }
      b.write(destello(140, 12, 4));
  }
  return documento('0 0 160 100', b.toString());
}

// ---------------------------------------------------------------------------
// La estación de aguas de la partida.
// ---------------------------------------------------------------------------

/// Ancho del dibujo de la estación de aguas que mejor llena su lugar.
double anchoAguasPara(double anchoCaja, double altoCaja) =>
    ((150 * anchoCaja / altoCaja).clamp(110.0, 320.0) / 10).round() * 10.0;

/// Centro de cada vaso de la estación de aguas de [ancho] con [aguas]
/// recipientes (el vaso mide 60, justo debajo de la repisa).
Offset vasoDeAguas(double ancho, int aguas, int i) =>
    Offset(ancho * (i + .5) / aguas, 113);

/// La estación de aguas: un recipiente por agua (jarra, vitrolero o
/// despachador; [aguas] son sus degradados) sobre su repisa, con el lugar
/// del vaso abajo. Los vasos van aparte (se llenan con el tiempo).
String svgEstacionAguas(int nivel, List<String> aguas, {double ancho = 200}) =>
    documento('0 0 ${n(ancho)} 150', _cuerpoEstacionAguas(nivel, aguas, ancho));

String _cuerpoEstacionAguas(int nivel, List<String> aguas, double w) {
  final cuantas = aguas.isEmpty ? 1 : aguas.length;
  final e = ((w / cuantas) / 64).clamp(.8, 1.26);
  final (relleno, linea) = switch (nivel) {
    1 => ('repisa', '#5A2A0C'),
    2 => ('acero', '#4B5C66'),
    _ => ('cobreV', '#5A2A0C'),
  };
  String repisa(double y, double alto) =>
      '<rect x="1.500" y="${n(y)}" width="${n(w - 3)}" height="${n(alto)}" rx="4" fill="url(#$relleno)" stroke="$linea" stroke-width="1.700"/>'
      '${trazo('M8 ${n(y + 3)}H${n(w - 8)}', '#FFFFFF', 1.8, ' opacity=".55"')}';
  final b = StringBuffer(
    '${sombraSuave(w / 2, 147, w * .55, 7)}${repisa(137, 11)}${repisa(64 * e - 4, 9)}',
  );
  for (var i = 0; i < aguas.length; i++) {
    final x = w * (i + .5) / cuantas;
    b.write(
      '<g transform="translate(${n(x - 32 * e)} 2) scale(${e.toStringAsFixed(3)})">${cuerpoRecipienteAgua(nivel, aguas[i])}</g>',
    );
  }
  if (nivel >= 3) {
    for (var k = 0; k < 6; k++) {
      b.write(
        '<circle cx="${n(w * (k + .5) / 6)}" cy="${n(64 * e + .5)}" r="2" fill="#FFE38A"/>',
      );
    }
  }
  return b.toString();
}
