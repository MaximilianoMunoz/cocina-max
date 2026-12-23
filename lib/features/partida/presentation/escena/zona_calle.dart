import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:vector_graphics/vector_graphics_compat.dart'
    show RenderingStrategy;

import '../../../../app/tema/colores.dart';
import '../../../../shared/presentation/arte/figuras.dart';
import '../../../../shared/presentation/arte/svg_cliente.dart';
import '../../../../shared/presentation/arte/svg_fiesta.dart';
import '../../../../shared/presentation/arte/svg_iconos.dart';
import '../../domain/cliente_en_fila.dart';
import '../../domain/cocina.dart';
import '../textos_partida.dart';
import 'geometria.dart';

/// Lo que tarda la escena en vestirse de fiesta (y en volver).
const cambioAFiesta = Duration(milliseconds: 350);

/// La calle: el cielo y las casas suaves, la barra donde se apoyan los
/// clientes, el toldo y los clientes con su pedido. Llegan caminando desde
/// la orilla y se van caminando: contentos (mordiendo su comida, con
/// corazones) o enojados (pisando fuerte, con humo). En la Hora de fiesta se
/// hace de noche y todos bailan. Tocar a un cliente le entrega su
/// hamburguesa si ya está lista.
class ZonaCalle extends StatefulWidget {
  const ZonaCalle({
    super.key,
    required this.g,
    required this.clientes,
    required this.lugares,
    required this.eventos,
    required this.alTocarCliente,
    this.fiesta = false,
  });

  final GeometriaPartida g;
  final List<ClienteEnFila> clientes;
  final int lugares;
  final bool fiesta;

  /// Para saber si el que se fue se fue contento o enojado.
  final List<EventoPartida> eventos;
  final void Function(int clienteId) alTocarCliente;

  @override
  State<ZonaCalle> createState() => _ZonaCalleState();
}

class _ZonaCalleState extends State<ZonaCalle> {
  /// Los que ya no están en la fila pero todavía se ven yéndose.
  final _saliendo = <int, ({ClienteEnFila cliente, bool enojado})>{};

  @override
  void didUpdateWidget(ZonaCalle old) {
    super.didUpdateWidget(old);
    final siguen = {for (final c in widget.clientes) c.id};
    for (final c in old.clientes) {
      if (siguen.contains(c.id) || _saliendo.containsKey(c.id)) continue;
      final enojado = widget.eventos.any(
        (e) =>
            e.tipo == TipoEvento.seFue && e.donde == Ubicacion.cliente(c.lugar),
      );
      _saliendo[c.id] = (cliente: c, enojado: enojado);
    }
  }

  @override
  Widget build(BuildContext context) {
    final g = widget.g;
    final barra = Positioned(
      left: 0,
      right: 0,
      top: g.topBarra,
      height: g.altoBarra,
      child: const _BarraClientes(),
    );
    return SizedBox(
      width: g.ancho,
      height: g.topBarra + g.altoBarra,
      child: Stack(
        clipBehavior: Clip.hardEdge,
        children: [
          Positioned.fill(
            bottom: g.altoBarra,
            child: RepaintBoundary(
              child: FondoDePartida(fiesta: widget.fiesta, e: g.e),
            ),
          ),
          if (!widget.fiesta) barra,
          for (final MapEntry(key: id, value: s) in _saliendo.entries)
            ClienteSaliendo(
              key: ValueKey('sale$id'),
              g: g,
              cliente: s.cliente,
              lugares: widget.lugares,
              enojado: s.enojado,
              alTerminar: () => setState(() => _saliendo.remove(id)),
            ),
          for (final c in widget.clientes)
            ClienteEnBanqueta(
              key: ValueKey(c.id),
              g: g,
              cliente: c,
              lugares: widget.lugares,
              fiesta: widget.fiesta,
              alTocar: () => widget.alTocarCliente(c.id),
            ),
          // Bailando nadie apoya las manos: la barra los tapa de abajo.
          if (widget.fiesta) barra,
          Positioned(
            left: 0,
            right: 0,
            top: 0,
            height: 30,
            child: RepaintBoundary(child: CustomPaint(painter: _Toldo())),
          ),
          for (final izquierda in const [true, false])
            Positioned(
              left: izquierda ? 0 : null,
              right: izquierda ? null : 0,
              top: 0,
              height: g.topBarra,
              width: g.margen * .56,
              child: const _Poste(),
            ),
          // Las burbujas van todas encima de los clientes: así ningún
          // cliente tapa el pedido (ni las bebidas) del de al lado.
          for (final c in widget.clientes)
            BurbujaEnBanqueta(
              key: ValueKey('burbuja${c.id}'),
              g: g,
              cliente: c,
              lugares: widget.lugares,
              alTocar: () => widget.alTocarCliente(c.id),
            ),
        ],
      ),
    );
  }
}

