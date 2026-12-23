import 'dart:math' as math;
import 'dart:ui';

import '../../../../shared/presentation/arte/arte_comun.dart';
import '../../../../shared/presentation/arte/cocina/perspectiva.dart';
import '../../../../shared/presentation/arte/cocina/svg_aguas.dart';
import '../../../../shared/presentation/arte/cocina/svg_barra.dart';
import '../../../../shared/presentation/arte/cocina/svg_freidora.dart'
    as freidora_arte;
import '../../../../shared/presentation/arte/cocina/svg_freidora.dart'
    show tinaMesa;
import '../../../../shared/presentation/arte/cocina/svg_plancha.dart';
import '../../../../shared/presentation/arte/cocina/svg_trastes.dart';
import '../../../../shared/presentation/arte/svg_fiesta.dart';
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
  double get altoCocina => altoZona * e;
  double get finCalle => alto - altoCocina;

  /// Ancho de la mesa en las unidades del diseño.
  double get anchoMesa => ancho / e;

  /// La barra donde se apoyan los clientes: su orilla de arriba y su alto.
  double get topBarra => finCalle - 3 * e;
  double get altoBarra => 14 * e;

  /// Pixeles por unidad del dibujo de los clientes.
  double get escalaCliente => 1.02 * e;
  double get altoBurbuja => 74 * e;

  /// Centro (x) del cliente del [lugar], en una fila de [lugares]: va a la
  /// izquierda de su espacio y la burbuja a su derecha.
  double xCliente(int lugar, int lugares) {
    final espacio = anchoUtil / lugares;
    final sobra = math.max(0.0, espacio - 190 * e) / 2;
    return margen + espacio * lugar + sobra + 40 * e;
  }

  /// Dónde empieza la burbuja del pedido de ese cliente.
  double xBurbuja(int lugar, int lugares) => xCliente(lugar, lugares) + 44 * e;
}

/// Una columna de la cocina: lo de atrás y lo de enfrente van alineados.
enum ColumnaCocina {
  tutorial,
  freidora,
  plancha,
  trompo,
  platos,
  aguas,
  basura,
}

/// Un tramo de la mesa a lo ancho (en la orilla de enfrente).
typedef Tramo = ({double u0, double u1});

/// Cómo se reparte la mesa de un nivel: solo las estaciones que el nivel
/// usa, en columnas (freidora con su escurridor, plancha con lo crudo,
/// platos con los trastes, aguas con su charola, y el bote con la piñata
/// colgada arriba), tan grandes como quepan y centradas.
///
/// Todo se mide en las unidades del diseño (la mesa mide [ancho] ×
/// `altoZona`) y se dibuja con la misma perspectiva [mesa]; solo [centro]
/// da pixeles de la pantalla, para lo que vuela.
class DistribucionCocina {
  DistribucionCocina(this.g, this.nivel, {required bool tutorial})
    : mesa = Perspectiva(centro: g.anchoMesa / 2) {
    final columnas = <(ColumnaCocina, double)>[
      if (tutorial) (ColumnaCocina.tutorial, 2.1),
      if (nivel.freidora.isNotEmpty) (ColumnaCocina.freidora, 1.75),
      (ColumnaCocina.plancha, 3.0),
      if (nivel.menu == Menu.tacos) (ColumnaCocina.trompo, 1.4),
      (ColumnaCocina.platos, math.max(3.3, ingredientesTrastes.length * .95)),
      if (nivel.bebidas.isNotEmpty)
        (ColumnaCocina.aguas, math.max(nivel.bebidas.length * 1.1, 1.8)),
      (ColumnaCocina.basura, .95),
    ];
    final unidades =
        columnas.fold(0.0, (suma, c) => suma + c.$2) +
        _hueco * (columnas.length - 1);
    final util = ancho - 2 * _margen;
    unidad = math.min(84, util / unidades);
    var u = _margen + (util - unidad * unidades) / 2;
    for (final (columna, anchoColumna) in columnas) {
      _tramos[columna] = (u0: u, u1: u + anchoColumna * unidad);
      u += (anchoColumna + _hueco) * unidad;
    }
  }

  /// Orilla donde empiezan las estaciones (la cámara y las esquinas del
  /// teléfono quedan fuera).
  static const _margen = 48.0;
  static const _hueco = .13;

  final GeometriaPartida g;
  final Nivel nivel;

  /// La perspectiva de la mesa.
  final Perspectiva mesa;

  double get ancho => g.anchoMesa;

  /// Unidades de diseño por columna de ancho 1 (todo crece cuando hay menos
  /// estaciones).
  late final double unidad;

  final _tramos = <ColumnaCocina, Tramo>{};

  bool tiene(ColumnaCocina c) => _tramos.containsKey(c);

  Tramo tramo(ColumnaCocina c) => _tramos[c]!;

