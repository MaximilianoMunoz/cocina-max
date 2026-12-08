import '../../../features/partida/domain/ingrediente.dart';
import 'svg_hotdog.dart';
import 'svg_pastor.dart';

const _t = '#3B1F14';
final _cache = <(Ingrediente, int, int), String>{};

/// Pasos con los que se dibuja la cocción (para no generar un SVG por
/// frame).
const _pasos = 12;

/// SVG del ingrediente (viewBox 64×64), igual al componente "Ingrediente"
/// del canvas. [punto] es qué tan cocido va lo que se asa o se fríe: 0
/// crudo, 1 en su punto, 2 quemado (sin valor = en su punto). [llenado] (0 a
/// 1) es lo lleno del vaso en las bebidas.
String svgIngrediente(Ingrediente i, {double? punto, double llenado = 1}) {
  final p = ((punto ?? 1).clamp(0.0, 2.0) * _pasos).round();
  final nivel = (llenado.clamp(0.0, 1.0) * 10).round();
  return _cache.putIfAbsent(
    (i, p, nivel),
    () =>
        '<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 64 64">'
        '${_cuerpo(i, p / _pasos, nivel / 10)}</svg>',
  );
}

/// Solo el dibujo (sin `<svg>`), para meterlo en otro: la carne en la
/// plancha, las papas en la canastilla…
String cuerpoIngrediente(Ingrediente i, {double? punto, double llenado = 1}) =>
    _cuerpo(i, (punto ?? 1).clamp(0.0, 2.0), llenado.clamp(0.0, 1.0));

/// Color entre [crudo] (punto 0), [listo] (1) y [quemado] (2).
String _degradado(double punto, int crudo, int listo, int quemado) {
  final (a, b, t) = punto <= 1
      ? (crudo, listo, punto)
      : (listo, quemado, punto - 1);
  int canal(int c, int d) => (c + (d - c) * t).round().clamp(0, 255);
  final r = canal(a >> 16 & 0xFF, b >> 16 & 0xFF);
  final g = canal(a >> 8 & 0xFF, b >> 8 & 0xFF);
  final bl = canal(a & 0xFF, b & 0xFF);
  return '#${((r << 16) | (g << 8) | bl).toRadixString(16).padLeft(6, '0')}';
}

String _carneC(double punto) => _degradado(punto, 0xE98A8C, 0x7A3B1E, 0x221510);

String _fritoC(double punto) => _degradado(punto, 0xF7E9BC, 0xFFC229, 0x4A3020);

/// Oscurece un color `#RRGGBB` en [f] (0 a 1), para costados y sombras.
String _oscuro(String hex, double f) {
  final v = int.parse(hex.substring(1), radix: 16);
  int c(int x) => (x * (1 - f)).round().clamp(0, 255);
  final r = c(v >> 16 & 0xFF);
  final g = c(v >> 8 & 0xFF);
  final b = c(v & 0xFF);
  return '#${((r << 16) | (g << 8) | b).toRadixString(16).padLeft(6, '0')}';
}

String _o(double v) => v.toStringAsFixed(2);

