import '../../../features/jugador/domain/apariencia_chef.dart';

enum PoseChef { parado, corriendo, cargando, festejando }

const _t = '#3B1F14';
final _cache = <(AparienciaChef, PoseChef, int?), String>{};

String _hex(int argb) =>
    '#${(argb & 0xFFFFFF).toRadixString(16).padLeft(6, '0').toUpperCase()}';

/// SVG del chef (viewBox 80×120), igual al componente "Chef" del canvas.
/// [jugador] 1 o 2 dibuja el anillo de color bajo los pies (modo en pareja).
String svgChef(AparienciaChef a, PoseChef pose, {int? jugador}) =>
    _cache.putIfAbsent((a, pose, jugador), () => _construir(a, pose, jugador));

String _construir(AparienciaChef a, PoseChef pose, int? jugador) {
  final piel = _hex(a.piel);
  final pelo = _hex(a.colorPelo);
  final mandil = _hex(a.mandil);
  final correr = pose == PoseChef.corriendo;
  final b = StringBuffer(
    '<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 80 120">',
  );

  if (jugador != null) {
    final anillo = jugador == 2 ? '#E4157A' : '#17B2A6';
    b.write(
      '<ellipse cx="40" cy="114" rx="23" ry="5.5" fill="$anillo" fill-opacity=".55" stroke="$anillo" stroke-width="2.5"/>',
    );
  }
  if (correr) {
    b.write(
      '<path d="M2 62h11M0 74h13M4 86h9" stroke="$_t" stroke-width="2.5" stroke-linecap="round" opacity=".55"/>',
    );
  }
  b.write('<g transform="${correr ? 'rotate(7 40 110)' : 'translate(0 0)'}">');

  const piernaI =
      '<rect x="31" y="94" width="8" height="17" rx="3" fill="#4A4340" stroke="$_t" stroke-width="2.5"/>';
  const piernaD =
      '<rect x="41" y="94" width="8" height="17" rx="3" fill="#4A4340" stroke="$_t" stroke-width="2.5"/>';
  if (correr) {
    b.write(
      '<g transform="rotate(32 35 94)">$piernaI<ellipse cx="34" cy="112" rx="6" ry="3.2" fill="$_t"/></g>'
      '<g transform="rotate(-34 45 94)">$piernaD<ellipse cx="47" cy="112" rx="6" ry="3.2" fill="$_t"/></g>',
    );
  } else {
    b.write(
      '$piernaI$piernaD<ellipse cx="34" cy="112" rx="6" ry="3.2" fill="$_t"/><ellipse cx="46" cy="112" rx="6" ry="3.2" fill="$_t"/>',
    );
  }

  String brazo(double cx) =>
      '<ellipse cx="$cx" cy="78" rx="6" ry="13" fill="#FFFFFF" stroke="$_t" stroke-width="2.5"/>';
  String mano(double cx) =>
      '<circle cx="$cx" cy="92" r="4.5" fill="$piel" stroke="$_t" stroke-width="2.2"/>';
  switch (pose) {
    case PoseChef.parado:
      b.write('${brazo(22)}${brazo(58)}${mano(22)}${mano(58)}');
    case PoseChef.corriendo:
      b.write(
        '<g transform="rotate(38 24 66)">${brazo(24)}${mano(24)}</g>'
        '<g transform="rotate(-38 56 66)">${brazo(56)}${mano(56)}</g>',
      );
    case PoseChef.cargando:
      b.write('${brazo(22)}${mano(22)}');
    case PoseChef.festejando:
      // Los brazos van arriba, después del cuerpo.
      break;
  }

  // Filipina y mandil.
  b.write(
    '<path d="M20 98c0-26 8-40 20-40s20 14 20 40z" fill="#FFFFFF" stroke="$_t" stroke-width="2.5" stroke-linejoin="round"/>'
    '<g fill="$_t"><circle cx="35" cy="67" r="1.6"/><circle cx="35" cy="74" r="1.6"/><circle cx="45" cy="67" r="1.6"/><circle cx="45" cy="74" r="1.6"/></g>'
    '<path d="M27 80h26v19q-13 5-26 0z" fill="$mandil" stroke="$_t" stroke-width="2.5" stroke-linejoin="round"/>',
  );
  switch (a.estampado) {
    case EstampadoMandil.rayas:
      b.write(
        '<path d="M32 81v20M37 81v21M42 81v21M47 81v20" stroke="#FFFFFF" stroke-width="2" opacity=".55"/>',
      );
    case EstampadoMandil.talavera:
      b.write(
        '<g fill="#FFF3D6"><circle cx="33" cy="86" r="2.6"/><circle cx="47" cy="86" r="2.6"/><circle cx="40" cy="93" r="2.6"/><circle cx="33" cy="98" r="1.6"/><circle cx="47" cy="98" r="1.6"/></g>'
        '<g fill="#6A2C8F"><circle cx="33" cy="86" r="1"/><circle cx="47" cy="86" r="1"/><circle cx="40" cy="93" r="1"/></g>',
      );
    case EstampadoMandil.liso:
      break;
  }
  b.write(
    '<path d="M27 81l-5-4M53 81l5-4" stroke="$_t" stroke-width="2.2" stroke-linecap="round"/>',
  );

  if (pose == PoseChef.cargando) {
    b.write(
      '<g transform="rotate(-140 58 66)">${brazo(58)}</g>'
      '<ellipse cx="71" cy="46" rx="15" ry="3.5" fill="#FFFFFF" stroke="$_t" stroke-width="2.2"/>'
      '<path d="M61 40h20v2c0 2-2 3-4 3H65c-2 0-4-1-4-3z" fill="#E79A3C" stroke="$_t" stroke-width="2"/>'
      '<rect x="60" y="36" width="22" height="5" rx="2.5" fill="#7A3B1E" stroke="$_t" stroke-width="2"/>'
      '<rect x="59" y="34" width="24" height="3" rx="1.5" fill="#6CBF3A"/>'
      '<path d="M61 34c0-8 20-8 20 0z" fill="#F0A443" stroke="$_t" stroke-width="2"/>'
      '<circle cx="71" cy="50" r="4.5" fill="$piel" stroke="$_t" stroke-width="2.2"/>',
    );
  }

  if (pose == PoseChef.festejando) {
    // Los dos puños arriba.
    b.write(
      '<g transform="rotate(150 23 66)">${brazo(23)}${mano(23)}</g>'
      '<g transform="rotate(-150 57 66)">${brazo(57)}${mano(57)}</g>',
    );
  }

  // Pelo de atrás, cuello, paliacate, orejas y cabeza.
  if (a.pelo == PeloChef.chongo) {
    b.write(
      '<circle cx="40" cy="15" r="7" fill="$pelo" stroke="$_t" stroke-width="2.5"/>',
    );
  }
  if (a.pelo == PeloChef.largo) {
    b.write(
      '<path d="M22 34c0-18 36-18 36 0l2 22-10-2V38H30v16l-10 2z" fill="$pelo" stroke="$_t" stroke-width="2.5" stroke-linejoin="round"/>',
    );
  }
  b.write(
    '<rect x="35" y="49" width="10" height="10" fill="$piel" stroke="$_t" stroke-width="2.5"/>',
  );
  if (a.accesorio == AccesorioChef.paliacate) {
    b.write(
      '<path d="M30 56h20l-10 10z" fill="#E8412C" stroke="$_t" stroke-width="2.2" stroke-linejoin="round"/>',
    );
  }
  b.write(
    '<circle cx="24" cy="38" r="4" fill="$piel" stroke="$_t" stroke-width="2.2"/>'
    '<circle cx="56" cy="38" r="4" fill="$piel" stroke="$_t" stroke-width="2.2"/>'
    '<circle cx="40" cy="36" r="16" fill="$piel" stroke="$_t" stroke-width="2.5"/>',
  );
  b.write(switch (a.pelo) {
    PeloChef.corto =>
      '<path d="M24 34c-1-13 8-16 16-16s17 3 16 16c-5-7-27-7-32 0z" fill="$pelo" stroke="$_t" stroke-width="2.5" stroke-linejoin="round"/>',
    PeloChef.chongo =>
      '<path d="M24 36c-1-13 8-16 16-16s17 3 16 16c-4-8-28-8-32 0z" fill="$pelo" stroke="$_t" stroke-width="2.5" stroke-linejoin="round"/>',
    PeloChef.rizado =>
      '<g fill="$pelo" stroke="$_t" stroke-width="2.2"><circle cx="26" cy="29" r="6"/><circle cx="31" cy="22" r="6.5"/><circle cx="40" cy="19" r="7"/><circle cx="49" cy="22" r="6.5"/><circle cx="54" cy="29" r="6"/></g>',
    PeloChef.largo =>
      '<path d="M24 34c0-12 8-15 16-15s16 3 16 15c-8-3-12-8-16-8s-8 5-16 8z" fill="$pelo" stroke="$_t" stroke-width="2.5" stroke-linejoin="round"/>',
    PeloChef.rapado =>
      '<path d="M26 30c3-9 25-9 28 0" stroke="$pelo" stroke-width="5" fill="none" stroke-linecap="round" opacity=".55"/>',
  });

  // Cara.
  b.write(
    '<g fill="$_t"><circle cx="34" cy="37" r="2.3"/><circle cx="46" cy="37" r="2.3"/></g>'
    '<path d="M31 32l5-1M44 31l5 1" stroke="$_t" stroke-width="2" stroke-linecap="round"/>'
    '${pose == PoseChef.festejando ? '<path d="M33.5 42h13q-1 8-6.5 8t-6.5-8z" fill="#7A2E1E" stroke="$_t" stroke-width="2" stroke-linejoin="round"/><path d="M36 47q4 2.5 8 0" stroke="#F28CA0" stroke-width="2.5" fill="none" stroke-linecap="round"/>' : '<path d="M35 43q5 4.5 10 0" stroke="$_t" stroke-width="2.4" fill="none" stroke-linecap="round"/>'}'
    '<g fill="#F28CA0" opacity=".55"><circle cx="29" cy="42" r="3"/><circle cx="51" cy="42" r="3"/></g>',
  );
  if (a.accesorio == AccesorioChef.bigote) {
    b.write(
      '<path d="M33 42c3-3 6-2 7 0 1-2 4-3 7 0-3 3-6 2-7 1-1 1-4 2-7-1z" fill="$pelo" stroke="$_t" stroke-width="1.5" stroke-linejoin="round"/>',
    );
  }
  if (a.accesorio == AccesorioChef.lentes) {
    b.write(
      '<g fill="#FFFFFF" fill-opacity=".3" stroke="$_t" stroke-width="2"><circle cx="34" cy="37" r="5"/><circle cx="46" cy="37" r="5"/></g><path d="M39 37h2" stroke="$_t" stroke-width="2"/>',
    );
  }

  b.write(switch (a.gorro) {
    GorroChef.alto =>
      '<g fill="#FFFFFF" stroke="$_t" stroke-width="2.5"><circle cx="29" cy="11" r="8"/><circle cx="51" cy="11" r="8"/><circle cx="40" cy="6" r="9"/></g>'
          '<rect x="25" y="14" width="30" height="9" rx="2.5" fill="#FFFFFF" stroke="$_t" stroke-width="2.5"/>'
          '<path d="M33 15v7M40 15v7M47 15v7" stroke="#D9D2C3" stroke-width="1.8"/>',
    GorroChef.bandana =>
      '<path d="M23 32c0-17 34-17 34 0-7-5-27-5-34 0z" fill="$mandil" stroke="$_t" stroke-width="2.5" stroke-linejoin="round"/>'
          '<g fill="#FFFFFF"><circle cx="32" cy="24" r="1.6"/><circle cx="40" cy="21" r="1.6"/><circle cx="48" cy="24" r="1.6"/></g>'
          '<path d="M56 28l7-4-1 8z" fill="$mandil" stroke="$_t" stroke-width="2" stroke-linejoin="round"/>',
    GorroChef.gorra =>
      '<path d="M24 30c0-15 32-15 32 0z" fill="#E8412C" stroke="$_t" stroke-width="2.5"/>'
          '<path d="M53 28q13 0 15 4-8 2-16-1z" fill="#B72E1E" stroke="$_t" stroke-width="2.2" stroke-linejoin="round"/>'
          '<circle cx="40" cy="16" r="2.2" fill="#FFC229" stroke="$_t" stroke-width="1.5"/>',
    GorroChef.ninguno => '',
  });

  b.write('</g></svg>');
  return b.toString();
}
