import 'dart:math' as math;

import 'arte_comun.dart';
import 'cocina/svg_barra.dart';
import 'svg_fiesta.dart';

/// Los lugares de la colonia: cada pantalla pasa en uno.
enum Lugar {
  /// Tu calle, de día.
  calle,

  /// Tu calle, de noche.
  noche,

  /// La plaza, de día y de noche con sus foquitos.
  plaza,
  plazaNoche,

  /// El taller donde se arregla el equipo y se pinta el truck.
  taller,

  /// La fonda de los pizarrones con el menú.
  fonda,

  /// El puesto de la tienda.
  tianguis,

  /// Donde se arma el chef.
  vestidor,

  /// Tu barra vista de frente, con la calle atrás.
  barra,
}

/// A qué distancia de la orilla de abajo empieza el piso donde se para la
/// gente en cada lugar (el truck y los chefs se apoyan ahí).
const pisoCalle = 102.0;
const pisoPlaza = 128.0;
const pisoTaller = 84.0;
const pisoFonda = 160.0;
const pisoVestidor = 72.0;
const altoBarraDeFrente = 92.0;

final _lugares = <(Lugar, int, int), String>{};

/// El dibujo de un lugar a la medida de la pantalla ([w] × [h]): el piso va
/// pegado abajo y lo demás crece hacia arriba y a los lados.
String svgLugar(Lugar lugar, double w, double h) => _lugares.putIfAbsent((
  lugar,
  w.round(),
  h.round(),
), () => documento('0 0 ${n(w)} ${n(h)}', _cuerpo(lugar, w, h)));

String _cuerpo(Lugar lugar, double w, double h) => switch (lugar) {
  Lugar.calle => _calle(w, h, h - pisoCalle),
  Lugar.noche => _calle(w, h, h - 70, noche: true, papel: false),
  Lugar.plaza => _plaza(w, h, noche: false),
  Lugar.plazaNoche =>
    '${_plaza(w, h, noche: true)}<rect width="${n(w)}" height="${n(h)}" fill="#1B1046" opacity=".25"/>${focosColgados(16, w - 16, 52, 14)}',
  Lugar.taller => _taller(w, h),
  Lugar.fonda => _fonda(w, h),
  Lugar.tianguis => _tianguis(w, h),
  Lugar.vestidor => _vestidor(w, h),
  Lugar.barra =>
    '${_calle(w, h, h - altoBarraDeFrente - 6)}'
        '${incrustar(svgBarra('talavera', ancho: w), 0, h - altoBarraDeFrente, w, altoZona)}'
        '${_filoDeBarra(w, h - altoBarraDeFrente - 5)}',
};

/// La madera donde se recarga el cliente, como en la partida.
String _filoDeBarra(double w, double y) =>
    '<rect y="${n(y + 10)}" width="${n(w)}" height="4" fill="#5A2A0E" opacity=".22"/>'
    '<rect y="${n(y)}" width="${n(w)}" height="10" fill="#D99A55"/>'
    '<rect y="${n(y + 6)}" width="${n(w)}" height="4" fill="#B26F35"/>'
    '<rect y="${n(y)}" width="${n(w)}" height="2" fill="#FFF1D6"/>';

String _nube(double x, double y, double s, [double o = .9]) => mover(
  x,
  y,
  s,
  '<g fill="#FFFFFF" opacity="$o"><ellipse rx="34" ry="11"/><circle cx="-12" cy="-8" r="13"/><circle cx="8" cy="-12" r="17"/><circle cx="24" cy="-4" r="10"/></g>',
);

