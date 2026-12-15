import 'dart:ui' show Offset, Rect, Size;

import '../../../features/partida/domain/ingrediente.dart';
import 'arte_comun.dart';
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
List<Offset> lugaresPlancha([double ancho = 300]) {
  final k = ancho / 300;
  return [
    Offset(150 * k - 50 * k, 56),
    Offset(150 * k + 50 * k, 56),
    Offset(150 * k - 52 * k, 94),
    Offset(150 * k + 52 * k, 94),
  ];
}

/// Escala de lo que va en cada lugar (lo de adelante se ve más grande).
const escalasPlancha = [.8, .8, .9, .9];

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
      destello(40, 8, 4.5) + destello(w - 38, 10, 4) + destello(70, 133, 3),
    );
  }
  return documento('0 0 ${n(w)} 150', b.toString());
}

void _comal(StringBuffer b, double w, double fase) {
  final c = w / 2;
  final rx = c - 20;
  b.write(
    '<defs><radialGradient id="hierro" cx=".5" cy=".55" r=".62">'
    '<stop offset="0" stop-color="#5F5653"/><stop offset=".7" stop-color="#3B3532"/><stop offset="1" stop-color="#2A2523"/>'
    '</radialGradient></defs>'
    '<ellipse cx="${n(c)}" cy="147" rx="${n(rx * .8)}" ry="3" fill="$tinta" opacity=".18"/>'
    '<path d="M${n(c - rx * .5)} 108L${n(c - rx * .65)} 147M${n(c + rx * .5)} 108L${n(c + rx * .65)} 147" stroke="$tinta" stroke-width="8" stroke-linecap="round"/>'
    '<path d="M${n(c - rx * .5)} 108L${n(c - rx * .65)} 147M${n(c + rx * .5)} 108L${n(c + rx * .65)} 147" stroke="#57504D" stroke-width="3.5" stroke-linecap="round"/>'
    '<ellipse cx="${n(c)}" cy="140" rx="46" ry="6" fill="#4A4442" stroke="$tinta" stroke-width="2.5"/>'
    '${filaDeLlamas(c - 38, c + 38, 140, 24, fase, cuantas: 7)}'
    '<path d="M20 74c-8 0-10 9-2 11M${n(w - 20)} 74c8 0 10 9 2 11" fill="none" stroke="$tinta" stroke-width="7" stroke-linecap="round"/>'
    '<path d="M20 74c-8 0-10 9-2 11M${n(w - 20)} 74c8 0 10 9 2 11" fill="none" stroke="#4A4442" stroke-width="3" stroke-linecap="round"/>'
    '<path d="M20 72A${n(rx)} 40 0 0 0 ${n(w - 20)} 72V80A${n(rx)} 40 0 0 1 20 80Z" fill="#1F1B1A" stroke="$tinta" stroke-width="3" stroke-linejoin="round"/>'
    '<ellipse cx="${n(c)}" cy="72" rx="${n(rx)}" ry="40" fill="url(#hierro)" stroke="$tinta" stroke-width="3"/>'
    '<ellipse cx="${n(c)}" cy="78" rx="${n(rx * .63)}" ry="22" fill="#FF8A1F" opacity=".08"/>'
    '<g fill="#221D1B" opacity=".55"><ellipse cx="${n(c - rx * .7)}" cy="74" rx="7" ry="2.5"/><ellipse cx="${n(c + rx * .66)}" cy="66" rx="8" ry="2.6"/>'
    '<ellipse cx="${n(c)}" cy="104" rx="9" ry="2.4"/><ellipse cx="${n(c)}" cy="42" rx="7" ry="2"/></g>'
    '<path d="M${n(c - rx * .75)} 52C${n(c - rx * .45)} 34 ${n(c + rx * .45)} 34 ${n(c + rx * .75)} 52" stroke="#FFFFFF" stroke-width="3" fill="none" stroke-linecap="round" opacity=".2"/>',
  );
}

/// Superficie de parrilla (el trapecio en 3/4) con sus barras y brasas.
void _parrilla(
  StringBuffer b,
  double w, {
  required String id,
  required String atras,
  required String adelante,
  required String barra,
  required String brillo,
  required double grosor,
  required String brasa,
}) {
  b.write(
    '<defs><linearGradient id="$id" x1="0" y1="0" x2="0" y2="1">'
    '<stop offset="0" stop-color="$atras"/><stop offset="1" stop-color="$adelante"/>'
    '</linearGradient></defs>'
    '<path d="M30 108L52 40H${n(w - 52)}L${n(w - 30)} 108Z" fill="url(#$id)" stroke="$tinta" stroke-width="2"/>',
  );
  final barras = (w / 27).round();
  for (var i = 0; i < barras; i++) {
    final xa = 60 + i * (w - 120) / (barras - 1);
    final xb = 40 + i * (w - 80) / (barras - 1);
    b.write(
      '<path d="M${n(xa)} 41L${n(xb)} 107" stroke="$barra" stroke-width="${n(grosor)}" stroke-linecap="round"/>'
      '<path d="M${n(xa + 1.6)} 42L${n(xb + 2)} 106" stroke="$brillo" stroke-width="1.2" stroke-linecap="round"/>',
    );
  }
  final brasas = StringBuffer();
  for (final (fx, y, r) in const [
    (.17, 100.0, 2.2),
    (.33, 103.0, 1.8),
    (.5, 101.0, 2.4),
    (.71, 104.0, 1.9),
    (.84, 98.0, 1.6),
    (.25, 76.0, 1.6),
    (.6, 78.0, 1.7),
    (.43, 56.0, 1.4),
  ]) {
    brasas.write('<circle cx="${n(w * fx)}" cy="${n(y)}" r="${n(r)}"/>');
  }
  b.write('<g fill="$brasa">$brasas</g>');
}

/// Perillas repartidas en el frente, entre [desde] y [hasta].
String _perillas(
  double desde,
  double hasta,
  int cuantas,
  String color,
  double y,
) {
  final b = StringBuffer();
  for (var i = 0; i < cuantas; i++) {
    final x = desde + (hasta - desde) * (cuantas == 1 ? .5 : i / (cuantas - 1));
    b.write(
      '<circle cx="${n(x)}" cy="${n(y)}" r="5.5" fill="$color" stroke="$tinta" stroke-width="2"/>'
      '<path d="M${n(x)} ${n(y - 4)}V${n(y - 1)}" stroke="#FFFFFF" stroke-width="1.8" stroke-linecap="round"/>',
    );
  }
  return b.toString();
}

