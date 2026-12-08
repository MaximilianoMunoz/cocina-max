import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../../../app/tema/colores.dart';
import '../../../../shared/presentation/arte/figuras.dart';
import '../../../../shared/presentation/arte/fondo_calle.dart';
import '../../../../shared/presentation/arte/svg_cliente.dart';
import '../../domain/cliente_en_fila.dart';
import '../../domain/cocina.dart';
import '../textos_partida.dart';
import 'geometria.dart';

/// La banqueta: fondo de calle, toldo del truck y los clientes con su
/// pedido. Los clientes llegan caminando desde la orilla y se van caminando:
/// contentos (con un brinco y corazones) o enojados (pisando fuerte, con
/// humo). Tocar a un cliente le entrega su hamburguesa si ya está lista.
class ZonaCalle extends StatefulWidget {
  const ZonaCalle({
    super.key,
    required this.g,
    required this.clientes,
    required this.lugares,
    required this.eventos,
    required this.alTocarCliente,
  });

  final GeometriaPartida g;
  final List<ClienteEnFila> clientes;
  final int lugares;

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
    return SizedBox(
      width: g.ancho,
      height: g.finCalle,
      child: Stack(
        clipBehavior: Clip.hardEdge,
        children: [
          const Positioned.fill(
            child: FondoCalle(desenfocado: true, focos: false),
          ),
          Positioned(
            left: 0,
            right: 0,
            top: 24 * g.e,
            child: PapelPicado(alto: 20 * g.e, banderas: 18),
          ),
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
              alTocar: () => widget.alTocarCliente(c.id),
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
          const Toldo(),
          Positioned(
            left: 0,
            top: 0,
            bottom: 0,
            width: g.margen * .85,
            child: const PosteTruck(),
          ),
          Positioned(
            right: 0,
            top: 0,
            bottom: 0,
            width: g.margen * .85,
            child: const PosteTruck(),
          ),
        ],
      ),
    );
  }
}

/// De qué lado de la calle llega (y se va) el cliente de [lugar]: los de
/// la izquierda por la izquierda.
double _haciaFuera(GeometriaPartida g, int lugar, int lugares) {
  final centro = g.xCliente(lugar, lugares);
  return lugar < lugares / 2
      ? -(centro + g.altoCliente)
      : g.ancho - centro + g.altoCliente;
}

