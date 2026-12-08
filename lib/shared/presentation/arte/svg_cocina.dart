import 'arte_comun.dart';

const _t = 'stroke="$tinta" stroke-width="2.2" stroke-linejoin="round"';

/// Un adorno de la cocina (dibujo de 40×40). Solo decora.
String cuerpoAdorno(String id) => switch (id) {
  'calavera' =>
    '<circle cx="20" cy="17" r="13" fill="#FFFFFF" $_t/><rect x="13" y="26" width="14" height="9" rx="3" fill="#FFFFFF" $_t/>'
        '<circle cx="15" cy="16" r="4" fill="#17B2A6" $_t/><circle cx="25" cy="16" r="4" fill="#E4157A" $_t/>'
        '<path d="M20 21l-2 3h4z" fill="$tinta"/><path d="M16 30v4M20 30v4M24 30v4" stroke="$tinta" stroke-width="1.5"/>'
        '<circle cx="20" cy="7" r="2.5" fill="#FFC229"/>',
  'mascara' =>
    '<path d="M8 21Q8 4 20 4T32 21Q32 35 20 37Q8 35 8 21Z" fill="#E4157A" $_t/>'
        '<path d="M11 17q4-5 8 0q-4 4-8 0zM21 17q4-5 8 0q-4 4-8 0z" fill="#FFFFFF" stroke="#FFC229" stroke-width="2"/>'
        '<path d="M20 4v8" stroke="#FFC229" stroke-width="3"/><ellipse cx="20" cy="29" rx="5" ry="3" fill="#FFFFFF" stroke="#FFC229" stroke-width="2"/>',
  'nopal' =>
    '<rect x="5" y="5" width="30" height="30" rx="2" fill="#FFF3D6" stroke="#B5652B" stroke-width="4"/>'
        '<ellipse cx="20" cy="25" rx="6" ry="8" fill="#6CBF3A" $_t/><ellipse cx="13" cy="15" rx="4" ry="6" fill="#6CBF3A" $_t/>'
        '<ellipse cx="27" cy="14" rx="4" ry="6" fill="#6CBF3A" $_t/>',
  'maceta' =>
    '<ellipse cx="20" cy="14" rx="7" ry="10" fill="#6CBF3A" $_t/><ellipse cx="11" cy="10" rx="4" ry="6" fill="#6CBF3A" $_t/>'
        '<circle cx="20" cy="4" r="2.5" fill="#E4157A"/><path d="M9 24h22l-3 13H12z" fill="#C8553D" $_t/>'
        '<path d="M10 28h20" stroke="#FFC229" stroke-width="2"/>',
  'cochinito' =>
    '<ellipse cx="20" cy="23" rx="15" ry="11" fill="#F49AC1" $_t/><path d="M11 14l2-6 5 5z" fill="#F49AC1" $_t/>'
        '<ellipse cx="34" cy="22" rx="3" ry="4" fill="#F49AC1" $_t/><circle cx="29" cy="19" r="1.8" fill="$tinta"/>'
        '<path d="M15 13h8" stroke="$tinta" stroke-width="2.5" stroke-linecap="round"/>'
        '<path d="M12 32v5M27 32v5" stroke="$tinta" stroke-width="3" stroke-linecap="round"/>',
  'molcajete' =>
    '<path d="M5 18h30q-2 14-15 14T5 18z" fill="#8F8A84" $_t/>'
        '<path d="M10 31l-2 6M30 31l2 6M20 32v5" stroke="$tinta" stroke-width="3" stroke-linecap="round"/>'
        '<path d="M26 5l-6 13" stroke="#6E6A65" stroke-width="5" stroke-linecap="round"/>'
        '<ellipse cx="20" cy="18" rx="15" ry="3" fill="#C8553D" $_t/>',
  'papelPicado' =>
    '<path d="M1 6q19 6 38 0" fill="none" stroke="$tinta" stroke-width="2"/>'
        '<path d="M4 7h10v14l-5-3-5 3z" fill="#E4157A" $_t/><path d="M15 9h10v14l-5-3-5 3z" fill="#FFC229" $_t/>'
        '<path d="M26 7h10v14l-5-3-5 3z" fill="#17B2A6" $_t/>',
  'pinata' =>
    '<path d="M20 4v6" stroke="$tinta" stroke-width="2"/><circle cx="20" cy="20" r="9" fill="#FFC229" $_t/>'
        '<path d="M20 11L18 2h4zM29 20l9-2v4zM11 20l-9-2v4zM20 29l-2 9h4zM26 14l6-7 1 3zM14 14L8 7 7 10z" fill="#E4157A" $_t/>',
  'foquitos' =>
    '<path d="M1 8q19 12 38 0" fill="none" stroke="$tinta" stroke-width="2"/>'
        '<circle cx="7" cy="14" r="4" fill="#FFC229" $_t/><circle cx="16" cy="18" r="4" fill="#E8412C" $_t/>'
        '<circle cx="25" cy="18" r="4" fill="#6CBF3A" $_t/><circle cx="34" cy="14" r="4" fill="#17B2A6" $_t/>',
  _ => '',
};