/// El cielo y la calle: de tarde o, en la fiesta, de noche con papel picado,
/// foquitos y luces de colores.
class FondoDePartida extends StatelessWidget {
  const FondoDePartida({super.key, required this.fiesta, required this.e});

  final bool fiesta;
  final double e;

  @override
  Widget build(BuildContext context) => CambioAFiesta(
    fiesta: fiesta,
    normal: const _Calle(fiesta: false),
    deFiesta: Stack(
      fit: StackFit.expand,
      children: [
        const _Calle(fiesta: true),
        const CustomPaint(painter: _Reflectores()),
        Positioned(
          left: 20 * e,
          right: 20 * e,
          top: 28 * e,
          child: Quieto(svgPapelPicado),
        ),
        Positioned(
          left: 20 * e,
          right: 20 * e,
          top: 46 * e,
          child: Quieto(svgFoquitos),
        ),
      ],
    ),
  );
}

/// Pasa de lo de siempre a lo de la fiesta (y de regreso) sin brincos. Ya
/// que se ve una, la otra ni se pinta: las dos llenan la pantalla y juntas
/// hacían que la fiesta se trabara.
class CambioAFiesta extends StatelessWidget {
  const CambioAFiesta({
    super.key,
    required this.fiesta,
    required this.normal,
    required this.deFiesta,
  });

  final bool fiesta;
  final Widget normal;
  final Widget deFiesta;

  @override
  Widget build(BuildContext context) => TweenAnimationBuilder<double>(
    tween: Tween(end: fiesta ? 1 : 0),
    duration: cambioAFiesta,
    builder: (context, v, _) => Stack(
      fit: StackFit.expand,
      children: [
        Visibility.maintain(visible: v < 1, child: normal),
        Opacity(opacity: v, child: deFiesta),
      ],
    ),
  );
}

/// Un dibujo grande que no cambia en toda la partida: se pinta una vez como
/// imagen y cada cuadro solo la pone (en la fiesta bajó de 7 a 5 ms lo que
/// tarda en pintarse cada cuadro).
class Quieto extends StatelessWidget {
  const Quieto(this.svg, {super.key, this.fit = BoxFit.contain});

  final String svg;
  final BoxFit fit;

  @override
  Widget build(BuildContext context) => SvgPicture.string(
    svg,
    fit: fit,
    renderingStrategy: RenderingStrategy.raster,
  );
}

class _Calle extends StatelessWidget {
  const _Calle({required this.fiesta});

  final bool fiesta;

  @override
  Widget build(BuildContext context) => DecoratedBox(
    decoration: BoxDecoration(
      gradient: LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        stops: const [0, .55, 1],
        colors: fiesta
            ? const [Color(0xFF2A0F52), Color(0xFF8C1D7A), Color(0xFFFF7A4D)]
            : const [Color(0xFF5EC6DC), Color(0xFFB9E6DF), Color(0xFFFFE6B3)],
      ),
    ),
    child: Stack(
      children: [
        if (!fiesta)
          const Positioned.fill(
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: RadialGradient(
                  center: Alignment(.42, -.2),
                  radius: .9,
                  stops: [0, .3, 1],
                  colors: [
                    Color(0xF2FFF7D1),
                    Color(0x8CFFE9A0),
                    Color(0x00FFE9A0),
                  ],
                ),
              ),
            ),
          ),
        Positioned(
          left: 0,
          right: 0,
          bottom: 0,
          child: Quieto(svgCalle(fiesta: fiesta), fit: BoxFit.fill),
        ),
      ],
    ),
  );
}

/// Cuatro haces de luz que bajan del toldo.
class _Reflectores extends CustomPainter {
  const _Reflectores();

  @override
  void paint(Canvas canvas, Size size) {
    final luz = Paint()
      ..shader = const LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [Color(0x52FFFFFF), Color(0x00FFFFFF)],
      ).createShader(Offset.zero & size);
    for (final (x, a, b) in const [
      (.14, -.1, .02),
      (.36, -.05, .06),
      (.64, -.04, .07),
      (.86, 0.0, .1),
    ]) {
      canvas.drawPath(
        Path()
          ..moveTo(size.width * (x - .01), 0)
          ..lineTo(size.width * (x + a), size.height)
          ..lineTo(size.width * (x + b), size.height)
          ..lineTo(size.width * (x + .01), 0)
          ..close(),
        luz,
      );
    }
  }

  @override
  bool shouldRepaint(_Reflectores old) => false;
}

