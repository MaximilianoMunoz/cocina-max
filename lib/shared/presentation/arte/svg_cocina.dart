import '../../../features/partida/domain/ingrediente.dart';
import 'arte_comun.dart';
import 'svg_equipo.dart';
import 'svg_fiesta.dart';
import 'svg_ingrediente.dart';

/// Bote de basura (60×76), sin la tapa.
final svgBote = documento(
  '-30 -36 60 76',
  '${sombraSuave(0, 35, 30, 6)}'
      '<path d="M-20 -22H20L16 34H-16z" fill="url(#aceroH)" stroke="#4B5C66" stroke-width="1.7" stroke-linejoin="round"/>'
      '${trazo('M-9 -14L-7 28M0 -14V28M9 -14L7 28', '#74858F', 2)}',
);

/// La tapa del bote (60×16): verde o, si hay algo que tirar, roja.
String svgTapaBote({required bool roja}) => documento(
  '-30 -36 60 16',
  '<rect x="-26" y="-33" width="52" height="12" rx="6" fill="${roja ? '#E8412C' : '#6CBF3A'}" stroke="${roja ? '#7A140A' : '#2F6A12'}" stroke-width="1.7"/>'
      '${trazo('M-19 -29.5H6', '#FFFFFF', 2, ' opacity=".6"')}',
);

/// Tazón de talavera visto de arriba (72×72); lo que lleva va encima.
final svgTazon = documento(
  '-36 -35 72 73',
  '<ellipse cy="4" rx="34" ry="33" fill="#0E6D66"/><circle r="34" fill="#17B2A6"/><circle r="34" fill="none" stroke="#0E6D66" stroke-width="1.6"/>'
      '<circle r="29.500" fill="none" stroke="#FFFFFF" stroke-width="2.4" stroke-dasharray="1 6.700" stroke-linecap="round"/>'
      '<circle r="26" fill="#FFF8E8"/><path d="M-23 -12A26 26 0 0 1 23 -12A28 28 0 0 0 -23 -12z" fill="#8C7A5C" opacity=".35"/>',
);

/// Nopal en su maceta de talavera (56×80).
final svgMaceta = documento(
  '-28 -58 56 80',
  '${sombraSuave(0, 19, 26, 4)}'
      '<g fill="url(#jalapeno)" stroke="#1F5E1A" stroke-width="1.7"><ellipse cx="-12" cy="-36" rx="8" ry="12.500" transform="rotate(-16 -12 -36)"/><ellipse cx="12" cy="-39" rx="7.500" ry="12" transform="rotate(18 12 -39)"/><ellipse cy="-24" rx="12" ry="18"/></g>'
      '${trazo('M-5 -32l3 -3M3 -24l3 -3M-4 -17l3 -3M-14 -38l2.500 -2.500M12 -41l2.500 -2.500', '#F4FFD8', 1.6)}'
      '<circle cx="16" cy="-51" r="4" fill="#F0408F" stroke="#8A0E4B" stroke-width="1.2"/>'
      '<path d="M-17 -8H17L13 19H-13z" fill="url(#plato)" stroke="#8C7A5C" stroke-width="1.6" stroke-linejoin="round"/>'
      '<path d="M0 0L6 6L0 12L-6 6z" fill="#2D8FB5"/><circle cy="6" r="1.900" fill="#FFC229"/><circle cx="-10.500" cy="6" r="1.900" fill="#E4157A"/><circle cx="10.500" cy="6" r="1.900" fill="#E4157A"/>'
      '<rect x="-20" y="-12" width="40" height="7" rx="3" fill="#17B2A6" stroke="#0A5A54" stroke-width="1.5"/>${trazo('M-15 -9.500H4', '#FFFFFF', 1.5, ' opacity=".6"')}',
);

