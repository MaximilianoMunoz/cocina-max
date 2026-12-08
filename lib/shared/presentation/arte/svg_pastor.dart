import 'arte_comun.dart';

/// Lo que se le pone encima a un taco al pastor.
enum ToppingTaco { pina, cebolla, cilantro, salsaVerde, salsaRoja }

/// Trompo al pastor (viewBox 100×140): la carne en capas con su piña
/// arriba y, a un lado, el quemador que la va dorando. [punto] (0 a 2) es
/// qué tan dorada va la orilla; [giro] (0 a 1) mueve las capas para que se
/// vea girar.
String svgTrompo(double punto, {double giro = 0, bool quemador = true}) {
  final base = mezclaPunto(punto, 0xD9534F, 0xC2471F, 0x2E1A12);
  final banda = oscuro(base, .22);
  final costra = oscuro(base, .45);
  final b = StringBuffer(
    '<ellipse cx="50" cy="137" rx="34" ry="3" fill="$tinta" opacity=".18"/>',
  );
  if (quemador) {
    b.write(
      '<defs><linearGradient id="quemador" x1="0" y1="0" x2="0" y2="1">'
      '<stop offset="0" stop-color="#FFD23F"/><stop offset=".5" stop-color="#FF8A1F"/><stop offset="1" stop-color="#E8412C"/></linearGradient></defs>'
      '<rect x="2" y="30" width="18" height="96" rx="4" fill="#2B2725" stroke="$tinta" stroke-width="2.5"/>'
      '<rect x="6" y="36" width="4" height="84" rx="2" fill="url(#quemador)"/><rect x="12" y="36" width="4" height="84" rx="2" fill="url(#quemador)"/>'
      '<path d="M11 126V134" stroke="$tinta" stroke-width="5" stroke-linecap="round"/>',
    );
  }
  b.write(
    '<rect x="48.5" y="4" width="3" height="128" fill="#8E989D" stroke="$tinta" stroke-width="1.5"/>'
    '<path d="M22 38Q18 80 34 120H66Q82 80 78 38Q50 30 22 38Z" fill="$base" stroke="$tinta" stroke-width="3" stroke-linejoin="round"/>',
  );
  // Capas de carne (se recorren con el giro) y la sombra del lado derecho.
  for (var k = 0; k < 9; k++) {
    final y = 46 + k * 8.6;
    final t = (y - 38) / 82;
    final izq = 22 - 8 * t + 20 * t * t;
    final der = 100 - izq;
    b.write(
      '<path d="M${n(izq + 1)} ${n(y)}Q50 ${n(y + 4)} ${n(der - 1)} ${n(y)}" fill="none" stroke="$banda" stroke-width="2.4" stroke-linecap="round"/>',
    );
    for (var j = 0; j < 2; j++) {
      final u = ((k * .37 + j * .5 + giro) % 1);
      final cx = izq + 6 + u * (der - izq - 12);
      b.write(
        '<ellipse cx="${n(cx)}" cy="${n(y - 3.5)}" rx="3.4" ry="1.6" fill="${claro(base, .18)}" opacity=".85"/>',
      );
    }
  }
  b.write(
    '<path d="M60 40Q78 44 76 70Q74 100 64 118H66Q82 80 78 38Z" fill="$tinta" opacity=".18"/>',
  );
  final dorado = ((punto - .4) / .8).clamp(0.0, 1.0);
  if (dorado > 0) {
    b.write(
      '<path d="M23 40Q19 80 35 119M77 40Q81 80 65 119" fill="none" stroke="$costra" stroke-width="4" stroke-linecap="round" opacity="${dorado.toStringAsFixed(2)}"/>',
    );
  }
  if (punto > .8) {
    final o = ((punto - .8) / 1.0).clamp(0.0, 1.0);
    b.write(
      '<g fill="#1A0E0A" opacity="${o.toStringAsFixed(2)}"><circle cx="28" cy="60" r="1.6"/><circle cx="72" cy="74" r="1.5"/>'
      '<circle cx="31" cy="92" r="1.4"/><circle cx="68" cy="52" r="1.3"/><circle cx="66" cy="104" r="1.4"/></g>',
    );
  }
  // Grasita que escurre y el brillo del quemador del lado izquierdo.
  b.write(
    '<path d="M38 118q1 5 0 7M56 118q1 4 0 6" stroke="#F6C27A" stroke-width="2.4" stroke-linecap="round" opacity=".9"/>',
  );
  if (quemador) {
    b.write(
      '<ellipse cx="28" cy="78" rx="7" ry="34" fill="#FF8A1F" opacity=".22"/>',
    );
  }
  b.write(
    '<ellipse cx="50" cy="38" rx="28" ry="6" fill="${claro(base, .12)}" stroke="$tinta" stroke-width="2.5"/>'
    '<path d="M36 36c6-2 14-2 20-1" stroke="#FFFFFF" stroke-width="2" fill="none" stroke-linecap="round" opacity=".35"/>'
    // Piña de arriba.
    '<path d="M50 16C44 8 42 4 44 1M50 16C50 8 50 4 51 0M50 16C56 8 58 4 57 1M50 16C40 12 37 9 37 6M50 16C60 12 63 9 63 6" '
    'fill="none" stroke="$tinta" stroke-width="5" stroke-linecap="round"/>'
    '<path d="M50 16C44 8 42 4 44 1M50 16C50 8 50 4 51 0M50 16C56 8 58 4 57 1M50 16C40 12 37 9 37 6M50 16C60 12 63 9 63 6" '
    'fill="none" stroke="#5DB032" stroke-width="2.6" stroke-linecap="round"/>'
    '<ellipse cx="50" cy="26" rx="11" ry="10" fill="#FFC229" stroke="$tinta" stroke-width="2.5"/>'
    '<path d="M42 20l14 13M40 27l9 8M48 18l10 9M58 20l-14 13M60 27l-9 8M52 18l-10 9" stroke="#D99A10" stroke-width="1.3" stroke-linecap="round"/>'
    '<path d="M43 22c1-2 3-4 5-4" stroke="#FFFFFF" stroke-width="1.8" fill="none" stroke-linecap="round" opacity=".6"/>'
    // Base.
    '<ellipse cx="50" cy="124" rx="26" ry="5.5" fill="#C9D3D8" stroke="$tinta" stroke-width="2.5"/>'
    '<rect x="46" y="128" width="8" height="5" fill="#8E989D" stroke="$tinta" stroke-width="1.5"/>'
    '<ellipse cx="50" cy="134" rx="17" ry="3.2" fill="#8E989D" stroke="$tinta" stroke-width="2"/>',
  );
  return documento('0 0 100 140', b.toString());
}

