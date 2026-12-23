import 'dart:ui' show Rect, Size;

import '../../../features/partida/domain/ingrediente.dart';
import 'arte_comida.dart';
import 'arte_comun.dart';
import 'degradados.dart';
import 'svg_ingrediente.dart';

/// Lo que va en el letrero del techo del truck.
enum MascotaTruck { hamburguesa, hotDog, taco }

/// Tamaño del dibujo del truck: mira a la izquierda y pisa en y = 262.
const tamanoTruck = Size(460, 290);
const pisoTruck = 262.0;

/// Dónde va el letrero con el nombre (el texto se pone encima como widget,
/// con la fuente del juego).
const letreroTruck = Rect.fromLTWH(184, 37, 152, 29);

/// Los cuatro tonos de cada pintura: luz, color, sombra y contorno. Las que
/// no están aquí se calculan del color.
const _pinturas = <String, List<String>>{
  '#17B2A6': ['#4FE0D2', '#17B2A6', '#0C7F77', '#083F3B'],
  '#E8412C': ['#FF8A6E', '#E8412C', '#A8220F', '#520D04'],
  '#E4157A': ['#FF7DBB', '#E4157A', '#9C0B51', '#4E0428'],
  '#6A2C8F': ['#B47BE0', '#7431A6', '#4A1A72', '#250838'],
  '#6CBF3A': ['#B4E67C', '#6CBF3A', '#417F1C', '#1C3D08'],
  '#D9A93A': ['#FFE48A', '#E9AE2A', '#A97408', '#513500'],
};

List<String> tonosPintura(String color) =>
    _pinturas[color.toUpperCase()] ??
    [claro(color, .4), color, oscuro(color, .32), oscuro(color, .66)];

/// La mascota del techo, con su base en (0, 0).
String cuerpoMascota(MascotaTruck mascota) => switch (mascota) {
  MascotaTruck.hamburguesa => () {
    final b = StringBuffer(cuerpoPanAbajo());
    var y = 0.0;
    for (final c in const ['carne', 'lechuga', 'queso']) {
      final capa = capaHamburguesa(c)!;
      y -= capa.sube;
      b.write(mover(0, y, 1, capa.dibujo));
    }
    b.write(mover(0, y - 5, 1, cuerpoPanArriba()));
    return mover(0, -18, 1.22, b.toString());
  }(),
  MascotaTruck.hotDog =>
    '<path d="M-50 -22C-52 -38 -40 -42 -28 -42H28C40 -42 52 -38 50 -22C49 -4 -49 -4 -50 -22z" fill="url(#pan)" stroke="#6B2C0E" stroke-width="2"/>'
        '<rect x="-56" y="-36" width="112" height="20" rx="10" fill="#C2542E" stroke="#5E1C0A" stroke-width="2"/>'
        '${trazo('M-50 -32H40', '#F09A70', 3)}'
        '${trazo('M-44 -26l8 -6 8 6 8 -6 8 6 8 -6 8 6 8 -6 8 6 8 -6 8 6 8 -6', '#8A5A00', 7)}'
        '${trazo('M-44 -26l8 -6 8 6 8 -6 8 6 8 -6 8 6 8 -6 8 6 8 -6 8 6 8 -6', '#FFD23D', 4.4)}'
        '<path d="M-51 -20C-52 0 -40 4 -28 4H28C40 4 52 0 51 -20C30 -11 -30 -11 -51 -20z" fill="url(#panLado)" stroke="#6B2C0E" stroke-width="2"/>',
  MascotaTruck.taco =>
    '<path d="M-42 2C-48 -34 -18 -52 8 -50S48 -26 42 2z" fill="#E0B25E" stroke="#7A5316" stroke-width="2"/>'
        '<path d="M-46 -8q-3 -13 8 -17q0 -12 14 -13q6 -11 19 -9q10 -7 21 2q14 0 16 12q11 5 9 18l-6 13h-76z" fill="#D45A22" stroke="#6E220A" stroke-width="1.8" stroke-linejoin="round"/>'
        '${trazo('M-36 -22l10 -6M-14 -36l12 -3M12 -38l11 5M30 -22l7 5', '#FFB27A', 3)}'
        '<g fill="#7CCB4A" stroke="#2F6A12" stroke-width="1"><ellipse cx="-24" cy="-36" rx="6" ry="3.5" transform="rotate(-30 -24 -36)"/><ellipse cx="6" cy="-46" rx="6" ry="3.5"/><ellipse cx="32" cy="-34" rx="6" ry="3.5" transform="rotate(40 32 -34)"/></g>'
        '<path d="M-18 -42l7 -17l17 12q-8 9 -24 5z" fill="#FFD84A" stroke="#8A5A00" stroke-width="1.6" stroke-linejoin="round"/>'
        '<path d="M-50 5C-52 -20 -26 -32 2 -32S52 -20 50 5Q0 12 -50 5z" fill="#F6D48C" stroke="#7A5316" stroke-width="2"/>'
        '<g fill="#C98A3A" opacity=".5"><ellipse cx="-22" cy="-13" rx="9" ry="4.5"/><ellipse cx="14" cy="-19" rx="10" ry="4.5"/><ellipse cx="34" cy="-4" rx="7" ry="4"/><ellipse cx="-2" cy="-1" rx="9" ry="3.5"/></g>'
        '${trazo('M-42 -6C-34 -20 -18 -26 0 -26.5', '#FFFFFF', 3, ' opacity=".65"')}',
};