/// Torta de carne en 3/4: cara de arriba, costado más oscuro, costra,
/// marmoleado mientras está cruda y marcas de parrilla al dorarse.
String _carne(double punto) {
  final arriba = _carneC(punto);
  final lado = _oscuro(arriba, .3);
  final crudo = (1 - punto * 1.6).clamp(0.0, 1.0);
  final marcas = ((punto - .35) / .65).clamp(0.0, 1.0) * .55;
  final b = StringBuffer(
    '<path d="M7 33v8c0 8 11 14 25 14s25-6 25-14v-8z" fill="$lado" stroke="$_t" stroke-width="2.5" stroke-linejoin="round"/>'
    '<ellipse cx="32" cy="33" rx="25" ry="13" fill="$arriba" stroke="$_t" stroke-width="2.5"/>'
    '<g fill="$lado" opacity=".5"><circle cx="18" cy="33" r="2.2"/><circle cx="27" cy="27" r="1.8"/><circle cx="39" cy="29" r="2.3"/><circle cx="46" cy="35" r="1.9"/><circle cx="31" cy="38" r="2"/><circle cx="21" cy="39" r="1.5"/><circle cx="41" cy="40" r="1.6"/></g>',
  );
  if (crudo > 0) {
    b.write(
      '<g fill="#FFE5E2" opacity="${_o(crudo)}"><ellipse cx="21" cy="31" rx="3.2" ry="1.4"/><ellipse cx="35" cy="26" rx="2.8" ry="1.2"/><ellipse cx="45" cy="33" rx="3" ry="1.3"/><ellipse cx="29" cy="37" rx="2.4" ry="1.1"/><ellipse cx="39" cy="38" rx="2" ry="1"/></g>',
    );
  }
  if (marcas > 0 && punto < 1.85) {
    b.write(
      '<path d="M15 30l9 8M25 26l12 11M37 25l11 10" stroke="#2A1610" stroke-width="3.2" stroke-linecap="round" opacity="${_o(marcas)}"/>',
    );
  }
  b.write(
    '<path d="M17 27c5-4 12-5 19-5" stroke="#FFFFFF" stroke-width="2.6" fill="none" stroke-linecap="round" opacity=".3"/>'
    '<path d="M16 46v3M28 49v3M41 48v3" stroke="$_t" stroke-width="2" stroke-linecap="round" opacity=".25"/>',
  );
  return b.toString();
}

/// Botella de salsa para apretar: boquilla, tapa, cuerpo con brillo y
/// etiqueta.
String _botella(String cuerpo, String tapa) =>
    '<path d="M29 3h6l2 10H27z" fill="$tapa" stroke="$_t" stroke-width="2.5" stroke-linejoin="round"/>'
    '<rect x="22" y="12" width="20" height="8" rx="2.5" fill="$tapa" stroke="$_t" stroke-width="2.5"/>'
    '<path d="M19 24c0-3 2-5 5-5h16c3 0 5 2 5 5v29c0 4-3 7-7 7H26c-4 0-7-3-7-7z" fill="$cuerpo" stroke="$_t" stroke-width="2.5"/>'
    '<path d="M40 22v30" stroke="${_oscuro(cuerpo, .25)}" stroke-width="4" stroke-linecap="round" opacity=".6"/>'
    '<rect x="19" y="32" width="26" height="12" fill="#FFF3D6" stroke="$_t" stroke-width="2"/>'
    '<circle cx="32" cy="38" r="3.5" fill="$cuerpo"/>'
    '<path d="M24 23v8M24 47v6" stroke="#FFFFFF" stroke-width="3" stroke-linecap="round" opacity=".5"/>';

/// Vaso con popote, tapa, hielos (si ya está lleno) y brillo; [llenado]
/// va de 0 a 1.
String _vaso(String liquido, String tapa, double llenado) {
  final b = StringBuffer('<path d="M15 17h34l-4 41H19z" fill="#EAF6F8"/>');
  if (llenado > 0) {
    final y0 = 57 - 37 * llenado;
    final xl = 15 + (y0 - 17) * 4 / 41;
    final xr = 49 - (y0 - 17) * 4 / 41;
    b.write(
      '<polygon points="${xl.toStringAsFixed(1)},${y0.toStringAsFixed(1)} '
      '${xr.toStringAsFixed(1)},${y0.toStringAsFixed(1)} 45,57 19,57" fill="$liquido"/>'
      '<path d="M${(xl + 1).toStringAsFixed(1)} ${(y0 + 1.5).toStringAsFixed(1)}H${(xr - 1).toStringAsFixed(1)}" stroke="#FFFFFF" stroke-width="1.6" opacity=".45"/>',
    );
    if (llenado >= .7) {
      b.write(
        '<g fill="#FFFFFF" fill-opacity=".55" stroke="#FFFFFF" stroke-opacity=".9" stroke-width="1"><rect x="22" y="26" width="8" height="7" rx="1.5" transform="rotate(-12 26 29)"/><rect x="33" y="29" width="8" height="7" rx="1.5" transform="rotate(10 37 32)"/></g>',
      );
    }
  }
  b.write(
    '<path d="M15 17h34l-4 41H19z" fill="none" stroke="$_t" stroke-width="2.5" stroke-linejoin="round"/>'
    '<path d="M20 23l2 29" stroke="#FFFFFF" stroke-width="3" stroke-linecap="round" opacity=".65"/>'
    '<path d="M37 14l7-12" stroke="$_t" stroke-width="6" stroke-linecap="round"/>'
    '<path d="M37 14l7-12" stroke="#FFC229" stroke-width="3.2" stroke-linecap="round"/>'
    '<rect x="12" y="11" width="40" height="8" rx="3.5" fill="$tapa" stroke="$_t" stroke-width="2.5"/>'
    '<path d="M16 14h12" stroke="#FFFFFF" stroke-width="2" stroke-linecap="round" opacity=".5"/>',
  );
  return b.toString();
}