String _colorTortilla(double punto) =>
    mezclaPunto(punto, 0xF7EBC6, 0xF0CF84, 0x5A3A20);

String _tortilla(
  double cx,
  double cy,
  double punto, {
  double rx = 26,
  double ry = 12,
  double grosor = 2,
}) {
  final color = _colorTortilla(punto);
  final marcas = ((punto - .3) / .7).clamp(0.0, 1.0) * .75;
  final b = StringBuffer(
    '<ellipse cx="${n(cx)}" cy="${n(cy + grosor)}" rx="${n(rx)}" ry="${n(ry)}" fill="${oscuro(color, .12)}" stroke="$tinta" stroke-width="2.5"/>'
    '<ellipse cx="${n(cx)}" cy="${n(cy)}" rx="${n(rx)}" ry="${n(ry)}" fill="$color" stroke="$tinta" stroke-width="2.5"/>',
  );
  if (marcas > 0) {
    b.write(
      '<g fill="#A8692E" opacity="${marcas.toStringAsFixed(2)}">'
      '<ellipse cx="${n(cx - rx * .45)}" cy="${n(cy - 2)}" rx="3" ry="1.6"/><ellipse cx="${n(cx + rx * .2)}" cy="${n(cy - ry * .45)}" rx="2.4" ry="1.3"/>'
      '<ellipse cx="${n(cx + rx * .5)}" cy="${n(cy + 2)}" rx="2.8" ry="1.4"/><ellipse cx="${n(cx - rx * .05)}" cy="${n(cy + ry * .45)}" rx="2.2" ry="1.2"/></g>',
    );
  }
  b.write(
    '<path d="M${n(cx - rx * .7)} ${n(cy - ry * .35)}c${n(rx * .3)} ${n(-ry * .45)} ${n(rx * .7)} ${n(-ry * .55)} ${n(rx * 1.05)} ${n(-ry * .55)}" '
    'stroke="#FFFFFF" stroke-width="2" fill="none" stroke-linecap="round" opacity=".35"/>',
  );
  return b.toString();
}