  /// Lo que va en la repisa, debajo de la columna [c], de [anchoMax] a lo
  /// más; se recorre hacia adentro si se saldría de la pantalla.
  Tramo repisa(ColumnaCocina c, double anchoMax) {
    final t = tramo(c);
    final w = math.min(t.u1 - t.u0, anchoMax);
    final orilla = mesa.centro - (mesa.centro - 26) / mesa.escala(-.42);
    final u0 = ((t.u0 + t.u1 - w) / 2)
        .clamp(orilla, ancho - orilla - w)
        .toDouble();
    return (u0: u0, u1: u0 + w);
  }

  Tramo get escurridor => repisa(ColumnaCocina.freidora, 118);
  Tramo get crudo => repisa(ColumnaCocina.plancha, 150);
  Tramo get charola => repisa(ColumnaCocina.aguas, 130);

  /// Los ingredientes de los trastes, en el orden en que se dibujan.
  List<Ingrediente> get ingredientesTrastes => [
    ...nivel.verduras,
    ...nivel.salsas,
  ];

  // Lugares (en la mesa) --------------------------------------------------

  List<Punto> get lugaresPlancha {
    final t = tramo(ColumnaCocina.plancha);
    return lugaresPlanchaMesa(mesa, t.u0, t.u1);
  }

  List<Punto> get lugaresPlatos {
    final t = tramo(ColumnaCocina.platos);
    return platosMesa(mesa, t.u0, t.u1);
  }

  ({Punto c, double ancho, double alto}) tina(int pieza) {
    final t = tramo(ColumnaCocina.freidora);
    return tinaMesa(pieza, mesa, t.u0, t.u1);
  }

  /// La canastilla (o lo que flota en el cazo) a la medida de la freidora.
  String svgCanastilla(int pieza, Ingrediente? cosa, double punto) {
    final t = tramo(ColumnaCocina.freidora);
    final u = (t.u0 + t.u1) / 2;
    final tina = this.tina(pieza);
    return freidora_arte.svgCanastillaMesa(
      cosa,
      punto,
      ancho: tina.ancho,
      alto: tina.alto,
      inclina: mesa.p(u, .9).x - mesa.p(u, .17).x,
      enCazo: pieza <= 1,
    );
  }

  int get _aguas => math.max(1, nivel.bebidas.length);

  Punto vaso(int lugar) {
    final t = tramo(ColumnaCocina.aguas);
    return vasoMesa(mesa, t.u0, t.u1, _aguas, lugar);
  }

  Punto llave(int lugar) {
    final t = tramo(ColumnaCocina.aguas);
    return llaveMesa(mesa, t.u0, t.u1, _aguas, lugar);
  }

  /// El lugar [i] de [n] en un tramo de la repisa.
  Punto lugarRepisa(Tramo t, int i, int n) =>
      repisaMesa(mesa, t.u0 + 5 + (t.u1 - t.u0 - 10) * (i + .5) / n);

  Punto traste(int i) {
    final t = tramo(ColumnaCocina.platos);
    final n = ingredientesTrastes.length;
    return repisaMesa(mesa, t.u0 + (t.u1 - t.u0) * (i + .5) / n);
  }

  /// Cuánto miden los trastes respecto a su dibujo.
  double get escalaTraste {
    final t = tramo(ColumnaCocina.platos);
    final paso = (t.u1 - t.u0) / math.max(1, ingredientesTrastes.length);
    return math.min(.9, paso / 78);
  }

  Punto get bote {
    final t = tramo(ColumnaCocina.basura);
    final p = repisaMesa(mesa, (t.u0 + t.u1) / 2);
    return (x: math.min(p.x, ancho - 52), y: p.y);
  }

  Punto get trompo {
    final t = tramo(ColumnaCocina.trompo);
    return mesa.p((t.u0 + t.u1) / 2 + 3, .1, altoTabla);
  }

  /// La piñata cuelga de la barra de los clientes, arriba del bote; es más
  /// ancha que su columna para que se vea y se toque bien.
  Rect get pinata {
    const alto = 124.0;
    const w = alto * anchoPinata / altoPinata;
    final t = tramo(ColumnaCocina.basura);
    // A la derecha del último vaso, sin salirse de la pantalla.
    final vasos = tiene(ColumnaCocina.aguas)
        ? mesa.p(tramo(ColumnaCocina.aguas).u1, .2).x + w / 2 - 8
        : 0.0;
    final cx = math.min(
      math.max(mesa.p((t.u0 + t.u1) / 2, .55).x, vasos),
      ancho - w / 2 - 2,
    );
    return Rect.fromLTWH(cx - w / 2, 8, w, alto);
  }

  /// La tarjeta del tutorial: a la izquierda, de arriba abajo.
  Rect get tutorial {
    final t = tramo(ColumnaCocina.tutorial);
    return Rect.fromLTRB(40, 18, mesa.p(t.u1, -.42).x - 2, altoZona - 10);
  }