/// Una casa de [w] de ancho, con el techo en [y] y el piso en [pie].
String _casa(
  double x,
  double y,
  double w,
  String color,
  double pie, {
  required bool balcon,
  required bool noche,
}) {
  final vidrio = noche ? '#FFD87A' : '#5F8C98';
  final marco = noche ? '#FFF0C0' : '#FFF8EA';
  final b = StringBuffer(
    '<rect x="${n(x)}" y="${n(y)}" width="${n(w)}" height="${n(pie - y)}" fill="$color"/>'
    '<rect x="${n(x)}" y="${n(y)}" width="${n(w)}" height="${n(pie - y)}" fill="url(#luzArriba)" opacity=".5"/>'
    '<rect x="${n(x + w - 9)}" y="${n(y)}" width="9" height="${n(pie - y)}" fill="#5A1E3A" opacity=".12"/>'
    '<rect x="${n(x - 3)}" y="${n(y - 5)}" width="${n(w + 6)}" height="9" rx="2" fill="#FFF6E2"/>'
    '<rect x="${n(x - 3)}" y="${n(y + 4)}" width="${n(w + 6)}" height="4" fill="#5A1E3A" opacity=".16"/>'
    '<rect x="${n(x)}" y="${n(pie - 20)}" width="${n(w)}" height="20" fill="#5A1E3A" opacity=".18"/>',
  );
  final cuantas = math.max(1, ((w - 14) / 38).floor());
  final sep = w / cuantas;
  for (var i = 0; i < cuantas; i++) {
    b.write(
      mover(
        x + sep * (i + .5),
        y,
        1,
        '<path d="M-10 48v-19a10 10 0 0 1 20 0v19z" fill="$marco"/><path d="M-7 46v-17a7 7 0 0 1 14 0v17z" fill="$vidrio"/>'
        '<path d="M0 22V46M-7 34H7" stroke="$marco" stroke-width="1.5"/>'
        '${balcon ? '<path d="M-14 48h28v3h-28z" fill="#3B2A44"/><path d="M-12 51v9M-7 51v9M-2 51v9M3 51v9M8 51v9M12 51v9M-14 60h28" stroke="#3B2A44" stroke-width="1.5"/>'
                  '<g fill="#6CBF3A"><circle cx="-7" cy="47" r="4"/><circle cx="6" cy="47" r="4"/></g><g fill="#F0408F"><circle cx="-8" cy="44" r="2.2"/><circle cx="6" cy="44" r="2.2"/><circle cy="47" r="2"/></g>' : ''}',
      ),
    );
  }
  return b.toString();
}

/// Farol de la banqueta, con sus pies en ([x], [pie]).
String cuerpoFarol(double x, double pie, {bool noche = false}) => mover(
  x,
  pie,
  1,
  '<circle cy="-128" r="${noche ? 52 : 26}" fill="url(#focoLuz)" opacity="${noche ? .9 : .6}"/><path d="M0 0V-112" stroke="#2F2440" stroke-width="5"/><path d="M-7 0H7L4 -14H-4z" fill="#2F2440"/>'
  '<path d="M-9 -116L-6 -138H6L9 -116z" fill="#FFF0B8" stroke="#2F2440" stroke-width="2.6" stroke-linejoin="round"/><path d="M-11 -138H11L0 -148z" fill="#2F2440"/>',
);

/// Maceta de barro con flores, con su base en ([x], [y]).
String cuerpoMacetaBarro(double x, double y, [double s = 1]) => mover(
  x,
  y,
  s,
  '${sombraSuave(0, 1, 22, 4)}<g fill="#5DB52E" stroke="#2A5A10" stroke-width="1.3"><ellipse cx="-9" cy="-30" rx="6" ry="11" transform="rotate(-22 -9 -30)"/><ellipse cx="9" cy="-31" rx="6" ry="11" transform="rotate(22 9 -31)"/><ellipse cy="-36" rx="6.5" ry="13"/></g>'
  '<g fill="#F0408F" stroke="#8A0E4B" stroke-width="1"><circle cx="-10" cy="-40" r="4"/><circle cx="10" cy="-41" r="4"/><circle cy="-48" r="4.5"/></g>'
  '<path d="M-14 -20H14L10 0H-10z" fill="#D9743A" stroke="#7A3304" stroke-width="1.5" stroke-linejoin="round"/><rect x="-16" y="-24" width="32" height="6" rx="2" fill="#F09A5C" stroke="#7A3304" stroke-width="1.4"/>',
);

