import '../../../features/partida/domain/ingrediente.dart';
import 'arte_comun.dart';
import 'svg_hamburguesa.dart';

// ---------------------------------------------------------------------------
// Toldo y letrero del truck (tarjetas, viewBox 160×100).
// ---------------------------------------------------------------------------

/// El toldo: 1 lona sencilla, 2 toldo de rayas y 3 toldo con ventilador.
String svgToldo(int nivel) {
  final b = StringBuffer(
    '${sombraSuave(80, 96, 72, 5)}'
    '${trazo('M16 28V94M144 28V94', '#5A2A0C', 7)}'
    '${trazo('M16 28V94M144 28V94', '#D08A50', 3.4)}',
  );
  if (nivel <= 1) {
    b.write(
      '${trazo('M14 44L6 60M146 44L154 60', '#8A6A3A', 2)}'
      '<path d="M10 26L80 14L150 26L146 46Q80 38 14 46Z" fill="url(#manta)" stroke="#7A6234" stroke-width="2.2" stroke-linejoin="round"/>'
      '${trazo('M80 15V40M44 21L42 41M116 21L118 41', '#B8A272', 1.4)}'
      '<rect x="92" y="24" width="18" height="12" rx="2" fill="#F5C77A" stroke="#8A5A2A" stroke-width="1.4" transform="rotate(7 101 30)"/>'
      '${trazo('M96 27l10 6M97 33l9-5', '#8A5A2A', 1.2)}',
    );
    return documento('0 0 160 100', b.toString());
  }
  b.write(
    toldoDeRayas(8, 152, 22, nivel >= 3 ? 52 : 44, 11, '#E8412C', '#FFF3D6'),
  );
  if (nivel >= 3) {
    b.write(trazo('M10 66Q80 80 150 66', '#4A2A1A', 1.6));
    const colores = ['#FFC229', '#FF6FB5', '#3FE0D0', '#8EE04A'];
    for (var i = 0; i < 7; i++) {
      final x = 20 + i * 20.0;
      final t = (x - 80) / 70;
      final y = 70 + 7 * (1 - t * t);
      b.write(
        '<circle cx="${n(x)}" cy="${n(y)}" r="8" fill="url(#foco)" opacity=".8"/>'
        '<circle cx="${n(x)}" cy="${n(y)}" r="3.4" fill="${colores[i % 4]}" stroke="#FFFFFF" stroke-width="1"/>',
      );
    }
    // El ventilador cuelga del poste.
    b.write(
      '${trazo('M144 62H128', '#4B5C66', 3)}'
      '<circle cx="118" cy="62" r="12" fill="#EAF6F8" stroke="#4B5C66" stroke-width="1.8"/>'
      '<g fill="#17B2A6" stroke="#0A5A54" stroke-width="1"><path d="M118 62q-10-2-8-7q6-3 8 7zM118 62q3-10 8-6q2 6-8 6zM118 62q8 6 3 9q-6 1-3-9z"/></g>'
      '<circle cx="118" cy="62" r="2.4" fill="#4B5C66"/>',
    );
  }
  return documento('0 0 160 100', b.toString());
}

/// El letrero: 1 cartulina a mano, 2 letrero pintado y 3 letrero de neón.
String svgLetrero(int nivel) {
  final b = StringBuffer(sombraSuave(80, 95, 66, 4));
  switch (nivel) {
    case 1:
      b.write(
        '<g transform="rotate(-4 80 50)">'
        '<rect x="22" y="18" width="116" height="64" rx="3" fill="#E2BC86" stroke="#7A5316" stroke-width="2"/>'
        '<rect x="22" y="18" width="116" height="64" rx="3" fill="url(#volumen)" opacity=".7"/>'
        '${trazo('M34 38q10-8 20 0t20 0 20 0 20 0M38 56q12-6 24 0t24 0 24 0', '#A61E14', 3.8)}'
        '${trazo('M52 70h56', '#5A2A0C', 3)}'
        '<rect x="68" y="11" width="24" height="11" fill="#FFFDF2" opacity=".85" transform="rotate(5 80 16)"/>'
        '</g>',
      );
    case 2:
      final h = svgHamburguesa(const [
        Ingrediente.panArriba,
        Ingrediente.queso,
        Ingrediente.lechuga,
        Ingrediente.carne,
        Ingrediente.panAbajo,
      ]);
      const ancho = 50.0;
      final alto = ancho * h.alto / 100;
      b.write(
        '${trazo('M44 6L56 20M116 6L104 20', '#5A2A0C', 2.4)}'
        '<rect x="14" y="18" width="132" height="70" rx="10" fill="url(#repisa)" stroke="#5A2A0C" stroke-width="2.2"/>'
        '<rect x="22" y="26" width="116" height="54" rx="7" fill="#FFF8E8" stroke="#8A4B00" stroke-width="1.6"/>'
        '<path d="M30 33h100M30 73h100" stroke="#E8412C" stroke-width="2.4" stroke-dasharray="6 4"/>'
        '${incrustar(h.svg, 80 - ancho / 2, 53 - alto / 2, ancho, alto)}'
        '${trazo('M32 48q7-6 14 0M32 58q7-6 14 0M114 48q7-6 14 0M114 58q7-6 14 0', '#17B2A6', 3)}',
      );
    default:
      b.write(
        '${trazo('M44 6L58 18M116 6L102 18', '#4B5C66', 2.4)}'
        '<rect x="12" y="16" width="136" height="74" rx="12" fill="url(#paredNeon)" stroke="#120820" stroke-width="2.4"/>'
        '<rect x="17" y="21" width="126" height="64" rx="8" fill="none" stroke="#6E2BA0" stroke-width="1.4"/>'
        '${trazo('M46 60Q46 32 80 32T114 60Z', '#FF5FB0', 10, ' opacity=".28"')}'
        '${trazo('M46 60Q46 32 80 32T114 60Z', '#FFC2E4', 3.2)}'
        '${trazo('M44 67q6 5 12 0t12 0 12 0 12 0 12 0 12 0', '#8EE04A', 9, ' opacity=".28"')}'
        '${trazo('M44 67q6 5 12 0t12 0 12 0 12 0 12 0 12 0', '#DDFFB0', 3)}'
        '${trazo('M46 77H114', '#3FE0D0', 9, ' opacity=".28"')}'
        '${trazo('M46 77H114', '#C2FFF8', 3.2)}',
      );
      for (final (x, y) in const [
        (22.0, 26.0),
        (138.0, 26.0),
        (22.0, 80.0),
        (138.0, 80.0),
      ]) {
        b.write(
          '<circle cx="$x" cy="$y" r="7" fill="url(#foco)"/><circle cx="$x" cy="$y" r="2.4" fill="#FFF3B0"/>',
        );
      }
      b.write(destello(140, 12, 4));
  }
  return documento('0 0 160 100', b.toString());
}