void _planchaFonda(StringBuffer b, double w, double fase) {
  b.write(
    '<defs><linearGradient id="rojo" x1="0" y1="0" x2="0" y2="1">'
    '<stop offset="0" stop-color="#F26A50"/><stop offset="1" stop-color="#C9361F"/></linearGradient></defs>'
    '<ellipse cx="${n(w / 2)}" cy="147" rx="${n(w / 2 - 18)}" ry="3" fill="$tinta" opacity=".18"/>'
    '<rect x="34" y="137" width="12" height="11" rx="3" fill="#8E989D" stroke="$tinta" stroke-width="2.5"/>'
    '<rect x="${n(w - 46)}" y="137" width="12" height="11" rx="3" fill="#8E989D" stroke="$tinta" stroke-width="2.5"/>'
    '<path d="M48 36L50 22H${n(w - 50)}L${n(w - 48)} 36Z" fill="#C9D3D8" stroke="$tinta" stroke-width="3" stroke-linejoin="round"/>'
    '<path d="M60 28H${n(w - 60)}" stroke="#FFFFFF" stroke-width="2.5" stroke-linecap="round" opacity=".6"/>'
    '<path d="M20 114L44 34H${n(w - 44)}L${n(w - 20)} 114Z" fill="#AEB8BD" stroke="$tinta" stroke-width="3" stroke-linejoin="round"/>',
  );
  _parrilla(
    b,
    w,
    id: 'brasa',
    atras: '#2E2320',
    adelante: '#8E3C1A',
    barra: '#17120F',
    brillo: '#6A5A52',
    grosor: 4.5,
    brasa: '#FF8A1F',
  );
  b.write(
    '<path d="M18 112H${n(w - 18)}V119H18Z" fill="#C9D3D8" stroke="$tinta" stroke-width="2.5" stroke-linejoin="round"/>'
    '<path d="M24 115H${n(w - 24)}" stroke="#FFFFFF" stroke-width="1.6" opacity=".7"/>'
    '<rect x="22" y="119" width="${n(w - 44)}" height="8" fill="#1A1412"/>'
    '${filaDeLlamas(38, w - 38, 130, 11, fase, cuantas: (w / 27).round())}'
    '<rect x="14" y="124" width="${n(w - 28)}" height="18" rx="6" fill="url(#rojo)" stroke="$tinta" stroke-width="3"/>'
    '<path d="M22 128.5H${n(w - 22)}" stroke="#FFFFFF" stroke-width="2" stroke-linecap="round" opacity=".35"/>'
    '${_perillas(w / 3, w * 2 / 3, 3, '#2B2725', 133)}',
  );
}

void _planchaLujo(StringBuffer b, double w, double fase) {
  b.write(
    '<defs>'
    '<linearGradient id="cromo" x1="0" y1="0" x2="0" y2="1"><stop offset="0" stop-color="#F7FAFB"/><stop offset="1" stop-color="#A3AFB5"/></linearGradient>'
    '<linearGradient id="cobre" x1="0" y1="0" x2="0" y2="1"><stop offset="0" stop-color="#E39A58"/><stop offset="1" stop-color="#9C5A26"/></linearGradient>'
    '</defs>'
    '<ellipse cx="${n(w / 2)}" cy="147" rx="${n(w / 2 - 14)}" ry="3" fill="$tinta" opacity=".18"/>'
    '<rect x="30" y="138" width="14" height="10" rx="3" fill="url(#cromo)" stroke="$tinta" stroke-width="2.5"/>'
    '<rect x="${n(w - 44)}" y="138" width="14" height="10" rx="3" fill="url(#cromo)" stroke="$tinta" stroke-width="2.5"/>'
    '<path d="M36 12V36M${n(w - 36)} 12V36" stroke="$tinta" stroke-width="7" stroke-linecap="round"/>'
    '<path d="M36 12V36M${n(w - 36)} 12V36" stroke="#D9DFE2" stroke-width="3.5" stroke-linecap="round"/>',
  );
  final focos = [w * .3, w * .5, w * .7];
  for (final x in focos) {
    b.write(
      '<path d="M${n(x - 5)} 18L${n(x - 32)} 72H${n(x + 32)}L${n(x + 5)} 18Z" fill="#FFE38A" opacity=".12"/>',
    );
  }
  b.write(
    '<path d="M10 2H${n(w - 10)}L${n(w - 22)} 16H22Z" fill="url(#cromo)" stroke="$tinta" stroke-width="3" stroke-linejoin="round"/>'
    '<path d="M24 6.5H${n(w * .63)}" stroke="#FFFFFF" stroke-width="2.5" stroke-linecap="round" opacity=".8"/>',
  );
  for (final x in focos) {
    b.write(
      '<circle cx="${n(x)}" cy="19" r="7" fill="#FFE38A" opacity=".35"/>'
      '<circle cx="${n(x)}" cy="18" r="4.5" fill="#FFE38A" stroke="$tinta" stroke-width="2"/>'
      '<circle cx="${n(x - 1.3)}" cy="16.8" r="1.4" fill="#FFFFFF"/>',
    );
  }
  b.write(
    '<path d="M48 36L50 22H${n(w - 50)}L${n(w - 48)} 36Z" fill="url(#cobre)" stroke="$tinta" stroke-width="3" stroke-linejoin="round"/>'
    '<g fill="#F3C969" stroke="$tinta" stroke-width="1"><circle cx="62" cy="29" r="2"/><circle cx="${n(w - 62)}" cy="29" r="2"/><circle cx="${n(w / 2)}" cy="29" r="2"/></g>'
    '<path d="M20 114L44 34H${n(w - 44)}L${n(w - 20)} 114Z" fill="#D9DFE2" stroke="$tinta" stroke-width="3" stroke-linejoin="round"/>',
  );
  _parrilla(
    b,
    w,
    id: 'brasaLujo',
    atras: '#3A221A',
    adelante: '#C24A18',
    barra: '#120D0B',
    brillo: '#9A7A6A',
    grosor: 5.5,
    brasa: '#FFB347',
  );
  b.write(
    '<path d="M18 112H${n(w - 18)}V119H18Z" fill="url(#cromo)" stroke="$tinta" stroke-width="2.5" stroke-linejoin="round"/>'
    '<rect x="22" y="119" width="${n(w - 44)}" height="8" fill="#1A1412"/>'
    '${filaDeLlamas(34, w - 34, 131, 14, fase, cuantas: (w / 23).round())}'
    '<rect x="12" y="124" width="${n(w - 24)}" height="19" rx="6" fill="url(#cobre)" stroke="$tinta" stroke-width="3"/>'
    '<path d="M18 128H${n(w - 18)}" stroke="#F3C969" stroke-width="2.2" stroke-linecap="round"/>'
    '<g fill="#F3C969" stroke="$tinta" stroke-width="1"><circle cx="20" cy="136" r="1.8"/><circle cx="${n(w - 20)}" cy="136" r="1.8"/></g>'
    '<circle cx="44" cy="134" r="6.5" fill="#FFFFFF" stroke="$tinta" stroke-width="2"/>'
    '<path d="M44 134L47.5 130.5" stroke="#E8412C" stroke-width="1.8" stroke-linecap="round"/>'
    '${_perillas(w * .37, w * .77, 4, '#E8412C', 134)}',
  );
}