/// Solo la mascota, para sus botones.
String svgMascota(MascotaTruck m) =>
    documento('-60 -66 120 82', cuerpoMascota(m));

/// Una llanta de cara blanca con su rin cromado.
String _llanta(double x) => mover(
  x,
  234,
  1,
  '<circle r="29" fill="#231A1E" stroke="#0E090B" stroke-width="2"/><circle r="22.5" fill="none" stroke="#FFFDF4" stroke-width="4.6"/><circle r="18" fill="#2B2126"/>'
  '<circle r="14.5" fill="url(#cromo)" stroke="#4B5C66" stroke-width="1.6"/>'
  '${[for (var a = 0; a < 360; a += 60) '<path d="M-2 -13.5L0 -5L2 -13.5z" fill="#6E7F89" transform="rotate($a)"/>'].join()}'
  '<circle r="5" fill="#F7FBFC" stroke="#4B5C66" stroke-width="1.4"/>'
  '${trazo('M-9 -9A13 13 0 0 1 2 -12.5', '#FFFFFF', 2)}'
  '${trazo('M-21 -14A25.5 25.5 0 0 1 -8 -24', '#6B5B62', 2.6)}',
);

/// La tira de talavera de abajo.
String _talavera(double x, double y, double w) {
  final b = StringBuffer(
    '<rect x="${n(x)}" y="${n(y)}" width="${n(w)}" height="14" fill="#FFF6E2"/>',
  );
  final k = (w / 23).round();
  final p = w / k;
  for (var i = 0; i < k; i++) {
    b.write(
      '<path d="M${n(x + p * (i + .5))} ${n(y + 1.5)}l5.5 5.5l-5.5 5.5l-5.5 -5.5z" fill="#2D8FB5"/><circle cx="${n(x + p * (i + .5))}" cy="${n(y + 7)}" r="1.9" fill="#FFC229"/>',
    );
    if (i > 0) {
      b.write(
        '<circle cx="${n(x + p * i)}" cy="${n(y + 7)}" r="2.5" fill="#E4157A"/>',
      );
    }
  }
  return b.toString();
}

