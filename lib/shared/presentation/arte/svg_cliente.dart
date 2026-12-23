import 'dart:math' as math;

import '../../../features/partida/domain/cliente_en_fila.dart';
import 'arte_comida.dart';
import 'arte_comun.dart';

/// Expresiones que se dibujan: los 5 ánimos de la paciencia, el cliente
/// feliz (muerde su comida), el que baila en la Hora de fiesta y el que se
/// va enojado.
enum ExpresionCliente {
  contento,
  neutral,
  impaciente,
  enojado,
  furioso,
  feliz,
  bailando,
  saliendo,

  /// Solo la usa el chef cuando no alcanzó la meta.
  triste;

  static ExpresionCliente desde(AnimoCliente animo) => switch (animo) {
    AnimoCliente.contento => contento,
    AnimoCliente.neutral => neutral,
    AnimoCliente.impaciente => impaciente,
    AnimoCliente.enojado => enojado,
    AnimoCliente.furioso => furioso,
  };

  bool get _enojo => this == enojado || this == furioso || this == saliendo;

  /// Ojitos cerrados de gusto.
  bool get _gusto => this == feliz || this == bailando;
}

/// Tamaño del dibujo de un cliente asomado a la ventanilla: (66, 108) es
/// donde apoya las manos.
const anchoCliente = 132.0;
const altoCliente = 120.0;
const barraCliente = 108.0;

const _t = '#2B120A';

typedef Piel = ({String id, String clara, String media, String linea});

const _pielA = (
  id: 'pielA',
  clara: '#FFD9B0',
  media: '#F2B27E',
  linea: '#8A4A22',
);
const _pielB = (
  id: 'pielB',
  clara: '#E9B07C',
  media: '#CB8650',
  linea: '#5F3114',
);
const _pielC = (
  id: 'pielC',
  clara: '#C68A5B',
  media: '#9C6038',
  linea: '#41200C',
);
const _pielD = (
  id: 'pielD',
  clara: '#F6C79A',
  media: '#DE9C68',
  linea: '#6F3C18',
);

/// Un personaje: su piel, dónde va la cabeza ([y]), qué tan separadas apoya
/// las manos ([ancho]) o las levanta ([brazo]), cuánto ladea la cabeza y
/// sus dibujos.
class _Personaje {
  const _Personaje({
    required this.piel,
    required this.y,
    required this.ancho,
    required this.giro,
    required this.cuerpo,
    required this.cabeza,
    required this.pantalon,
    this.brazo,
    this.atras,
  });

  final Piel piel;
  final double y;
  final double ancho;
  final double giro;
  final double? brazo;
  final String Function()? atras;
  final String Function() cuerpo;
  final String Function(ExpresionCliente e) cabeza;
  final String pantalon;
}

final _detras = <(TipoCliente, ExpresionCliente), String>{};
final _manos = <TipoCliente, String>{};
final _dePie = <(TipoCliente, ExpresionCliente), String>{};

const _caja = '-66 -108 132 120';

/// El cliente asomado a la ventanilla (sin las manos: van encima de la
/// barra, ver [svgManosCliente]).
String svgCliente(TipoCliente tipo, ExpresionCliente e) => _detras.putIfAbsent((
  tipo,
  e,
), () => documento(_caja, _dibujar(_personajes[tipo]!, e)));

/// Las manos apoyadas en la barra, o `null` si con esa expresión las tiene
/// ocupadas (comiendo o bailando).
String? svgManosCliente(TipoCliente tipo, ExpresionCliente e) => e._gusto
    ? null
    : _manos.putIfAbsent(tipo, () {
        final p = _personajes[tipo]!;
        return documento(_caja, _apoyadas(p));
      });

/// El cliente de cuerpo entero (viewBox de 132×150), para las pantallas de
/// los menús.
String svgClienteDePie(
  TipoCliente tipo,
  ExpresionCliente e,
) => _dePie.putIfAbsent((tipo, e), () {
  final p = _personajes[tipo]!;
  final x = p.ancho * .42;
  final piernas = [
    for (final s in const [-1.0, 1.0])
      '<path d="M${n(s * x - 7)} 0H${n(s * x + 7)}V27H${n(s * x - 7)}z" fill="${p.pantalon}" stroke="${oscuro(p.pantalon, .5)}" stroke-width="1.7"/>'
          '<path d="M${n(s * x - 9)} 35C${n(s * x - 9)} 26 ${n(s * x + 9)} 26 ${n(s * x + 10)} 35z" fill="#3A2430" stroke="#170C1E" stroke-width="1.7" stroke-linejoin="round"/>',
  ].join();
  return documento(
    '-66 -108 132 150',
    '${sombraSuave(0, 35, p.ancho + 12, 6)}$piernas${_dibujar(p, e)}${e._gusto ? '' : _apoyadas(p)}',
  );
});

String _apoyadas(_Personaje p) =>
    manoDe(-p.ancho + 5, 1, p.piel) + manoDe(p.ancho - 5, 1, p.piel);

