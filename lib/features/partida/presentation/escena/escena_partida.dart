import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../app/tema/colores.dart';
import '../../../../app/tema/tema.dart';
import '../../../../shared/presentation/arte/figuras.dart';
import '../../../../shared/presentation/arte/svg_cocina.dart';
import '../../../../shared/presentation/widgets/texto_contorno.dart';
import '../../domain/cocina.dart';
import '../../domain/estado_partida.dart';
import '../../domain/ingrediente.dart';
import '../../domain/reglas_cocina.dart';
import '../tutorial.dart';
import 'estaciones.dart';
import 'eventos.dart';
import 'geometria.dart';
import 'mostrador.dart';
import 'zona_calle.dart';

/// La escena completa: la calle con los clientes arriba y la cocina abajo,
/// con solo las estaciones que usa el nivel (`DistribucionCocina`). Lo que
/// pasa de un lugar a otro vuela (`TipoEvento.movimiento`) y no aparece en
/// su destino hasta que llega; las monedas de cada cobro vuelan al
/// contador. Se redibuja en cada frame a propósito: en una partida todo se
/// mueve a la vez, así que la pantalla le pasa el estado entero.
class EscenaPartida extends StatefulWidget {
  const EscenaPartida({
    super.key,
    required this.estado,
    required this.acciones,
    this.tutorial,
    this.monedasEn = const Offset(220, 25),
    this.estiloCocina = 'talavera',
    this.adornos = const {},
  });

  /// Estilo de la pared (talavera, cantina o neón) y adornos del jugador
  /// (`pared`, `barra`, `techo` → id). Solo decoran.
  final String estiloCocina;
  final Map<String, String> adornos;

  final EstadoPartida estado;
  final AccionesPartida acciones;

  /// Primer nivel: el consejo va en su propia columna a la izquierda y la
  /// mano señala qué tocar.
  final PasoTutorial? tutorial;

  /// Dónde está el contador de monedas del HUD (a donde vuelan).
  final Offset monedasEn;

  @override
  State<EscenaPartida> createState() => _EscenaPartidaState();
}