// ---------------------------------------------------------------------------
// Freidora (viewBox de [anchoFreidora]×180): 1 cazo de cobre, 2 freidora de
// acero y 3 freidora doble, con una o dos tinas.
// ---------------------------------------------------------------------------

/// Ancho del dibujo de la freidora según cuántas tinas lleva.
double anchoFreidora(int tinas) => tinas >= 2 ? 220 : 110;

/// Centro (x) de cada tina.
List<double> _centrosTinas(int tinas) =>
    tinas >= 2 ? const [73, 148] : const [55];

/// Zona de cada tina en el dibujo (donde van la canastilla y lo que se
/// fríe), del borde de arriba al aceite.
Rect tinaFreidora(int nivel, int tinas, int i) {
  final cx = _centrosTinas(tinas)[i];
  return nivel <= 1
      ? Rect.fromCenter(center: Offset(cx, 66), width: 58, height: 44)
      : Rect.fromLTRB(cx - 30, 40, cx + 30, 90);
}

/// La freidora. [canastillas] trae lo que se fríe en cada tina (dibujo de
/// 64×64), `null` si está vacía; sin [conCanastillas] no dibuja las
/// canastillas (en la partida van aparte, animadas).
String svgFreidora(
  int nivel, {
  int tinas = 2,
  List<String?> canastillas = const [],
  bool conCanastillas = true,
  double fase = 0,
}) {
  final w = anchoFreidora(tinas);
  final centros = _centrosTinas(tinas);
  final b = StringBuffer();
  final cazo = nivel <= 1;
  if (cazo) {
    _cazo(b, w, fase);
  } else {
    _freidoraAcero(b, w, centros, fase, doble: nivel >= 3);
  }
  for (var i = 0; i < centros.length; i++) {
    final cosa = i < canastillas.length ? canastillas[i] : null;
    final x = centros[i];
    if (cosa != null) {
      b.write(colocar(cosa, x, cazo ? 72 : 64, cazo ? .82 : .78));
      b.write(vapor(x, 48, (fase + i * .4) % 1, tam: .9));
    }
    if (!cazo && conCanastillas) _frenteCanastilla(b, x);
  }
  if (nivel >= 3) {
    b.write(destello(30, 52, 4.5) + destello(w - 26, 120, 4));
  }
  return documento('0 0 ${n(w)} 180', b.toString());
}

/// Burbujas del aceite alrededor de ([x], [y]); [fase] las cambia.
String _burbujas(double x, double y, double ancho, double fase) {
  final b = StringBuffer();
  const puntos = [
    (-.8, .2),
    (-.45, -.3),
    (-.1, .35),
    (.25, -.15),
    (.6, .3),
    (.85, -.25),
  ];
  for (var i = 0; i < puntos.length; i++) {
    final (dx, dy) = puntos[i];
    final f = (fase + i * .31) % 1;
    final r = 1.2 + 2.6 * (f < .7 ? f / .7 : 0);
    if (r < 1.3) continue;
    b.write(
      '<circle cx="${n(x + dx * ancho / 2)}" cy="${n(y + dy * 8)}" r="${n(r)}" fill="none" stroke="#FFFFFF" stroke-width="1.4" opacity=".75"/>',
    );
  }
  return b.toString();
}

void _cazo(StringBuffer b, double w, double fase) {
  final cx = w / 2;
  final rx = cx - 14;
  b.write(
    '<defs>'
    '<linearGradient id="cobreCazo" x1="0" y1="0" x2="1" y2="0"><stop offset="0" stop-color="#A8562A"/><stop offset=".35" stop-color="#E99A5A"/><stop offset="1" stop-color="#B0602C"/></linearGradient>'
    '<radialGradient id="aceite" cx=".5" cy=".5" r=".6"><stop offset="0" stop-color="#FFE27A"/><stop offset="1" stop-color="#E8A21C"/></radialGradient>'
    '</defs>'
    '<ellipse cx="${n(cx)}" cy="176" rx="${n(rx - 10)}" ry="4" fill="$tinta" opacity=".18"/>'
    '<path d="M${n(cx - rx * .5)} 142L${n(cx - rx * .64)} 176M${n(cx + rx * .5)} 142L${n(cx + rx * .64)} 176" stroke="$tinta" stroke-width="8" stroke-linecap="round"/>'
    '<path d="M${n(cx - rx * .5)} 142L${n(cx - rx * .64)} 176M${n(cx + rx * .5)} 142L${n(cx + rx * .64)} 176" stroke="#57504D" stroke-width="3.5" stroke-linecap="round"/>'
    '<ellipse cx="${n(cx)}" cy="162" rx="${n(rx * .4)}" ry="6" fill="#4A4442" stroke="$tinta" stroke-width="2.5"/>',
  );
  b.write(
    filaDeLlamas(
      cx - rx * .3,
      cx + rx * .3,
      162,
      18,
      fase,
      cuantas: w > 150 ? 6 : 4,
    ),
  );
  b.write(
    '<path d="M16 84C2 84 2 104 16 102M${n(w - 16)} 84C${n(w - 2)} 84 ${n(w - 2)} 104 ${n(w - 16)} 102" fill="none" stroke="$tinta" stroke-width="8" stroke-linecap="round"/>'
    '<path d="M16 84C2 84 2 104 16 102M${n(w - 16)} 84C${n(w - 2)} 84 ${n(w - 2)} 104 ${n(w - 16)} 102" fill="none" stroke="#C8763E" stroke-width="3.5" stroke-linecap="round"/>'
    '<path d="M14 76C14 122 ${n(14 + rx * .3)} 152 ${n(cx)} 152C${n(w - 14 - rx * .3)} 152 ${n(w - 14)} 122 ${n(w - 14)} 76Z" fill="url(#cobreCazo)" stroke="$tinta" stroke-width="3" stroke-linejoin="round"/>'
    '<g fill="#F6B47E" opacity=".45"><ellipse cx="${n(cx - rx * .65)}" cy="112" rx="5" ry="3"/><ellipse cx="${n(cx - rx * .3)}" cy="132" rx="5" ry="3"/>'
    '<ellipse cx="${n(cx + rx * .2)}" cy="128" rx="5" ry="3"/><ellipse cx="${n(cx + rx * .6)}" cy="112" rx="5" ry="3"/></g>'
    '<path d="M${n(14 + rx * .2)} 92C${n(16 + rx * .25)} 116 ${n(14 + rx * .45)} 134 ${n(14 + rx * .7)} 142" stroke="#FFFFFF" stroke-width="4" fill="none" stroke-linecap="round" opacity=".35"/>'
    '<ellipse cx="${n(cx)}" cy="76" rx="${n(rx)}" ry="24" fill="#F2B27A" stroke="$tinta" stroke-width="3"/>'
    '<ellipse cx="${n(cx)}" cy="78" rx="${n(rx - 10)}" ry="19" fill="url(#aceite)" stroke="$tinta" stroke-width="2"/>'
    '<path d="M${n(cx - rx * .6)} 72C${n(cx - rx * .3)} 64 ${n(cx + rx * .3)} 64 ${n(cx + rx * .6)} 72" stroke="#FFFFFF" stroke-width="2" fill="none" stroke-linecap="round" opacity=".45"/>',
  );
  b.write(_burbujas(cx, 80, rx * 1.6, fase));
}

