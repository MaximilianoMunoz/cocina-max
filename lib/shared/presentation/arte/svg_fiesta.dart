import 'dart:math' as math;

import 'arte_comun.dart';

/// Los siete colores de la piñata (relleno y contorno).
const _picos = [
  ('#E4157A', '#8A0E4B'),
  ('#FFC229', '#B07400'),
  ('#17B2A6', '#0B6F67'),
  ('#FF8A1F', '#B24E00'),
  ('#7D3BB0', '#481C6E'),
  ('#6CBF3A', '#387A17'),
  ('#E8412C', '#8E170B'),
];

/// Tamaño del dibujo de la piñata: cuelga de arriba y su centro queda en
/// ([anchoPinata] / 2, [centroPinata]).
const anchoPinata = 124.0;
const altoPinata = 140.0;
const centroPinata = 78.0;

final _pinatas = <int, String>{};

/// La piñata con [prendidos] picos de color (el resto, apagados).
String svgPinata(int prendidos) => _pinatas.putIfAbsent(prendidos, () {
  final b = StringBuffer(
    '<path d="M0 ${n(-centroPinata)}V-20" stroke="#F3E2C0" stroke-width="1.8"/>',
  );
  for (var i = 0; i < 7; i++) {
    final si = i < prendidos;
    final (color, linea) = si ? _picos[i] : ('#8D8478', '#5C5449');
    final fleco = si ? _picos[(i + 2) % 7].$1 : '#A79E91';
    b.write(
      mover(
        0,
        0,
        1,
        '<path d="M-9.500 -13L0 -41L9.500 -13z" fill="$color" stroke="$linea" stroke-width="1.5" stroke-linejoin="round"/>'
        '<path d="M-7 -19.500L7 -19.500M-4.800 -26H4.800" stroke="${si ? '#FFFFFF' : '#B7AEA1'}" stroke-width="2.4" opacity=".75"/>'
        '${trazo('M0 -40l-3.5 -8M0 -40v-9.5M0 -40l3.5 -8', fleco, 1.7)}',
        360 / 7 * i + .001,
      ),
    );
  }
  final viva = prendidos > 0;
  b.write(
    '<circle r="17" fill="${viva ? '#F0408F' : '#8D8478'}" stroke="${viva ? '#8A0E4B' : '#5C5449'}" stroke-width="1.6"/>'
    '<g fill="none" stroke-width="2.6" stroke-dasharray="3.2 1.6">'
    '<circle r="13.500" stroke="${viva ? '#FFC229' : '#B7AEA1'}"/><circle r="9.500" stroke="${viva ? '#FFFFFF' : '#B7AEA1'}"/><circle r="5.500" stroke="${viva ? '#17B2A6' : '#B7AEA1'}"/></g>',
  );
  if (prendidos >= 7) {
    b.write(destello(20, -26, 9) + destello(-27, 6, 6) + destello(12, 30, 5));
  }
  return documento(
    '${n(-anchoPinata / 2)} ${n(-centroPinata)} ${n(anchoPinata)} ${n(altoPinata)}',
    b.toString(),
  );
});

/// Un pedazo de piñata (24×28).
String svgPedazo(int i) {
  final (color, linea) = _picos[i % 7];
  return documento(
    '-12 -17 24 30',
    '<path d="M-9 11L0 -15L9 11z" fill="$color" stroke="$linea" stroke-width="1.4" stroke-linejoin="round"/>'
        '<path d="M-6 3H6M-4 -4H4" stroke="#FFFFFF" stroke-width="2.2" opacity=".75"/>',
  );
}

const _dulces = [
  '#FF5FA2',
  '#FFC229',
  '#2CC7BA',
  '#FF8A1F',
  '#9B5BD6',
  '#7BD14A',
];

/// Un dulce envuelto (40×18).
String svgDulce(int i) {
  final c = _dulces[i % _dulces.length];
  return documento(
    '-20 -9 40 18',
    '<path d="M-9 0L-18 -6.500L-16 0L-18 6.500zM9 0L18 -6.500L16 0L18 6.500z" fill="$c" stroke="#4A1230" stroke-width="1.3" stroke-linejoin="round"/>'
        '<ellipse rx="10" ry="7.500" fill="$c" stroke="#4A1230" stroke-width="1.3"/>'
        '<path d="M-3 -6.500Q1 0 -3 6.500M3.500 -6.500Q7.500 0 3.500 6.500" stroke="#FFFFFF" stroke-width="2" fill="none" opacity=".85"/>',
  );
}