class _EscenaPartidaState extends State<EscenaPartida>
    with SingleTickerProviderStateMixin {
  static const _vuelo = .32;
  static const _vueloMonedas = .55;

  late final Ticker _ticker = createTicker(_alTick);
  Duration _ultimo = Duration.zero;

  /// Reloj propio (segundos) para los vuelos: corre aunque el estado llegue
  /// a saltos (el invitado del cooperativo lo recibe 10 veces por segundo).
  double _ahora = 0;

  /// Vuelo por id de evento → cuándo empezó.
  final _vuelos = <int, double>{};
  final _vistos = <int>{};

  @override
  void initState() {
    super.initState();
    // Lo que ya estaba al montar la escena no vuela.
    _vistos.addAll(widget.estado.eventos.map((e) => e.id));
  }

  @override
  void didUpdateWidget(EscenaPartida old) {
    super.didUpdateWidget(old);
    final eventos = widget.estado.eventos;
    for (final ev in eventos) {
      final vuela =
          ev.tipo == TipoEvento.movimiento || ev.tipo == TipoEvento.cobro;
      if (vuela && _vistos.add(ev.id)) _vuelos[ev.id] = _ahora;
    }
    final vigentes = {for (final ev in eventos) ev.id};
    _vistos.retainWhere(vigentes.contains);
    _vuelos.removeWhere((id, _) => !vigentes.contains(id));
    if (_vuelos.isNotEmpty && !_ticker.isActive) {
      _ultimo = Duration.zero;
      _ticker.start();
    }
  }

  void _alTick(Duration transcurrido) {
    _ahora += (transcurrido - _ultimo).inMicroseconds / 1e6;
    _ultimo = transcurrido;
    _vuelos.removeWhere((_, inicio) => _ahora - inicio > _vueloMonedas + .2);
    if (_vuelos.isEmpty) _ticker.stop();
    setState(() {});
  }

  @override
  void dispose() {
    _ticker.dispose();
    super.dispose();
  }

  /// Movimientos que todavía van en el aire, con su avance (0 a 1).
  List<(EventoPartida, double)> get _enElAire => [
    for (final ev in widget.estado.eventos)
      if (_vuelos[ev.id] case final inicio?)
        if (ev.tipo == TipoEvento.movimiento && (_ahora - inicio) / _vuelo < 1)
          (ev, ((_ahora - inicio) / _vuelo).clamp(0.0, 1.0)),
  ];

  @override
  Widget build(BuildContext context) {
    final estado = widget.estado;
    final tutorial = widget.tutorial;
    return LayoutBuilder(
      builder: (context, constraints) {
        final g = GeometriaPartida(constraints.biggest);
        final d = DistribucionCocina(
          g,
          estado.nivel,
          tutorial: tutorial != null,
        );
        final k = estado.cocina;
        final nivel = estado.nivel;
        final tocar = widget.acciones.tocar;
        final senalar = tutorial?.senalar;
        final objetivo = senalar == null ? null : d.centro(_ubicacion(senalar));

        // Lo que va volando no se dibuja todavía en su destino.
        final enElAire = _enElAire;
        final planchaLlegando = <int>{};
        final escurridorLlegando = <int>{};
        final charolaLlegando = <int>{};
        final capasLlegando = <int, int>{};
        for (final (ev, _) in enElAire) {
          switch (ev.hacia) {
            case EnPlancha(:final lugar):
              planchaLlegando.add(lugar);
            case EnEscurridor(:final lugar):
              escurridorLlegando.add(lugar);
            case EnCharola(:final lugar):
              charolaLlegando.add(lugar);
            case EnPlato(:final plato) when ev.cosa != null:
              capasLlegando[plato] = (capasLlegando[plato] ?? 0) + 1;
            default:
              break;
          }
        }

        final decoracion = 64 * g.e;
        return Stack(
          clipBehavior: Clip.none,
          children: [
            Positioned(
              left: 0,
              top: 0,
              child: ZonaCalle(
                g: g,
                clientes: estado.clientes,
                lugares: nivel.lugares,
                eventos: estado.eventos,
                alTocarCliente: (id) => tocar(AccionCocina.cliente(id)),
              ),
            ),
            Positioned(
              left: 0,
              right: 0,
              top: g.finCalle,
              bottom: 0,
              child: BarraCocina(g: g, estilo: widget.estiloCocina),
            ),
            // Adorno del techo: a lo largo de la orilla de la ventanilla.
            if (widget.adornos['techo'] case final techo?)
              for (var x = g.margen; x < g.ancho - g.margen; x += 110 * g.e)
                Positioned(
                  left: x,
                  top: g.finCalle + 4 * g.e,
                  child: IgnorePointer(
                    child: SvgPicture.string(
                      svgAdorno(techo),
                      width: 40 * g.e,
                      height: 40 * g.e,
                    ),
                  ),
                ),
            // Decoración en lo que sobra a los lados y detrás de la basura.
            if (d.izquierda - g.margen * .4 >= decoracion * .75)
              Positioned(
                left: (d.izquierda - decoracion * .7) / 2,
                top: g.topTrasera + g.altoTrasera - decoracion,
                child: _Adorno(id: widget.adornos['pared'], alto: decoracion),
              ),
            if (g.ancho - d.derecha - g.margen * .4 >= decoracion * .75)
              Positioned(
                left: d.derecha + (g.ancho - d.derecha - decoracion * .7) / 2,
                top: g.topTrasera + g.altoTrasera - decoracion,
                child: _Adorno(id: widget.adornos['barra'], alto: decoracion),
              ),
            Positioned(
              left:
                  d.atras(ColumnaCocina.basura).center.dx -
                  math.min(decoracion, d.atras(ColumnaCocina.basura).width) *
                      .35,
              top:
                  g.topTrasera +
                  g.altoTrasera -
                  math.min(decoracion, d.atras(ColumnaCocina.basura).width),
              child: Maceta(
                alto: math.min(decoracion, d.atras(ColumnaCocina.basura).width),
              ),
            ),
            // Fila de atrás.
            if (d.tiene(ColumnaCocina.freidora))
              Positioned.fromRect(
                rect: d.freidora,
                child: Freidora(
                  canastillas: k.freidora,
                  ingredientes: nivel.freidora,
                  e: g.e,
                  pieza: estado.modificadores.piezaFreidora,
                  alTocar: (i) => tocar(AccionCocina.freidora(i)),
                ),
              ),
            Positioned.fromRect(
              rect: d.plancha,
              child: Plancha(
                lugares: k.plancha,
                e: g.e,
                pieza: estado.modificadores.piezaPlancha,
                ocultar: planchaLlegando,
                alTocar: (i) => tocar(AccionCocina.plancha(i)),
              ),
            ),
            Positioned.fromRect(
              rect: d.platos,
              child: TablaDeArmado(
                menu: nivel.menu,
                platos: k.platos,
                listos: [
                  for (var i = 0; i < k.platos.length; i++)
                    ReglasCocina.clienteParaPlato(estado, i) != null,
                ],
                seleccionado: k.platoSeleccionado,
                ocultarCapas: capasLlegando,
                e: g.e,
                alTocar: (i) => tocar(AccionCocina.plato(i)),
              ),
            ),
            if (nivel.bebidas.isNotEmpty)
              Positioned.fromRect(
                rect: d.aguas,
                child: Bebidas(
                  vasos: k.bebidas,
                  bebidas: nivel.bebidas,
                  e: g.e,
                  pieza: estado.modificadores.piezaAguas,
                  alTocar: (i) => tocar(AccionCocina.bebida(i)),
                ),
              ),
            // Fila de enfrente.
            if (d.tiene(ColumnaCocina.freidora))
              Positioned.fromRect(
                rect: d.escurridor,
                child: Escurridor(
                  cosas: k.escurridor,
                  e: g.e,
                  ocultar: escurridorLlegando,
                  alTocar: (i) => tocar(AccionCocina.escurridor(i)),
                ),
              ),
            Positioned.fromRect(
              rect: d.carneCruda,
              child: CarneCruda(
                e: g.e,
                ingrediente: nivel.menu.enPlancha,
                alTocar: () =>
                    tocar(AccionCocina.ingrediente(nivel.menu.enPlancha)),
              ),
            ),
            if (d.tiene(ColumnaCocina.trompo))
              Positioned.fromRect(
                rect: d.trompo,
                child: Trompo(
                  dorado: ReglasCocina.trompoListo(k),
                  e: g.e,
                  alTocar: () => tocar(
                    const AccionCocina.ingrediente(Ingrediente.carnePastor),
                  ),
                ),
              ),
            Positioned.fromRect(
              rect: d.tazones,
              child: Tazones(
                ingredientes: d.ingredientesTazones,
                e: g.e,
                alTocar: (i) => tocar(AccionCocina.ingrediente(i)),
              ),
            ),
            if (nivel.bebidas.isNotEmpty)
              Positioned.fromRect(
                rect: d.charola,
                child: CharolaAguas(
                  cosas: k.charola,
                  e: g.e,
                  ocultar: charolaLlegando,
                  alTocar: (i) => tocar(AccionCocina.charola(i)),
                ),
              ),
            if (nivel.postres.isNotEmpty)
              Positioned.fromRect(
                rect: d.postres,
                child: Postres(
                  postres: nivel.postres,
                  e: g.e,
                  alTocar: (i) => tocar(AccionCocina.ingrediente(i)),
                ),
              ),
            Positioned.fromRect(
              rect: d.basura,
              child: Basura(
                hayPlato:
                    k.platoSeleccionado != null &&
                    !k.platos[k.platoSeleccionado!].vacio,
                e: g.e,
                alTocar: () => tocar(const AccionCocina.basura()),
              ),
            ),
            // Lo que vuela y los avisos, encima de todo.
            for (final (ev, t) in enElAire) _Volando(d: d, evento: ev, t: t),
            for (final ev in estado.eventos)
              if (ev.tipo == TipoEvento.cobro)
                if (_vuelos[ev.id] case final inicio?)
                  for (var m = 0; m < 3; m++)
                    if (((_ahora - inicio - m * .07) / _vueloMonedas)
                        case final t when t > 0 && t < 1)
                      _Moneda(
                        desde: d.centro(ev.donde),
                        hacia: widget.monedasEn,
                        t: t,
                        tam: 24 * g.e,
                      ),
            Positioned.fill(
              child: EventosFlotantes(d: d, eventos: estado.eventos),
            ),
            for (final ev in estado.eventos)
              if (ev.tipo == TipoEvento.estrella)
                EstrellaGanadaEnPartida(
                  key: ValueKey('estrella${ev.id}'),
                  numero: ev.valor,
                  edad: ev.edad,
                  centro: Offset(g.ancho / 2, g.finCalle * .55),
                  hacia: widget.monedasEn + Offset(60.0 + 50 * ev.valor, 0),
                  tam: 84 * g.e,
                ),
            if (tutorial != null)
              Positioned.fromRect(
                rect: d.columna(ColumnaCocina.tutorial),
                child: TarjetaTutorial(texto: tutorial.texto, e: g.e),
              ),
            if (objetivo != null)
              Positioned(
                left: objetivo.dx - 10 * g.e,
                top: objetivo.dy,
                child: ManoTutorial(tam: 46 * g.e),
              ),
          ],
        );
      },
    );
  }

  static Ubicacion _ubicacion(AccionCocina a) => switch (a) {
    AccionPlancha(:final lugar) => Ubicacion.plancha(lugar),
    AccionFreidora(:final lugar) => Ubicacion.freidora(lugar),
    AccionBebida(:final lugar) => Ubicacion.bebida(lugar),
    AccionIngrediente(:final ingrediente) => Ubicacion.fuente(ingrediente),
    AccionBasura() => const Ubicacion.basura(),
    AccionPlato(:final plato) => Ubicacion.plato(plato),
    AccionCliente() => const Ubicacion.cocina(),
    AccionEscurridor(:final lugar) => Ubicacion.escurridor(lugar),
    AccionCharola(:final lugar) => Ubicacion.charola(lugar),
  };
}