/// El toldo de la ventanilla, que se abre hacia abajo.
String _toldo(String a, String b) {
  const k = 11;
  const x0 = 178.0,
      x1 = 396.0,
      y0 = 102.0,
      bx0 = 168.0,
      bx1 = 406.0,
      y1 = 124.0;
  const paso = (bx1 - bx0) / k;
  final linea = oscuro(luzDe(a) < luzDe(b) ? a : b, .52);
  final s = StringBuffer();
  final orilla = StringBuffer('M$x0 ${y0}H${x1}L$bx1 ${y1}v5');
  for (var i = 0; i < k; i++) {
    final p = x0 + (x1 - x0) * i / k;
    final q = x0 + (x1 - x0) * (i + 1) / k;
    final d = bx0 + paso * (i + 1);
    s.write(
      '<path d="M${n(p)} ${y0}L${n(q)} ${y0}L${n(d)} ${y1}v5a${n(paso / 2)} 8 0 0 1 ${n(-paso)} 0v-5z" fill="${i.isEven ? a : b}"/>',
    );
    orilla.write('a${n(paso / 2)} 8 0 0 1 ${n(-paso)} 0');
  }
  return '<path d="M${bx0 + 3} ${y1 + 9}H${bx1 - 3}V${y1 + 13}H${bx0 + 3}z" fill="#2A0D08" opacity=".18"/>$s'
      '<path d="${orilla}z" fill="url(#toldoLuz)" stroke="$linea" stroke-width="2" stroke-linejoin="round"/>'
      '<rect x="${x0 - 3}" y="${y0 - 4}" width="${x1 - x0 + 6}" height="6" rx="3" fill="url(#cromo)" stroke="#4B5C66" stroke-width="1.3"/>';
}

/// Una cazuelita de salsa en la barra.
String _cazuelita(double x, String salsa) => mover(
  x,
  178,
  1,
  '<path d="M-11 -6H11Q10 4 0 4T-11 -6z" fill="#5E5652" stroke="#26201E" stroke-width="1.4"/><ellipse cy="-6" rx="11" ry="3" fill="$salsa" stroke="#26201E" stroke-width="1.2"/>',
);

/// La troca: camioneta de tacos con cofre, cromo, llantas de cara blanca y
/// la cocina prendida (viewBox 460×290). El letrero va en blanco: el nombre
/// lo escribe un widget encima ([letreroTruck]). [dentro] es quien atiende,
/// con sus pies en (0, 0); [noche] prende el faro.
String svgTruck({
  required String cuerpo,
  required String toldoA,
  required String toldoB,
  MascotaTruck mascota = MascotaTruck.hamburguesa,
  String dentro = '',
  bool noche = false,
}) => documento(
  '0 0 460 290',
  cuerpoTruck(
    cuerpo: cuerpo,
    toldoA: toldoA,
    toldoB: toldoB,
    mascota: mascota,
    dentro: dentro,
    noche: noche,
  ),
);

