import 'dart:math' as math;
import 'dart:ui';

import '../../domain/cocina.dart';
import '../../domain/ingrediente.dart';
import '../../domain/nivel.dart';
import '../../domain/reglas_cocina.dart';

/// Medidas de la escena en pantalla. El diseño base es 844 × 390
/// (horizontal): [e] es la escala respecto a él. La cocina va pegada abajo
/// con su alto de diseño; si sobra alto (iPad), la calle crece hacia
/// arriba.
class GeometriaPartida {
  GeometriaPartida(Size tamano)
    : ancho = tamano.width,
      alto = tamano.height,
      e = math.min(tamano.width / 844, tamano.height / 390);

  final double ancho;
  final double alto;

  /// Escala respecto al diseño base, para tamaños, letras y bordes.
  final double e;

  /// Los 40 px laterales del diseño: ahí no va nada que se toque (notch).
  double get margen => ancho * .048;

  double get anchoUtil => ancho - 2 * margen;

  /// La cocina, de la orilla de la ventanilla hasta abajo.
  double get altoCocina => 236 * e;
  double get finCalle => alto - altoCocina;

  /// Fila de atrás (freidora, plancha, platos y aguas) sobre la barra.
  double get topTrasera => finCalle + 12 * e;
  double get altoTrasera => 126 * e;

  /// Fila de enfrente (escurridor, carne cruda, tazones, charola de aguas,
  /// postres y basura) en la orilla de madera.
  double get topDelantera => finCalle + 146 * e;
  double get altoDelantera => 86 * e;

  double get altoCliente => 118 * e;
  double get altoBurbuja => 74 * e;

  /// Centro (x) del lugar [lugar] de la fila de [lugares] clientes.
  double xCliente(int lugar, int lugares) =>
      margen + anchoUtil * (.02 + .96 * (lugar + .5) / lugares);
}

/// Una columna de la cocina: lo de atrás y lo de enfrente van alineados.
enum ColumnaCocina { tutorial, freidora, plancha, platos, aguas, basura }

/// Cómo se reparte la cocina de un nivel: solo las estaciones que el nivel
/// usa, en columnas (freidora con su escurridor, plancha con la carne
/// cruda, platos con los tazones, aguas con su charola y los postres, y la
/// basura), tan grandes como quepan y centradas. Lo que sobra a los lados
/// es decoración.
class DistribucionCocina {
  DistribucionCocina(this.g, this.nivel, {required bool tutorial}) {
    final columnas = <(ColumnaCocina, double)>[
      if (tutorial) (ColumnaCocina.tutorial, 2.1),
      if (nivel.freidora.isNotEmpty)
        (
          ColumnaCocina.freidora,
          math.max(nivel.freidora.length * _canastilla, _anchoEscurridor),
        ),
      (ColumnaCocina.plancha, 3.0),
      (
        ColumnaCocina.platos,
        math.max(3.3, ingredientesTazones.length * _tazon),
      ),
      if (nivel.bebidas.isNotEmpty || nivel.postres.isNotEmpty)
        (
          ColumnaCocina.aguas,
          math.max(
            nivel.bebidas.length * _vitrolero,
            _anchoCharola + nivel.postres.length * _postre,
          ),
        ),
      (ColumnaCocina.basura, .95),
    ];
    final unidades =
        columnas.fold(0.0, (suma, c) => suma + c.$2) +
        _hueco * (columnas.length - 1);
    unidad = math.min(90 * g.e, g.anchoUtil / unidades);
    var x = g.margen + (g.anchoUtil - unidad * unidades) / 2;
    izquierda = x;
    for (final (columna, ancho) in columnas) {
      _columnas[columna] = (inicio: x, ancho: ancho * unidad);
      x += (ancho + _hueco) * unidad;
    }
    derecha = x - _hueco * unidad;
  }

  static const _canastilla = .85;
  static const _vitrolero = .85;
  static const _lugarEspera = .85;
  static const _tazon = .9;
  static const _postre = .85;
  static const _hueco = .15;

  static const _anchoEscurridor = ReglasCocina.lugaresEscurridor * _lugarEspera;
  double get _anchoCharola =>
      nivel.bebidas.isEmpty ? 0 : ReglasCocina.lugaresCharola * _lugarEspera;

  final GeometriaPartida g;
  final Nivel nivel;

  /// Pixeles por unidad de diseño (todo crece cuando hay menos estaciones).
  late final double unidad;

  /// Dónde empieza y termina la cocina (lo de fuera es decoración).
  late final double izquierda;
  late final double derecha;

  final _columnas = <ColumnaCocina, ({double inicio, double ancho})>{};

  bool tiene(ColumnaCocina c) => _columnas.containsKey(c);

  /// La columna completa, de arriba abajo.
  Rect columna(ColumnaCocina c) {
    final col = _columnas[c]!;
    return Rect.fromLTWH(
      col.inicio,
      g.topTrasera,
      col.ancho,
      g.topDelantera + g.altoDelantera - g.topTrasera,
    );
  }