void _freidoraAcero(
  StringBuffer b,
  double w,
  List<double> centros,
  double fase, {
  required bool doble,
}) {
  final dos = centros.length >= 2;
  b.write(
    '<defs>'
    '<linearGradient id="acero" x1="0" y1="0" x2="0" y2="1"><stop offset="0" stop-color="#EEF3F5"/><stop offset="1" stop-color="#B4BEC3"/></linearGradient>'
    '<linearGradient id="acero2" x1="0" y1="0" x2="0" y2="1"><stop offset="0" stop-color="#DDE4E7"/><stop offset="1" stop-color="#A2ADB3"/></linearGradient>'
    '<linearGradient id="aceiteTina" x1="0" y1="0" x2="0" y2="1"><stop offset="0" stop-color="#FFE27A"/><stop offset="1" stop-color="#E39A16"/></linearGradient>'
    '</defs>'
    '<ellipse cx="${n(w / 2)}" cy="177" rx="${n(w / 2 - 10)}" ry="4" fill="$tinta" opacity=".18"/>'
    '<rect x="26" y="162" width="12" height="14" rx="3" fill="#8E989D" stroke="$tinta" stroke-width="2.5"/>'
    '<rect x="${n(w - 38)}" y="162" width="12" height="14" rx="3" fill="#8E989D" stroke="$tinta" stroke-width="2.5"/>',
  );
  if (doble) {
    b.write(
      '<path d="M${n(w * .25)} 8V16M${n(w * .75)} 8V16" stroke="$tinta" stroke-width="5" stroke-linecap="round"/>'
      '<path d="M${n(w * .25)} 8V16M${n(w * .75)} 8V16" stroke="#D9DFE2" stroke-width="2.2" stroke-linecap="round"/>'
      '<rect x="${n(w * .18)}" y="1" width="${n(w * .64)}" height="9" rx="4.5" fill="#E8412C" stroke="$tinta" stroke-width="2.5"/>'
      '<path d="M${n(w * .22)} 4.5H${n(w * .78)}" stroke="#FFC229" stroke-width="2" stroke-linecap="round"/>'
      '<path d="M8 98V44q0-8 8-8h6v62Z" fill="url(#acero)" stroke="$tinta" stroke-width="2.5" stroke-linejoin="round"/>'
      '<path d="M${n(w - 8)} 98V44q0-8-8-8h-6v62Z" fill="url(#acero)" stroke="$tinta" stroke-width="2.5" stroke-linejoin="round"/>',
    );
  }
  b.write(
    '<rect x="24" y="14" width="${n(w - 48)}" height="32" rx="6" fill="url(#acero)" stroke="$tinta" stroke-width="3"/>'
    '<path d="M32 20H${n(w * .6)}" stroke="#FFFFFF" stroke-width="2.5" stroke-linecap="round" opacity=".8"/>',
  );
  if (doble) {
    final ancho = dos ? 72.0 : 40.0;
    final x0 = w / 2 - ancho / 2;
    b.write(
      '<rect x="${n(x0)}" y="20" width="${n(ancho)}" height="20" rx="4" fill="#12171A" stroke="$tinta" stroke-width="2"/>'
      '<rect x="${n(x0 + 6)}" y="26" width="${n(dos ? 26 : 22)}" height="3.5" rx="1.5" fill="#6CBF3A"/>'
      '<circle cx="${n(x0 + 10)}" cy="34" r="1.8" fill="#6CBF3A"/>',
    );
    if (dos) {
      b.write(
        '<rect x="${n(x0 + 40)}" y="26" width="18" height="3.5" rx="1.5" fill="#FFC229"/><circle cx="${n(x0 + 44)}" cy="34" r="1.8" fill="#FFC229"/>',
      );
    }
  }
  b.write(
    '<path d="M16 98L30 44H${n(w - 30)}L${n(w - 16)} 98Z" fill="#C9D3D8" stroke="$tinta" stroke-width="3" stroke-linejoin="round"/>',
  );
  for (final cx in centros) {
    b.write(
      '<path d="M${n(cx - 36)} 92L${n(cx - 29)} 52H${n(cx + 29)}L${n(cx + 36)} 92Z" fill="#5E676C" stroke="$tinta" stroke-width="2.5" stroke-linejoin="round"/>'
      '<path d="M${n(cx - 32)} 89L${n(cx - 26.5)} 62H${n(cx + 26.5)}L${n(cx + 32)} 89Z" fill="url(#aceiteTina)"/>',
    );
    b.write(_burbujas(cx, 78, 58, (fase + cx / 100) % 1));
  }
  b.write(
    '<rect x="16" y="98" width="${n(w - 32)}" height="66" rx="8" fill="url(#acero2)" stroke="$tinta" stroke-width="3"/>'
    '<path d="M24 104H${n(w - 24)}" stroke="#FFFFFF" stroke-width="2" stroke-linecap="round" opacity=".6"/>',
  );
  if (dos) {
    b.write(
      '<rect x="96" y="114" width="44" height="40" rx="4" fill="none" stroke="#7E888D" stroke-width="2.5"/>'
      '<path d="M108 120h20" stroke="#7E888D" stroke-width="3" stroke-linecap="round"/>'
      '<path d="M154 122h32M154 130h32M154 138h32" stroke="#7E888D" stroke-width="3" stroke-linecap="round"/>',
    );
  }
  final perillas = dos && doble ? const [38.0, 66.0] : const [40.0];
  for (final x in perillas) {
    b.write(
      '<circle cx="${n(x)}" cy="124" r="8" fill="#2B2725" stroke="$tinta" stroke-width="2"/>'
      '<path d="M${n(x)} 119.5V123" stroke="#FFFFFF" stroke-width="2" stroke-linecap="round"/>',
    );
  }
  final luz = doble ? '#6CBF3A' : '#FF8A1F';
  for (final x in doble ? perillas : [dos ? 68.0 : 70.0]) {
    final y = doble ? 146.0 : 124.0;
    b.write(
      '<circle cx="${n(x)}" cy="${n(y)}" r="7" fill="$luz" opacity=".3"/>'
      '<circle cx="${n(x)}" cy="${n(y)}" r="4" fill="$luz" stroke="$tinta" stroke-width="1.5"/>',
    );
  }
  if (doble) {
    b.write(
      '<path d="M16 156H${n(w - 16)}" stroke="#D9DFE2" stroke-width="3"/>',
    );
  }
}