String _dibujar(_Personaje p, ExpresionCliente e) {
  final (giro, baja) = switch (e) {
    ExpresionCliente.contento => (p.giro, 0.0),
    ExpresionCliente.neutral => (0.0, 0.0),
    ExpresionCliente.impaciente => (-p.giro - 5, 2.0),
    ExpresionCliente.enojado ||
    ExpresionCliente.furioso ||
    ExpresionCliente.saliendo ||
    ExpresionCliente.triste => (0.0, 1.0),
    ExpresionCliente.feliz => (0.0, 0.0),
    ExpresionCliente.bailando => (p.giro * 2, -5.0),
  };
  final b = StringBuffer();
  if (e == ExpresionCliente.bailando) {
    final h = p.brazo ?? p.ancho;
    final y = p.y - 6;
    for (final s in const [-1.0, 1.0]) {
      final d =
          'M${n(s * (h - 5))} -22Q${n(s * (h + 12))} -28 ${n(s * (h + 7))} ${n(y + 6)}';
      b
        ..write(trazo(d, p.piel.linea, 13))
        ..write(trazo(d, p.piel.media, 10));
    }
  }
  final atras = p.atras;
  if (atras != null) b.write(mover(0, baja, 1, atras()));
  b
    ..write(p.cuerpo())
    ..write(mover(0, p.y + baja, 1, p.cabeza(e), giro));
  if (e == ExpresionCliente.bailando) {
    final h = (p.brazo ?? p.ancho) + 7;
    b
      ..write(manoDe(-h, p.y - 6, p.piel, 20))
      ..write(manoDe(h, p.y - 6, p.piel, -20));
  }
  if (e == ExpresionCliente.feliz) {
    final y = math.min(p.y + 46, -20.0);
    final m = p.y > -45 ? .4 : .5;
    b
      ..write(mover(0, y, m, _hamburguesaMordida))
      ..write(manoDe(-32 * m, y - 1, p.piel, 60))
      ..write(manoDe(32 * m, y - 1, p.piel, -60))
      ..write(
        '<g fill="#F2B55A" stroke="#9A5A16" stroke-width=".8"><circle cx="-14" cy="${n(y - 27)}" r="1.8"/><circle cx="13" cy="${n(y - 25)}" r="1.5"/><circle cx="19" cy="${n(y - 18)}" r="1.3"/></g>',
      );
  }
  if (e == ExpresionCliente.furioso || e == ExpresionCliente.saliendo) {
    for (final s in const [-1.0, 1.0]) {
      b.write(
        mover(
          s * 24,
          p.y - 18,
          1,
          '<g fill="#FFFFFF" opacity=".92"><circle r="6"/><circle cx="${n(s * 7)}" cy="-3" r="4.6"/><circle cx="${n(s * 3)}" cy="-7" r="4.2"/></g>',
        ),
      );
    }
  }
  return b.toString();
}

/// La hamburguesa con su mordida arriba (tres dientes en el pan).
final _hamburguesaMordida = () {
  final b = StringBuffer(cuerpoPanAbajo());
  var y = 0.0;
  for (final c in const ['carne', 'lechuga', 'jitomate']) {
    final capa = capaHamburguesa(c)!;
    y -= capa.sube;
    b.write(mover(0, y, 1, capa.dibujo));
  }
  b.write(
    mover(
      0,
      y - 5,
      1,
      '<path d="M-35 0C-36 -14 -31 -24 -21 -28C-20 -19 -12 -16 -8 -21C-5 -12 5 -12 8 -21C12 -16 20 -19 21 -28C31 -24 36 -14 35 0C35 6 20 10 0 10S-35 6 -35 0z" fill="url(#pan)" stroke="#6B2C0E" stroke-width="1.9" stroke-linejoin="round"/>'
      '${trazo('M-19.5 -22C-17 -15 -11 -13 -7.5 -16.5C-4 -8 4 -8 7.5 -16.5C11 -13 17 -15 19.5 -22', '#FFE9BE', 4.6)}'
      '${trazo('M-28 -9C-28 -14 -26 -18 -23 -20', '#FFFFFF', 3.6, ' opacity=".6"')}'
      '<g fill="#FFF6DC"><ellipse cx="-16" cy="-5" rx="2.8" ry="1.6"/><ellipse cx="-3" cy="-1" rx="2.8" ry="1.6"/><ellipse cx="12" cy="-4" rx="2.8" ry="1.6"/><ellipse cx="25" cy="-9" rx="2.6" ry="1.5"/></g>',
    ),
  );
  return b.toString();
}();

// ---------------------------------------------------------------------------
// Piezas del cuerpo
// ---------------------------------------------------------------------------

String manoDe(double x, double y, Piel piel, [double giro = 0]) => mover(
  x,
  y,
  1,
  '<path d="M-8 2C-9 -5 -4 -7.5 1 -7.5S9 -4 8.5 2C8 6 -7 6 -8 2z" fill="url(#${piel.id})" stroke="${piel.linea}" stroke-width="1.5"/>'
  '${trazo('M-2.5 -1V4M2.5 -1V4', piel.linea, 1.2, ' opacity=".7"')}',
  giro,
);

String cabezaDe(double rx, double ry, Piel p, [double menton = 1]) {
  final oreja =
      'cy="2" rx="4.5" ry="6" fill="url(#${p.id})" stroke="${p.linea}" stroke-width="1.5"';
  return '<ellipse cx="${n(-rx)}" $oreja/><ellipse cx="${n(rx)}" $oreja/>'
      '<path d="M${n(-rx)} -2C${n(-rx)} ${n(-ry)} ${n(-rx * .6)} ${n(-ry)} 0 ${n(-ry)}S${n(rx)} ${n(-ry)} ${n(rx)} -2'
      'C${n(rx)} ${n(ry * .55)} ${n(rx * .55 * menton)} ${n(ry)} 0 ${n(ry)}S${n(-rx)} ${n(ry * .55)} ${n(-rx)} -2z" '
      'fill="url(#${p.id})" stroke="${p.linea}" stroke-width="1.7"/>';
}