  /// Los huecos de la mesa a los lados, para la decoración: dónde se apoya
  /// y qué tan alta puede ser.
  List<({Punto c, double alto})> get decoracion {
    final primero = _tramos.values.first;
    final ultimo = _tramos.values.last;
    final v = .62;
    final a = mesa.p(primero.u0, v).x - 6;
    final z = math.max(mesa.p(ultimo.u1, v).x + 6, pinata.right - 4);
    const pared = 32.0;
    return [
      (
        c: (x: (pared + a) / 2, y: mesa.y(.45)),
        // Con el tutorial ese hueco lo ocupa la tarjeta.
        alto: tiene(ColumnaCocina.tutorial)
            ? 0
            : math.min(78, (a - pared) * 1.32),
      ),
      (
        c: (x: (z + ancho - pared) / 2, y: mesa.y(.45)),
        alto: math.min(78, (ancho - pared - z) * 1.32),
      ),
    ];
  }

  // En pantalla -----------------------------------------------------------

  Offset enPantalla(Punto p) => Offset(p.x * g.e, g.finCalle + p.y * g.e);

  /// Dónde se dibuja cada [Ubicacion] en la pantalla (para los vuelos, los
  /// avisos y la mano del tutorial).
  Offset centro(Ubicacion u) => switch (u) {
    EnCliente(:final lugar) => Offset(
      g.xCliente(lugar, nivel.lugares),
      g.topBarra - 50 * g.e,
    ),
    _ => enPantalla(_punto(u)),
  };

  Punto _punto(Ubicacion u) => switch (u) {
    EnFuente(:final ingrediente) => _fuente(ingrediente),
    EnPlancha(:final lugar) => lugaresPlancha[lugar],
    EnPlato(:final plato) => lugaresPlatos[plato],
    EnFreidora() => tina(2).c,
    EnBebida(:final lugar) => vaso(lugar),
    EnEscurridor(:final lugar) => lugarRepisa(
      escurridor,
      lugar,
      ReglasCocina.lugaresEscurridor,
    ),
    EnCharola(:final lugar) => lugarRepisa(
      charola,
      lugar,
      ReglasCocina.lugaresCharola,
    ),
    EnBasura() => bote,
    EnPinata() => (
      x: pinata.center.dx,
      y: pinata.top + pinata.height * centroPinata / altoPinata,
    ),
    EnCliente() || EnCocina() => (x: ancho / 2, y: altoZona * .35),
  };

  Punto _fuente(Ingrediente i) {
    if (i == nivel.menu.enPlancha) {
      return repisaMesa(mesa, (crudo.u0 + crudo.u1) / 2);
    }
    if (i == Ingrediente.carnePastor && tiene(ColumnaCocina.trompo)) {
      return (x: trompo.x, y: trompo.y - 56);
    }
    final t = ingredientesTrastes.indexOf(i);
    if (t >= 0) return traste(t);
    return (x: ancho / 2, y: altoZona * .8);
  }

  /// Todo el equipo y las charolas, vacíos: lo que no se mueve se pinta de
  /// una sola vez.
  String svgEquipoPuesto(Modificadores piezas, {required int abiertos}) {
    final b = StringBuffer();
    void en(ColumnaCocina c, String Function(double u0, double u1) dibujo) {
      if (!tiene(c)) return;
      final t = tramo(c);
      b.write(dibujo(t.u0, t.u1));
    }

    en(
      ColumnaCocina.freidora,
      (a, z) =>
          freidora_arte.cuerpoFreidoraMesa(piezas.piezaFreidora, mesa, a, z),
    );
    en(
      ColumnaCocina.plancha,
      (a, z) => cuerpoPlanchaMesa(
        piezas.piezaPlancha,
        mesa,
        a,
        z,
        abiertos: abiertos,
      ),
    );
    en(ColumnaCocina.trompo, (a, z) => cuerpoBaseTrompo(mesa, a, z));
    en(ColumnaCocina.platos, (a, z) => cuerpoTablaMesa(mesa, a, z));
    en(
      ColumnaCocina.aguas,
      (a, z) => cuerpoAguasMesa(
        piezas.piezaAguas,
        [for (final b in nivel.bebidas) b.name],
        mesa,
        a,
        z,
      ),
    );
    if (tiene(ColumnaCocina.freidora)) {
      b.write(
        cuerpoCharolaMesa(
          mesa,
          escurridor.u0,
          escurridor.u1,
          madera: false,
          lugares: ReglasCocina.lugaresEscurridor,
        ),
      );
    }
    if (tiene(ColumnaCocina.aguas)) {
      b.write(
        cuerpoCharolaMesa(
          mesa,
          charola.u0,
          charola.u1,
          madera: true,
          lugares: ReglasCocina.lugaresCharola,
        ),
      );
    }
    // La sombra de la piñata en la mesa.
    b.write(sombraSuave(pinata.center.dx, mesa.y(.12), 40, 11, .8));
    return documento('0 0 ${n(ancho)} ${n(altoZona)}', b.toString());
  }
}

/// Qué hace cada toque en la escena. Solo, cooperativo y versus arman la
/// suya con su propio controller; la escena no sabe de cuál viene.
class AccionesPartida {
  const AccionesPartida({required this.tocar, required this.powerUp});

  final void Function(AccionCocina accion) tocar;
  final void Function(PowerUp powerUp) powerUp;
}
