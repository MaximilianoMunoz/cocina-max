import 'dart:ui' show Rect;

import '../../../features/partida/domain/ingrediente.dart';
import 'arte_comun.dart';
import 'svg_equipo.dart';
import 'svg_hamburguesa.dart';
import 'svg_hotdog.dart';

/// Lo que va en el letrero del techo del truck.
enum MascotaTruck { hamburguesa, hotDog, taco }

/// Dónde va el letrero con el nombre (el texto se pone encima como widget,
/// con la fuente del juego).
const letreroTruck = Rect.fromLTWH(60, 46, 188, 32);

/// La mascota del techo, con su base en (306, 84).
String _mascota(MascotaTruck mascota) => switch (mascota) {
  MascotaTruck.hamburguesa => () {
    final h = svgHamburguesa(const [
      Ingrediente.panArriba,
      Ingrediente.queso,
      Ingrediente.lechuga,
      Ingrediente.carne,
      Ingrediente.panAbajo,
    ]);
    const ancho = 88.0;
    final alto = ancho * h.alto / 100;
    return incrustar(h.svg, 306 - ancho / 2, 88 - alto, ancho, alto);
  }(),
  MascotaTruck.hotDog => incrustar(
    svgHotDog(
      salchicha: true,
      toppings: const {ToppingHotDog.mostaza, ToppingHotDog.catsup},
    ),
    252,
    88 - 108 * proporcionHotDog,
    108,
    108 * proporcionHotDog,
  ),
  MascotaTruck.taco =>
    // Un taco doblado, de lado: la tortilla de atrás, lo que lleva y la de
    // enfrente.
    '<path d="M264 84C258 54 284 32 312 33S356 58 348 84Z" fill="#E0B25E" stroke="#7A5316" stroke-width="2.200" stroke-linejoin="round"/>'
        '<path d="M262 74q-3-12 8-15q0-11 13-12q5-10 17-8q9-7 19 1q13 0 15 11q11 4 9 16l-6 12h-70z" fill="url(#pastor)" stroke="#6E220A" stroke-width="1.800" stroke-linejoin="round"/>'
        '${trazo('M272 58l9-5M290 44l11-2M313 43l10 5M330 56l6 5', '#FFB27A', 2.6)}'
        '<g fill="#7CCB4A" stroke="#2F6A12" stroke-width="1"><ellipse cx="281" cy="47" rx="5.500" ry="3.200" transform="rotate(-30 281 47)"/><ellipse cx="309" cy="38" rx="5.500" ry="3.200" transform="rotate(12 309 38)"/><ellipse cx="333" cy="50" rx="5.500" ry="3.200" transform="rotate(40 333 50)"/></g>'
        '<path d="M288 40l6-15l15 10q-7 8-21 5z" fill="url(#pina)" stroke="#8A5A00" stroke-width="1.600" stroke-linejoin="round"/>'
        '<path d="M256 86C254 64 278 53 304 53S354 64 352 86Q304 93 256 86Z" fill="#F6D48C" stroke="#7A5316" stroke-width="2.200" stroke-linejoin="round"/>'
        '<g fill="#C98A3A" opacity=".5"><ellipse cx="282" cy="69" rx="8" ry="4"/><ellipse cx="316" cy="64" rx="9" ry="4"/><ellipse cx="336" cy="78" rx="6" ry="3.500"/><ellipse cx="300" cy="81" rx="8" ry="3"/></g>'
        '${trazo('M264 76C270 64 286 58 302 57.500', '#FFFFFF', 2.6, ' opacity=".65"')}',
};

/// Una llanta con su rin.
String _llanta(double x) =>
    '<circle cx="$x" cy="194" r="24" fill="#2B2024" stroke="#120B0D" stroke-width="2.200"/>'
    '<circle cx="$x" cy="194" r="19.500" fill="none" stroke="#54464B" stroke-width="1.800"/>'
    '<circle cx="$x" cy="194" r="13" fill="url(#aceroH)" stroke="#4B5C66" stroke-width="1.800"/>'
    '<circle cx="$x" cy="194" r="4.500" fill="#4B5C66"/>'
    '<g fill="#74858F"><circle cx="$x" cy="185.500" r="1.700"/><circle cx="$x" cy="202.500" r="1.700"/><circle cx="${x - 8.5}" cy="194" r="1.700"/><circle cx="${x + 8.5}" cy="194" r="1.700"/></g>';