String cuerpoTruck({
  required String cuerpo,
  required String toldoA,
  required String toldoB,
  MascotaTruck mascota = MascotaTruck.hamburguesa,
  String dentro = '',
  bool noche = false,
}) {
  final [c1, c2, c3, cl] = tonosPintura(cuerpo);
  // Cada color de pintura lleva sus degradados con su propio nombre.
  final id = 'pintura${c2.substring(1)}';
  final defs =
      '<defs>${lineal(id, [(0, c1, 1), (.28, c2, 1), (.7, c2, 1), (1, c3, 1)])}'
      '${lineal('${id}Cofre', [(0, c1, 1), (.5, c2, 1), (1, c3, 1)])}'
      '<clipPath id="ventanilla"><path d="M176 107H398V182H176z"/></clipPath></defs>';
  final focos = StringBuffer();
  for (var i = 0; i < 12; i++) {
    final x = 184 + (i % 6) * 31.6;
    final y = i < 6 ? 32 : 70.5;
    focos.write(
      '<circle cx="${n(x)}" cy="$y" r="5.5" fill="url(#foco)"/><circle cx="${n(x)}" cy="$y" r="2" fill="#FFF3B0"/>',
    );
  }
  String cosa(Ingrediente i, double x, double y, double e) =>
      colocar(cuerpoIngrediente(i, punto: 1), x, y, e);
  return '$defs${sombraSuave(236, 263, 222, 15)}'
      // Techo: salida de humo, letrero y mascota.
      '${mover(150, 76, 1, '<rect x="-7" y="-20" width="14" height="24" fill="url(#aceroH)" stroke="#4B5C66" stroke-width="1.6"/><path d="M-13 -20Q0 -33 13 -20z" fill="#DCE5EA" stroke="#4B5C66" stroke-width="1.6" stroke-linejoin="round"/>')}'
      '${trazo('M196 70v14M330 70v14', '#4B5C66', 5)}'
      '<rect x="172" y="28" width="182" height="46" rx="14" fill="url(#letreroRojo)" stroke="#5E0C06" stroke-width="2"/>'
      '${trazo('M182 32.5H342', '#FFC2B0', 2.4, ' opacity=".8"')}'
      '<rect x="180" y="36" width="166" height="31" rx="9" fill="#FFF8E8" stroke="#8A4B00" stroke-width="1.3"/>$focos'
      '${mover(394, 84, .94, cuerpoMascota(mascota))}'
      // Carrocería: caja y cabina con cofre.
      '<path d="M112 88H420Q438 88 438 106V222Q438 230 430 230H112z" fill="url(#$id)" stroke="$cl" stroke-width="2.2" stroke-linejoin="round"/>'
      '<path d="M108 88H424Q436 88 438 99H108z" fill="url(#techoTruck)" stroke="#7A6A48" stroke-width="1.6" stroke-linejoin="round"/>'
      '<path d="M112 90Q92 90 83 104L62 142Q58 149 48 151L30 154Q16 157 14 172L11 214Q11 230 24 230H146V90z" fill="url(#${id}Cofre)" stroke="$cl" stroke-width="2.2" stroke-linejoin="round"/>'
      '${trazo('M94 97Q100 92 112 92H143', '#FFFFFF', 2.6, ' opacity=".7"')}'
      '${trazo('M24 163Q38 158 56 157', '#FFFFFF', 3, ' opacity=".65"')}'
      // Parabrisas, puerta y espejo.
      '<path d="M91 107L70 145Q68 150 74 150H90V104Q92 105 91 107z" fill="url(#vidrioTruck)" stroke="$cl" stroke-width="1.9" stroke-linejoin="round"/>'
      '<path d="M97 104H134Q138 104 138 108V146Q138 150 134 150H97z" fill="url(#vidrioTruck)" stroke="$cl" stroke-width="1.9" stroke-linejoin="round"/>'
      '<path d="M104 147L122 107H131L113 147zM75 147L88 122V134L82 147z" fill="#FFFFFF" opacity=".5"/>'
      '${trazo('M92 150L82 156', '#4B5C66', 3)}<rect x="72" y="150" width="12" height="18" rx="4" fill="url(#cromo)" stroke="#4B5C66" stroke-width="1.4"/>'
      '${trazo('M94 156V204Q94 212 100 212H140', cl, 1.5, ' opacity=".6"')}'
      '<rect x="118" y="163" width="15" height="5" rx="2.5" fill="url(#cromo)" stroke="#4B5C66" stroke-width="1.2"/>'
      // Parrilla del frente, faro y direccional.
      '${trazo('M14 182H34M13 189H34M13 196H34', '#EAF1F4', 3.4)}'
      '<path d="M14 183.5H34M13 190.5H34M13 197.5H34" stroke="$cl" stroke-width="1" opacity=".5"/>'
      '${noche ? '<path d="M22 172L-70 150V214z" fill="url(#foco)" opacity=".5"/>' : ''}'
      '<circle cx="26" cy="171" r="22" fill="url(#foco)" opacity=".8"/><circle cx="26" cy="171" r="9.5" fill="url(#cromo)" stroke="#4B5C66" stroke-width="1.5"/><circle cx="25" cy="171" r="6.6" fill="#FFF3B0" stroke="#C99A2A" stroke-width="1"/><circle cx="23" cy="169" r="2" fill="#FFFFFF"/>'
      '<rect x="42" y="176" width="9" height="6" rx="3" fill="#FF9A2E" stroke="#8A3A08" stroke-width="1.2"/>'
      '${_talavera(146, 212, 291)}<path d="M146 211.5H437M146 226.5H437" stroke="$cl" stroke-width="1.4"/>'
      '<path d="M11 211L146 211V227L16 227Q11 222 11 211z" fill="$c3" opacity=".45"/>'
      // La ventanilla prendida.
      '<rect x="172" y="104" width="230" height="78" rx="6" fill="$cl"/><rect x="176" y="107" width="222" height="75" rx="4" fill="url(#cocinaPrendida)"/>'
      '<path d="M176 146H398M176 164H398M206 107V182M236 107V182M266 107V182M296 107V182M326 107V182M356 107V182" stroke="#8A3E14" stroke-width="1" opacity=".22"/>'
      '<rect x="318" y="152" width="78" height="4" rx="2" fill="#7A3F1A"/>'
      '${cosa(Ingrediente.horchata, 332, 143, .42)}${cosa(Ingrediente.jamaica, 350, 143, .42)}${cosa(Ingrediente.mostaza, 368, 142, .4)}${cosa(Ingrediente.papas, 385, 142, .4)}'
      '<rect x="184" y="164" width="62" height="16" rx="3" fill="#3A2A2A" stroke="#1A0F0F" stroke-width="1.2"/>${trazo('M188 166H242', '#FF7A2E', 2.6)}'
      '${mover(200, 162, .36, cuerpoCarne(1))}${mover(226, 162, .36, cuerpoCarne(.5))}'
      '${trazo('M200 154q-4 -5 0 -9t0 -9M226 154q4 -5 0 -9t0 -9', '#FFFFFF', 2.2, ' opacity=".6"')}'
      '${dentro.isEmpty ? '' : '<g clip-path="url(#ventanilla)">${mover(284, 220, .6, dentro)}</g>'}'
      '<path d="M176 107H398V143Q287 137 176 143z" fill="#2A0D08" opacity=".25"/>'
      '${_toldo(toldoA, toldoB)}'
      // La barra con sus salsas y el pizarrón.
      '${trazo('M170 192L176 206M404 192L398 206', '#5A2A0C', 4)}<rect x="162" y="181" width="250" height="12" rx="4" fill="url(#maderaTruck)" stroke="#5A2A0C" stroke-width="1.7"/>${trazo('M168 184H406', '#FFE7C2', 2, ' opacity=".9"')}'
      '${_cazuelita(332, '#D8301F')}${_cazuelita(357, '#6CBF3A')}${cosa(Ingrediente.mostaza, 384, 171, .42)}'
      '${mover(418, 146, 1, '<rect x="-11" y="-4" width="24" height="40" rx="2.5" fill="#8A4A22" stroke="#4A220C" stroke-width="1.3"/><rect x="-8" y="-1" width="18" height="34" rx="1.5" fill="#24382F"/>${trazo('M-5 5H7M-5 11H4M-5 17H6M-5 23H3M-5 29H6', '#F4FFF6', 1.5, ' opacity=".85"')}')}'
      // Salpicaderas, defensas, calavera y llantas.
      '${[
        for (final x in const [96, 366]) '<path d="M${x - 36} 230A36 36 0 0 1 ${x + 36} 230z" fill="$cl"/><path d="M${x - 37} 230A37 37 0 0 1 ${x + 37} 230" stroke="url(#cromo)" stroke-width="3.6" fill="none"/>',
      ].join()}'
      '<rect x="4" y="218" width="52" height="13" rx="6.5" fill="url(#cromo)" stroke="#4B5C66" stroke-width="1.6"/><rect x="410" y="219" width="36" height="12" rx="6" fill="url(#cromo)" stroke="#4B5C66" stroke-width="1.6"/><rect x="430" y="196" width="7" height="13" rx="2.5" fill="#FF5A48" stroke="#7A140A" stroke-width="1.2"/>'
      '${_llanta(96)}${_llanta(366)}';
}