/// Cliente en la fila: llega caminando a su lugar (la burbuja aparece al
/// llegar) y brinca tantito cada vez que recibe algo.
class ClienteEnBanqueta extends StatefulWidget {
  const ClienteEnBanqueta({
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

  static const llegada = Duration(milliseconds: 750);

  @override
  State<ClienteEnBanqueta> createState() => _ClienteEnBanquetaState();
}

class _ClienteEnBanquetaState extends State<ClienteEnBanqueta>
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
    final alto = g.altoCliente;
    final centro = g.xCliente(cliente.lugar, widget.lugares);
    final anchoCliente = alto * .75;
    final fuera = _haciaFuera(g, cliente.lugar, widget.lugares);
    final recibio =
        (cliente.hamburguesaServida ? 1 : 0) + cliente.extrasServidos.length;
    return Positioned(
      left: centro - anchoCliente * .92,
      bottom: -alto * .14,
      child: AnimatedBuilder(
        animation: _llega,
        builder: (context, child) {
          final t = _llega.value;
          final camino = Curves.easeOutCubic.transform(t);
          final paso = t < 1 ? math.sin(t * math.pi * 6).abs() : 0.0;
          return Transform.translate(
            offset: Offset(fuera * (1 - camino), -paso * 6 * g.e),
            child: child,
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
              builder: (context, t, child) => Transform.translate(
                offset: Offset(0, -math.sin(t * math.pi) * 12 * g.e),
                child: child,
              ),
              child: ClienteFigura(
                tipo: cliente.tipo,
                expresion: ExpresionCliente.desde(cliente.animo),
                alto: alto,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// La burbuja del pedido de un cliente, encima del hombro. Va en su propia
/// capa (arriba de todos los clientes) y aparece cuando él llega.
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
    final alto = g.altoCliente;
    final anchoCliente = alto * .75;
    final fuera = _haciaFuera(g, cliente.lugar, widget.lugares);
    return Positioned(
      // Donde termina el cliente, metida tantito sobre su hombro.
      left: g.xCliente(cliente.lugar, widget.lugares) - anchoCliente * .07,
      bottom: alto * .08,
      child: AnimatedBuilder(
        animation: _llega,
        builder: (context, child) {
          final camino = Curves.easeOutCubic.transform(_llega.value);
          return Transform.translate(
            offset: Offset(fuera * (1 - camino), 0),
            child: child,
          );
        },
        child: FadeTransition(
          opacity: CurvedAnimation(
            parent: _llega,
            curve: const Interval(.7, 1),
          ),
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
      ),
    );
  }
}

/// Cliente que ya se va: contento brinca y suelta corazones; enojado pisa
/// fuerte y echa humo. Luego camina a la orilla y avisa con [alTerminar].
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
    duration: const Duration(milliseconds: 1100),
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
    final alto = g.altoCliente;
    final centro = g.xCliente(cliente.lugar, widget.lugares);
    final anchoCliente = alto * .75;
    final fuera = _haciaFuera(g, cliente.lugar, widget.lugares);
    return Positioned(
      left: centro - anchoCliente * .92,
      bottom: -alto * .14,
      child: IgnorePointer(
        child: AnimatedBuilder(
          animation: _c,
          builder: (context, _) {
            final t = _c.value;
            final reaccion = (t / .3).clamp(0.0, 1.0);
            final camina = Curves.easeInCubic.transform(
              ((t - .3) / .7).clamp(0.0, 1.0),
            );
            final dy = widget.enojado
                ? -math.sin(reaccion * math.pi * 3).abs() * 5 * g.e
                : -math.sin(reaccion * math.pi) * 18 * g.e;
            final dx = widget.enojado
                ? math.sin(reaccion * math.pi * 6) * 3 * g.e
                : 0.0;
            final paso = math.sin(camina * math.pi * 8).abs() * 5 * g.e;
            return Transform.translate(
              offset: Offset(fuera * camina + dx, dy - paso),
              child: SizedBox(
                width: anchoCliente,
                height: alto,
                child: Stack(
                  clipBehavior: Clip.none,
                  children: [
                    ClienteFigura(
                      tipo: cliente.tipo,
                      expresion: widget.enojado
                          ? ExpresionCliente.furioso
                          : ExpresionCliente.feliz,
                      alto: alto,
                    ),
                    if (widget.enojado)
                      Positioned(
                        left: anchoCliente * .2,
                        top: -alto * .12,
                        child: Opacity(
                          opacity: (1 - t).clamp(0.0, 1.0),
                          child: Humo(tam: anchoCliente * .6),
                        ),
                      )
                    else
                      for (var k = 0; k < 3; k++)
                        Positioned(
                          left: anchoCliente * (.15 + .3 * k),
                          top: -alto * (.05 + .35 * t) - k * 6 * g.e,
                          child: Opacity(
                            opacity: (1 - t * 1.3).clamp(0.0, 1.0),
                            child: Icon(
                              Icons.favorite_rounded,
                              size: (14 + 4 * (k % 2)) * g.e,
                              color: CocinaColores.rosaMexicano,
                              shadows: const [
                                Shadow(
                                  color: CocinaColores.tintaMole,
                                  blurRadius: 2,
                                ),
                              ],
                            ),
                          ),
                        ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

/// Toldo a rayas con picos, arriba de la ventanilla.
class Toldo extends StatelessWidget {
  const Toldo({super.key});

  @override
  Widget build(BuildContext context) {
    return Positioned(
      left: 0,
      right: 0,
      top: 0,
      height: 22,
      child: DecoratedBox(
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            colors: [CocinaColores.rojoJitomate, CocinaColores.cremaTortilla],
            stops: [.5, .5],
            tileMode: TileMode.repeated,
            end: Alignment(-.95, 0),
          ),
          border: const Border(
            bottom: BorderSide(color: CocinaColores.tintaMole, width: 3),
          ),
          boxShadow: [
            BoxShadow(
              color: CocinaColores.tintaMole.withValues(alpha: .25),
              offset: const Offset(0, 4),
            ),
          ],
        ),
      ),
    );
  }
}

/// Poste del truck pintado de talavera (cubre la zona del notch).
class PosteTruck extends StatelessWidget {
  const PosteTruck({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: CocinaColores.turquesaTalavera,
        border: Border.symmetric(
          vertical: BorderSide(color: CocinaColores.tintaMole, width: 2.5),
        ),
      ),
      child: const Column(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [_Punto(), _Punto(), _Punto(), _Punto(), _Punto()],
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
    decoration: const BoxDecoration(
      color: CocinaColores.cremaTortilla,
      shape: BoxShape.circle,
    ),
  );
}
