/// Lo que se vende en el puesto: canastas de chiles de oro.
library;

import 'dart:math' as math;

import 'arte_comun.dart';
import 'svg_iconos.dart';

final _canastas = <int, String>{};

/// Canasta con más [cuantos] chiles (70×56).
String svgCanastaChiles(int cuantos) => _canastas.putIfAbsent(cuantos, () {
  final azar = math.Random(5);
  final w = (14 + cuantos * .75).clamp(15.0, 29.0);
  final chiles = [
    for (var i = 0; i < cuantos; i++)
      mover(
        (-.62 + 1.24 * (i + azar.nextDouble() * .8) / cuantos) * w,
        -6 - 15 * azar.nextDouble() * math.min(1.0, cuantos / 7),
        .62,
        cuerpoChile,
        azar.nextDouble() * 150 - 75,
      ),
  ].join();
  return documento(
    '-35 -35 70 59',
    '<ellipse cy="18" rx="${n(w + 4)}" ry="5" fill="#1A0A05" opacity=".25"/>$chiles'
        '<path d="M${n(-w)} -2H${n(w)}L${n(w - 6)} 17H${n(-w + 6)}z" fill="#D9A050" stroke="#6B3A10" stroke-width="1.5" stroke-linejoin="round"/>'
        '<path d="M${n(-w + 2)} 4H${n(w - 2)}M${n(-w + 4)} 11H${n(w - 4)}M${n(-w * .5)} -1V17M0 -1V17M${n(w * .5)} -1V17" stroke="#8A5A20" stroke-width="1.3" opacity=".7"/>'
        '<rect x="${n(-w - 2)}" y="-5" width="${n(2 * w + 4)}" height="5.5" rx="2.5" fill="#F0BE6E" stroke="#6B3A10" stroke-width="1.4"/>',
  );
});