/// La barra de madera donde se apoyan los clientes.
class _BarraClientes extends StatelessWidget {
  const _BarraClientes();

  @override
  Widget build(BuildContext context) => const DecoratedBox(
    decoration: BoxDecoration(
      gradient: LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        stops: [0, .12, .14, .4, 1],
        colors: [
          Color(0xFFFFF1D6),
          Color(0xFFFFF1D6),
          Color(0xFFF3C98F),
          Color(0xFFD99A55),
          Color(0xFFA2602B),
        ],
      ),
    ),
  );
}

/// De qué lado de la calle llega (y se va) el cliente de [lugar]: los de
/// la izquierda por la izquierda.
double _haciaFuera(GeometriaPartida g, int lugar, int lugares) {
  final centro = g.xCliente(lugar, lugares);
  final ancho = anchoCliente * g.escalaCliente;
  return lugar < lugares / 2 ? -(centro + ancho) : g.ancho - centro + ancho;
}

/// Dónde va el dibujo de un cliente para que sus manos queden en la barra.
({double left, double top}) _lugarDeCliente(
  GeometriaPartida g,
  int lugar,
  int lugares,
) => (
  left: g.xCliente(lugar, lugares) - anchoCliente * g.escalaCliente / 2,
  top: g.topBarra - barraCliente * g.escalaCliente,
);

/// Estira (o aplasta) a un cliente desde la barra, [cuanto] pixeles más
/// alto: así brinca, camina y baila sin despegarse de ella.
class _Estirado extends StatelessWidget {
  const _Estirado({
    required this.g,
    required this.cuanto,
    required this.child,
    this.dx = 0,
    this.giro = 0,
  });

  final GeometriaPartida g;
  final double cuanto;
  final double dx;
  final double giro;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final f = cuanto / (barraCliente * g.escalaCliente);
    return Transform(
      alignment: const Alignment(0, 2 * barraCliente / altoCliente - 1),
      transform: Matrix4.identity()
        ..translateByDouble(dx, 0, 0, 1)
        ..rotateZ(giro)
        ..scaleByDouble(1 - f * .45, 1 + f, 1, 1),
      child: child,
    );
  }
}

/// Cliente en la fila: llega caminando a su lugar (la burbuja aparece al
/// llegar), brinca tantito cada vez que recibe algo y baila en la fiesta.
class ClienteEnBanqueta extends StatefulWidget {
  const ClienteEnBanqueta({
    super.key,
    required this.g,
    required this.cliente,
    required this.lugares,
    required this.alTocar,
    this.fiesta = false,
  });

  final GeometriaPartida g;
  final ClienteEnFila cliente;
  final int lugares;
  final VoidCallback alTocar;
  final bool fiesta;

  static const llegada = Duration(milliseconds: 750);

  @override
  State<ClienteEnBanqueta> createState() => _ClienteEnBanquetaState();
}