/// Un adorno de la cocina (dibujo de 40×40). Solo decora. Cada parte lleva
/// el contorno en el tono oscuro de su color, como todo lo de la partida.
String cuerpoAdorno(String id) => switch (id) {
  'calavera' =>
    '<path d="M20 3C10 3 5.500 10 6 18C6.400 23 9 25 11.500 26.500V33Q11.500 36 14.500 36H25.500Q28.500 36 28.500 33V26.500C31 25 33.600 23 34 18C34.500 10 30 3 20 3z" fill="url(#plato)" stroke="#8C7A5C" stroke-width="1" stroke-linejoin="round"/>'
        '<g fill="#17B2A6" stroke="#0A5A54" stroke-width=".8"><circle cx="13.500" cy="17" r="4.600"/></g><g fill="#E4157A" stroke="#8A0E4B" stroke-width=".8"><circle cx="26.500" cy="17" r="4.600"/></g>'
        '<circle cx="13.500" cy="17" r="2.200" fill="#2A1216"/><circle cx="26.500" cy="17" r="2.200" fill="#2A1216"/>'
        '<path d="M20 21l-2 3.600q2 1 4 0z" fill="#5A4636"/>${trazo('M12.500 30H27.500M16 27.500V33M20 27.500V33M24 27.500V33', '#8C7A5C', 1)}'
        '<path d="M20 5l1.200 2.500L24 8l-2 2l.5 2.800L20 11.500L17.500 12.800L18 10L16 8l2.800-.5z" fill="#FFC229" stroke="#8A5A00" stroke-width=".6"/>'
        '<circle cx="9.500" cy="25" r="1.100" fill="#E4157A"/><circle cx="30.500" cy="25" r="1.100" fill="#17B2A6"/>'
        '${trazo('M10 11Q12.500 6.500 16 5.500', '#FFFFFF', 1.6)}',
  'mascara' =>
    '<path d="M7 20Q6.500 3 20 3T33 20Q33 34 20 37.500Q7 34 7 20Z" fill="#E4157A" stroke="#7A0B40" stroke-width="1.100"/>'
        '<path d="M7 20Q6.500 3 20 3T33 20Q33 34 20 37.500Q7 34 7 20Z" fill="url(#volumen)"/>'
        '<path d="M20 3.500L23.500 10L20 16L16.500 10z" fill="#FFC229" stroke="#8A5A00" stroke-width=".8"/>'
        '<path d="M9.500 18q4.500-6 9 0q-4.500 5-9 0zM21.500 18q4.500-6 9 0q-4.500 5-9 0z" fill="#FFFFFF" stroke="#FFC229" stroke-width="1.800" stroke-linejoin="round"/>'
        '<circle cx="14" cy="18" r="1.500" fill="#2A1216"/><circle cx="26" cy="18" r="1.500" fill="#2A1216"/>'
        '<ellipse cx="20" cy="28.500" rx="5.500" ry="3.400" fill="#5A0A2E" stroke="#FFC229" stroke-width="1.800"/>${trazo('M10.500 12Q12.500 7 16.500 5.500', '#FFFFFF', 1.4, ' opacity=".7"')}',
  'nopal' =>
    '<rect x="4" y="4" width="32" height="32" rx="2" fill="url(#repisa)" stroke="#5A2A0C" stroke-width="1.100"/><rect x="8" y="8" width="24" height="24" fill="#BFEAF5" stroke="#5A2A0C" stroke-width=".7"/>'
        '<circle cx="27" cy="13" r="3" fill="#FFD53D"/><path d="M8 27Q20 22 32 27V32H8z" fill="#E8C07A"/>'
        '<g fill="url(#jalapeno)" stroke="#1F5E1A" stroke-width=".9"><ellipse cx="14.500" cy="17" rx="3" ry="4.800" transform="rotate(-18 14.500 17)"/><ellipse cx="24.500" cy="18" rx="2.800" ry="4.500" transform="rotate(20 24.500 18)"/><ellipse cx="19.500" cy="23.500" rx="4.600" ry="6.500"/></g>'
        '<circle cx="14" cy="11.500" r="1.500" fill="#E4157A"/>${trazo('M17.500 21l1-1M20.500 25l1-1', '#F4FFD8', .8)}',
  'maceta' =>
    '<g fill="url(#jalapeno)" stroke="#1F5E1A" stroke-width="1"><ellipse cx="12" cy="12" rx="4.500" ry="7" transform="rotate(-18 12 12)"/><ellipse cx="28" cy="11" rx="4" ry="6.500" transform="rotate(20 28 11)"/><ellipse cx="20" cy="17" rx="7" ry="10"/></g>'
        '${trazo('M17 13l1.500-1.500M21 18l1.500-1.500M17.500 22l1.500-1.500', '#F4FFD8', 1)}<circle cx="29.500" cy="4.500" r="2.500" fill="#F0408F" stroke="#8A0E4B" stroke-width=".7"/>'
        '<path d="M10 25H30L27.500 38H12.500z" fill="url(#plato)" stroke="#8C7A5C" stroke-width="1" stroke-linejoin="round"/><path d="M20 28.500l3 3.200l-3 3.200l-3-3.200z" fill="#2D8FB5"/><circle cx="14" cy="31.700" r="1.100" fill="#E4157A"/><circle cx="26" cy="31.700" r="1.100" fill="#E4157A"/>'
        '<rect x="8.500" y="22.500" width="23" height="4.500" rx="1.800" fill="#17B2A6" stroke="#0A5A54" stroke-width=".9"/>',
  'cochinito' =>
    '<path d="M11 30v7h4v-6zM25 31v6h4v-7z" fill="#E07FA8" stroke="#8A2F58" stroke-width="1" stroke-linejoin="round"/>'
        '<path d="M10 15l1.500-7l6.500 4.500z" fill="#F7A8C8" stroke="#8A2F58" stroke-width="1" stroke-linejoin="round"/>'
        '<ellipse cx="19.500" cy="23" rx="15.500" ry="11" fill="#F7A8C8"/><ellipse cx="19.500" cy="23" rx="15.500" ry="11" fill="url(#volumen)" stroke="#8A2F58" stroke-width="1.100"/>'
        '<ellipse cx="34" cy="22" rx="3.400" ry="4.600" fill="#F28AB4" stroke="#8A2F58" stroke-width="1"/><circle cx="34" cy="20.500" r=".9" fill="#8A2F58"/><circle cx="34" cy="23.500" r=".9" fill="#8A2F58"/>'
        '<circle cx="28" cy="18.500" r="1.700" fill="#2A1216"/><circle cx="28.600" cy="18" r=".6" fill="#FFFFFF"/>${trazo('M15 13.500h7', '#8A2F58', 1.8)}'
        '<g fill="#17B2A6"><circle cx="13" cy="24" r="1.600"/><circle cx="21" cy="28" r="1.600"/></g><g fill="#FFC229"><circle cx="17" cy="20" r="1.600"/><circle cx="25" cy="25" r="1.600"/></g>',
  'molcajete' =>
    '<path d="M9 30l-2.500 7M31 30l2.500 7M20 32v5.500" stroke="#3E3A37" stroke-width="4" stroke-linecap="round"/>'
        '<path d="M4 18H36Q34 33 20 33T4 18z" fill="url(#hierro)" stroke="#2B2826" stroke-width="1.100" stroke-linejoin="round"/>'
        '<ellipse cx="20" cy="18" rx="16" ry="4" fill="#8F8A84" stroke="#2B2826" stroke-width="1"/><ellipse cx="20" cy="18.400" rx="12.500" ry="2.800" fill="url(#salsaRoja)" stroke="#5E1009" stroke-width=".8"/>'
        '<path d="M28.500 3.500L21 18" stroke="#2B2826" stroke-width="6.500" stroke-linecap="round"/><path d="M28.500 3.500L21 18" stroke="#A29C95" stroke-width="4.400" stroke-linecap="round"/>'
        '<g fill="#FFFFFF" opacity=".25"><circle cx="11" cy="24" r="1"/><circle cx="17" cy="27" r="1"/><circle cx="25" cy="25" r="1"/><circle cx="30" cy="22" r="1"/></g>',
  'papelPicado' =>
    '${_papel(1, 7, '#E4157A', '#8A0E4B')}${_papel(14, 9, '#FFC229', '#8A5A00')}${_papel(27, 7, '#17B2A6', '#0A5A54')}'
        '${trazo('M0 6Q20 11 40 6', '#4A2A1A', 1)}',
  'pinata' => incrustar(svgPinata(7), 1.4, -3.4, 37.2, 42),
  'foquitos' =>
    '${trazo('M0 6Q20 20 40 6', '#4A2A1A', 1)}'
        '${_foquito(6, 12, '#FFC229')}${_foquito(15.5, 16, '#FF6FB5')}${_foquito(24.5, 16, '#8EE04A')}${_foquito(34, 12, '#3FE0D0')}',
  _ => '',
};