/// Tortilla sola en el comal (64×64): fría, calientita con sus pintitas
/// o quemada. [punto] va de 0 a 2.
String cuerpoTortilla(double punto) => _tortilla(32, 36, punto);

/// Taco al pastor abierto (64×64): dos tortillas calientitas, la carne
/// y lo que lleve encima. Sin [carne] son solo las tortillas en el plato.
String cuerpoTaco({
  double tortilla = 1,
  bool carne = true,
  Set<ToppingTaco> toppings = const {},
}) {
  final b = StringBuffer(
    _tortilla(33, 39, tortilla, grosor: 1) +
        _tortilla(31, 36.5, tortilla, grosor: 1),
  );
  if (carne) {
    const trozos = [
      (16.0, 34.0, -20.0),
      (22.0, 31.0, 15.0),
      (28.0, 34.5, -8.0),
      (34.0, 30.5, 25.0),
      (40.0, 34.0, -15.0),
      (46.0, 31.5, 10.0),
      (25.0, 38.0, 30.0),
      (37.0, 38.0, -25.0),
    ];
    const colores = ['#C2471F', '#D9692B', '#9E3418'];
    for (var i = 0; i < trozos.length; i++) {
      final (x, y, giro) = trozos[i];
      b.write(
        '<rect x="${n(x - 4)}" y="${n(y - 2.6)}" width="8" height="5.2" rx="1.8" transform="rotate(${n(giro)} ${n(x)} ${n(y)})" '
        'fill="${colores[i % 3]}" stroke="$tinta" stroke-width="1.3"/>',
      );
    }
  }
  if (toppings.contains(ToppingTaco.cebolla)) {
    for (final (x, y) in const [
      (19.0, 29.0),
      (31.0, 28.0),
      (43.0, 29.5),
      (36.0, 36.0),
    ]) {
      b.write(
        '<rect x="${n(x - 1.8)}" y="${n(y - 1.6)}" width="3.6" height="3.2" rx=".8" fill="#F6ECFA" stroke="$tinta" stroke-width="1"/>',
      );
    }
  }
  if (toppings.contains(ToppingTaco.pina)) {
    for (final (x, y) in const [(24.0, 28.0), (38.0, 27.5), (30.0, 33.0)]) {
      b.write(_cubitoPina(x, y, 3.4));
    }
  }
  if (toppings.contains(ToppingTaco.cilantro)) {
    for (final (x, y) in const [
      (16.0, 31.0),
      (27.0, 29.5),
      (34.0, 33.0),
      (45.0, 33.0),
      (40.0, 28.0),
    ]) {
      b.write(
        '<circle cx="${n(x - 1.3)}" cy="${n(y)}" r="1.8" fill="#3E9B3A"/><circle cx="${n(x + 1.3)}" cy="${n(y - .6)}" r="1.8" fill="#4DB347"/><circle cx="${n(x)}" cy="${n(y + 1.4)}" r="1.6" fill="#2F7D2C"/>',
      );
    }
  }
  for (final (t, color) in const [
    (ToppingTaco.salsaVerde, '#3F9B3A'),
    (ToppingTaco.salsaRoja, '#B8301E'),
  ]) {
    if (!toppings.contains(t)) continue;
    final dx = t == ToppingTaco.salsaVerde ? 0.0 : 4.0;
    b.write(
      '<path d="M${n(14 + dx)} 33c4-3 8 1 12-2s8 1 12-2 6 0 8-1" fill="none" stroke="$color" stroke-width="2.6" stroke-linecap="round" opacity=".9"/>',
    );
  }
  return b.toString();
}

/// Orden de tacos en su plato de talavera (viewBox 120×72).
String svgOrdenTacos(
  int cuantos, {
  bool carne = true,
  Set<ToppingTaco> toppings = const {},
}) {
  final b = StringBuffer(
    '<ellipse cx="60" cy="46" rx="57" ry="22" fill="#FFFFFF" stroke="$tinta" stroke-width="2.5"/>'
    '<ellipse cx="60" cy="45" rx="48" ry="16" fill="none" stroke="#17B2A6" stroke-width="3"/>'
    '<g fill="#17B2A6"><circle cx="14" cy="46" r="2"/><circle cx="106" cy="46" r="2"/><circle cx="60" cy="65" r="2"/><circle cx="34" cy="61" r="1.8"/><circle cx="86" cy="61" r="1.8"/></g>',
  );
  final posiciones = switch (cuantos) {
    1 => const [(60.0, 44.0)],
    2 => const [(44.0, 42.0), (76.0, 44.0)],
    _ => const [(36.0, 40.0), (84.0, 40.0), (60.0, 48.0)],
  };
  for (final (x, y) in posiciones.take(cuantos)) {
    b.write(colocar(cuerpoTaco(carne: carne, toppings: toppings), x, y, .78));
  }
  return documento('0 0 120 72', b.toString());
}