/// Adorno suelto (para catálogos y la escena).
String svgAdorno(String id) => documento('0 0 40 40', cuerpoAdorno(id));

/// La pared de atrás de la cocina en su estilo ([ancho]×[alto]): talavera,
/// ladrillo de cantina o neón de noche.
String svgPared(String estilo, double ancho, double alto) {
  final b = StringBuffer();
  switch (estilo) {
    case 'cantina':
      b.write(
        '<defs><pattern id="ladrillo" width="36" height="20" patternUnits="userSpaceOnUse">'
        '<rect width="36" height="20" fill="#C0533A"/>'
        '<path d="M0 0h36M0 10h36M18 0v10M0 10v10M36 10v10" stroke="#8E3424" stroke-width="2"/></pattern></defs>'
        '<rect width="${n(ancho)}" height="${n(alto)}" fill="url(#ladrillo)"/>',
      );
    case 'neon':
      b.write(
        '<rect width="${n(ancho)}" height="${n(alto)}" fill="#2B1838"/>'
        '<g opacity=".18" stroke="#FF5FB0" stroke-width="1">',
      );
      for (var x = 0.0; x < ancho; x += 28) {
        b.write('<path d="M${n(x)} 0V${n(alto)}"/>');
      }
      b.write('</g>');
    default:
      b.write(
        '<defs><pattern id="azulejo" width="28" height="28" patternUnits="userSpaceOnUse">'
        '<rect width="28" height="28" fill="#FFF3D6"/>'
        '<circle cx="14" cy="14" r="6" fill="none" stroke="#17B2A6" stroke-width="3"/>'
        '<circle cx="14" cy="14" r="2" fill="#E4157A"/>'
        '<path d="M0 0h28v28" fill="none" stroke="#E7D7B8" stroke-width="1.5"/></pattern></defs>'
        '<rect width="${n(ancho)}" height="${n(alto)}" fill="url(#azulejo)"/>',
      );
  }
  return documento('0 0 ${n(ancho)} ${n(alto)}', b.toString());
}

/// La cocina por dentro, en chiquito (viewBox 390×230): la pared en su
/// estilo, la plancha y los vitroleros, la barra y los adornos puestos
/// (`pared`, `barra`, `techo` → id). Para "Mi truck" y las visitas.
String svgCocinaPorDentro({
  required String estilo,
  Map<String, String> adornos = const {},
}) {
  final b = StringBuffer();
  final pared = svgPared(estilo, 390, 160);
  // Se mete la pared tal cual (sin la etiqueta <svg>).
  b.write(pared.substring(pared.indexOf('>') + 1, pared.lastIndexOf('</svg>')));
  if (estilo == 'neon') {
    b.write(
      '<path d="M150 70h96" stroke="#3FE0D0" stroke-width="3" stroke-linecap="round"/>'
      '<circle cx="198" cy="46" r="16" fill="none" stroke="#FF5FB0" stroke-width="3"/>',
    );
  } else if (estilo == 'cantina') {
    b.write(
      '<rect x="150" y="36" width="96" height="34" rx="4" fill="$tinta"/>'
      '<path d="M162 53h72" stroke="#FFF3D6" stroke-width="3" stroke-dasharray="8 5"/>',
    );
  }
  final enPared = adornos['pared'];
  if (enPared != null) {
    b.write(
      '<g transform="translate(42 34) scale(1.9)">${cuerpoAdorno(enPared)}</g>',
    );
  }
  b.write(
    '<rect x="140" y="112" width="112" height="40" rx="7" fill="#E8412C" stroke="$tinta" stroke-width="3.5"/>'
    '<rect x="148" y="118" width="96" height="28" rx="4" fill="$tinta"/>'
    '<ellipse cx="174" cy="132" rx="14" ry="6" fill="#8A4A2A"/><ellipse cx="218" cy="132" rx="14" ry="6" fill="#C77A5A"/>'
    '<rect x="264" y="96" width="26" height="54" rx="8" fill="#F6EEDC" stroke="$tinta" stroke-width="3"/>'
    '<rect x="296" y="96" width="26" height="54" rx="8" fill="#8B1A3A" stroke="$tinta" stroke-width="3"/>'
    '<rect x="0" y="150" width="390" height="80" fill="#B5652B"/>'
    '<rect x="0" y="150" width="390" height="10" fill="#8A5A3C" stroke="$tinta" stroke-width="3"/>'
    '<path d="M0 196h390" stroke="#8A5A3C" stroke-width="3"/>',
  );
  final barra = adornos['barra'];
  if (barra != null) {
    b.write(
      '<g transform="translate(330 92) scale(1.45)">${cuerpoAdorno(barra)}</g>',
    );
  }
  final techo = adornos['techo'];
  if (techo != null) {
    for (final x in const [6, 118, 230, 330]) {
      b.write(
        '<g transform="translate($x -2) scale(1.4)">${cuerpoAdorno(techo)}</g>',
      );
    }
  }
  return documento('0 0 390 230', b.toString());
}