/// Aros de cebolla empanizados (dos, encimados).
String _aros(String color) {
  final b = StringBuffer();
  for (final (cx, cy) in const [(24.0, 40.0), (40.0, 26.0)]) {
    b.write(
      '<ellipse cx="$cx" cy="$cy" rx="14" ry="10.5" fill="none" stroke="$_t" stroke-width="11"/>'
      '<ellipse cx="$cx" cy="$cy" rx="14" ry="10.5" fill="none" stroke="$color" stroke-width="6.5"/>'
      '<ellipse cx="$cx" cy="$cy" rx="14" ry="10.5" fill="none" stroke="${_oscuro(color, .3)}" stroke-width="2" stroke-dasharray="1.5 3.5"/>'
      '<path d="M${cx - 10} ${cy - 6}c3-3 7-4 11-4" stroke="#FFFFFF" stroke-width="2" fill="none" stroke-linecap="round" opacity=".5"/>',
    );
  }
  return b.toString();
}

String _cuerpo(Ingrediente i, double e, double llenado) => switch (i) {
  Ingrediente.carne => _carne(e),
  Ingrediente.salchicha => cuerpoSalchicha(e),
  Ingrediente.tortilla => cuerpoTortilla(e),
  Ingrediente.carnePastor => cuerpoCarnePastor(),
  Ingrediente.panHotDog => cuerpoPanHotDog(),
  Ingrediente.pina => cuerpoPina(),
  Ingrediente.cilantro => cuerpoCilantro(),
  Ingrediente.mayonesa => _botella('#FFF6E0', '#17B2A6'),
  Ingrediente.salsaVerde => cuerpoSalsa(verde: true),
  Ingrediente.salsaRoja => cuerpoSalsa(verde: false),
  Ingrediente.panArriba =>
    '<path d="M5 39c0-17 12-28 27-28s27 11 27 28c0 4-3 6-6 6H11c-3 0-6-2-6-6z" fill="#F0A443"/>'
        '<path d="M5 37c4 4 9 5 27 5s23-1 27-5v2c0 4-3 6-6 6H11c-3 0-6-2-6-6z" fill="#D9842A"/>'
        '<path d="M5 39c0-17 12-28 27-28s27 11 27 28c0 4-3 6-6 6H11c-3 0-6-2-6-6z" fill="none" stroke="$_t" stroke-width="2.5" stroke-linejoin="round"/>'
        '<path d="M12 31c2-9 9-15 18-16" stroke="#FFD99A" stroke-width="4" fill="none" stroke-linecap="round"/>'
        '<g fill="#FFF3D6" stroke="#C98A3A" stroke-width=".9"><ellipse cx="22" cy="24" rx="2.6" ry="1.5" transform="rotate(-25 22 24)"/><ellipse cx="33" cy="19" rx="2.6" ry="1.5" transform="rotate(10 33 19)"/><ellipse cx="43" cy="25" rx="2.6" ry="1.5" transform="rotate(30 43 25)"/><ellipse cx="29" cy="30" rx="2.6" ry="1.5" transform="rotate(-10 29 30)"/><ellipse cx="17" cy="34" rx="2.6" ry="1.5" transform="rotate(-35 17 34)"/><ellipse cx="40" cy="33" rx="2.6" ry="1.5" transform="rotate(15 40 33)"/><ellipse cx="50" cy="34" rx="2.4" ry="1.4" transform="rotate(40 50 34)"/></g>',
  Ingrediente.panAbajo =>
    '<path d="M7 28h50v7c0 9-8 15-16 15H23c-8 0-16-6-16-15z" fill="#E79A3C" stroke="$_t" stroke-width="2.5" stroke-linejoin="round"/>'
        '<ellipse cx="32" cy="28" rx="25" ry="6" fill="#FFDDA6" stroke="$_t" stroke-width="2.5"/>'
        '<g fill="#F2C27E"><circle cx="22" cy="28" r="1.5"/><circle cx="35" cy="27" r="1.3"/><circle cx="43" cy="29" r="1.4"/><circle cx="29" cy="30" r="1.1"/></g>'
        '<path d="M14 38c2 5 6 7 10 8" stroke="#FFC77A" stroke-width="2.5" fill="none" stroke-linecap="round"/>',
  Ingrediente.queso =>
    '<path d="M6 26l26-10 26 10-26 10z" fill="#FFD447" stroke="$_t" stroke-width="2.5" stroke-linejoin="round"/>'
        '<path d="M6 26l26 10v8c0 3-2 4-3 9s-5 4-5 0-2-5-4-3L6 33z" fill="#FFC229" stroke="$_t" stroke-width="2.5" stroke-linejoin="round"/>'
        '<path d="M58 26 32 36v8c1 2 3 2 4 0s3-3 4 0 5 4 5 0v-3l13-7z" fill="#E9A90F" stroke="$_t" stroke-width="2.5" stroke-linejoin="round"/>'
        '<g fill="#E9A90F"><ellipse cx="24" cy="25" rx="3.2" ry="1.8"/><ellipse cx="38" cy="22" rx="2.6" ry="1.5"/><ellipse cx="36" cy="29" rx="2.2" ry="1.3"/></g>'
        '<path d="M15 25l12-5" stroke="#FFF3B0" stroke-width="2.5" stroke-linecap="round"/>',
  Ingrediente.lechuga =>
    '<path d="M6 40c-1-8 4-14 10-14 1-6 8-10 14-7 4-5 12-5 16 1 6-1 12 4 11 11 4 3 3 9-1 11-3 3-7 2-9 0-3 3-8 3-11 0-3 3-8 3-11 0-3 2-7 2-10-1-4 1-8-1-9-1z" fill="#5DB032" stroke="$_t" stroke-width="2.5" stroke-linejoin="round"/>'
        '<path d="M13 37c2-6 7-9 12-8 3-4 9-5 13-1 5-1 10 2 10 7" fill="none" stroke="#9BDB62" stroke-width="5" stroke-linecap="round" stroke-linejoin="round"/>'
        '<path d="M32 46c0-8 0-15 1-20M32 37c-5-2-9-4-13-4M33 33c5-2 9-3 13-2" stroke="#E2F7C9" stroke-width="2" fill="none" stroke-linecap="round"/>',
  Ingrediente.jitomate =>
    '<circle cx="32" cy="33" r="22" fill="#E8412C" stroke="$_t" stroke-width="2.5"/>'
        '<circle cx="32" cy="33" r="17.5" fill="#F26B57"/>'
        '<g fill="#FF9F8B"><ellipse cx="32" cy="23" rx="5.5" ry="4.5"/><ellipse cx="41" cy="38" rx="5.5" ry="4.5" transform="rotate(60 41 38)"/><ellipse cx="23" cy="38" rx="5.5" ry="4.5" transform="rotate(-60 23 38)"/></g>'
        '<g fill="#FFE7B0"><ellipse cx="30" cy="23" rx="1.2" ry="1.9"/><ellipse cx="34" cy="23" rx="1.2" ry="1.9"/><ellipse cx="40" cy="36" rx="1.2" ry="1.9" transform="rotate(60 40 36)"/><ellipse cx="42" cy="40" rx="1.2" ry="1.9" transform="rotate(60 42 40)"/><ellipse cx="24" cy="36" rx="1.2" ry="1.9" transform="rotate(-60 24 36)"/><ellipse cx="22" cy="40" rx="1.2" ry="1.9" transform="rotate(-60 22 40)"/></g>'
        '<path d="M32 30V16M35 35l12 7M29 35l-12 7" stroke="#E8412C" stroke-width="2.6" stroke-linecap="round"/>'
        '<circle cx="32" cy="33" r="4" fill="#E8412C"/>'
        '<path d="M16 26c3-6 8-10 14-11" stroke="#FFFFFF" stroke-width="2.6" fill="none" stroke-linecap="round" opacity=".55"/>',
  Ingrediente.cebolla =>
    '<ellipse cx="27" cy="36" rx="18" ry="16" fill="none" stroke="$_t" stroke-width="8.5"/>'
        '<ellipse cx="27" cy="36" rx="18" ry="16" fill="none" stroke="#B565C8" stroke-width="4.5"/>'
        '<ellipse cx="27" cy="36" rx="11" ry="9.5" fill="none" stroke="$_t" stroke-width="6"/>'
        '<ellipse cx="27" cy="36" rx="11" ry="9.5" fill="none" stroke="#F1DDF6" stroke-width="2.8"/>'
        '<ellipse cx="42" cy="25" rx="13" ry="11" fill="none" stroke="$_t" stroke-width="7.5"/>'
        '<ellipse cx="42" cy="25" rx="13" ry="11" fill="none" stroke="#C47BD4" stroke-width="3.8"/>'
        '<path d="M14 30c2-5 6-8 11-9" stroke="#FFFFFF" stroke-width="2" fill="none" stroke-linecap="round" opacity=".6"/>',
  Ingrediente.jalapeno =>
    '<path d="M12 51c-4-12 4-27 22-31 8-2 14 1 13 7-1 4-5 5-10 6-10 3-14 10-16 18-1 4-6 5-9 0z" fill="#3E9E35" stroke="$_t" stroke-width="2.5" stroke-linejoin="round"/>'
        '<path d="M15 46c0-9 7-17 17-20" stroke="#2E7A27" stroke-width="3" fill="none" stroke-linecap="round" opacity=".6"/>'
        '<path d="M19 42c1-7 6-12 14-15" stroke="#A5E07E" stroke-width="3" fill="none" stroke-linecap="round"/>'
        '<path d="M40 20c1-3 5-5 9-4l-1 5" fill="#2F7A28" stroke="$_t" stroke-width="2" stroke-linejoin="round"/>'
        '<path d="M46 18c3-4 7-6 12-6" stroke="$_t" stroke-width="5.5" fill="none" stroke-linecap="round"/>'
        '<path d="M46 18c3-4 7-6 12-6" stroke="#7A5A2A" stroke-width="2.8" fill="none" stroke-linecap="round"/>',
  Ingrediente.aguacate =>
    '<path d="M32 7c11 0 21 14 21 29 0 12-9 21-21 21S11 48 11 36C11 21 21 7 32 7z" fill="#2F5E22" stroke="$_t" stroke-width="2.5"/>'
        '<path d="M32 12c8 0 16 12 16 24 0 9-7 16-16 16s-16-7-16-16c0-12 8-24 16-24z" fill="#B8D96A"/>'
        '<path d="M32 18c6 0 11 9 11 18 0 6-5 11-11 11s-11-5-11-11c0-9 5-18 11-18z" fill="#E6F0A0"/>'
        '<circle cx="32" cy="37" r="8" fill="#8A4E22" stroke="$_t" stroke-width="2.5"/>'
        '<circle cx="29" cy="34" r="2.4" fill="#C88A55"/>'
        '<path d="M19 26c2-5 5-9 9-11" stroke="#FFFFFF" stroke-width="2.4" fill="none" stroke-linecap="round" opacity=".5"/>',
  Ingrediente.catsup => _botella('#D7261E', '#FFF3D6'),
  Ingrediente.mostaza => _botella('#F2B807', '#E8412C'),
  Ingrediente.chipotle => _botella('#8E3A12', '#FFC229'),
  Ingrediente.papas =>
    '<g stroke="$_t" stroke-width="2"><rect x="18" y="12" width="7.5" height="26" rx="2" transform="rotate(-12 22 25)" fill="${_fritoC(e)}"/><rect x="26" y="6" width="7.5" height="30" rx="2" fill="${_oscuro(_fritoC(e), .08)}"/><rect x="33" y="8" width="7.5" height="28" rx="2" transform="rotate(7 37 22)" fill="${_fritoC(e)}"/><rect x="40" y="13" width="7.5" height="24" rx="2" transform="rotate(16 44 25)" fill="${_oscuro(_fritoC(e), .08)}"/></g>'
        '<g stroke="#FFFFFF" stroke-width="1.6" stroke-linecap="round" opacity=".45"><path d="M21 16l-2 10M29 9v10M36 11l1 10"/></g>'
        '<path d="M15 30h34l-5 28H20z" fill="#E8412C" stroke="$_t" stroke-width="2.5" stroke-linejoin="round"/>'
        '<path d="M15 30c6 4 28 4 34 0" fill="none" stroke="$_t" stroke-width="2.5"/>'
        '<path d="M44 33l-4 23" stroke="#B72E1E" stroke-width="3" stroke-linecap="round" opacity=".6"/>'
        '<path d="M24 46c2-4 5-4 7 0 2-4 5-4 7 0" stroke="#FFC229" stroke-width="2.8" fill="none" stroke-linecap="round"/>',
  Ingrediente.aros => _aros(_fritoC(e)),
  Ingrediente.horchata => _vaso('#F3E9D2', '#17B2A6', llenado),
  Ingrediente.jamaica => _vaso('#9B1B48', '#E4157A', llenado),
  Ingrediente.refresco => _vaso('#5A2A14', '#E8412C', llenado),
  Ingrediente.churros =>
    '<g stroke="$_t" stroke-width="2.5"><rect x="16" y="7" width="10" height="36" rx="5" transform="rotate(-13 21 25)" fill="#D98A3D"/><rect x="27" y="4" width="10" height="38" rx="5" fill="#E09448"/><rect x="38" y="7" width="10" height="36" rx="5" transform="rotate(13 43 25)" fill="#D98A3D"/></g>'
        '<g stroke="#A85F22" stroke-width="1.4"><path d="M30 8v28M33.5 8v28"/><path d="M19 14l-3 22M22.5 13l-2 22" transform="rotate(-13 21 25)"/></g>'
        '<g fill="#FFF3D6"><circle cx="22" cy="17" r="1.3"/><circle cx="31" cy="12" r="1.3"/><circle cx="35" cy="20" r="1.2"/><circle cx="44" cy="19" r="1.3"/><circle cx="25" cy="27" r="1.1"/></g>'
        '<path d="M12 34h40l-8 24H20z" fill="#E4157A" stroke="$_t" stroke-width="2.5" stroke-linejoin="round"/>'
        '<path d="M15 40h34M18 48h28" stroke="#FFF3D6" stroke-width="2.5"/>',
  Ingrediente.helado =>
    '<path d="M18 32h28L32 61z" fill="#E3A35A" stroke="$_t" stroke-width="2.5" stroke-linejoin="round"/>'
        '<path d="M23 38l13 11M28 34l11 9M41 38l-13 11" stroke="#B5652B" stroke-width="1.8"/>'
        '<circle cx="25" cy="30" r="8.5" fill="#FFF3D6" stroke="$_t" stroke-width="2.5"/>'
        '<circle cx="39" cy="30" r="8.5" fill="#8A4B22" stroke="$_t" stroke-width="2.5"/>'
        '<circle cx="32" cy="20" r="11" fill="#F7A8C8" stroke="$_t" stroke-width="2.5"/>'
        '<path d="M26 30c0 3 2 4 2 6" stroke="#F7A8C8" stroke-width="3" stroke-linecap="round"/>'
        '<path d="M25 15c2-3 5-4 8-4" stroke="#FFFFFF" stroke-width="2.4" fill="none" stroke-linecap="round" opacity=".6"/>'
        '<circle cx="33" cy="8" r="4" fill="#E8412C" stroke="$_t" stroke-width="2"/>',
};