/// Una hojita de papel picado de 12 de ancho.
String _papel(double x, double y, String color, String linea) =>
    '<path d="M$x ${y}h12v13l-2-1.500-2 1.500-2-1.500-2 1.500-2-1.500-2 1.500z" fill="$color" stroke="$linea" stroke-width=".7" stroke-linejoin="round"/>'
    '<g fill="#FFFFFF" opacity=".55"><circle cx="${x + 6}" cy="${y + 5.5}" r="2"/><circle cx="${x + 2.5}" cy="${y + 3}" r=".8"/><circle cx="${x + 9.5}" cy="${y + 3}" r=".8"/><circle cx="${x + 2.5}" cy="${y + 8.5}" r=".8"/><circle cx="${x + 9.5}" cy="${y + 8.5}" r=".8"/></g>';

String _foquito(double x, double y, String color) =>
    '<circle cx="$x" cy="${y + 2}" r="7" fill="url(#foco)" opacity=".7"/><rect x="${x - 1.5}" y="${y - 3}" width="3" height="3" fill="#4A2A1A"/>'
    '<circle cx="$x" cy="${y + 2}" r="3" fill="$color" stroke="#FFFFFF" stroke-width=".8"/>';

/// Adorno suelto (para catálogos y la escena).
String svgAdorno(String id) => documento('0 0 40 40', cuerpoAdorno(id));