/// Canastilla con su mango (para las tarjetas; en la partida la dibuja un
/// widget animado).
void _frenteCanastilla(StringBuffer b, double x) {
  final x0 = x - 30, x1 = x + 30;
  final malla = StringBuffer();
  for (var k = x0 + 6; k < x1; k += 6) {
    malla.write('M${n(k)} 66v12');
  }
  b.write(
    '<path d="M${n(x)} 58L${n(x - 1)} 34" stroke="$tinta" stroke-width="5" stroke-linecap="round"/>'
    '<path d="M${n(x)} 58L${n(x - 1)} 34" stroke="#D9DFE2" stroke-width="2.4" stroke-linecap="round"/>'
    '<rect x="${n(x - 6)}" y="20" width="11" height="17" rx="3" fill="#E8412C" stroke="$tinta" stroke-width="2"/>'
    '<path d="$malla" stroke="#5A6469" stroke-width="1.3" opacity=".85"/>'
    '<path d="M${n(x0)} 72H${n(x1)}" stroke="#5A6469" stroke-width="1.3" opacity=".85"/>'
    '<rect x="${n(x0)}" y="64" width="60" height="15" rx="3" fill="none" stroke="$tinta" stroke-width="2.4"/>'
    '<path d="M${n(x0)} 64H${n(x1)}" stroke="#D9DFE2" stroke-width="2"/>',
  );
}

/// Papas sueltas, como se ven dentro de la canastilla o flotando en el
/// aceite (dibujo de 64×64).
String papasEnCanastilla(double punto) {
  final c = mezclaPunto(punto, 0xF7E9BC, 0xFFC229, 0x4A3020);
  final c2 = oscuro(c, .1);
  const palitos = [
    (14.0, -20.0, 26.0),
    (22.0, -9.0, 31.0),
    (29.0, 3.0, 29.0),
    (36.0, -4.0, 33.0),
    (43.0, 11.0, 28.0),
    (50.0, 21.0, 24.0),
  ];
  final b = StringBuffer();
  for (var i = 0; i < palitos.length; i++) {
    final (x, giro, alto) = palitos[i];
    b.write(
      '<rect x="${n(x)}" y="${n(46 - alto)}" width="7" height="${n(alto)}" rx="2" '
      'transform="rotate(${n(giro)} ${n(x + 3.5)} 46)" fill="${i.isEven ? c : c2}" stroke="$tinta" stroke-width="1.8"/>',
    );
  }
  b.write(
    '<g stroke="#FFFFFF" stroke-width="1.5" stroke-linecap="round" opacity=".45"><path d="M25 20l-1 9M38 16v9"/></g>',
  );
  return b.toString();
}

/// Aros de cebolla para la canastilla (los mismos del ingrediente).
String arosEnCanastilla(double punto) =>
    cuerpoIngrediente(Ingrediente.aros, punto: punto);

// ---------------------------------------------------------------------------
// Aguas frescas: el recipiente de cada agua (viewBox 64×64). 1 jarra de
// barro, 2 vitrolero y 3 despachador con hielo.
// ---------------------------------------------------------------------------

/// El recipiente de un agua fresca de color [liquido].
String svgRecipienteAgua(int nivel, String liquido) =>
    documento('0 0 64 64', cuerpoRecipienteAgua(nivel, liquido));

String cuerpoRecipienteAgua(int nivel, String liquido) => switch (nivel) {
  1 =>
    '<path d="M18 14h28c0 6-4 8-4 10 8 4 12 12 12 20 0 10-9 16-22 16S10 54 10 44c0-8 4-16 12-20 0-2-4-4-4-10z" fill="#C8703F" stroke="$tinta" stroke-width="2.5" stroke-linejoin="round"/>'
        '<path d="M50 30c8-2 10 10 2 14" fill="none" stroke="$tinta" stroke-width="6" stroke-linecap="round"/>'
        '<path d="M50 30c8-2 10 10 2 14" fill="none" stroke="#C8703F" stroke-width="2.8" stroke-linecap="round"/>'
        '<ellipse cx="32" cy="14" rx="14" ry="4" fill="$liquido" stroke="$tinta" stroke-width="2.5"/>'
        '<path d="M14 42q18 6 36 0" stroke="#FFF3D6" stroke-width="3" fill="none" stroke-linecap="round"/>'
        '<g fill="#FFF3D6"><circle cx="22" cy="49" r="2"/><circle cx="32" cy="51" r="2"/><circle cx="42" cy="49" r="2"/></g>'
        '<path d="M16 32c2-4 5-6 8-7" stroke="#FFFFFF" stroke-width="2.4" fill="none" stroke-linecap="round" opacity=".4"/>',
  2 =>
    '<rect x="13" y="10" width="38" height="46" rx="11" fill="#EAF6F8" stroke="$tinta" stroke-width="2.5"/>'
        '<path d="M15 22h34v24c0 6-4 9-10 9H25c-6 0-10-3-10-9z" fill="$liquido"/>'
        '<rect x="13" y="10" width="38" height="46" rx="11" fill="none" stroke="$tinta" stroke-width="2.5"/>'
        '<rect x="17" y="4" width="30" height="9" rx="3.5" fill="#17B2A6" stroke="$tinta" stroke-width="2.5"/>'
        '<path d="M19 22v24" stroke="#FFFFFF" stroke-width="3" stroke-linecap="round" opacity=".55"/>'
        '<rect x="28" y="55" width="8" height="7" rx="2" fill="#9DABB3" stroke="$tinta" stroke-width="2"/>',
  _ =>
    '<defs><linearGradient id="cromoAgua" x1="0" y1="0" x2="0" y2="1"><stop offset="0" stop-color="#F7FAFB"/><stop offset="1" stop-color="#A3AFB5"/></linearGradient></defs>'
        '<rect x="9" y="8" width="46" height="44" rx="12" fill="#EAF6F8" stroke="$tinta" stroke-width="2.5"/>'
        '<path d="M11 18h42v24c0 6-4 9-10 9H21c-6 0-10-3-10-9z" fill="$liquido"/>'
        '<g fill="#FFFFFF" fill-opacity=".6" stroke="#FFFFFF" stroke-width="1"><rect x="18" y="22" width="9" height="8" rx="2" transform="rotate(-12 22 26)"/><rect x="34" y="26" width="9" height="8" rx="2" transform="rotate(10 38 30)"/><rect x="25" y="34" width="8" height="7" rx="2"/></g>'
        '<rect x="9" y="8" width="46" height="44" rx="12" fill="none" stroke="$tinta" stroke-width="2.5"/>'
        '<rect x="12" y="2" width="40" height="9" rx="3.5" fill="url(#cromoAgua)" stroke="$tinta" stroke-width="2.5"/>'
        '<path d="M15 20v22" stroke="#FFFFFF" stroke-width="3" stroke-linecap="round" opacity=".55"/>'
        '<rect x="6" y="50" width="52" height="8" rx="3" fill="url(#cromoAgua)" stroke="$tinta" stroke-width="2.5"/>'
        '<path d="M32 58v4" stroke="$tinta" stroke-width="6" stroke-linecap="round"/>'
        '<path d="M28 57h8" stroke="#E8412C" stroke-width="4" stroke-linecap="round"/>'
        '${destello(50, 12, 3)}',
};

