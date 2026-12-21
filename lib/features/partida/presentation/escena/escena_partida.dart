import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../app/tema/colores.dart';
import '../../../../app/tema/tema.dart';
import '../../../../shared/presentation/arte/arte_comida.dart';
import '../../../../shared/presentation/arte/figuras.dart';
import '../../../../shared/presentation/arte/precarga.dart';
import '../../../../shared/presentation/arte/svg_cocina.dart';
import '../../../../shared/presentation/arte/svg_fiesta.dart';
import '../../../../shared/presentation/widgets/texto_contorno.dart';
import '../../domain/cocina.dart';
import '../../domain/estado_partida.dart';
import '../../domain/ingrediente.dart';
import '../../domain/reglas_cocina.dart';
import '../tutorial.dart';
import 'estaciones.dart';
import 'eventos.dart';
import 'fiesta.dart';
import 'geometria.dart';
import 'mostrador.dart';
import 'pared.dart';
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
    this.monedasEn = const Offset(206, 25),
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
  static const _vueloPicos = .5;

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
    unawaited(precargarPartida(widget.estado.nivel, sigue: () => mounted));
  }

  @override
  void didUpdateWidget(EscenaPartida old) {
    super.didUpdateWidget(old);
    final eventos = widget.estado.eventos;
    for (final ev in eventos) {
      final vuela =
          ev.tipo == TipoEvento.movimiento ||
          ev.tipo == TipoEvento.cobro ||
          ev.tipo == TipoEvento.picos;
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

        // Los picos que van en el aire todavía no prenden la piñata.
        final picosVolando = [
          for (final ev in estado.eventos)
            if (_vuelos[ev.id] case final inicio?
                when ev.tipo == TipoEvento.picos)
              if (_ahora - inicio < _vueloPicos) ev.valor,
        ].fold(0, (suma, v) => suma + v).clamp(0, estado.picos);

        final decoracion = 64 * g.e;
        return Stack(
          clipBehavior: Clip.none,
          children: [
            Positioned(
              left: 0,
              right: 0,
              top: g.finCalle,
              bottom: 0,
              child: ParedYBarra(
                g: g,
                estilo: widget.estiloCocina,
                fiesta: estado.enFiesta,
              ),
            ),
            Positioned(
              left: 0,
              top: 0,
              child: ZonaCalle(
                g: g,
                fiesta: estado.enFiesta,
                clientes: estado.clientes,
                lugares: nivel.lugares,
                eventos: estado.eventos,
                alTocarCliente: (id) => tocar(AccionCocina.cliente(id)),
              ),
            ),
            // Adorno del techo: a lo largo de la orilla de la ventanilla.
            if (widget.adornos['techo'] case final techo?)
              for (var x = g.margen; x < g.ancho - g.margen; x += 110 * g.e)
                Positioned(
                  left: x,
                  top: g.finCalle + 12 * g.e,
                  child: IgnorePointer(
                    child: SvgPicture.string(
                      svgAdorno(techo),
                      width: 40 * g.e,
                      height: 40 * g.e,
                    ),
                  ),
                ),
            // Decoración en lo que sobra a los lados.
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
            Positioned.fromRect(
              rect: d.pinata,
              child: Pinata(
                picos: estado.picos - picosVolando,
                combo: estado.combo,
                fiesta: estado.enFiesta,
                e: g.e,
                alTocar: () => tocar(const AccionCocina.pinata()),
              ),
            ),
            Positioned.fill(
              child: LluviaDeFiesta(activa: estado.enFiesta, e: g.e),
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
            for (final ev in estado.eventos)
              if (_vuelos[ev.id] case final inicio?
                  when ev.tipo == TipoEvento.picos)
                for (var m = 0; m < ev.valor; m++)
                  if (((_ahora - inicio - m * .1) / _vueloPicos) case final t
                      when t > 0 && t < 1)
                    _Pico(
                      desde: d.centro(ev.donde),
                      hacia: d.centro(const Ubicacion.pinata()),
                      t: t,
                      tam: 30 * g.e,
                    ),
            for (final ev in estado.eventos)
              if (ev.tipo == TipoEvento.fiesta)
                PinataRota(
                  key: ValueKey('rota${ev.id}'),
                  edad: ev.edad,
                  centro: d.centro(ev.donde),
                  e: g.e,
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
                // Que la cámara del teléfono no tape la tarjeta.
                rect: switch (d.columna(ColumnaCocina.tutorial)) {
                  final r => Rect.fromLTRB(
                    math.max(r.left, MediaQuery.viewPaddingOf(context).left),
                    r.top,
                    r.right,
                    r.bottom,
                  ),
                },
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
    AccionPinata() => const Ubicacion.pinata(),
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

/// Un pico encendido que vuela del cliente a la piñata.
class _Pico extends StatelessWidget {
  const _Pico({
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
    final avance = Curves.easeInOutCubic.transform(t);
    final punto =
        Offset.lerp(desde, hacia, avance)! -
        Offset(0, math.sin(math.pi * avance) * tam * 1.6);
    return Positioned(
      left: punto.dx - tam,
      top: punto.dy - tam,
      width: tam * 2,
      height: tam * 2,
      child: IgnorePointer(
        child: Stack(
          alignment: Alignment.center,
          children: [
            SvgPicture.string(svgResplandor),
            Transform.rotate(
              angle: avance * math.pi * 2,
              child: Icon(
                Icons.star_rounded,
                size: tam,
                color: const Color(0xFFFFF6C2),
              ),
            ),
          ],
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
          child: SvgPicture.string(svgMoneda, width: tam, height: tam),
        ),
      ),
    );
  }
}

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
            BoxShadow(
              color: Color(0x801A0A05),
              blurRadius: 8,
              offset: Offset(0, 4),
            ),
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