  /// Lo de atrás de una columna, centrado, de [ancho] unidades (o toda).
  Rect atras(ColumnaCocina c, [double? ancho]) {
    final col = _columnas[c]!;
    final w = ancho == null ? col.ancho : math.min(col.ancho, ancho * unidad);
    return Rect.fromLTWH(
      col.inicio + (col.ancho - w) / 2,
      g.topTrasera,
      w,
      g.altoTrasera,
    );
  }

  /// Lo de enfrente de una columna, desde [desde] unidades del borde
  /// izquierdo y de [ancho] unidades (o hasta el final).
  Rect enfrente(ColumnaCocina c, {double desde = 0, double? ancho}) {
    final col = _columnas[c]!;
    final x = col.inicio + desde * unidad;
    final w = ancho == null ? col.ancho - desde * unidad : ancho * unidad;
    return Rect.fromLTWH(x, g.topDelantera, w, g.altoDelantera);
  }

  double _unidades(ColumnaCocina c) => _columnas[c]!.ancho / unidad;

  // Piezas de cada columna ----------------------------------------------------

  Rect get freidora =>
      atras(ColumnaCocina.freidora, nivel.freidora.length * _canastilla);
  Rect get escurridor => enfrente(
    ColumnaCocina.freidora,
    desde: (_unidades(ColumnaCocina.freidora) - _anchoEscurridor) / 2,
    ancho: _anchoEscurridor,
  );
  Rect get plancha => atras(ColumnaCocina.plancha);
  Rect get carneCruda => enfrente(ColumnaCocina.plancha, desde: .6, ancho: 1.8);
  Rect get platos => atras(ColumnaCocina.platos, 3.3);
  Rect get tazones => enfrente(ColumnaCocina.platos);
  Rect get aguas =>
      atras(ColumnaCocina.aguas, nivel.bebidas.length * _vitrolero);
  Rect get charola => enfrente(ColumnaCocina.aguas, ancho: _anchoCharola);
  Rect get postres => enfrente(ColumnaCocina.aguas, desde: _anchoCharola);
  Rect get basura => enfrente(ColumnaCocina.basura);

  /// La parte [i] de [n] iguales a lo ancho de [r].
  static Rect parte(Rect r, int i, int n) {
    final w = r.width / n;
    return Rect.fromLTWH(r.left + w * i, r.top, w, r.height);
  }

  /// Los ingredientes de los tazones, en el orden en que se dibujan.
  List<Ingrediente> get ingredientesTazones => [
    ...nivel.verduras,
    ...nivel.salsas,
  ];

  /// Dónde se dibuja cada [Ubicacion] (para los vuelos, los avisos y la
  /// mano del tutorial).
  Offset centro(Ubicacion u) => switch (u) {
    EnFuente(:final ingrediente) => _fuente(ingrediente),
    EnPlancha(:final lugar) => _lugarPlancha(lugar),
    EnPlato(:final plato) => Offset(
      parte(platos, plato, ReglasCocina.platos).center.dx,
      platos.top + platos.height * .62,
    ),
    EnFreidora(:final lugar) => parte(
      freidora,
      lugar,
      nivel.freidora.length,
    ).center,
    EnBebida(:final lugar) => Offset(
      parte(aguas, lugar, nivel.bebidas.length).center.dx,
      aguas.top + aguas.height * .78,
    ),
    EnEscurridor(:final lugar) => parte(
      escurridor,
      lugar,
      ReglasCocina.lugaresEscurridor,
    ).center,
    EnCharola(:final lugar) => parte(
      charola,
      lugar,
      ReglasCocina.lugaresCharola,
    ).center,
    EnCliente(:final lugar) => Offset(
      g.xCliente(lugar, nivel.lugares),
      g.finCalle - g.altoCliente * .45,
    ),
    EnBasura() => basura.center,
    EnCocina() => Offset(g.ancho / 2, g.topTrasera + g.altoTrasera / 2),
  };

  Offset _fuente(Ingrediente i) {
    if (i == Ingrediente.carne) return carneCruda.center;
    final lista = ingredientesTazones;
    final t = lista.indexOf(i);
    if (t >= 0) return parte(tazones, t, lista.length).center;
    final p = nivel.postres.indexOf(i);
    if (p >= 0) return parte(postres, p, nivel.postres.length).center;
    return Offset(g.ancho / 2, g.topDelantera);
  }

  Offset _lugarPlancha(int lugar) {
    final r = plancha.deflate(10 * g.e);
    return Offset(
      r.left + r.width * (lugar % 2 + .5) / 2,
      r.top + r.height * (lugar ~/ 2 + .5) / 2,
    );
  }
}

/// Qué hace cada toque en la escena. Solo, cooperativo y versus arman la
/// suya con su propio controller; la escena no sabe de cuál viene.
class AccionesPartida {
  const AccionesPartida({required this.tocar, required this.powerUp});

  final void Function(AccionCocina accion) tocar;
  final void Function(PowerUp powerUp) powerUp;
}