/// Tortillero de tela con las tortillas asomándose (64×64).
String cuerpoTortillero() =>
    '<path d="M5 34Q7 57 32 57T59 34Z" fill="#E8C27A" stroke="$tinta" stroke-width="2.5" stroke-linejoin="round"/>'
    '<path d="M9 42Q32 50 55 42M12 49Q32 56 52 49" stroke="#C99A4A" stroke-width="2" fill="none"/>'
    '<path d="M18 37v14M26 39v16M38 39v16M46 37v14" stroke="#C99A4A" stroke-width="1.6" opacity=".8"/>'
    '<ellipse cx="32" cy="34" rx="27" ry="9" fill="#C99A4A" stroke="$tinta" stroke-width="2.5"/>'
    '${_tortilla(32, 31, 0, rx: 20, ry: 6.5, grosor: 1.5)}${_tortilla(32, 29, 0, rx: 20, ry: 6.5, grosor: 1.5)}'
    '<path d="M5 34C8 26 18 22 26 26C24 30 22 34 26 40C16 42 8 40 5 34Z" fill="#E8412C" stroke="$tinta" stroke-width="2.5" stroke-linejoin="round"/>'
    '<path d="M59 34C56 26 46 22 38 26C40 30 42 34 38 40C48 42 56 40 59 34Z" fill="#E8412C" stroke="$tinta" stroke-width="2.5" stroke-linejoin="round"/>'
    '<path d="M9 33c4-5 10-7 15-6M55 33c-4-5-10-7-15-6" stroke="#FFF3D6" stroke-width="2" fill="none" stroke-linecap="round"/>'
    '<g fill="#FFC229" stroke="$tinta" stroke-width=".8"><circle cx="15" cy="34" r="2"/><circle cx="49" cy="34" r="2"/></g>'
    '<g fill="#17B2A6"><circle cx="12.5" cy="34" r=".9"/><circle cx="17.5" cy="34" r=".9"/><circle cx="46.5" cy="34" r=".9"/><circle cx="51.5" cy="34" r=".9"/></g>';

/// Piña en trozos (64×64), para su tazón.
String cuerpoPina() {
  final b = StringBuffer();
  for (final (x, y) in const [
    (24.0, 30.0),
    (40.0, 29.0),
    (16.0, 42.0),
    (32.0, 41.0),
    (48.0, 42.0),
  ]) {
    b.write(_cubitoPina(x, y, 8));
  }
  return b.toString();
}

/// Cubito de piña en 3/4: cara de arriba clara, costados más dorados y
/// sus fibritas.
String _cubitoPina(double x, double y, double t) {
  final h = t * .55;
  return '<path d="M${n(x - t)} ${n(y)}l${n(t)} ${n(-h)} ${n(t)} ${n(h)} ${n(-t)} ${n(h)}z" fill="#FFE07A" stroke="$tinta" stroke-width="${n(t / 4.5)}" stroke-linejoin="round"/>'
      '<path d="M${n(x - t)} ${n(y)}v${n(t * .9)}l${n(t)} ${n(h)}v${n(-t * .9)}z" fill="#FFC229" stroke="$tinta" stroke-width="${n(t / 4.5)}" stroke-linejoin="round"/>'
      '<path d="M${n(x)} ${n(y + h)}l${n(t)} ${n(-h)}v${n(t * .9)}l${n(-t)} ${n(h)}z" fill="#E9A90F" stroke="$tinta" stroke-width="${n(t / 4.5)}" stroke-linejoin="round"/>'
      '<path d="M${n(x - t * .5)} ${n(y + h * .9)}v${n(t * .5)}M${n(x + t * .5)} ${n(y + h * .9)}v${n(t * .5)}" stroke="#C98A0A" stroke-width="${n(t / 7)}" stroke-linecap="round"/>';
}