/// El food truck por fuera (viewBox 360×230): pintura, toldo de dos
/// colores, la cocina que se asoma por la ventanilla y la mascota del
/// techo. El letrero va en blanco: el nombre lo escribe un widget encima
/// ([letreroTruck]).
String svgTruck({
  required String cuerpo,
  required String toldoA,
  required String toldoB,
  MascotaTruck mascota = MascotaTruck.hamburguesa,
}) {
  final linea = oscuro(cuerpo, .58);
  const caja = 'x="16" y="84" width="328" height="112" rx="20"';
  return documento(
    '0 0 360 230',
    '${sombraSuave(180, 216, 176, 12)}'
        // Letrero con foquitos.
        '${trazo('M84 76v12M224 76v12', '#4B5C66', 5)}'
        '<rect x="54" y="42" width="200" height="40" rx="12" fill="url(#esmalte)" stroke="#7A140A" stroke-width="2.200"/>'
        '<rect x="60" y="47" width="188" height="30" rx="8" fill="#FFF8E8" stroke="#8A4B00" stroke-width="1.400"/>'
        '<g fill="#FFE27A" stroke="#8A4B00" stroke-width=".8"><circle cx="57.500" cy="45.500" r="2.200"/><circle cx="250.500" cy="45.500" r="2.200"/><circle cx="57.500" cy="78.500" r="2.200"/><circle cx="250.500" cy="78.500" r="2.200"/></g>'
        '${_mascota(mascota)}'
        // La carrocería, con luz arriba y sombra abajo.
        '<rect $caja fill="$cuerpo"/><rect $caja fill="url(#volumen)"/>'
        '<rect $caja fill="none" stroke="$linea" stroke-width="2.600"/>'
        '${trazo('M36 89.500H324', '#FFFFFF', 3, ' opacity=".55"')}'
        // Ventana del chofer y puerta.
        '<rect x="30" y="98" width="54" height="42" rx="9" fill="url(#vidrio)" stroke="$linea" stroke-width="2.400"/>'
        '<path d="M38 132L58 102H68L48 134zM56 135L74 106V114L63 136z" fill="#FFFFFF" opacity=".55"/>'
        '${trazo('M96 94V168', linea, 1.8, ' opacity=".55"')}'
        '${trazo('M80 150h8', '#FFF6E2', 3.4)}'
        // La cocina por la ventanilla.
        '<rect x="112" y="100" width="204" height="60" rx="5" fill="url(#paredTalavera)"/>'
        '<path d="M112 128h204M112 144h204M146 112v48M180 112v48M214 112v48M248 112v48M282 112v48" stroke="#0F4746" stroke-width="1" opacity=".6"/>'
        '<ellipse cx="214" cy="112" rx="104" ry="44" fill="url(#luzCalida)"/>'
        '${incrustar(svgPlancha(2, ancho: 220), 134, 124, 62, 42)}'
        '${incrustar(svgEstacionAguas(2, const ['horchata', 'jamaica'], ancho: 160), 246, 120, 48, 45)}'
        '${trazo('M212 116v9M224 116v7', '#C9D3D8', 2)}<circle cx="212" cy="128" r="4" fill="none" stroke="#C9D3D8" stroke-width="2"/><path d="M219.500 123h9v8a4.500 4.500 0 0 1 -9 0z" fill="#C9D3D8"/>'
        '<rect x="112" y="100" width="204" height="60" rx="5" fill="none" stroke="$linea" stroke-width="2.400"/>'
        '${toldoDeRayas(106, 322, 87, 102, 16, toldoA, toldoB, onda: 10)}'
        // Barra y franja de talavera.
        '<rect x="102" y="157" width="224" height="11" rx="4" fill="url(#repisa)" stroke="#5A2A0C" stroke-width="1.800"/>'
        '${trazo('M108 160.500H320', '#FFE0AE', 1.8, ' opacity=".7"')}'
        '${cenefa(18, 171, 324, 13)}'
        '${trazo('M17.500 170.500H342.500M17.500 184.500H342.500', linea, 1.6)}'
        // Faro y defensa.
        '<circle cx="18" cy="156" r="16" fill="url(#foco)" opacity=".7"/><rect x="15" y="147" width="11" height="18" rx="5" fill="#FFE27A" stroke="#8A4B00" stroke-width="1.800"/>'
        '<rect x="8" y="190" width="40" height="8" rx="4" fill="url(#acero)" stroke="#4B5C66" stroke-width="1.600"/>'
        '${_llanta(88)}${_llanta(272)}',
  );
}