/// La pared de atrás de la cocina en su estilo (390×170), en los tonos
/// oscuros de la partida (`ParedYBarra`): talavera, ladrillo de cantina o
/// neón de noche.
String _pared(String estilo) {
  const caja = 'width="390" height="170"';
  final d = StringBuffer();
  final junta = StringBuffer();
  switch (estilo) {
    case 'cantina':
      for (var fila = 0; fila < 11; fila++) {
        final y = 13.0 + fila * 14;
        junta.write('M0 ${n(y)}H390');
        for (var k = 0; k < 11; k++) {
          final x = k * 38.0 - (fila.isEven ? 0 : 19);
          junta.write('M${n(x)} ${n(y)}v14');
          if ((k * 3 + fila * 5) % 4 == 0) {
            d.write('M${n(x + 1.5)} ${n(y + 1.5)}h35v11h-35z');
          }
        }
      }
      return '<rect $caja fill="url(#paredCantina)"/><path d="$d" fill="#B0573D" opacity=".4"/>'
          '${trazo('$junta', '#501E14', 1.2, ' opacity=".6"')}';
    case 'neon':
      for (var x = 14.0; x < 390; x += 30) {
        junta.write('M${n(x)} 13V170');
      }
      return '<rect $caja fill="url(#paredNeon)"/>${trazo('$junta', '#FF5FB0', 1, ' opacity=".2"')}'
          '${trazo('M14 28H376', '#3FE0D0', 8, ' opacity=".28"')}${trazo('M14 28H376', '#C2FFF8', 2.2)}'
          '${trazo('M14 38H376', '#FF5FB0', 8, ' opacity=".28"')}${trazo('M14 38H376', '#FFC2E4', 2.2)}';
    default:
      for (var x = 0.0; x < 390; x += 30) {
        junta.write('M${n(x)} 13V170');
        for (var y = 13.0; y < 160; y += 30) {
          for (final (dx, dy) in const [(15, 9), (21, 15), (15, 21), (9, 15)]) {
            d.write(
              'M${n(x + dx - 3.6)} ${n(y + dy)}a3.6 3.6 0 1 0 7.2 0a3.6 3.6 0 1 0 -7.2 0z',
            );
          }
        }
      }
      for (var y = 13.0; y < 160; y += 30) {
        junta.write('M0 ${n(y)}H390');
      }
      return '<rect $caja fill="url(#paredTalavera)"/><path d="$d" fill="#2A8580" opacity=".55"/>'
          '${trazo('$junta', '#0F4746', 1.2, ' opacity=".55"')}';
  }
}