/// Destello de estrellas y rayos (260×190) para "¡En su punto!" y al romper
/// la piñata.
final svgEstallido = documento(
  '-130 -95 260 190',
  '${rayos(66, 122, 14, '#FFE27A', .9)}${rayos(44, 84, 14, '#FFFFFF', .9)}',
);

/// Resplandor redondo (dorado) para lo que está listo para tocarse.
final svgResplandor = documento(
  '-50 -50 100 100',
  '<circle r="50" fill="url(#foco)"/>',
);

const _coloresPapel = [
  '#E4157A',
  '#FFC229',
  '#17B2A6',
  '#FF8A1F',
  '#7D3BB0',
  '#6CBF3A',
];

/// La estrella que cae al ganar (130×130), con su resplandor. Apagada si no
/// se alcanzó.
final svgEstrellaGrande = _estrellaGrande(true);
final svgEstrellaApagada = _estrellaGrande(false);

String _estrellaGrande(bool llena) {
  String punta(double r) {
    final d = StringBuffer();
    for (var i = 0; i < 10; i++) {
      final a = i * math.pi / 5 - math.pi / 2;
      final q = i.isOdd ? r * .5 : r;
      d.write(
        '${i == 0 ? 'M' : 'L'}${n(q * math.cos(a))} ${n(q * math.sin(a))}',
      );
    }
    return '${d}z';
  }

  final (linea, base, luz) = llena
      ? ('#8A4B00', '#FFC21A', '#FFE06A')
      : ('#2A0F45', '#5C3A7A', '#6B4889');
  return documento(
    '-65 -65 130 130',
    '${llena ? '<circle r="64" fill="url(#foco)" opacity=".85"/>' : ''}'
        '<path d="${punta(40)}" fill="$linea" stroke="$linea" stroke-width="5.6" stroke-linejoin="round" transform="translate(0 5)"/>'
        '<path d="${punta(40)}" fill="$base" stroke="$linea" stroke-width="3.6" stroke-linejoin="round"/><path d="${punta(27)}" fill="$luz"/>'
        '${llena ? '<path d="M-16 -5L-5 -8L0 -20" stroke="#FFFBE0" stroke-width="4.8" fill="none" stroke-linecap="round" stroke-linejoin="round"/>' : ''}',
  );
}

/// Papel picado colgado de [x0] a [x1]: el hilo empieza en [y] y a la mitad
/// baja [comba]. [k] es el tamaño de las hojas y [paso] cada cuánto van.
String guirnalda(
  double x0,
  double x1,
  double y,
  double comba,
  double k, {
  double paso = 41,
}) {
  final b = StringBuffer(
    trazo(
      'M${n(x0)} ${n(y)}Q${n((x0 + x1) / 2)} ${n(y + comba * 2)} ${n(x1)} ${n(y)}',
      '#FFFFFF',
      1,
      ' opacity=".7"',
    ),
  );
  final cuantos = ((x1 - x0) / paso).round();
  final hoja = StringBuffer('M0 0H24V22');
  for (var i = 5; i >= 0; i--) {
    hoja.write('L${i * 4 + 2} 18L${i * 4} 22');
  }
  for (var i = 0; i < cuantos; i++) {
    final t = (i + .5) / cuantos;
    b.write(
      mover(
        x0 + (x1 - x0) * t - 12 * k,
        y + comba * 4 * t * (1 - t),
        k,
        '<path d="${hoja}z" fill="${_coloresPapel[i % 6]}"/><g fill="#FFFFFF" opacity=".35"><circle cx="12" cy="9.2" r="3.4"/>'
        '<circle cx="4.8" cy="5.5" r="1.6"/><circle cx="19.2" cy="5.5" r="1.6"/><circle cx="4.8" cy="13.6" r="1.6"/><circle cx="19.2" cy="13.6" r="1.6"/></g>',
      ),
    );
  }
  return b.toString();
}