/// "¡Primera estrella!" a media partida: la estrella aparece grande con un
/// rebote y después vuela a la barra de meta del HUD.
class EstrellaGanadaEnPartida extends StatelessWidget {
  const EstrellaGanadaEnPartida({
    super.key,
    required this.numero,
    required this.edad,
    required this.centro,
    required this.hacia,
    required this.tam,
  });

  final int numero;

  /// Segundos desde que se ganó (el aviso dura 1.2 s).
  final double edad;
  final Offset centro;
  final Offset hacia;
  final double tam;

  static const _textos = {
    1: '¡Primera estrella!',
    2: '¡Segunda estrella!',
    3: '¡Tercera estrella!',
  };

  @override
  Widget build(BuildContext context) {
    final entra = Curves.elasticOut.transform((edad / .45).clamp(0.0, 1.0));
    final vuela = Curves.easeInCubic.transform(
      ((edad - .7) / .5).clamp(0.0, 1.0),
    );
    final punto = Offset.lerp(centro, hacia, vuela)!;
    final escala = entra * (1 - .7 * vuela);
    return Positioned(
      left: punto.dx - tam,
      top: punto.dy - tam / 2,
      width: tam * 2,
      child: IgnorePointer(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Transform.scale(
              scale: escala,
              child: SizedBox.square(
                dimension: tam,
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    Icon(
                      Icons.star_rounded,
                      size: tam * 1.1,
                      color: CocinaColores.tintaMole,
                    ),
                    Icon(
                      Icons.star_rounded,
                      size: tam * .88,
                      color: CocinaColores.amarilloMostaza,
                    ),
                  ],
                ),
              ),
            ),
            Opacity(
              opacity: (entra * (1 - vuela * 2)).clamp(0.0, 1.0),
              child: TextoContorno(
                _textos[numero] ?? '¡Estrella!',
                tamano: tam * .3,
                color: CocinaColores.amarilloMostaza,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Algo que va de un lugar a otro en arco, creciendo un poco a la mitad.
class _Volando extends StatelessWidget {
  const _Volando({required this.d, required this.evento, required this.t});

  final DistribucionCocina d;
  final EventoPartida evento;
  final double t;

  @override
  Widget build(BuildContext context) {
    final e = d.g.e;
    final hacia = evento.hacia;
    if (hacia == null) return const SizedBox.shrink();
    final a = d.centro(evento.donde);
    final b = d.centro(hacia);
    final avance = Curves.easeInOutCubic.transform(t);
    final arco = math.min(70 * e, (b - a).distance * .35);
    final punto =
        Offset.lerp(a, b, avance)! -
        Offset(0, math.sin(math.pi * avance) * arco);
    final aLaBasura = hacia is EnBasura;
    final escala = aLaBasura
        ? 1 - .6 * avance
        : 1 + .18 * math.sin(math.pi * avance);
    final tam = 46 * e;
    final cosa = evento.cosa;
    final Widget dibujo = evento.pila.isNotEmpty
        ? ComidaApilada(menu: d.nivel.menu, capas: evento.pila, ancho: tam)
        : cosa == null
        ? const SizedBox.shrink()
        : IngredienteIcono(ingrediente: cosa, punto: evento.punto, tam: tam);
    return Positioned(
      left: punto.dx - tam / 2,
      top: punto.dy - tam / 2,
      width: tam,
      height: tam,
      child: IgnorePointer(
        child: Transform.rotate(
          angle: aLaBasura ? avance * 2.5 : 0,
          child: Transform.scale(
            scale: escala,
            child: Center(child: dibujo),
          ),
        ),
      ),
    );
  }
}

/// Una moneda que vuela del cliente al contador.
class _Moneda extends StatelessWidget {
  const _Moneda({
    required this.desde,
    required this.hacia,
    required this.t,
    required this.tam,
  });

  final Offset desde;
  final Offset hacia;
  final double t;
  final double tam;

  @override
  Widget build(BuildContext context) {
    final avance = Curves.easeInCubic.transform(t);
    final punto =
        Offset.lerp(desde, hacia, avance)! -
        Offset(0, math.sin(math.pi * t) * 60);
    return Positioned(
      left: punto.dx - tam / 2,
      top: punto.dy - tam / 2,
      child: IgnorePointer(
        child: Transform.scale(
          scale: 1.2 - .4 * avance,
          child: Icon(
            Icons.monetization_on_rounded,
            size: tam,
            color: CocinaColores.amarilloMostaza,
            shadows: const [
              Shadow(color: CocinaColores.tintaMole, blurRadius: 3),
            ],
          ),
        ),
      ),
    );
  }
}

/// La barra de la cocina: azulejo de talavera atrás, el filo turquesa de
/// la ventanilla arriba y la orilla de madera enfrente.
/// Lo que adorna los lados de la cocina: el adorno del jugador o, si no
/// puso, una maceta.
class _Adorno extends StatelessWidget {
  const _Adorno({required this.id, required this.alto});

  final String? id;
  final double alto;

  @override
  Widget build(BuildContext context) {
    final adorno = id;
    if (adorno == null) return Maceta(alto: alto);
    return IgnorePointer(
      child: SvgPicture.string(
        svgAdorno(adorno),
        width: alto * .9,
        height: alto * .9,
      ),
    );
  }
}

class BarraCocina extends StatelessWidget {
  const BarraCocina({super.key, required this.g, this.estilo = 'talavera'});

  final GeometriaPartida g;

  /// Talavera, cantina (ladrillo) o neón de noche.
  final String estilo;

  @override
  Widget build(BuildContext context) =>
      CustomPaint(painter: _Barra(g, estilo), size: Size.infinite);
}

class _Barra extends CustomPainter {
  _Barra(this.g, this.estilo);

  final GeometriaPartida g;
  final String estilo;

  @override
  void paint(Canvas canvas, Size size) {
    final e = g.e;
    final tinta = Paint()
      ..color = CocinaColores.tintaMole
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3;

    final pared = Rect.fromLTWH(0, 0, size.width, size.height);
    switch (estilo) {
      case 'cantina':
        // Ladrillo.
        canvas.drawRect(pared, Paint()..color = const Color(0xFFC0533A));
        final junta = Paint()
          ..color = const Color(0xFF8E3424)
          ..strokeWidth = 2;
        final alto = 18 * e, ancho = 36 * e;
        var fila = 0;
        for (var y = 0.0; y < size.height; y += alto, fila++) {
          canvas.drawLine(Offset(0, y), Offset(size.width, y), junta);
          for (
            var x = fila.isEven ? 0.0 : ancho / 2;
            x < size.width;
            x += ancho
          ) {
            canvas.drawLine(Offset(x, y), Offset(x, y + alto), junta);
          }
        }
      case 'neon':
        // Pared oscura con tubos de neón.
        canvas.drawRect(pared, Paint()..color = const Color(0xFF2B1838));
        final tenue = Paint()
          ..color = const Color(0x33FF5FB0)
          ..strokeWidth = 1;
        for (var x = 0.0; x < size.width; x += 28 * e) {
          canvas.drawLine(Offset(x, 0), Offset(x, size.height), tenue);
        }
        final y = 40 * e;
        canvas.drawLine(
          Offset(size.width * .1, y),
          Offset(size.width * .9, y),
          Paint()
            ..color = const Color(0x553FE0D0)
            ..strokeWidth = 9 * e
            ..strokeCap = StrokeCap.round,
        );
        canvas.drawLine(
          Offset(size.width * .1, y),
          Offset(size.width * .9, y),
          Paint()
            ..color = const Color(0xFF9AF5EC)
            ..strokeWidth = 3 * e
            ..strokeCap = StrokeCap.round,
        );
      default:
        // Azulejo de talavera.
        canvas.drawRect(pared, Paint()..color = const Color(0xFFFBF1DC));
        final lado = 30 * e;
        final linea = Paint()
          ..color = const Color(0xFFE6D6B6)
          ..strokeWidth = 1.5;
        final azul = Paint()..color = CocinaColores.turquesaTalavera;
        final morado = Paint()..color = CocinaColores.moradoJamaica;
        for (var x = 0.0; x < size.width + lado; x += lado) {
          canvas.drawLine(Offset(x, 0), Offset(x, size.height), linea);
          for (var y = 0.0; y < size.height; y += lado) {
            canvas.drawLine(Offset(0, y), Offset(size.width, y), linea);
            final c = Offset(x + lado / 2, y + lado / 2);
            for (final d in [
              Offset(0, -lado * .22),
              Offset(lado * .22, 0),
              Offset(0, lado * .22),
              Offset(-lado * .22, 0),
            ]) {
              canvas.drawCircle(c + d, lado * .11, azul);
            }
            canvas.drawCircle(c, lado * .08, morado);
          }
        }
    }

    // Filo turquesa de la ventanilla.
    final filo = Rect.fromLTWH(-4, 0, size.width + 8, 9 * e);
    canvas.drawRect(filo, Paint()..color = CocinaColores.turquesaTalavera);
    canvas.drawRect(filo, tinta);

    // Orilla de madera.
    final topMadera = g.topDelantera - g.finCalle - 8 * e;
    final madera = Rect.fromLTWH(
      -4,
      topMadera,
      size.width + 8,
      size.height - topMadera + 4,
    );
    canvas.drawRect(
      madera,
      Paint()
        ..shader = const LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Color(0xFFC97A3D), CocinaColores.maderaCajeta],
        ).createShader(madera),
    );
    final veta = Paint()
      ..color = const Color(0xFF9A5323)
      ..strokeWidth = 1.5;
    for (var y = topMadera + 22 * e; y < size.height; y += 22 * e) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), veta);
    }
    canvas.drawRect(madera, tinta);
    canvas.drawLine(
      Offset(0, topMadera + 4),
      Offset(size.width, topMadera + 4),
      Paint()
        ..color = const Color(0xFFE6A06A)
        ..strokeWidth = 2,
    );
  }

  @override
  bool shouldRepaint(_Barra old) =>
      old.g.ancho != g.ancho || old.g.alto != g.alto || old.estilo != estilo;
}