/// Ramito de cilantro picado (64×64).
String cuerpoCilantro() {
  final b = StringBuffer();
  const ramitas = [
    (20.0, 30.0, -25.0),
    (34.0, 26.0, 5.0),
    (46.0, 32.0, 30.0),
    (28.0, 40.0, -10.0),
    (40.0, 42.0, 18.0),
  ];
  for (final (x, y, giro) in ramitas) {
    b.write(
      '<g transform="rotate(${n(giro)} ${n(x)} ${n(y + 10)})">'
      '<path d="M${n(x)} ${n(y + 14)}V${n(y + 2)}" stroke="#2F7D2C" stroke-width="2" stroke-linecap="round"/>',
    );
    for (final (dx, dy, g, color) in const [
      (-5.0, 2.0, -40.0, '#3E9B3A'),
      (0.0, -1.0, 0.0, '#4DB347'),
      (5.0, 2.0, 40.0, '#3E9B3A'),
    ]) {
      b.write(
        '<ellipse cx="${n(x + dx)}" cy="${n(y + dy)}" rx="3.2" ry="5" transform="rotate(${n(g)} ${n(x + dx)} ${n(y + dy)})" '
        'fill="$color" stroke="$tinta" stroke-width="1.4"/>'
        '<path d="M${n(x + dx)} ${n(y + dy + 3)}v-5" stroke="#A5E07E" stroke-width="1" stroke-linecap="round" '
        'transform="rotate(${n(g)} ${n(x + dx)} ${n(y + dy)})"/>',
      );
    }
    b.write('</g>');
  }
  return b.toString();
}

/// Salsa en su cazuelita de barro (64×64): verde o roja.
String cuerpoSalsa({required bool verde}) {
  final salsa = verde ? '#3F9B3A' : '#B8301E';
  return '<path d="M8 34Q8 54 32 54T56 34Z" fill="#B8643A" stroke="$tinta" stroke-width="2.5" stroke-linejoin="round"/>'
      '<path d="M14 42q18 8 36 0" stroke="#FFC229" stroke-width="2.4" fill="none" stroke-linecap="round"/>'
      '<ellipse cx="32" cy="34" rx="24" ry="8" fill="#D9844E" stroke="$tinta" stroke-width="2.5"/>'
      '<ellipse cx="32" cy="35" rx="19" ry="5.5" fill="$salsa"/>'
      '<g fill="#FFF3D6" opacity=".8"><circle cx="24" cy="35" r="1"/><circle cx="34" cy="34" r="1"/><circle cx="40" cy="36" r="1"/></g>'
      '<path d="M18 33c4-2 8-2 12-2" stroke="#FFFFFF" stroke-width="1.6" fill="none" stroke-linecap="round" opacity=".45"/>';
}

/// Trocitos de carne al pastor (64×64), como se cortan del trompo.
String cuerpoCarnePastor() {
  const trozos = [
    (18.0, 40.0, -20.0),
    (28.0, 36.0, 15.0),
    (38.0, 40.0, -8.0),
    (46.0, 34.0, 25.0),
    (24.0, 28.0, -15.0),
    (36.0, 27.0, 10.0),
    (30.0, 46.0, 30.0),
  ];
  const colores = ['#C2471F', '#D9692B', '#9E3418'];
  final b = StringBuffer();
  for (var i = 0; i < trozos.length; i++) {
    final (x, y, giro) = trozos[i];
    b.write(
      '<rect x="${n(x - 7)}" y="${n(y - 4.5)}" width="14" height="9" rx="3" '
      'transform="rotate(${n(giro)} ${n(x)} ${n(y)})" fill="${colores[i % 3]}" stroke="$tinta" stroke-width="2"/>',
    );
  }
  b.write(
    '<path d="M20 34l6-2M34 30l5 1" stroke="#F6C27A" stroke-width="2" stroke-linecap="round"/>',
  );
  return b.toString();
}

/// Lo que hay en un plato de tacos (viewBox 120×64, sin plato): las
/// tortillas (tres), la carne y lo que lleven encima. Sin tortillas
/// todavía, solo la carne si ya se sirvió.
String svgTacosEnPlato({
  required bool tortillas,
  required bool carne,
  Set<ToppingTaco> toppings = const {},
}) {
  final b = StringBuffer();
  if (tortillas) {
    for (final (x, y) in const [(32.0, 34.0), (88.0, 34.0), (60.0, 42.0)]) {
      b.write(colocar(cuerpoTaco(carne: carne, toppings: toppings), x, y, .86));
    }
  } else if (carne) {
    b.write(colocar(cuerpoCarnePastor(), 60, 36, .9));
  }
  return documento('0 0 120 64', b.toString());
}