/// La calle: cielo, cerros, la parroquia, las casas y la banqueta (que
/// empieza en [pie]).
String _calle(
  double w,
  double h,
  double pie, {
  bool noche = false,
  bool papel = true,
}) {
  final lejos = noche ? '#4A2276' : '#8FCFD2';
  final colores = noche
      ? const ['#8A3E8E', '#A8508E', '#5E3A94', '#B0567A', '#7A3E96', '#95458C']
      : const [
          '#F7A8BC',
          '#FFD079',
          '#7FD3C4',
          '#FFB07C',
          '#C3A2E0',
          '#B5DD8A',
        ];
  final ox = (w - 844) / 2;
  // Lo del cielo se acomoda respecto a la banqueta.
  final cielo = pie - 292;
  final b = StringBuffer(
    '<rect width="${n(w)}" height="${n(h)}" fill="url(#${noche ? 'cieloNoche' : 'cieloDia'})"/>',
  );
  if (noche) {
    for (var i = 0; i < 44; i++) {
      b.write(
        '<circle cx="${n((i * 137) % w)}" cy="${n((i * 53) % (pie * .5) + 6)}" r="${n(.8 + (i % 3) * .5)}" fill="#FFFFFF" opacity="${(.4 + (i % 4) * .15).toStringAsFixed(2)}"/>',
      );
    }
    b.write(
      '<circle cx="${n(ox + 700)}" cy="${n(cielo + 40)}" r="60" fill="url(#sol)" opacity=".7"/><circle cx="${n(ox + 700)}" cy="${n(cielo + 40)}" r="20" fill="#FFF6D6"/>',
    );
  } else {
    final sol = '${n(ox + 96)}" cy="${n(cielo + 128)}';
    b.write(
      '<circle cx="$sol" r="150" fill="url(#sol)"/><circle cx="$sol" r="26" fill="#FFFBE6"/>'
      '${_nube(ox + 330, cielo + 70, .9)}${_nube(ox + 560, cielo + 48, .7, .8)}${_nube(ox + 770, cielo + 92, 1, .85)}${_nube(ox + 60, cielo + 60, .6, .7)}',
    );
    // En pantallas más altas el cielo no se queda vacío.
    if (cielo > 60) {
      b.write(
        '${_nube(ox + 210, cielo - 40, 1.2, .8)}${_nube(ox + 660, cielo - 70, 1.4, .75)}',
      );
    }
  }
  String px(double f) => n(w * f);
  b
    ..write(
      '<path d="M0 ${n(pie - 80)}Q${px(.107)} ${n(pie - 150)} ${px(.225)} ${n(pie - 96)}T${px(.474)} ${n(pie - 110)}T${px(.758)} ${n(pie - 100)}T${n(w)} ${n(pie - 120)}V${n(pie)}H0z" fill="$lejos" opacity=".55"/>',
    )
    ..write(
      mover(
        ox + 372,
        pie,
        1,
        '<g fill="$lejos"><path d="M-62 0V-126l17 -20 17 20V0zM28 0V-126l17 -20 17 20V0zM-28 0V-104Q0 -156 28 -104V0z"/><circle cx="-45" cy="-149" r="3.5"/><circle cx="45" cy="-149" r="3.5"/><path d="M-2 -148h4v-18h-4zM-7 -160h14v4h-14z"/></g>'
        '<g fill="#FFFFFF" opacity=".35"><path d="M-51 -108a6 6 0 0 1 12 0v14h-12zM39 -108a6 6 0 0 1 12 0v14h-12z"/><circle cy="-92" r="9"/></g>',
      ),
    );
  const casas = [
    (-8.0, 128.0, 96.0, 0, true),
    (92.0, 98.0, 118.0, 1, false),
    (214.0, 142.0, 100.0, 2, true),
    (424.0, 116.0, 104.0, 3, true),
    (532.0, 88.0, 126.0, 4, false),
    (662.0, 126.0, 92.0, 5, true),
    (758.0, 102.0, 100.0, 0, false),
  ];
  // En pantallas más anchas la cuadra sigue a los lados.
  for (final vuelta in const [-1, 0, 1]) {
    for (final (x, y, ancho, color, balcon) in casas) {
      final cx = ox + x + vuelta * 866;
      if (cx > w || cx + ancho < 0) continue;
      b.write(
        _casa(
          cx,
          y + cielo,
          ancho,
          colores[color],
          pie,
          balcon: balcon,
          noche: noche,
        ),
      );
    }
  }
  final ancho = n(w);
  b.write(
    '<rect y="${n(pie - 14)}" width="$ancho" height="18" fill="url(#sombraAbajo)"/>'
    '<rect y="${n(pie)}" width="$ancho" height="30" fill="${noche ? '#8E5A86' : 'url(#banqueta)'}"/>'
    '<path d="M0 ${n(pie + 1)}H$ancho" stroke="#FFFFFF" stroke-width="2" opacity=".5"/>',
  );
  final juntas = StringBuffer();
  for (var x = -6.0; x < w + 12; x += 62) {
    juntas.write('M${n(x)} ${n(pie)}l-12 30');
  }
  b.write(
    '<path d="$juntas" stroke="#8A6242" stroke-width="1.2" opacity=".35" fill="none"/>'
    '<rect y="${n(pie + 30)}" width="$ancho" height="7" fill="${noche ? '#5E3A66' : '#C2A17C'}"/>'
    '<rect y="${n(pie + 37)}" width="$ancho" height="${n(math.max(0, h - pie - 37))}" fill="${noche ? '#4A2C5E' : 'url(#empedrado)'}"/>',
  );
  for (var j = 0; pie + 48 + j * 17 < h + 8; j++) {
    for (var i = 0; i * 37 - 14 < w; i++) {
      b.write(
        '<rect x="${n(i * 37 - 14 + (j % 2) * 18)}" y="${n(pie + 48 + j * 17)}" width="31" height="11" rx="5" fill="#FFFFFF" opacity="${(.05 + ((i * 7 + j * 3) % 3) * .02).toStringAsFixed(2)}"/>',
      );
    }
  }
  if (papel) b.write(guirnalda(-10, w + 10, -2, 14, .86));
  return b.toString();
}