String cuelloDe(double w, double y, Piel p) =>
    '<path d="M${n(-w)} ${n(y)}V${n(y + 16)}Q0 ${n(y + 21)} ${n(w)} ${n(y + 16)}V${n(y)}z" fill="${p.media}"/>'
    '<path d="M${n(-w)} ${n(y + 3)}Q0 ${n(y + 11)} ${n(w)} ${n(y + 3)}V${n(y)}H${n(-w)}z" fill="${p.linea}" opacity=".35"/>';

String _prenda(String d, String relleno, String linea) =>
    '<path d="$d" fill="$relleno" stroke="$linea" stroke-width="1.8" stroke-linejoin="round"/>';

String _pelo(String d, String id, String linea) =>
    '<path d="$d" fill="url(#$id)" stroke="$linea" stroke-width="1.5" stroke-linejoin="round"/>';

/// La cara, centrada entre los ojos: [ex] los separa, [k] los agranda y
/// [boca] dice qué tan abajo va la boca.
String caraDe(
  ExpresionCliente e,
  Piel piel, {
  double ex = 8,
  double k = 1,
  String ceja = '#3A2015',
  double boca = 12,
  String labios = _t,
  bool sinOjos = false,
}) {
  final b = StringBuffer();
  final by = boca;

  // Chapitas.
  final rc = e == ExpresionCliente.feliz ? 6.0 : 4.8;
  b.write(
    '<g fill="${e._enojo ? '#E8412C' : '#FF6B5E'}" opacity="${e._enojo ? .42 : .32}">'
    '<ellipse cx="${n(-ex - 4.5)}" cy="${n(by - 3.5)}" rx="$rc" ry="3.3"/><ellipse cx="${n(ex + 4.5)}" cy="${n(by - 3.5)}" rx="$rc" ry="3.3"/></g>',
  );

  if (!sinOjos) {
    for (final s in const [-1.0, 1.0]) {
      b.write(_ojo(e, s, ex * s, k, piel));
    }
  }

  // Cejas: (afuera x, y), curva y (adentro x, y) de la izquierda; la
  // derecha es su espejo salvo cuando se impacienta (levanta una).
  final izq = switch (e) {
    ExpresionCliente.contento => (-6.0, -11.5, -1.0, -16.5, 6.0, -14.5),
    ExpresionCliente.neutral => (-6.0, -11.5, 0.0, -14.5, 6.0, -12.5),
    ExpresionCliente.impaciente => (-6.0, -10.0, 0.0, -11.0, 6.0, -10.0),
    ExpresionCliente.feliz => (-6.0, -9.0, -1.0, -14.0, 6.0, -12.5),
    ExpresionCliente.bailando => (-6.0, -10.0, -1.0, -15.5, 6.0, -14.0),
    ExpresionCliente.triste => (-6.0, -9.5, 0.0, -13.0, 6.0, -16.0),
    _ => (-6.5, -12.0, 0.0, -8.5, 6.5, -5.5),
  };
  final der = e == ExpresionCliente.impaciente
      ? (6.0, -13.5, 0.0, -16.0, -6.0, -12.5)
      : (-izq.$1, izq.$2, -izq.$3, izq.$4, -izq.$5, izq.$6);
  for (final (s, c) in [(-1.0, izq), (1.0, der)]) {
    final x = ex * s;
    b.write(
      trazo(
        'M${n(x + c.$1 * k)} ${n(c.$2 * k)}Q${n(x + c.$3 * k)} ${n(c.$4 * k)} ${n(x + c.$5 * k)} ${n(c.$6 * k)}',
        ceja,
        2.7,
      ),
    );
  }

  b
    ..write(
      trazo(
        'M-1.8 ${n(by - 4.6)}Q0 ${n(by - 2.6)} 2.2 ${n(by - 4.6)}',
        piel.linea,
        1.9,
      ),
    )
    ..write(_boca(e, by, ex, piel, labios));
  return b.toString();
}

String _ojo(ExpresionCliente e, double s, double x, double k, Piel piel) {
  if (e._gusto) {
    return trazo(
      'M${n(x - 5.4 * k)} ${n(1.8 * k)}Q${n(x)} ${n(-6 * k)} ${n(x + 5.4 * k)} ${n(1.8 * k)}',
      _t,
      2.6,
    );
  }
  final (ry, dx, dy, r) = switch (e) {
    ExpresionCliente.contento => (6.8, 1.3, 0.0, 3.5),
    ExpresionCliente.neutral => (6.6, 1.6, .3, 3.5),
    ExpresionCliente.impaciente => (6.2, 1.7, .8, 3.5),
    ExpresionCliente.triste => (6.6, -.8, 1.6, 3.5),
    _ => (5.0, -.6 * s, .6, 2.5),
  };
  final alto = ry * k;
  final o =
      '<ellipse cx="${n(x)}" rx="${n(5.5 * k)}" ry="${n(alto)}" fill="#FFFFFF"/><circle cx="${n(x + dx)}" cy="${n(dy)}" r="${n(r * k)}" fill="$_t"/>'
      '<circle cx="${n(x + dx + 1.1 * k)}" cy="${n(dy - 1.4 * k)}" r="${n(1.25 * k)}" fill="#FFFFFF"/>';
  if (e == ExpresionCliente.impaciente) {
    // Párpados a media asta.
    return '$o<path d="M${n(x - 5.8 * k)} ${n(-.4 * k)}A${n(5.8 * k)} ${n(6.6 * k)} 0 0 1 ${n(x + 5.8 * k)} ${n(-.4 * k)}z" fill="${piel.media}"/>'
        '${trazo('M${n(x - 5.6 * k)} ${n(-.4 * k)}H${n(x + 5.6 * k)}', _t, 1.8)}';
  }
  if (e._enojo) {
    return o +
        trazo(
          'M${n(x - 5.6 * k)} ${n(-alto * .45)}Q${n(x)} ${n(-alto * 1.35)} ${n(x + 5.6 * k)} ${n(-alto * .45)}',
          _t,
          1.8,
        );
  }
  return o +
      trazo(
        'M${n(x - 5.5 * k)} ${n(-1.4 * k)}A${n(5.5 * k)} ${n(alto)} 0 0 1 ${n(x + 5.5 * k)} ${n(-1.4 * k)}',
        _t,
        1.5,
      );
}

