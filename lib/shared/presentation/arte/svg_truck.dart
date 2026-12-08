import 'dart:ui' show Rect;

import 'arte_comun.dart';

/// Lo que va en el letrero del techo del truck.
enum MascotaTruck { hamburguesa, hotDog, taco }

/// Dónde va el letrero con el nombre (el texto se pone encima como widget,
/// con la fuente del juego).
const letreroTruck = Rect.fromLTWH(60, 46, 188, 32);

/// El food truck por fuera (viewBox 360×230): pintura, toldo de dos
/// colores y la mascota del techo. El letrero va en blanco: el nombre lo
/// escribe un widget encima ([letreroTruck]).
String svgTruck({
  required String cuerpo,
  required String toldoA,
  required String toldoB,
  MascotaTruck mascota = MascotaTruck.hamburguesa,
}) {
  final b = StringBuffer(
    '<defs><pattern id="talTruck" width="20" height="14" patternUnits="userSpaceOnUse">'
    '<rect width="20" height="14" fill="#FFF3D6"/><circle cx="5" cy="7" r="3" fill="#17B2A6"/><circle cx="15" cy="7" r="3" fill="#E4157A"/>'
    '</pattern></defs>'
    '<ellipse cx="180" cy="214" rx="164" ry="10" fill="$tinta" opacity=".18"/>',
  );
  b.write(switch (mascota) {
    MascotaTruck.hamburguesa =>
      '<path d="M276 44Q306 2 336 44Z" fill="#F2A649" stroke="$tinta" stroke-width="4" stroke-linejoin="round"/>'
          '<circle cx="296" cy="28" r="2" fill="#FFF3D6"/><circle cx="310" cy="22" r="2" fill="#FFF3D6"/><circle cx="320" cy="32" r="2" fill="#FFF3D6"/>'
          '<path d="M272 44h68l-6 7-6-6-6 6-6-6-6 6-6-6-6 6-6-6-6 6-6-6z" fill="#6CBF3A" stroke="$tinta" stroke-width="3" stroke-linejoin="round"/>'
          '<rect x="270" y="48" width="72" height="14" rx="7" fill="#7A3B1E" stroke="$tinta" stroke-width="4"/>'
          '<rect x="274" y="62" width="64" height="14" rx="7" fill="#F2A649" stroke="$tinta" stroke-width="4"/>',
    MascotaTruck.hotDog =>
      '<rect x="262" y="44" width="88" height="30" rx="15" fill="#F2C27B" stroke="$tinta" stroke-width="4"/>'
          '<rect x="254" y="36" width="104" height="20" rx="10" fill="#C8553D" stroke="$tinta" stroke-width="4"/>'
          '<path d="M264 44l8-5 8 5 8-5 8 5 8-5 8 5 8-5 8 5 8-5 8 5" fill="none" stroke="#FFC229" stroke-width="4" stroke-linecap="round" stroke-linejoin="round"/>',
    MascotaTruck.taco =>
      '<path d="M266 78A40 40 0 0 1 346 78Z" fill="#F4D28B" stroke="$tinta" stroke-width="4" stroke-linejoin="round"/>'
          '<path d="M276 72a30 30 0 0 1 60 0" fill="none" stroke="#D9692B" stroke-width="10"/>'
          '<circle cx="290" cy="52" r="4" fill="#6CBF3A"/><circle cx="318" cy="50" r="4" fill="#6CBF3A"/><circle cx="304" cy="46" r="3" fill="#FFF3D6"/>'
          '<path d="M300 20l12 16h-24z" fill="#FFC229" stroke="$tinta" stroke-width="3" stroke-linejoin="round"/>',
  });
  final festones = StringBuffer('M106 88H322V102');
  for (var i = 0; i < 16; i++) {
    festones.write('q-6.75 10-13.5 0');
  }
  final rayas = StringBuffer();
  for (var i = 1; i < 16; i += 2) {
    rayas.write('M${n(106 + 13.5 * i)} 88h13.5v14q-6.75 10-13.5 0Z');
  }
  b.write(
    '<path d="M84 78v8M224 78v8" stroke="$tinta" stroke-width="5"/>'
    '<rect x="56" y="44" width="196" height="36" rx="10" fill="#FFF3D6" stroke="$tinta" stroke-width="4"/>'
    '<rect x="16" y="84" width="328" height="112" rx="20" fill="$cuerpo" stroke="$tinta" stroke-width="5"/>'
    '<rect x="30" y="98" width="54" height="42" rx="8" fill="#BFE8F2" stroke="$tinta" stroke-width="4"/>'
    '<path d="M38 106l14-2" stroke="#FFFFFF" stroke-width="4" stroke-linecap="round"/>'
    '<path d="M96 88v104" stroke="$tinta" stroke-width="3" opacity=".45"/>'
    '<rect x="112" y="106" width="204" height="54" rx="6" fill="$tinta"/>'
    '<circle cx="150" cy="128" r="9" fill="#C68B5E"/><path d="M140 122h20v-8h-20z" fill="#FFFFFF" stroke="$tinta" stroke-width="2"/>'
    '<path d="${festones}Z" fill="$toldoA" stroke="$tinta" stroke-width="4" stroke-linejoin="round"/>'
    '<path d="$rayas" fill="$toldoB"/>'
    '<path d="M106 88H322" stroke="$tinta" stroke-width="4"/>'
    '<rect x="104" y="158" width="220" height="10" rx="3" fill="#B5652B" stroke="$tinta" stroke-width="3"/>'
    '<rect x="20" y="172" width="320" height="14" fill="url(#talTruck)" stroke="$tinta" stroke-width="3"/>'
    '<rect x="17" y="148" width="10" height="16" rx="3" fill="#FFC229" stroke="$tinta" stroke-width="3"/>'
    '<circle cx="88" cy="194" r="24" fill="$tinta"/><circle cx="88" cy="194" r="11" fill="#C9BBA8"/>'
    '<circle cx="272" cy="194" r="24" fill="$tinta"/><circle cx="272" cy="194" r="11" fill="#C9BBA8"/>',
  );
  return documento('0 0 360 230', b.toString());
}