/// Tarjeta de las aguas (viewBox 160×100): dos recipientes con su vaso.
String svgAguas(int nivel) {
  final b = StringBuffer();
  for (final (x, liquido, bebida) in const [
    (8.0, '#F3E9D2', Ingrediente.horchata),
    (84.0, '#B0245A', Ingrediente.jamaica),
  ]) {
    b.write(
      '<g transform="translate(${n(x)} 0) scale(1.06)">${cuerpoRecipienteAgua(nivel, liquido)}</g>'
      '<g transform="translate(${n(x + 18)} 62) scale(.55)">${cuerpoIngrediente(bebida, llenado: .8)}</g>',
    );
  }
  if (nivel >= 3) b.write(destello(150, 8, 4));
  return documento('0 0 160 100', b.toString());
}

// ---------------------------------------------------------------------------
// Toldo y letrero del truck (tarjetas, viewBox 160×100).
// ---------------------------------------------------------------------------

/// El toldo: 1 lona sencilla, 2 toldo de rayas y 3 toldo con ventilador.
String svgToldo(int nivel) {
  final b = StringBuffer(
    '<ellipse cx="80" cy="96" rx="64" ry="3" fill="$tinta" opacity=".15"/>'
    '<path d="M16 30V94M144 30V94" stroke="$tinta" stroke-width="7" stroke-linecap="round"/>'
    '<path d="M16 30V94M144 30V94" stroke="#B5652B" stroke-width="3.5" stroke-linecap="round"/>',
  );
  if (nivel <= 1) {
    b.write(
      '<path d="M10 26L80 14L150 26L146 46Q80 38 14 46Z" fill="#F3E3C0" stroke="$tinta" stroke-width="3" stroke-linejoin="round"/>'
      '<rect x="96" y="24" width="18" height="12" rx="2" fill="#D9C49A" stroke="$tinta" stroke-width="1.6" transform="rotate(-6 105 30)"/>'
      '<path d="M100 27l10 6M100 33l10-6" stroke="#8A5A3C" stroke-width="1.2"/>'
      '<path d="M14 46L6 60M146 46L154 60" stroke="#8A5A3C" stroke-width="2" stroke-linecap="round"/>',
    );
    return documento('0 0 160 100', b.toString());
  }
  final largo = nivel >= 3 ? 52.0 : 44.0;
  const paso = 144 / 12;
  final festones = StringBuffer('M8 24H152V${n(largo)}');
  for (var i = 0; i < 12; i++) {
    festones.write('q-${n(paso / 2)} 9 -${n(paso)} 0');
  }
  festones.write('Z');
  b.write(
    '<path d="$festones" fill="#FFF3D6" stroke="$tinta" stroke-width="3" stroke-linejoin="round"/>',
  );
  for (var i = 1; i < 12; i += 2) {
    final x = 8 + paso * i;
    b.write(
      '<path d="M${n(x)} 24h${n(paso)}V${n(largo)}q-${n(paso / 2)} 9 -${n(paso)} 0Z" fill="#E8412C"/>',
    );
  }
  b.write(
    '<path d="$festones" fill="none" stroke="$tinta" stroke-width="3" stroke-linejoin="round"/>'
    '<path d="M6 24H154" stroke="$tinta" stroke-width="5" stroke-linecap="round"/>',
  );
  if (nivel >= 3) {
    b.write(
      '<path d="M10 66Q80 80 150 66" fill="none" stroke="$tinta" stroke-width="1.6"/>',
    );
    const colores = ['#FFC229', '#E4157A', '#17B2A6', '#6CBF3A'];
    for (var i = 0; i < 7; i++) {
      final x = 20 + i * 20.0;
      final t = (x - 80) / 70;
      final y = 66 + 7 * (1 - t * t) + 1;
      b.write(
        '<circle cx="${n(x)}" cy="${n(y + 3)}" r="3.4" fill="${colores[i % 4]}" stroke="$tinta" stroke-width="1.4"/>',
      );
    }
    b.write(
      '<g transform="translate(118 74)"><path d="M0 0V-12" stroke="$tinta" stroke-width="3"/>'
      '<circle cy="-16" r="9" fill="#EAF6F8" stroke="$tinta" stroke-width="2"/>'
      '<path d="M0-16l-7-3M0-16l5-6M0-16l3 7" stroke="#17B2A6" stroke-width="3" stroke-linecap="round"/>'
      '<circle cy="-16" r="2" fill="$tinta"/></g>',
    );
  }
  return documento('0 0 160 100', b.toString());
}

