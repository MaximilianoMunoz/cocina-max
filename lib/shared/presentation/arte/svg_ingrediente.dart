import '../../../features/partida/domain/cocina.dart';
import '../../../features/partida/domain/ingrediente.dart';

const _t = '#3B1F14';
final _cache = <(Ingrediente, EstadoCoccion?, int), String>{};

/// SVG del ingrediente (viewBox 64×64), igual al componente "Ingrediente"
/// del canvas. [estado] cambia el color de lo que se fríe o se asa; [llenado]
/// (0 a 1) es lo lleno del vaso en las bebidas. Anillos y palomitas los pone
/// el widget encima.
String svgIngrediente(
  Ingrediente i, {
  EstadoCoccion? estado,
  double llenado = 1,
}) {
  final nivel = (llenado.clamp(0.0, 1.0) * 10).round();
  return _cache.putIfAbsent(
    (i, estado, nivel),
    () =>
        '<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 64 64">'
        '${_cuerpo(i, estado, nivel / 10)}</svg>',
  );
}

String _carneC(EstadoCoccion? e) => switch (e) {
  EstadoCoccion.crudo => '#E07A7F',
  EstadoCoccion.cocinando => '#A4532E',
  EstadoCoccion.quemandose => '#5A2A14',
  EstadoCoccion.quemado => '#2B1A14',
  _ => '#7A3B1E',
};

String _fritoC(EstadoCoccion? e) => switch (e) {
  EstadoCoccion.crudo => '#F7E7B0',
  EstadoCoccion.cocinando => '#F5D374',
  EstadoCoccion.quemandose => '#C98A1F',
  EstadoCoccion.quemado => '#4A3020',
  _ => '#FFC229',
};

String _botella(String cuerpo, String tapa) =>
    '<path d="M27 7h10l2 9H25z" fill="$tapa" stroke="$_t" stroke-width="2.5" stroke-linejoin="round"/>'
    '<rect x="20" y="15" width="24" height="43" rx="8" fill="$cuerpo" stroke="$_t" stroke-width="2.5"/>'
    '<rect x="20" y="29" width="24" height="12" fill="#FFF3D6" stroke="$_t" stroke-width="2"/>'
    '<circle cx="32" cy="35" r="3.5" fill="$cuerpo"/>'
    '<path d="M25 20v6" stroke="#FFFFFF" stroke-width="3" stroke-linecap="round" opacity=".5"/>';

String _vaso(String liquido, String tapa, double llenado) {
  final b = StringBuffer('<path d="M16 16h32l-4 42H20z" fill="#EAF6F8"/>');
  if (llenado > 0) {
    final y0 = 57 - 38 * llenado;
    final xl = 16 + (y0 - 16) * 4 / 42;
    final xr = 48 - (y0 - 16) * 4 / 42;
    b.write(
      '<polygon points="${xl.toStringAsFixed(1)},${y0.toStringAsFixed(1)} '
      '${xr.toStringAsFixed(1)},${y0.toStringAsFixed(1)} 44,57 20,57" fill="$liquido"/>',
    );
  }
  b.write(
    '<path d="M16 16h32l-4 42H20z" fill="none" stroke="$_t" stroke-width="2.5" stroke-linejoin="round"/>'
    '<path d="M21 22l2 30" stroke="#FFFFFF" stroke-width="3" stroke-linecap="round" opacity=".6"/>'
    '<path d="M37 13l6-11" stroke="#FFC229" stroke-width="4" stroke-linecap="round"/>'
    '<rect x="13" y="11" width="38" height="7" rx="3" fill="$tapa" stroke="$_t" stroke-width="2.5"/>',
  );
  return b.toString();
}

