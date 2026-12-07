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
/// pedido. Tocar a un cliente le entrega su hamburguesa si ya está lista.
class ZonaCalle extends StatelessWidget {
  const ZonaCalle({
    super.key,
    required this.g,
    required this.clientes,
    required this.lugares,
    required this.alTocarCliente,
  });

  final GeometriaPartida g;
  final List<ClienteEnFila> clientes;
  final int lugares;
  final void Function(int clienteId) alTocarCliente;

  @override
  Widget build(BuildContext context) {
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
          for (final c in clientes)
            ClienteEnBanqueta(
              key: ValueKey(c.id),
              g: g,
              cliente: c,
              lugares: lugares,
              alTocar: () => alTocarCliente(c.id),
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

class ClienteEnBanqueta extends StatelessWidget {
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

  @override
  Widget build(BuildContext context) {
    final alto = g.altoCliente;
    final centro = g.x(DisposicionCocina.cliente(cliente.lugar, lugares));
    final anchoCliente = alto * .75;
    return Positioned(
      left: centro - anchoCliente * .92,
      bottom: -alto * .14,
      child: Semantics(
        button: true,
        label:
            '${cliente.tipo.nombre}, paciencia ${(cliente.fraccionPaciencia * 100).round()} %',
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: alTocar,
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              ClienteFigura(
                tipo: cliente.tipo,
                expresion: ExpresionCliente.desde(cliente.animo),
                alto: alto,
              ),
              Padding(
                padding: EdgeInsets.only(bottom: alto * .4),
                child: BurbujaPedido(
                  pedido: cliente.pedido,
                  paciencia: cliente.fraccionPaciencia,
                  alto: g.altoBurbuja,
                  hamburguesaServida: cliente.hamburguesaServida,
                  extrasServidos: cliente.extrasServidos,
                ),
              ),
            ],
          ),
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