/// El letrero: 1 cartulina a mano, 2 letrero pintado y 3 letrero de neón.
String svgLetrero(int nivel) {
  final b = StringBuffer();
  switch (nivel) {
    case 1:
      b.write(
        '<g transform="rotate(-4 80 50)">'
        '<rect x="22" y="18" width="116" height="64" rx="3" fill="#D9B07A" stroke="$tinta" stroke-width="3"/>'
        '<path d="M34 38q10-8 20 0t20 0 20 0 20 0M38 56q12-6 24 0t24 0 24 0M52 70h56" fill="none" stroke="$tinta" stroke-width="3.5" stroke-linecap="round"/>'
        '<rect x="70" y="12" width="22" height="10" fill="#F6EFD8" opacity=".85" transform="rotate(5 81 17)"/>'
        '</g>',
      );
    case 2:
      b.write(
        '<path d="M44 8L58 20M116 8L102 20" stroke="$tinta" stroke-width="2.4"/>'
        '<rect x="14" y="18" width="132" height="70" rx="10" fill="#B5652B" stroke="$tinta" stroke-width="3"/>'
        '<rect x="22" y="26" width="116" height="54" rx="6" fill="#FFF3D6" stroke="$tinta" stroke-width="2.4"/>'
        '<path d="M30 34h100M30 72h100" stroke="#E8412C" stroke-width="2.4" stroke-dasharray="6 4"/>'
        '<g transform="translate(58 34) scale(.68)">${cuerpoIngrediente(Ingrediente.panArriba)}</g>'
        '<path d="M34 56q8-6 16 0M110 56q8-6 16 0" stroke="#17B2A6" stroke-width="3" fill="none" stroke-linecap="round"/>',
      );
    default:
      b.write(
        '<path d="M44 6L58 18M116 6L102 18" stroke="$tinta" stroke-width="2.4"/>'
        '<rect x="12" y="16" width="136" height="74" rx="12" fill="#2B1838" stroke="$tinta" stroke-width="3"/>'
        '<path d="M44 66Q44 34 80 34T116 66Z" fill="none" stroke="#FF5FB0" stroke-width="9" opacity=".25"/>'
        '<path d="M44 66Q44 34 80 34T116 66Z" fill="none" stroke="#FF9AD0" stroke-width="3.5" stroke-linejoin="round"/>'
        '<path d="M40 74H120" stroke="#3FE0D0" stroke-width="9" stroke-linecap="round" opacity=".25"/>'
        '<path d="M40 74H120" stroke="#9AF5EC" stroke-width="3.5" stroke-linecap="round"/>'
        '<g fill="#FFE38A" stroke="$tinta" stroke-width="1">'
        '<circle cx="22" cy="26" r="2.6"/><circle cx="138" cy="26" r="2.6"/><circle cx="22" cy="80" r="2.6"/><circle cx="138" cy="80" r="2.6"/>'
        '<circle cx="80" cy="22" r="2.6"/><circle cx="80" cy="84" r="2.6"/></g>'
        '${destello(140, 12, 4)}',
      );
  }
  return documento('0 0 160 100', b.toString());
}

// ---------------------------------------------------------------------------
// En la partida la freidora solo se ve de arriba (el cazo o la tina; el
// gabinete queda tras la barra), como la parrilla, pero del mismo alto que la
// plancha y las aguas: llena el alto de la fila de atrás (pedidos del
// usuario). Una sola tina: en cada nivel se fríe una sola cosa.
// ---------------------------------------------------------------------------

/// Tamaño del dibujo de la freidora vista de arriba.
const tamanoFreidoraArriba = Size(94, 100);

/// Zona de la tina (canastilla y lo que se fríe) en la freidora vista de
/// arriba.
Rect tinaArriba(int nivel) => nivel <= 1
    ? Rect.fromCenter(center: const Offset(47, 30), width: 60, height: 40)
    : const Rect.fromLTRB(17, 28, 77, 84);

/// La freidora vista de arriba (sin la canastilla: va aparte, animada).
String svgFreidoraArriba(int nivel, {double fase = 0}) {
  final w = tamanoFreidoraArriba.width;
  final cx = w / 2;
  final b = StringBuffer();
  if (nivel <= 1) {
    // El cazo hondo, como el de la tarjeta pero sin el anafre.
    const rx = 41.0;
    b.write(
      '<defs>'
      '<linearGradient id="cobreArriba" x1="0" y1="0" x2="1" y2="0"><stop offset="0" stop-color="#A8562A"/><stop offset=".35" stop-color="#E99A5A"/><stop offset="1" stop-color="#B0602C"/></linearGradient>'
      '<radialGradient id="aceiteArriba" cx=".5" cy=".5" r=".6"><stop offset="0" stop-color="#FFE27A"/><stop offset="1" stop-color="#E8A21C"/></radialGradient>'
      '</defs>'
      '<path d="M10 32C2 32 2 48 10 46M${n(w - 10)} 32C${n(w - 2)} 32 ${n(w - 2)} 48 ${n(w - 10)} 46" fill="none" stroke="$tinta" stroke-width="7" stroke-linecap="round"/>'
      '<path d="M10 32C2 32 2 48 10 46M${n(w - 10)} 32C${n(w - 2)} 32 ${n(w - 2)} 48 ${n(w - 10)} 46" fill="none" stroke="#C8763E" stroke-width="3" stroke-linecap="round"/>'
      '<path d="M6 26C6 66 ${n(6 + rx * .3)} 98 ${n(cx)} 98C${n(w - 6 - rx * .3)} 98 ${n(w - 6)} 66 ${n(w - 6)} 26Z" fill="url(#cobreArriba)" stroke="$tinta" stroke-width="3" stroke-linejoin="round"/>'
      '<g fill="#F6B47E" opacity=".45"><ellipse cx="${n(cx - rx * .65)}" cy="56" rx="4.5" ry="2.7"/><ellipse cx="${n(cx - rx * .3)}" cy="80" rx="4.5" ry="2.7"/>'
      '<ellipse cx="${n(cx + rx * .2)}" cy="76" rx="4.5" ry="2.7"/><ellipse cx="${n(cx + rx * .6)}" cy="56" rx="4.5" ry="2.7"/></g>'
      '<path d="M${n(6 + rx * .2)} 40C${n(8 + rx * .25)} 62 ${n(6 + rx * .45)} 80 ${n(6 + rx * .7)} 90" stroke="#FFFFFF" stroke-width="3.5" fill="none" stroke-linecap="round" opacity=".35"/>'
      '<ellipse cx="${n(cx)}" cy="26" rx="${n(rx)}" ry="22" fill="#F2B27A" stroke="$tinta" stroke-width="3"/>'
      '<ellipse cx="${n(cx)}" cy="28" rx="${n(rx - 9)}" ry="17" fill="url(#aceiteArriba)" stroke="$tinta" stroke-width="2"/>'
      '<path d="M${n(cx - rx * .6)} 22C${n(cx - rx * .3)} 14 ${n(cx + rx * .3)} 14 ${n(cx + rx * .6)} 22" stroke="#FFFFFF" stroke-width="2" fill="none" stroke-linecap="round" opacity=".45"/>',
    );
    b.write(_burbujas(cx, 30, rx * 1.5, fase));
    return documento('0 0 ${n(w)} 100', b.toString());
  }
  final doble = nivel >= 3;
  b.write(
    '<defs>'
    '<linearGradient id="aceroArriba" x1="0" y1="0" x2="0" y2="1"><stop offset="0" stop-color="#EEF3F5"/><stop offset="1" stop-color="#B4BEC3"/></linearGradient>'
    '<linearGradient id="aceiteArriba" x1="0" y1="0" x2="0" y2="1"><stop offset="0" stop-color="#FFE27A"/><stop offset="1" stop-color="#E39A16"/></linearGradient>'
    '</defs>',
  );
  if (doble) {
    b.write(
      '<rect x="${n(w * .15)}" y="1" width="${n(w * .7)}" height="8" rx="4" fill="#E8412C" stroke="$tinta" stroke-width="2.5"/>'
      '<path d="M${n(w * .2)} 4.5H${n(w * .8)}" stroke="#FFC229" stroke-width="2" stroke-linecap="round"/>'
      '<path d="M2 92V20q0-6 6-6h3v78Z" fill="url(#aceroArriba)" stroke="$tinta" stroke-width="2.5" stroke-linejoin="round"/>'
      '<path d="M${n(w - 2)} 92V20q0-6-6-6h-3v78Z" fill="url(#aceroArriba)" stroke="$tinta" stroke-width="2.5" stroke-linejoin="round"/>',
    );
  }
  b.write(
    '<rect x="8" y="10" width="${n(w - 16)}" height="28" rx="6" fill="url(#aceroArriba)" stroke="$tinta" stroke-width="3"/>'
    '<path d="M15 16H${n(w * .6)}" stroke="#FFFFFF" stroke-width="2.5" stroke-linecap="round" opacity=".8"/>',
  );
  if (doble) {
    b.write(
      '<rect x="${n(cx - 18)}" y="15" width="36" height="17" rx="4" fill="#12171A" stroke="$tinta" stroke-width="2"/>'
      '<rect x="${n(cx - 13)}" y="20" width="20" height="3.5" rx="1.5" fill="#6CBF3A"/>'
      '<circle cx="${n(cx - 9)}" cy="27.5" r="1.8" fill="#6CBF3A"/>',
    );
  }
  b.write(
    '<path d="M4 92L12 34H${n(w - 12)}L${n(w - 4)} 92Z" fill="#C9D3D8" stroke="$tinta" stroke-width="3" stroke-linejoin="round"/>'
    '<path d="M${n(cx - 36)} 88L${n(cx - 29)} 40H${n(cx + 29)}L${n(cx + 36)} 88Z" fill="#5E676C" stroke="$tinta" stroke-width="2.5" stroke-linejoin="round"/>'
    '<path d="M${n(cx - 32)} 85L${n(cx - 26.5)} 50H${n(cx + 26.5)}L${n(cx + 32)} 85Z" fill="url(#aceiteArriba)"/>'
    '${_burbujas(cx, 72, 56, fase)}'
    '<rect x="1.5" y="89" width="${n(w - 3)}" height="10" rx="3" fill="url(#aceroArriba)" stroke="$tinta" stroke-width="2.5"/>'
    '<circle cx="${n(cx)}" cy="94" r="2.6" fill="${doble ? '#6CBF3A' : '#FF8A1F'}" stroke="$tinta" stroke-width="1.2"/>',
  );
  if (doble) b.write(destello(14, 22, 3.5) + destello(w - 14, 60, 3));
  return documento('0 0 ${n(w)} 100', b.toString());
}