class _ClienteEnBanquetaState extends State<ClienteEnBanqueta>
    with TickerProviderStateMixin {
  late final _llega = AnimationController(
    vsync: this,
    duration: ClienteEnBanqueta.llegada,
  )..forward();

  /// El baile: cada quien a su tiempo, según su lugar.
  late final _baila = AnimationController(
    vsync: this,
    duration: Duration(milliseconds: 420 + 25 * (widget.cliente.lugar % 3)),
  );

  @override
  void initState() {
    super.initState();
    if (widget.fiesta) _baila.repeat(reverse: true);
  }

  @override
  void didUpdateWidget(ClienteEnBanqueta old) {
    super.didUpdateWidget(old);
    if (widget.fiesta && !_baila.isAnimating) {
      _baila.repeat(reverse: true);
    } else if (!widget.fiesta && _baila.isAnimating) {
      _baila.animateTo(0, duration: const Duration(milliseconds: 150));
    }
  }

  @override
  void dispose() {
    _llega.dispose();
    _baila.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final g = widget.g;
    final cliente = widget.cliente;
    final fuera = _haciaFuera(g, cliente.lugar, widget.lugares);
    final recibio =
        (cliente.hamburguesaServida ? 1 : 0) + cliente.extrasServidos.length;
    final donde = _lugarDeCliente(g, cliente.lugar, widget.lugares);
    final lado = cliente.lugar.isEven ? 1 : -1;
    return Positioned(
      left: donde.left,
      top: donde.top,
      child: AnimatedBuilder(
        animation: Listenable.merge([_llega, _baila]),
        builder: (context, child) {
          final t = _llega.value;
          final camino = Curves.easeOutCubic.transform(t);
          final paso = t < 1 ? math.sin(t * math.pi * 6).abs() : 0.0;
          final baile = Curves.easeInOut.transform(_baila.value);
          return _Estirado(
            g: g,
            dx: fuera * (1 - camino),
            cuanto: (paso * 6 + baile * 9) * g.e,
            giro: baile == 0 ? 0 : (baile - .5) * .1 * lado,
            child: child!,
          );
        },
        child: Semantics(
          button: true,
          label:
              '${cliente.tipo.nombre}, paciencia ${(cliente.fraccionPaciencia * 100).round()} %',
          child: GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: widget.alTocar,
            // Brinquito cada vez que le entregan algo.
            child: TweenAnimationBuilder<double>(
              key: ValueKey(recibio),
              tween: Tween(begin: recibio == 0 ? 1 : 0, end: 1),
              duration: const Duration(milliseconds: 380),
              builder: (context, t, child) => _Estirado(
                g: g,
                cuanto: math.sin(t * math.pi * 2) * 13 * g.e,
                child: child!,
              ),
              child: ClienteAsomado(
                tipo: cliente.tipo,
                expresion: widget.fiesta
                    ? ExpresionCliente.bailando
                    : ExpresionCliente.desde(cliente.animo),
                escala: g.escalaCliente,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// La burbuja del pedido de un cliente, a su derecha. Va en su propia capa
/// (arriba de todos los clientes) y aparece cuando él llega.
class BurbujaEnBanqueta extends StatefulWidget {
  const BurbujaEnBanqueta({
    super.key,
    required this.g,
    required this.cliente,
    required this.lugares,
    required this.alTocar,
  });

  final GeometriaPartida g;
  final ClienteEnFila cliente;
  final int lugares;
  final VoidCallback alTocar;

  @override
  State<BurbujaEnBanqueta> createState() => _BurbujaEnBanquetaState();
}

class _BurbujaEnBanquetaState extends State<BurbujaEnBanqueta>
    with SingleTickerProviderStateMixin {
  late final _llega = AnimationController(
    vsync: this,
    duration: ClienteEnBanqueta.llegada,
  )..forward();

  @override
  void dispose() {
    _llega.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final g = widget.g;
    final cliente = widget.cliente;
    final globo = CurvedAnimation(
      parent: _llega,
      curve: const Interval(.62, 1, curve: Curves.easeOutBack),
    );
    return Positioned(
      left: g.xBurbuja(cliente.lugar, widget.lugares),
      top: g.topBarra - g.altoBurbuja - 11 * g.e,
      child: ScaleTransition(
        scale: globo,
        alignment: Alignment.bottomLeft,
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: widget.alTocar,
          child: ExcludeSemantics(
            child: BurbujaPedido(
              pedido: cliente.pedido,
              paciencia: cliente.fraccionPaciencia,
              alto: g.altoBurbuja,
              hamburguesaServida: cliente.hamburguesaServida,
              extrasServidos: cliente.extrasServidos,
            ),
          ),
        ),
      ),
    );
  }
}

/// Cliente que ya se va: contento muerde su comida y suelta corazones;
/// enojado pisa fuerte y echa humo. Luego camina a la orilla y avisa con
/// [alTerminar].
class ClienteSaliendo extends StatefulWidget {
  const ClienteSaliendo({
    super.key,
    required this.g,
    required this.cliente,
    required this.lugares,
    required this.enojado,
    required this.alTerminar,
  });

  final GeometriaPartida g;
  final ClienteEnFila cliente;
  final int lugares;
  final bool enojado;
  final VoidCallback alTerminar;

  @override
  State<ClienteSaliendo> createState() => _ClienteSaliendoState();
}

class _ClienteSaliendoState extends State<ClienteSaliendo>
    with SingleTickerProviderStateMixin {
  late final _c = AnimationController(
    vsync: this,
    duration: Duration(milliseconds: widget.enojado ? 1100 : 1350),
  )..forward().whenComplete(widget.alTerminar);

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final g = widget.g;
    final cliente = widget.cliente;
    final ancho = anchoCliente * g.escalaCliente;
    final fuera = _haciaFuera(g, cliente.lugar, widget.lugares);
    final donde = _lugarDeCliente(g, cliente.lugar, widget.lugares);
    final figura = ClienteAsomado(
      tipo: cliente.tipo,
      expresion: widget.enojado
          ? ExpresionCliente.saliendo
          : ExpresionCliente.feliz,
      escala: g.escalaCliente,
    );
    // Contento se queda un ratito a dar la mordida antes de irse.
    final reaccionar = widget.enojado ? .3 : .45;
    return Positioned(
      left: donde.left,
      top: donde.top,
      child: IgnorePointer(
        child: AnimatedBuilder(
          animation: _c,
          child: figura,
          builder: (context, child) {
            final t = _c.value;
            final reaccion = (t / reaccionar).clamp(0.0, 1.0);
            final camina = Curves.easeInCubic.transform(
              ((t - reaccionar) / (1 - reaccionar)).clamp(0.0, 1.0),
            );
            final brinco = widget.enojado
                ? math.sin(reaccion * math.pi * 3).abs() * 5 * g.e
                : math.sin(reaccion * math.pi * 2).abs() * 11 * g.e;
            final dx = widget.enojado
                ? math.sin(reaccion * math.pi * 6) * 3 * g.e
                : 0.0;
            final paso = math.sin(camina * math.pi * 8).abs() * 5 * g.e;
            return _Estirado(
              g: g,
              dx: fuera * camina + dx,
              cuanto: brinco + paso,
              child: Stack(
                clipBehavior: Clip.none,
                children: [
                  child!,
                  if (!widget.enojado)
                    for (var k = 0; k < 3; k++)
                      Positioned(
                        left: ancho * (.24 + .2 * k),
                        top: (8 - 44 * t - k * 5) * g.e,
                        child: Opacity(
                          opacity: (1.2 - t * 1.4).clamp(0.0, 1.0),
                          child: IconoJuego(
                            Icono.vida,
                            tam: (15 + 5 * (k % 2)) * g.e,
                          ),
                        ),
                      ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}

/// Toldo a rayas con su orilla ondulada y la sombra que hace.
class _Toldo extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    const alto = 12.0;
    const onda = 10.0;
    final cuantas = (size.width / 37).round();
    final w = size.width / cuantas;
    canvas.drawRect(
      Rect.fromLTWH(0, alto, size.width, onda + 7),
      Paint()
        ..shader = const LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Color(0x402A0D08), Color(0x002A0D08)],
        ).createShader(Rect.fromLTWH(0, alto, size.width, onda + 7)),
    );
    for (var i = 0; i < cuantas; i++) {
      canvas.drawPath(
        Path()
          ..moveTo(w * i, 0)
          ..lineTo(w * (i + 1), 0)
          ..lineTo(w * (i + 1), alto)
          ..arcToPoint(
            Offset(w * i, alto),
            radius: Radius.elliptical(w / 2, onda),
          )
          ..close(),
        Paint()
          ..color = i.isEven
              ? CocinaColores.rojoJitomate
              : const Color(0xFFFFF6E2),
      );
    }
    final sombra = Rect.fromLTWH(0, 0, size.width, 16);
    canvas.drawRect(
      sombra,
      Paint()
        ..shader = const LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Color(0x802A0D08), Color(0x002A0D08)],
        ).createShader(sombra),
    );
  }

  @override
  bool shouldRepaint(_Toldo old) => false;
}

/// Poste del truck pintado de talavera (cubre la zona del notch).
class _Poste extends StatelessWidget {
  const _Poste();

  @override
  Widget build(BuildContext context) {
    return const DecoratedBox(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xFF0F8F86), Color(0xFF2CC7BA), Color(0xFF0F8F86)],
        ),
        border: Border.symmetric(
          vertical: BorderSide(color: Color(0xFF0A4F4A), width: 1.5),
        ),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [_Punto(), _Punto(), _Punto(), _Punto()],
      ),
    );
  }
}

class _Punto extends StatelessWidget {
  const _Punto();

  @override
  Widget build(BuildContext context) => Container(
    width: 7,
    height: 7,
    alignment: Alignment.center,
    decoration: const BoxDecoration(
      color: Color(0xFFFFF6E2),
      shape: BoxShape.circle,
    ),
    child: Container(
      width: 3,
      height: 3,
      decoration: const BoxDecoration(
        color: CocinaColores.rosaMexicano,
        shape: BoxShape.circle,
      ),
    ),
  );
}