/// Foquitos prendidos de [x0] a [x1], colgados como el papel picado.
String focosColgados(double x0, double x1, double y, double comba) {
  const colores = ['#FFF3B0', '#FF9AD5', '#9CF0E6'];
  final b = StringBuffer(
    trazo(
      'M${n(x0)} ${n(y)}Q${n((x0 + x1) / 2)} ${n(y + comba * 2)} ${n(x1)} ${n(y)}',
      '#2A0F52',
      1.6,
    ),
  );
  final cuantos = ((x1 - x0) / 50).round();
  for (var i = 0; i < cuantos; i++) {
    final t = (i + .5) / cuantos;
    final cx = n(x0 + (x1 - x0) * t);
    final cy = n(y + comba * 4 * t * (1 - t) + 5);
    b.write(
      '<circle cx="$cx" cy="$cy" r="15" fill="url(#foco)"/><circle cx="$cx" cy="$cy" r="3.8" fill="${colores[i % 3]}"/>',
    );
  }
  return b.toString();
}

/// Papel picado de la partida, de lado a lado (820×44).
final svgPapelPicado = documento(
  '0 0 820 44',
  guirnalda(0, 820, 4, 9, 1.05, paso: 31.5),
);

/// Foquitos de la partida, de lado a lado (820×50).
final svgFoquitos = documento('0 0 820 50', focosColgados(0, 820, 12, 9));

/// La calle de la partida (844×166, se asienta abajo): la parroquia a lo
/// lejos y las casas sin contorno, suaves para que la comida y los clientes
/// resalten. De noche ([fiesta]) se prenden las ventanas. El cielo va
/// aparte.
String svgCalle({required bool fiesta}) => _calles.putIfAbsent(fiesta, () {
  final lejos = fiesta ? '#5A1A70' : '#A9D9D6';
  final casas = fiesta
      ? const ['#7A2484', '#94297F', '#6C1F82', '#A5327A', '#7A2484', '#8C2A86']
      : const [
          '#F2B7C6',
          '#FBD79B',
          '#A8DDCF',
          '#F6BE93',
          '#CDB6E0',
          '#C5DFA4',
        ];
  final ventana = fiesta ? '#FFD35C' : '#6E8F96';
  final b = StringBuffer(
    '<g fill="$lejos" opacity=".85"><path d="M330 150V62l16 -16 16 16V150zM442 150V62l16 -16 16 16V150zM362 150V84Q402 40 442 84V150z"/>'
    '<circle cx="346" cy="42" r="3"/><circle cx="458" cy="42" r="3"/><path d="M400 50h4v18h-4zM395 54h14v4h-14z"/></g>',
  );
  const medidas = [
    (0.0, 74.0, 140.0),
    (140.0, 52.0, 118.0),
    (258.0, 80.0, 130.0),
    (388.0, 60.0, 122.0),
    (510.0, 76.0, 138.0),
    (648.0, 54.0, 196.0),
  ];
  for (var i = 0; i < medidas.length; i++) {
    final (x, y, w) = medidas[i];
    b.write(
      '<rect x="${n(x)}" y="${n(y)}" width="${n(w)}" height="${n(150 - y)}" fill="${casas[i]}"/>'
      '<rect x="${n(x)}" y="${n(y)}" width="${n(w)}" height="7" fill="#FFFFFF" opacity="${fiesta ? '.12' : '.35'}"/>'
      '<rect x="${n(x + w - 10)}" y="${n(y)}" width="10" height="${n(150 - y)}" fill="#5A2A3A" opacity=".1"/>',
    );
    final d = StringBuffer();
    for (var c = 0; c < (w - 12) ~/ 27; c++) {
      for (var f = 0; f < 2; f++) {
        d.write(
          'M${n(x + 14 + c * 27)} ${n(y + 33 + f * 30)}v-10a5 5 0 0 1 10 0v10z',
        );
      }
    }
    b.write(
      '<path d="$d" fill="$ventana" opacity="${fiesta ? '.85' : '.5'}"/>',
    );
  }
  b.write(
    '<rect y="138" width="844" height="30" fill="${fiesta ? '#4A1660' : '#EAD6B0'}"/>',
  );
  return documento('0 0 844 166', b.toString());
});

final _calles = <bool, String>{};

/// Confeti que cae: posición (0 a 1), tamaño, giro y color de cada papelito.
/// Siempre los mismos, para no repartirlos en cada frame.
final List<({double x, double y, double tam, double giro, int color})> confeti =
    () {
      final azar = math.Random(11);
      return [
        for (var i = 0; i < 70; i++)
          (
            x: azar.nextDouble(),
            y: azar.nextDouble(),
            tam: 2.4 + azar.nextDouble() * 3,
            giro: azar.nextDouble() * math.pi * 2,
            color: azar.nextInt(6),
          ),
      ];
    }();