/// Ancho del dibujo de la estación de aguas que mejor llena su lugar.
double anchoAguasPara(double anchoCaja, double altoCaja) =>
    ((150 * anchoCaja / altoCaja).clamp(110.0, 320.0) / 10).round() * 10.0;

/// Centro de cada vaso de la estación de aguas de [ancho] con [aguas]
/// recipientes (el vaso mide 60, justo debajo de la repisa).
Offset vasoDeAguas(double ancho, int aguas, int i) =>
    Offset(ancho * (i + .5) / aguas, 113);

/// La estación de aguas: un recipiente por agua (jarra, vitrolero o
/// despachador) sobre su base, con el lugar del vaso abajo. Los vasos van
/// aparte (se llenan con el tiempo).
String svgEstacionAguas(
  int nivel,
  List<String> liquidos, {
  double ancho = 200,
}) {
  final w = ancho;
  final cuantas = liquidos.isEmpty ? 1 : liquidos.length;
  final e = ((w / cuantas) / 64).clamp(.8, 1.32);
  final b = StringBuffer(
    '<defs><linearGradient id="cromoBase" x1="0" y1="0" x2="0" y2="1"><stop offset="0" stop-color="#F7FAFB"/><stop offset="1" stop-color="#A3AFB5"/></linearGradient></defs>',
  );
  // Base donde descansan los vasos.
  b.write(switch (nivel) {
    1 =>
      '<rect x="2" y="138" width="${n(w - 4)}" height="10" rx="3" fill="#B5652B" stroke="$tinta" stroke-width="2.5"/>'
          '<path d="M8 142H${n(w - 8)}" stroke="#D9894E" stroke-width="2" stroke-linecap="round"/>',
    2 =>
      '<rect x="2" y="138" width="${n(w - 4)}" height="9" rx="3" fill="#C9D3D8" stroke="$tinta" stroke-width="2.5"/>'
          '<path d="M10 142.5H${n(w - 10)}" stroke="#8E989D" stroke-width="2" stroke-dasharray="4 3"/>',
    _ =>
      '<rect x="2" y="136" width="${n(w - 4)}" height="12" rx="4" fill="url(#cromoBase)" stroke="$tinta" stroke-width="2.5"/>'
          '<path d="M10 142H${n(w - 10)}" stroke="#6E777C" stroke-width="2" stroke-dasharray="4 3"/>',
  });
  // Repisa de los recipientes.
  final repisa = 6 + 64 * e - 6;
  b.write(switch (nivel) {
    1 =>
      '<rect x="2" y="${n(repisa)}" width="${n(w - 4)}" height="9" rx="3" fill="#B5652B" stroke="$tinta" stroke-width="2.5"/>',
    2 =>
      '<rect x="2" y="${n(repisa)}" width="${n(w - 4)}" height="8" rx="3" fill="#C9D3D8" stroke="$tinta" stroke-width="2.5"/>',
    _ =>
      '<rect x="2" y="${n(repisa - 2)}" width="${n(w - 4)}" height="11" rx="4" fill="url(#cromoBase)" stroke="$tinta" stroke-width="2.5"/>'
          '${[for (var k = 0; k < 6; k++) '<circle cx="${n(w * (k + .5) / 6)}" cy="${n(repisa + 3.5)}" r="1.8" fill="#FFE38A"/>'].join()}',
  });
  for (var i = 0; i < liquidos.length; i++) {
    final x = w * (i + .5) / cuantas;
    b.write(
      '<g transform="translate(${n(x - 32 * e)} 4) scale(${e.toStringAsFixed(3)})">${cuerpoRecipienteAgua(nivel, liquidos[i])}</g>',
    );
  }
  if (nivel >= 3) b.write(destello(w - 10, 8, 4));
  return documento('0 0 ${n(w)} 150', b.toString());
}