/// El consejo del tutorial.
class TarjetaTutorial extends StatelessWidget {
  const TarjetaTutorial({super.key, required this.texto, required this.e});

  final String texto;
  final double e;

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      child: Container(
        padding: EdgeInsets.all(8 * e),
        decoration: BoxDecoration(
          color: CocinaColores.cremaTortilla,
          borderRadius: BorderRadius.circular(14 * e),
          border: Border.all(color: CocinaColores.maderaCajeta, width: 4),
          boxShadow: const [
            BoxShadow(color: CocinaColores.tintaMole, spreadRadius: 2.5),
          ],
        ),
        child: Column(
          children: [
            Icon(
              Icons.lightbulb_rounded,
              color: CocinaColores.amarilloMostaza,
              size: 26 * e,
              shadows: const [
                Shadow(color: CocinaColores.tintaMole, blurRadius: 2),
              ],
            ),
            SizedBox(height: 4 * e),
            Expanded(
              child: AnimatedSwitcher(
                duration: const Duration(milliseconds: 200),
                child: Text(
                  texto,
                  key: ValueKey(texto),
                  textAlign: TextAlign.center,
                  style: CocinaTexto.ui(tamano: 14 * e, peso: FontWeight.w700),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Manita del tutorial que da toquecitos sobre lo que hay que tocar.
class ManoTutorial extends StatefulWidget {
  const ManoTutorial({super.key, this.tam = 46});

  final double tam;

  @override
  State<ManoTutorial> createState() => _ManoTutorialState();
}

class _ManoTutorialState extends State<ManoTutorial>
    with SingleTickerProviderStateMixin {
  late final _c = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 650),
  )..repeat(reverse: true);

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final t = widget.tam;
    final mano = Stack(
      children: [
        for (final d in const [
          Offset(-2, 0),
          Offset(2, 0),
          Offset(0, -2),
          Offset(0, 2),
          Offset(0, 4),
        ])
          Transform.translate(
            offset: d,
            child: Icon(
              Icons.touch_app_rounded,
              size: t,
              color: CocinaColores.tintaMole,
            ),
          ),
        Icon(Icons.touch_app_rounded, size: t, color: Colors.white),
      ],
    );
    return IgnorePointer(
      child: AnimatedBuilder(
        animation: _c,
        builder: (context, child) => Transform.translate(
          offset: Offset(0, _c.value * t * .22),
          child: child,
        ),
        child: mano,
      ),
    );
  }
}