String _cuerpo(Ingrediente i, EstadoCoccion? e, double llenado) => switch (i) {
  Ingrediente.carne =>
    '<ellipse cx="32" cy="37" rx="25" ry="17" fill="${_carneC(e)}" stroke="$_t" stroke-width="2.5"/>'
        '<ellipse cx="25" cy="31" rx="10" ry="4" fill="#FFFFFF" opacity=".18"/>'
        '${e == EstadoCoccion.crudo
            ? '<g fill="#F7C6C2"><circle cx="22" cy="35" r="2"/><circle cx="34" cy="31" r="1.8"/><circle cx="42" cy="39" r="2"/><circle cx="30" cy="43" r="1.6"/></g>'
            : e == EstadoCoccion.quemado
            ? ''
            : '<path d="M18 31l10 12M28 27l12 14M40 27l8 9" stroke="$_t" stroke-width="3" stroke-linecap="round" opacity=".5"/>'}',
  Ingrediente.panArriba =>
    '<path d="M7 40c0-16 11-26 25-26s25 10 25 26z" fill="#F0A443" stroke="$_t" stroke-width="2.5" stroke-linejoin="round"/>'
        '<path d="M6 40h52v4c0 3-2 5-5 5H11c-3 0-5-2-5-5z" fill="#DA8429" stroke="$_t" stroke-width="2.5"/>'
        '<path d="M16 29c3-6 8-9 14-9" stroke="#FFD68A" stroke-width="3" fill="none" stroke-linecap="round"/>'
        '<g fill="#FFF3D6"><ellipse cx="24" cy="27" rx="2.2" ry="1.3"/><ellipse cx="35" cy="22" rx="2.2" ry="1.3"/><ellipse cx="43" cy="29" rx="2.2" ry="1.3"/><ellipse cx="31" cy="33" rx="2.2" ry="1.3"/><ellipse cx="19" cy="35" rx="2.2" ry="1.3"/></g>',
  Ingrediente.panAbajo =>
    '<path d="M8 28h48v6c0 9-7 14-14 14H22c-7 0-14-5-14-14z" fill="#E79A3C" stroke="$_t" stroke-width="2.5" stroke-linejoin="round"/>'
        '<path d="M8 28h48v6H8z" fill="#FFE2A8" stroke="$_t" stroke-width="2.5"/>',
  Ingrediente.queso =>
    '<path d="M8 22h48v18c-3 0-4 6-7 6s-3-6-6-6H30c-1 6-3 8-5 8s-3-8-5-8H8z" fill="#FFC229" stroke="$_t" stroke-width="2.5" stroke-linejoin="round"/>'
        '<circle cx="20" cy="30" r="3" fill="#E9A90F"/><circle cx="40" cy="28" r="2.5" fill="#E9A90F"/><circle cx="47" cy="35" r="2" fill="#E9A90F"/>',
  Ingrediente.lechuga =>
    '<path d="M6 38c2-12 12-18 20-14 4-6 14-6 18 0 8-3 15 4 14 14-4-2-7 3-11 0-3 4-8 4-11 0-4 4-9 4-12 0-4 3-9 3-12 0-2 0-4 1-6 0z" fill="#6CBF3A" stroke="$_t" stroke-width="2.5" stroke-linejoin="round"/>'
        '<path d="M14 34c6-4 12-6 18-6M32 28c6 0 12 2 18 6" stroke="#B4E68A" stroke-width="2" fill="none" stroke-linecap="round"/>',
  Ingrediente.jitomate =>
    '<circle cx="32" cy="32" r="20" fill="#E8412C" stroke="$_t" stroke-width="2.5"/>'
        '<circle cx="32" cy="32" r="14" fill="#F2705F"/>'
        '<path d="M32 18v28M18 32h28" stroke="#E8412C" stroke-width="3"/>'
        '<g fill="#FFE2B0"><ellipse cx="25" cy="25" rx="2" ry="3"/><ellipse cx="39" cy="25" rx="2" ry="3"/><ellipse cx="25" cy="39" rx="2" ry="3"/><ellipse cx="39" cy="39" rx="2" ry="3"/></g>',
  Ingrediente.cebolla =>
    '<circle cx="32" cy="32" r="20" fill="#F4E4F7" stroke="$_t" stroke-width="2.5"/>'
        '<circle cx="32" cy="32" r="14" fill="none" stroke="#B98BC2" stroke-width="2.5"/>'
        '<circle cx="32" cy="32" r="8" fill="none" stroke="#B98BC2" stroke-width="2.5"/>',
  Ingrediente.jalapeno =>
    '<path d="M14 46c-2-14 10-26 28-26 6 0 8 6 3 8-12 1-20 8-23 19-2 5-7 5-8-1z" fill="#3E8E2F" stroke="$_t" stroke-width="2.5" stroke-linejoin="round"/>'
        '<path d="M44 21c2-5 6-8 10-8" stroke="#6B8E23" stroke-width="4" fill="none" stroke-linecap="round"/>'
        '<path d="M20 40c1-6 6-12 14-14" stroke="#7CCB5E" stroke-width="2.5" fill="none" stroke-linecap="round"/>',
  Ingrediente.aguacate =>
    '<path d="M32 8c10 0 20 14 20 28 0 11-9 20-20 20S12 47 12 36C12 22 22 8 32 8z" fill="#3E6E2A" stroke="$_t" stroke-width="2.5"/>'
        '<path d="M32 13c8 0 15 12 15 23 0 8-7 15-15 15s-15-7-15-15c0-11 7-23 15-23z" fill="#C5E07A"/>'
        '<circle cx="32" cy="38" r="8" fill="#9A5A2A" stroke="$_t" stroke-width="2.5"/>'
        '<circle cx="29.5" cy="35.5" r="2" fill="#C88A55"/>',
  Ingrediente.catsup => _botella('#D7261E', '#FFF3D6'),
  Ingrediente.mostaza => _botella('#F2B807', '#E8412C'),
  Ingrediente.chipotle => _botella('#8E3A12', '#FFC229'),
  Ingrediente.papas =>
    '<g fill="${_fritoC(e)}" stroke="$_t" stroke-width="2"><rect x="19" y="13" width="7" height="24" rx="2" transform="rotate(-10 23 25)"/><rect x="27" y="8" width="7" height="27" rx="2"/><rect x="34" y="10" width="7" height="26" rx="2" transform="rotate(8 37 23)"/><rect x="40" y="15" width="7" height="22" rx="2" transform="rotate(16 43 26)"/></g>'
        '<path d="M17 30h30l-4 27H21z" fill="#E8412C" stroke="$_t" stroke-width="2.5" stroke-linejoin="round"/>'
        '<path d="M24 41c3 3 13 3 16 0" stroke="#FFC229" stroke-width="2.5" fill="none" stroke-linecap="round"/>',
  Ingrediente.aros =>
    '<ellipse cx="24" cy="39" rx="14" ry="10" fill="none" stroke="$_t" stroke-width="10"/>'
        '<ellipse cx="24" cy="39" rx="14" ry="10" fill="none" stroke="${_fritoC(e)}" stroke-width="5.5"/>'
        '<ellipse cx="40" cy="26" rx="14" ry="10" fill="none" stroke="$_t" stroke-width="10"/>'
        '<ellipse cx="40" cy="26" rx="14" ry="10" fill="none" stroke="${_fritoC(e)}" stroke-width="5.5"/>',
  Ingrediente.horchata => _vaso('#F3E9D2', '#17B2A6', llenado),
  Ingrediente.jamaica => _vaso('#9B1B48', '#E4157A', llenado),
  Ingrediente.refresco => _vaso('#5A2A14', '#E8412C', llenado),
  Ingrediente.churros =>
    '<g fill="#D98A3D" stroke="$_t" stroke-width="2.5"><rect x="17" y="8" width="9" height="34" rx="4.5" transform="rotate(-12 21 25)"/><rect x="28" y="5" width="9" height="36" rx="4.5"/><rect x="39" y="8" width="9" height="34" rx="4.5" transform="rotate(12 43 25)"/></g>'
        '<path d="M31 9v26M34 9v26" stroke="#B5652B" stroke-width="1.5"/>'
        '<g fill="#FFF3D6"><circle cx="22" cy="18" r="1.3"/><circle cx="33" cy="14" r="1.3"/><circle cx="44" cy="20" r="1.3"/></g>'
        '<path d="M13 34h38l-8 24H21z" fill="#E4157A" stroke="$_t" stroke-width="2.5" stroke-linejoin="round"/>'
        '<path d="M16 40h32" stroke="#FFF3D6" stroke-width="2.5"/>',
  Ingrediente.helado =>
    '<path d="M19 32h26L32 61z" fill="#E3A35A" stroke="$_t" stroke-width="2.5" stroke-linejoin="round"/>'
        '<path d="M24 38l12 10M28 34l10 8M40 38l-12 10" stroke="#B5652B" stroke-width="1.8"/>'
        '<circle cx="25" cy="30" r="8.5" fill="#FFF3D6" stroke="$_t" stroke-width="2.5"/>'
        '<circle cx="39" cy="30" r="8.5" fill="#8A4B22" stroke="$_t" stroke-width="2.5"/>'
        '<circle cx="32" cy="20" r="11" fill="#F7A8C8" stroke="$_t" stroke-width="2.5"/>'
        '<circle cx="33" cy="8" r="4" fill="#E8412C" stroke="$_t" stroke-width="2"/>',
};