String _boca(
  ExpresionCliente e,
  double y,
  double ex,
  Piel piel,
  String labios,
) => switch (e) {
  ExpresionCliente.contento =>
    '<path d="M-7.5 ${n(y - .5)}Q0 ${n(y + 2.5)} 7.5 ${n(y - .5)}C7 ${n(y + 6)} 4 ${n(y + 8.5)} 0 ${n(y + 8.5)}S-7 ${n(y + 6)} -7.5 ${n(y - .5)}z" fill="#6E1420" stroke="$labios" stroke-width="1.7" stroke-linejoin="round"/>'
        '<path d="M-3.8 ${n(y + 6.6)}Q0 ${n(y + 3.8)} 3.8 ${n(y + 6.6)}Q0 ${n(y + 8.9)} -3.8 ${n(y + 6.6)}z" fill="#FF7D7D"/>'
        '<path d="M-6 ${n(y + .7)}Q0 ${n(y + 3)} 6 ${n(y + .7)}L5.4 ${n(y + 2.6)}Q0 ${n(y + 4.5)} -5.4 ${n(y + 2.6)}z" fill="#FFFFFF"/>',
  ExpresionCliente.neutral => trazo(
    'M-5.5 ${n(y + .5)}Q0 ${n(y + 4.5)} 6 ${n(y)}',
    labios,
    2.3,
  ),
  ExpresionCliente.impaciente => trazo(
    'M-5.5 ${n(y + 3)}Q-1 ${n(y - .5)} 6.5 ${n(y + 1.8)}',
    labios,
    2.3,
  ),
  ExpresionCliente.enojado ||
  ExpresionCliente.furioso ||
  ExpresionCliente.saliendo =>
    '<path d="M-8 ${n(y + 6)}Q-8.5 ${n(y)} 0 ${n(y - .5)}T8 ${n(y + 6)}Q0 ${n(y + 3.5)} -8 ${n(y + 6)}z" fill="#FFFFFF" stroke="$labios" stroke-width="1.9" stroke-linejoin="round"/>'
        '${trazo('M-3.5 ${n(y + .2)}V${n(y + 4.4)}M0 ${n(y - .3)}V${n(y + 4)}M3.5 ${n(y + .2)}V${n(y + 4.4)}', _t, 1)}',
  ExpresionCliente.triste => trazo(
    'M-5.5 ${n(y + 5)}Q0 ${n(y - .5)} 5.5 ${n(y + 5)}',
    labios,
    2.3,
  ),
  ExpresionCliente.feliz =>
    '<g fill="${piel.clara}" stroke="${piel.linea}" stroke-width=".8"><circle cx="${n(-ex - 2)}" cy="${n(y + .5)}" r="6"/><circle cx="${n(ex + 2)}" cy="${n(y + .5)}" r="6"/></g>'
        '${trazo('M-6 ${n(y + 1)}Q0 ${n(y + 6)} 6 ${n(y + 1)}', labios, 2.2)}',
  ExpresionCliente.bailando =>
    '<path d="M-10 ${n(y - 2)}Q0 ${n(y + 1.5)} 10 ${n(y - 2)}C9.5 ${n(y + 8)} 5 ${n(y + 12)} 0 ${n(y + 12)}S-9.5 ${n(y + 8)} -10 ${n(y - 2)}z" fill="#6E1420" stroke="$labios" stroke-width="1.7" stroke-linejoin="round"/>'
        '<path d="M-5.5 ${n(y + 8.5)}Q0 ${n(y + 4)} 5.5 ${n(y + 8.5)}Q0 ${n(y + 12.5)} -5.5 ${n(y + 8.5)}z" fill="#FF7D7D"/>'
        '<path d="M-8 ${n(y - .6)}Q0 ${n(y + 2.3)} 8 ${n(y - .6)}L7.3 ${n(y + 2)}Q0 ${n(y + 4.4)} -7.3 ${n(y + 2)}z" fill="#FFFFFF"/>',
};

// ---------------------------------------------------------------------------
// Los ocho clientes
// ---------------------------------------------------------------------------