/// La plaza: la calle más lejos y un piso de cantera en perspectiva.
String _plaza(double w, double h, {required bool noche}) {
  final y0 = h - pisoPlaza;
  final lineas = StringBuffer();
  for (var j = 0; j < 5; j++) {
    lineas.write('M0 ${n(y0 + 6 + j * 26)}H${n(w)}');
  }
  for (var i = -12; i <= 12; i++) {
    lineas.write('M${n(w / 2 + i * 46)} ${n(y0)}L${n(w / 2 + i * 92)} ${n(h)}');
  }
  return '${_calle(w, h, h - 154, noche: noche)}'
      '<rect y="${n(y0)}" width="${n(w)}" height="${n(pisoPlaza)}" fill="${noche ? '#5E3A66' : '#E7C79C'}"/>'
      '<path d="$lineas" stroke="#8A6242" stroke-width="1.2" opacity=".3" fill="none"/>';
}

/// El taller: lámina, franja de seguridad y piso de cemento.
String _taller(double w, double h) {
  final pie = h - pisoTaller;
  final ancho = n(w);
  final claras = StringBuffer();
  final oscuras = StringBuffer();
  for (var x = 0.0; x < w; x += 20) {
    claras.write('M${n(x)} 0h10v${n(pie)}h-10z');
    oscuras.write('M${n(x + 10)} 0h3v${n(pie)}h-3z');
  }
  final franjas = StringBuffer();
  for (var x = -10.0; x < w; x += 25) {
    franjas.write('M${n(x)} ${n(pie)}h11l-8 8h-11z');
  }
  final c = w / 2;
  return '<rect width="$ancho" height="${n(h)}" fill="#2F5B78"/>'
      '<path d="$claras" fill="#FFFFFF" opacity=".05"/><path d="$oscuras" fill="#0E2536" opacity=".25"/>'
      '<rect width="$ancho" height="${n(pie)}" fill="url(#luzArriba)" opacity=".14"/><rect y="${n(pie - 60)}" width="$ancho" height="60" fill="url(#sombraAbajo)"/>'
      '<rect y="${n(pie)}" width="$ancho" height="${n(pisoTaller)}" fill="#8E8798"/><rect y="${n(pie)}" width="$ancho" height="${n(pisoTaller)}" fill="url(#sombraAbajo)" opacity=".8"/>'
      '<rect y="${n(pie)}" width="$ancho" height="8" fill="#F2B21C"/><path d="$franjas" fill="#2A2230"/>'
      '<path d="M0 ${n(pie + 40)}H${ancho}M${n(c - 212)} ${n(pie + 8)}L${n(c - 252)} ${n(h)}M${n(c + 8)} ${n(pie + 8)}V${n(h)}M${n(c + 228)} ${n(pie + 8)}L${n(c + 268)} ${n(h)}" stroke="#5E5668" stroke-width="1.5" opacity=".6"/>'
      '<ellipse cx="${n(c)}" cy="${n(h * .3)}" rx="330" ry="230" fill="url(#luzLugar)"/>';
}