/// La cocina por dentro, en chiquito (viewBox 390×230): la pared en su
/// estilo, la plancha y los vitroleros, la barra y los adornos puestos
/// (`pared`, `barra`, `techo` → id). Para "Mi truck" y las visitas.
String svgCocinaPorDentro({
  required String estilo,
  Map<String, String> adornos = const {},
}) {
  final b = StringBuffer(
    '${_pared(estilo)}'
    '${cenefa(0, 0, 390, 13)}<path d="M0 13.500H390" stroke="#1A0A05" stroke-width="1.400" opacity=".4"/>'
    '<ellipse cx="80" cy="20" rx="110" ry="100" fill="url(#luzCalida)"/><ellipse cx="300" cy="20" rx="110" ry="100" fill="url(#luzCalida)"/>',
  );
  final enPared = adornos['pared'];
  if (enPared != null) {
    b.write(mover(34, 40, 2, cuerpoAdorno(enPared)));
  }
  b.write(
    // La barra de madera.
    '<rect y="150" width="390" height="80" fill="url(#repisa)"/>'
    '<path d="M0 151.500H390" stroke="#FFE0AE" stroke-width="2.600"/>'
    '${trazo('M0 178H390M0 204H390', '#7A3F1A', 1.2, ' opacity=".5"')}'
    '${trazo('M30 164q50 7 96 0M210 191q60 7 120 0M60 217q40 5 80 0', '#7A3F1A', 1.2, ' opacity=".5"')}'
    '${incrustar(svgPlancha(3, ancho: 250, lugares: [cuerpoIngrediente(Ingrediente.carne, punto: 1), cuerpoIngrediente(Ingrediente.carne, punto: .4), null, cuerpoIngrediente(Ingrediente.carne, punto: 1)]), 126, 82, 138, 83)}'
    '${incrustar(svgEstacionAguas(2, const ['horchata', 'jamaica'], ancho: 140), 268, 84, 76, 81)}'
    '${incrustar(svgIngrediente(Ingrediente.horchata, llenado: 1), 273, 126, 32, 32)}'
    '${incrustar(svgIngrediente(Ingrediente.jamaica, llenado: 1), 311, 126, 32, 32)}',
  );
  final barra = adornos['barra'];
  if (barra != null) {
    b
      ..write(sombraSuave(352, 199, 30, 5))
      ..write(mover(322, 140, 1.5, cuerpoAdorno(barra)));
  }
  final techo = adornos['techo'];
  if (techo != null) {
    for (final x in const [6.0, 118.0, 230.0, 330.0]) {
      b.write(mover(x, 8, 1.4, cuerpoAdorno(techo)));
    }
  }
  return documento('0 0 390 230', b.toString());
}