final _personajes = <TipoCliente, _Personaje>{
  TipoCliente.oficinista: _Personaje(
    piel: _pielA,
    y: -66,
    ancho: 27,
    giro: 3,
    pantalon: '#3D4A6B',
    cuerpo: () =>
        '${cuelloDe(6.5, -50, _pielA)}'
        '${_prenda('M-30 6C-31 -14 -30 -28 -20 -33L-7 -37Q0 -29 7 -37L20 -33C30 -28 31 -14 30 6z', 'url(#camisa)', '#4D6C92')}'
        '${trazo('M-19 -20C-17 -12 -18 -4 -18 4M19 -20C17 -12 18 -4 18 4', '#7F9FC6', 1.5)}'
        '<path d="M-7.5 -38L-12 -27L-1 -29zM7.5 -38L12 -27L1 -29z" fill="#FFFFFF" stroke="#4D6C92" stroke-width="1.5" stroke-linejoin="round"/>'
        '<path d="M-4 -31H5L3.5 -25L8 0L2 7L-4 1L-1.5 -25z" fill="url(#corbata)" stroke="#6E0F08" stroke-width="1.5" stroke-linejoin="round"/>'
        '${trazo('M-1 -15L5 -18M-1.5 -7L6 -10.5', '#FFB9A6', 1.7)}',
    cabeza: (e) =>
        '${cabezaDe(17.5, 22, _pielA, .95)}'
        '${mover(0, -1, 1, caraDe(e, _pielA, ex: 7.2, k: .95))}'
        '${_pelo('M-18.5 -4C-21 -16 -18 -26 -8 -28C2 -33 18 -28 19 -14C20 -9 19 -6 18.5 -3C16 -8 15 -13 14 -17C5 -16.5 -4 -18 -8 -22C-10 -16 -15 -11 -18.5 -4z', 'peloCafe', '#170B06')}'
        '${trazo('M-5 -25C2 -28 10 -26 13 -21', '#A5785A', 2.2, ' opacity=".8"')}',
  ),
  TipoCliente.senora: _Personaje(
    piel: _pielB,
    y: -49,
    ancho: 36,
    giro: 4,
    pantalon: '#17857A',
    cuerpo: () =>
        '${_prenda('M-41 6C-44 -16 -32 -30 -14 -32H14C32 -30 44 -16 41 6z', 'url(#manta)', '#8C7344')}'
        '<g fill="url(#rebozo)" stroke="#6B0A39" stroke-width="1.7" stroke-linejoin="round"><path d="M-41 6C-44 -14 -32 -30 -15 -32C-10 -18 10 -8 34 6z"/><path d="M41 6C44 -14 32 -30 15 -32C10 -20 -2 -12 -14 -7L4 3L10 6z"/></g>'
        '${trazo('M-36 -8C-24 -8 -8 -2 6 5M-30 -20C-18 -16 -4 -8 10 -1M36 -8C30 -10 22 -9 14 -5', '#FFC229', 2, ' stroke-dasharray="1 5"')}'
        '<g fill="#FFFFFF" stroke="#BFAF93" stroke-width=".9"><circle cx="-9" cy="-28" r="2.5"/><circle cx="-4.500" cy="-25.500" r="2.5"/><circle cy="-24.700" r="2.5"/><circle cx="4.500" cy="-25.500" r="2.5"/><circle cx="9" cy="-28" r="2.5"/></g>',
    cabeza: (e) =>
        '<circle cy="-25" r="10.5" fill="url(#peloNegro)" stroke="#120818" stroke-width="1.6"/>${trazo('M-6 -29Q0 -33 6 -29', '#9A7BA8', 2)}'
        '${cabezaDe(20.5, 19, _pielB, 1.2)}'
        '${caraDe(e, _pielB, ex: 8.4, k: .95, ceja: '#1D0F18', boca: 9.5, labios: '#A81E3C')}'
        '${_pelo('M-21.5 1C-23 -14 -14 -22 0 -22S23 -14 21.5 1C18 -8 10 -14 0 -14S-18 -8 -21.5 1z', 'peloNegro', '#120818')}'
        '${trazo('M-13 -15C-8 -18.5 0 -19.5 6 -18.5', '#9A7BA8', 2.2)}'
        '${mover(15, -19, 1, '${[
          for (final g in const [0, 72, 144, 216, 288]) '<ellipse cy="-4.500" rx="3.4" ry="4.6" fill="#FF6FA8" stroke="#A8124F" stroke-width="1" transform="rotate($g)"/>',
        ].join()}<circle r="2.6" fill="#FFC229"/>')}'
        '<g fill="none" stroke="#FFC229" stroke-width="2"><circle cx="-22" cy="11.500" r="3.4"/><circle cx="22" cy="11.500" r="3.4"/></g>',
  ),
  TipoCliente.estudiante: _Personaje(
    piel: _pielD,
    y: -61,
    ancho: 30,
    giro: -4,
    pantalon: '#3D4A6B',
    cuerpo: () =>
        '${cuelloDe(6.5, -46, _pielD)}'
        '${_prenda('M-33 6C-34 -14 -30 -26 -18 -31L-9 -34Q0 -22 9 -34L18 -31C30 -26 34 -14 33 6z', 'url(#sudadera)', '#0A4A36')}'
        '<path d="M-15 -36C-22 -30 -12 -20 0 -19S22 -30 15 -36C10 -28 -10 -28 -15 -36z" fill="#2FA477" stroke="#0A4A36" stroke-width="1.6" stroke-linejoin="round"/>'
        '${trazo('M-6 -20V-9M6 -20V-7', '#EFFFF6', 2)}'
        '<path d="M-23 -28L-18 -30C-17 -16 -17 -4 -18 6H-25C-25 -8 -25 -18 -23 -28zM23 -28L18 -30C17 -16 17 -4 18 6H25C25 -8 25 -18 23 -28z" fill="#F0792B" stroke="#8A3A08" stroke-width="1.5"/>',
    cabeza: (e) =>
        '${cabezaDe(18.5, 20.5, _pielD)}'
        '${mover(0, 1, 1, caraDe(e, _pielD, ex: 7.8, ceja: '#4A230D'))}'
        '${_pelo('M-20 0C-24 -14 -18 -27 -4 -28C10 -31 22 -22 20.5 -1C18 -6 17 -9 16.5 -12L11 -6L8 -14L1 -7L-3 -15L-9 -7L-12 -13C-15 -9 -17 -5 -20 0z', 'peloCastano', '#3B1A06')}'
        '${trazo('M-10 -23C-4 -26 4 -26 9 -24', '#E09A5C', 2.2, ' opacity=".85"')}'
        '${trazo('M-21 -2C-23 -34 23 -34 21 -2', '#2B1B3D', 5)}${trazo('M-20 -6C-21 -31 21 -31 20 -6', '#7D5BB0', 1.8)}'
        '<g fill="#E4157A" stroke="#6B0A39" stroke-width="1.6"><rect x="-26" y="-7" width="10" height="17" rx="5"/><rect x="16" y="-7" width="10" height="17" rx="5"/></g>'
        '${trazo('M-22.5 -3V4M19.5 -3V4', '#FFB3DA', 2)}',
  ),
  TipoCliente.abuelito: _Personaje(
    piel: _pielC,
    y: -52,
    ancho: 34,
    giro: 4,
    brazo: 38,
    pantalon: '#8C6A4A',
    cuerpo: () =>
        '${cuelloDe(7, -38, _pielC)}'
        '${_prenda('M-37 6C-39 -14 -31 -26 -18 -30L-8 -33Q0 -26 8 -33L18 -30C31 -26 39 -14 37 6z', 'url(#manta)', '#8C7344')}'
        '<path d="M-8 -34L-13 -24L-1 -26zM8 -34L13 -24L1 -26z" fill="#FFFDF5" stroke="#8C7344" stroke-width="1.5" stroke-linejoin="round"/>'
        '${trazo('M0 -25V6M-13 -20V6M13 -20V6M-9 -20V6M9 -20V6', '#C9B583', 1.3)}'
        '<g fill="#8C7344"><circle cy="-17" r="1.7"/><circle cy="-8" r="1.7"/><circle cy="1" r="1.7"/></g><rect x="16" y="-14" width="13" height="12" rx="2" fill="none" stroke="#C9B583" stroke-width="1.4"/>',
    cabeza: (e) =>
        '${cabezaDe(19, 20, _pielC, 1.05)}'
        '<path d="M-20 -8C-24 -4 -23 5 -19 7L-17 -6zM20 -8C24 -4 23 5 19 7L17 -6z" fill="url(#peloCana)" stroke="#6E6377" stroke-width="1.4"/>'
        '${caraDe(e, _pielC, k: .92, ceja: '#F3EEF5', boca: 11)}'
        '<path d="M0 7.500C-4 4 -13 5 -16 11.500C-11 12.500 -5 12.500 0 9.800C5 12.500 11 12.500 16 11.500C13 5 4 4 0 7.500z" fill="url(#peloCana)" stroke="#6E6377" stroke-width="1.4" stroke-linejoin="round"/>'
        '<path d="M-15 -14C-14 -32 14 -32 15 -14z" fill="url(#paja)" stroke="#7A5316" stroke-width="1.7"/><path d="M-15.500 -14C-15 -19 -14.500 -20 -14 -21H14C14.500 -20 15 -19 15.500 -14z" fill="#D8301F" stroke="#7A140A" stroke-width="1.3"/>'
        '<path d="M-36 -13C-30 -19 30 -19 36 -13C30 -5 -30 -5 -36 -13z" fill="url(#paja)" stroke="#7A5316" stroke-width="1.7"/>'
        '${trazo('M-30 -13.500C-20 -16.500 0 -17 12 -16.500M-9 -25C-6 -28 0 -28.500 4 -28', '#FFF6D8', 2, ' opacity=".9"')}',
  ),
  TipoCliente.luchador: _Personaje(
    piel: _pielB,
    y: -60,
    ancho: 47,
    giro: 0,
    pantalon: '#6E2BA0',
    cuerpo: () =>
        '<path d="M-44 4C-50 -26 -42 -52 -24 -56H24C42 -52 50 -26 44 4z" fill="url(#capa)" stroke="#5E0C06" stroke-width="1.8"/>'
        '${_prenda('M-51 6C-55 -20 -46 -39 -25 -42H25C46 -39 55 -20 51 6z', 'url(#pielB)', _pielB.linea)}'
        '${_prenda('M-27 6L-24 -40L-14 -42C-12 -28 12 -28 14 -42L24 -40L27 6z', 'url(#mascara)', '#2B0A45')}'
        '<path d="M0 -21L3 -14.500L10 -14L4.500 -9.500L6.500 -2.500L0 -6.500L-6.500 -2.500L-4.500 -9.500L-10 -14L-3 -14.500z" fill="#FFC229" stroke="#8A5A00" stroke-width="1.4" stroke-linejoin="round"/>'
        '${trazo('M-38 -14C-36 -8 -36 -2 -37 4M38 -14C36 -8 36 -2 37 4', '#96582C', 2)}${trazo('M-45 -20C-44 -27 -39 -32 -33 -34', '#FFE0BC', 2.2, ' opacity=".6"')}',
    cabeza: _mascara,
  ),
  TipoCliente.nina: _Personaje(
    piel: _pielC,
    y: -38,
    ancho: 19,
    giro: 5,
    brazo: 32,
    pantalon: '#9C6038',
    cuerpo: () =>
        '${_prenda('M-21 6C-22 -8 -18 -16 -9 -18H9C18 -16 22 -8 21 6z', 'url(#vestido)', '#A86408')}'
        '<path d="M-10 -18Q0 -8 10 -18" fill="#FFFFFF" stroke="#C98A1A" stroke-width="1.4"/>',
    cabeza: (e) =>
        '${_pelo('M-21 -2C-31 -2 -34 8 -31 17C-33 21 -30 26 -26 24C-22 18 -20 10 -19 5zM21 -2C31 -2 34 8 31 17C33 21 30 26 26 24C22 18 20 10 19 5z', 'peloNegro', '#120818')}'
        '${cabezaDe(20.5, 20, _pielC, 1.15)}'
        '${mover(0, 2, 1, caraDe(e, _pielC, ex: 8.6, k: 1.16, ceja: '#1D0F18', boca: 9.5))}'
        '${_pelo('M-21.5 0C-25 -18 -14 -27 0 -27S25 -18 21.5 0C19 -8 16 -12 12 -14C9 -9 2 -9 0 -14C-3 -9 -9 -9 -12 -14C-16 -12 -19 -8 -21.5 0z', 'peloNegro', '#120818')}'
        '${trazo('M-12 -21C-6 -24 2 -24 7 -23', '#9A7BA8', 2.2, ' opacity=".8"')}'
        '${[
          for (final s in const [-24.0, 24.0]) mover(s, -4, 1, '<path d="M0 0C-9 -8 -11 1 -9 5C-6 7 -2 4 0 0C9 -8 11 1 9 5C6 7 2 4 0 0z" fill="#F0408F" stroke="#8A0E4B" stroke-width="1.4"/><circle r="2.6" fill="#FF8CC2" stroke="#8A0E4B" stroke-width="1.2"/>'),
        ].join()}',
  ),
  TipoCliente.turista: _Personaje(
    piel: _pielA,
    y: -60,
    ancho: 31,
    giro: -4,
    brazo: 34,
    pantalon: '#C9A25C',
    cuerpo: () =>
        '${cuelloDe(6.5, -45, _pielA)}'
        '${_prenda('M-34 6C-35 -14 -30 -26 -18 -30L-9 -33Q0 -22 9 -33L18 -30C30 -26 35 -14 34 6z', 'url(#hawaiana)', '#0B5E66')}'
        '<g fill="#FFC229"><circle cx="-22" cy="-14" r="4"/><circle cx="22" cy="-16" r="4"/><circle cx="-20" cy="1" r="4"/><circle cx="25" r="4"/><circle cx="-12" cy="-24" r="4"/></g><g fill="#FF6F6F"><circle cx="-26" cy="-5" r="3.4"/><circle cx="15" cy="-6" r="3.4"/><circle cx="14" cy="-25" r="3.4"/></g>'
        '${trazo('M-12 -31L-7 -12M12 -31L7 -12', '#3A2430', 2.6)}'
        '<rect x="-14" y="-14" width="28" height="18" rx="4" fill="#2E2836" stroke="#120C18" stroke-width="1.6"/><rect x="-6" y="-18" width="10" height="5" rx="1.500" fill="#2E2836"/><circle cy="-5" r="7" fill="#C6D2D8" stroke="#120C18" stroke-width="1.4"/><circle cy="-5" r="4.4" fill="#2D8FB5"/><circle cx="-1.500" cy="-6.500" r="1.4" fill="#FFFFFF"/><rect x="8" y="-11.500" width="4" height="2.6" rx="1" fill="#FFC229"/>',
    cabeza: (e) =>
        '${cabezaDe(18.5, 20.5, _pielA)}<path d="M-18 4C-10 1 10 1 18 4C14 12 -14 12 -18 4z" fill="#F0604A" opacity=".22"/>'
        '<path d="M-19.500 -8C-22 -2 -21 4 -18 6L-16 -8zM19.500 -8C22 -2 21 4 18 6L16 -8z" fill="#E9A23B" stroke="#8A5410" stroke-width="1.4"/>'
        '${mover(0, 1, 1, caraDe(e, _pielA, ex: 7.8, ceja: '#A8681C'))}'
        '<path d="M-17 -10C-18 -30 18 -30 17 -10z" fill="url(#gorro)" stroke="#3E6B1C" stroke-width="1.7"/><path d="M-27 -5C-22 -15 22 -15 27 -5C16 -10 -16 -10 -27 -5z" fill="url(#gorro)" stroke="#3E6B1C" stroke-width="1.7" stroke-linejoin="round"/>'
        '${trazo('M-17 -13C-8 -15.500 8 -15.500 17 -13', '#FFF6D8', 2.6)}${trazo('M-10 -20C-7 -23.500 -2 -24.500 3 -24', '#FFFFFF', 2.2, ' opacity=".7"')}',
  ),
  TipoCliente.vip: _Personaje(
    piel: _pielD,
    y: -62,
    ancho: 28,
    giro: -4,
    brazo: 40,
    pantalon: '#48206F',
    atras: () =>
        '<path d="M-14 -88C-40 -92 -45 -62 -36 -48C-45 -36 -36 -20 -24 -24H24C36 -20 45 -36 36 -48C45 -62 40 -92 14 -88C6 -96 -6 -96 -14 -88z" fill="url(#peloCastano)" stroke="#3B1A06" stroke-width="1.7"/>'
        '${trazo('M-32 -72C-36 -62 -31 -52 -29 -46M32 -72C36 -62 31 -52 29 -46M-28 -82C-31 -78 -33 -76 -34 -72', '#D98B4A', 2.2, ' opacity=".75"')}',
    cuerpo: () =>
        '${cuelloDe(6, -46, _pielD)}'
        '${_prenda('M-29 6C-30 -14 -26 -26 -14 -31Q0 -20 14 -31C26 -26 30 -14 29 6z', 'url(#vestidoVip)', '#260E40')}'
        '<g fill="url(#boa)" stroke="#96195A" stroke-width="1.2">${[
          for (final (x, y, r) in const [(-31, -6, 9.0), (-29, -18, 9.5), (-20, -27, 9.0), (-9, -30, 7.5), (9, -30, 7.5), (20, -27, 9.0), (29, -18, 9.5), (31, -6, 9.0)]) '<circle cx="$x" cy="$y" r="$r"/>',
        ].join()}</g>',
    cabeza: (e) =>
        '${cabezaDe(17.5, 21, _pielD, .85)}'
        '${mover(0, -1, 1, caraDe(e, _pielD, k: .95, ceja: '#5B2C10', labios: '#C4124F', sinOjos: true))}'
        '<path d="M-18.500 -8Q-9 -11 -1.500 -7Q0 -8.500 1.500 -7Q9 -11 18.500 -8C19 4 14 8.500 9 8C4 8 2 3 0 -1.500C-2 3 -4 8 -9 8C-14 8.500 -19 4 -18.500 -8z" fill="url(#lentes)" stroke="#FFC229" stroke-width="1.7" stroke-linejoin="round"/>'
        '${trazo('M-14 -4.500L-9 4M-10 -5.500L-6.500 1M7 -5L11 3', '#FFFFFF', 2, ' opacity=".55"')}'
        '${_pelo('M-19 -5C-19 -20 -11 -26 1 -26C12 -26 20 -18 19 -5C16 -13 10 -18 2 -18C-6 -18 -14 -14 -19 -5z', 'peloCastano', '#3B1A06')}'
        '<path d="M-11 -23L-8 -33L-3 -26L0 -36L3 -26L8 -33L11 -23Q0 -27 -11 -23z" fill="#FFC229" stroke="#9A6200" stroke-width="1.5" stroke-linejoin="round"/><circle cy="-29" r="1.9" fill="#F0408F"/>'
        '<g fill="none" stroke="#FFC229" stroke-width="2.2"><circle cx="-19" cy="11" r="4"/><circle cx="19" cy="11" r="4"/></g>',
  ),
};

/// La máscara del luchador: la expresión se ve en los ojos y la boca.
String _mascara(ExpresionCliente e) {
  final b = StringBuffer(
    '<path d="M-20 0C-21 -18 -13 -25 0 -25S21 -18 20 0C20 14 11 23 0 23S-20 14 -20 0z" fill="url(#mascara)" stroke="#2B0A45" stroke-width="1.8"/>'
    '<path d="M0 -25C-5 -19 -4 -13 0 -9C4 -13 5 -19 0 -25z" fill="#FFC229" stroke="#8A5A00" stroke-width="1.2"/>'
    '<path d="M-17.500 -3C-15 -11 -6 -10 -2 -2C-4 6 -14 7 -17.500 -3zM17.500 -3C15 -11 6 -10 2 -2C4 6 14 7 17.500 -3z" fill="${e._gusto ? _pielB.media : '#FFFFFF'}" stroke="#FFC229" stroke-width="2.2" stroke-linejoin="round"/>'
    '<path d="M-9 13C-9 7 9 7 9 13C9 20 -9 20 -9 13z" fill="${_pielB.media}" stroke="#FFC229" stroke-width="2"/>',
  );
  if (e._gusto) {
    b.write(trazo('M-13.5 -1Q-9.5 -7 -5.5 -1M5.5 -1Q9.5 -7 13.5 -1', _t, 2.3));
  } else {
    final (r, der) = e._enojo ? (2.3, 8.0) : (3.2, 10.0);
    b.write(
      '<g fill="$_t"><circle cx="-8" cy="-2" r="$r"/><circle cx="$der" cy="-2" r="$r"/></g>'
      '<g fill="#FFFFFF"><circle cx="-7" cy="-3.300" r="1.1"/><circle cx="${n(der + 1)}" cy="-3.300" r="1.1"/></g>',
    );
  }
  b.write(switch (e) {
    ExpresionCliente.contento => trazo('M-5.5 12Q0 17 5.5 12', _t, 2.2),
    ExpresionCliente.neutral => trazo('M-4.5 12.5Q0 14.5 5 12', _t, 2),
    ExpresionCliente.impaciente =>
      '<path d="M-17 -5C-14 -11 -6 -10 -2.500 -4zM17 -5C14 -11 6 -10 2.500 -4z" fill="#6E2BA0"/>'
          '${trazo('M-4.5 13.5Q0 11.5 5 13', _t, 2)}',
    ExpresionCliente.enojado ||
    ExpresionCliente.furioso ||
    ExpresionCliente.triste ||
    ExpresionCliente.saliendo =>
      '${trazo('M-17 -11L-4 -5M17 -11L4 -5', '#2B0A45', 3.6)}'
          '<path d="M-6 15.500Q0 9.500 6 15.500z" fill="#FFFFFF" stroke="$_t" stroke-width="1.6"/>',
    ExpresionCliente.feliz => trazo('M-4 12Q0 14.5 4 12', _t, 2),
    ExpresionCliente.bailando =>
      '<path d="M-6 10.500Q0 12 6 10.500Q5 18 0 18T-6 10.500z" fill="#6E1420" stroke="$_t" stroke-width="1.4"/>',
  });
  b.write(
    trazo(
      'M-13 -17C-10 -20.5 -7 -21.5 -5 -22',
      '#E2B6FF',
      2.4,
      ' opacity=".8"',
    ),
  );
  return b.toString();
}