/// La fonda: pared colorada y azulejo de dos colores.
String _fonda(double w, double h) {
  final y = h - pisoFonda;
  final ancho = n(w);
  final verdes = StringBuffer();
  for (var x = 30.0; x < w; x += 60) {
    verdes.write('M${n(x)} ${n(y)}h30v${n(pisoFonda)}h-30z');
  }
  return '<rect width="$ancho" height="${n(h)}" fill="#7A2E22"/>'
      '<rect y="${n(y)}" width="$ancho" height="${n(pisoFonda)}" fill="#FFF3DC"/><path d="$verdes" fill="#17B2A6"/>'
      '<rect y="${n(y)}" width="$ancho" height="${n(pisoFonda)}" fill="url(#sombraAbajo)" opacity=".7"/>'
      '<rect y="${n(y - 6)}" width="$ancho" height="10" fill="url(#maderaTruck)" stroke="#5A2A0C" stroke-width="1.5"/>'
      '<ellipse cx="${n(w / 2)}" cy="${n(y * .1)}" rx="${n(w * .5)}" ry="${n(y)}" fill="url(#luzLugar)"/>'
      '${guirnalda(-10, w + 10, -2, 16, .9)}';
}

/// El puesto: lona rosa, madera y mostrador.
String _tianguis(double w, double h) {
  final ancho = n(w);
  final toldo = StringBuffer();
  final cuantas = (w / 42.2).ceil();
  final paso = w / cuantas;
  for (var i = 0; i < cuantas; i++) {
    toldo.write(
      '<path d="M${n(i * paso)} 0h${n(paso)}v54a${n(paso / 2)} 12 0 0 1 ${n(-paso)} 0z" fill="${i.isOdd ? '#FFF6E2' : '#E4157A'}"/>',
    );
  }
  final tablas = StringBuffer();
  for (var x = 0.0; x < w; x += 60) {
    tablas.write('M${n(x)} 60h2v${n(h - 98)}h-2z');
  }
  return '<rect width="$ancho" height="${n(h)}" fill="#F6B04A"/><rect width="$ancho" height="${n(h)}" fill="url(#luzArriba)" opacity=".4"/>'
      '<path d="$tablas" fill="#B5702A" opacity=".35"/><rect y="60" width="$ancho" height="60" fill="#5A1E10" opacity=".16"/>'
      '<rect y="${n(h - 38)}" width="$ancho" height="38" fill="url(#maderaTruck)"/><path d="M0 ${n(h - 36.5)}H$ancho" stroke="#FFE7C2" stroke-width="3"/><path d="M0 ${n(h - 16)}H$ancho" stroke="#7A3F1A" stroke-width="1.5" opacity=".5"/>'
      '$toldo<rect width="$ancho" height="62" fill="url(#toldoLuz)" opacity=".55"/>';
}

/// El vestidor: azulejo turquesa a cuadros y piso de madera.
String _vestidor(double w, double h) {
  final y = h - pisoVestidor;
  final ancho = n(w);
  final cuadros = StringBuffer();
  for (var j = 0; j * 30 < y; j++) {
    for (var i = j % 2; i * 30 < w; i += 2) {
      cuadros.write('M${i * 30} ${n(y - 30 - j * 30)}h30v30h-30z');
    }
  }
  return '<rect width="$ancho" height="${n(h)}" fill="#2F8F8A"/><path d="$cuadros" fill="#FFFFFF" opacity=".06"/>'
      '<rect width="$ancho" height="${n(y)}" fill="url(#luzArriba)" opacity=".16"/>'
      '<rect y="${n(y)}" width="$ancho" height="${n(pisoVestidor)}" fill="url(#maderaTruck)"/><path d="M0 ${n(y + 1.5)}H$ancho" stroke="#FFE7C2" stroke-width="3"/>'
      '<path d="M0 ${n(y + 26)}H${ancho}M0 ${n(y + 50)}H$ancho" stroke="#7A3F1A" stroke-width="1.3" opacity=".5"/>';
}

/// El espejo del vestidor con sus focos y la tarima rosa (264×290).
final svgEspejo = documento(
  '42 58 264 290',
  '<rect x="58" y="66" width="232" height="262" rx="24" fill="#6B3A16"/><rect x="66" y="74" width="216" height="254" rx="18" fill="#CFF1F5"/><path d="M66 250L240 74H264a18 18 0 0 1 18 18V120L98 328H84a18 18 0 0 1 -18 -18z" fill="#FFFFFF" opacity=".35"/>'
      '${[
        for (var i = 0; i < 5; i++)
          for (final x in const [62, 286]) '<circle cx="$x" cy="${96 + i * 50}" r="16" fill="url(#focoLuz)"/><circle cx="$x" cy="${96 + i * 50}" r="6" fill="#FFF8D6" stroke="#C99A2A" stroke-width="1.3"/>',
      ].join()}'
      '<ellipse cx="174" cy="333" rx="96" ry="14" fill="#A5125A"/><ellipse cx="174" cy="328" rx="96" ry="14" fill="#E4157A"/><ellipse cx="174" cy="327" rx="80" ry="10" fill="#FF7DBB" opacity=".7"/>',
);

/// Repisa del taller con botes de pintura (150×44).
final svgRepisaPintura = documento(
  '22 84 154 46',
  '<rect x="24" y="118" width="150" height="9" rx="2" fill="url(#maderaTruck)" stroke="#5A2A0C" stroke-width="1.5"/>'
      '${[
        for (final (i, c) in const ['#17B2A6', '#E8412C', '#FFC229', '#E4157A'].indexed) mover(48.0 + i * 34, 118, 1, '<rect x="-13" y="-30" width="26" height="30" rx="2" fill="url(#aceroH)" stroke="#33434D" stroke-width="1.5"/><rect x="-13" y="-21" width="26" height="14" fill="$c"/><ellipse cy="-30" rx="13" ry="3.5" fill="#DDE6EA" stroke="#33434D" stroke-width="1.3"/><path d="M5 -27v11a3 3 0 0 0 6 0v-11z" fill="$c"/>'),
      ].join()}',
);

/// Lámpara colgada que alumbra hacia abajo ([alto] de luz; 500 de ancho).
String svgLampara(double alto) => documento(
  '-250 -60 500 ${n(alto + 60)}',
  '<path d="M-14 26L-250 ${n(alto)}H250L14 26z" fill="url(#rayoLuz)" opacity=".55"/><path d="M0 -60V0" stroke="#1A2A36" stroke-width="3"/>'
      '<path d="M-26 26Q-24 2 0 0Q24 2 26 26z" fill="#E8412C" stroke="#5E0C06" stroke-width="1.8" stroke-linejoin="round"/><ellipse cy="26" rx="26" ry="5" fill="#FFF3B0" stroke="#5E0C06" stroke-width="1.5"/>'
      '${trazo('M-16 20Q-14 8 -4 5', '#FFFFFF', 3, ' opacity=".6"')}',
);

/// La rampa donde se sube el truck en el taller (456×38).
final svgRampa = documento(
  '32 328 456 40',
  '<rect x="70" y="344" width="60" height="22" fill="#4B5C66"/><rect x="390" y="344" width="60" height="22" fill="#4B5C66"/>'
      '<rect x="34" y="330" width="452" height="14" rx="5" fill="#6E7F89" stroke="#33434D" stroke-width="1.6"/>${trazo('M44 334H476', '#FFFFFF', 2, ' opacity=".5"')}',
);

/// Farol y macetas sueltos, para adornar la banqueta desde una pantalla.
final svgFarol = documento('-54 -182 108 186', cuerpoFarol(0, 0));
final svgFarolNoche = documento(
  '-54 -182 108 186',
  cuerpoFarol(0, 0, noche: true),
);
final svgMacetaBarro = documento('-24 -56 48 62', cuerpoMacetaBarro(0, 0));

/// Los rayos de luz detrás de una celebración (1240×1240).
final svgRayosFiesta = documento('-620 -620 1240 1240', () {
  final b = StringBuffer();
  for (var i = 0; i < 18; i++) {
    final a = i * 2 * math.pi / 18;
    final z = a + math.pi / 18;
    b.write(
      'M0 0L${n(620 * math.cos(a))} ${n(620 * math.sin(a))}L${n(620 * math.cos(z))} ${n(620 * math.sin(z))}z',
    );
  }
  return '<path d="$b" fill="#FFFFFF" opacity=".07"/>';
}());
