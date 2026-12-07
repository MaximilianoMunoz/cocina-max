import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../app/tema/colores.dart';
import '../../../../app/tema/tema.dart';
import '../../application/partida_controller.dart';
import '../../domain/cliente_en_fila.dart';
import '../textos_partida.dart';

/// Los lugares frente a la ventanilla, con su pedido y su paciencia.
class FilaClientes extends ConsumerWidget {
  const FilaClientes({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final clientes = ref.watch(
      partidaControllerProvider.select((e) => e.clientes),
    );
    final lugares = ref.watch(
      partidaControllerProvider.select((e) => e.nivel.lugares),
    );
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          for (var i = 0; i < lugares; i++)
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 6),
                child: i < clientes.length
                    ? TarjetaCliente(cliente: clientes[i])
                    : const LugarVacio(),
              ),
            ),
        ],
      ),
    );
  }
}

/// Provisional hasta tener el arte: tipo, ánimo, pedido y barra de paciencia.
class TarjetaCliente extends StatelessWidget {
  const TarjetaCliente({super.key, required this.cliente});

  final ClienteEnFila cliente;

  @override
  Widget build(BuildContext context) {
    final pedido = cliente.pedido;
    return Container(
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: CocinaColores.cremaTortilla,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: CocinaColores.tintaMole, width: 2.5),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  cliente.tipo.nombre,
                  style: CocinaTexto.ui(tamano: 13, peso: FontWeight.w700),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                Text(
                  cliente.animo.nombre,
                  style: CocinaTexto.ui(
                    tamano: 11,
                    color: CocinaColores.maderaCajeta,
                  ),
                ),
                const SizedBox(height: 4),
                Expanded(
                  child: Text(
                    [
                      ...pedido.capas.map((i) => i.nombre),
                      if (pedido.extras.isNotEmpty) '+',
                      ...pedido.extras.map((i) => i.nombre),
                    ].join('\n'),
                    style: CocinaTexto.ui(tamano: 10, peso: FontWeight.w500),
                    overflow: TextOverflow.fade,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 6),
          BarraPaciencia(fraccion: cliente.fraccionPaciencia),
        ],
      ),
    );
  }
}

class BarraPaciencia extends StatelessWidget {
  const BarraPaciencia({super.key, required this.fraccion});

  final double fraccion;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: 'Paciencia ${(fraccion * 100).round()} %',
      child: Container(
        width: 12,
        decoration: BoxDecoration(
          color: const Color(0xFF5C3A2A),
          borderRadius: BorderRadius.circular(6),
          border: Border.all(color: CocinaColores.tintaMole, width: 2),
        ),
        alignment: Alignment.bottomCenter,
        child: FractionallySizedBox(
          heightFactor: fraccion,
          widthFactor: 1,
          child: ColoredBox(color: CocinaColores.paciencia(fraccion)),
        ),
      ),
    );
  }
}

class LugarVacio extends StatelessWidget {
  const LugarVacio({super.key});

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: CocinaColores.cremaTortilla.withValues(alpha: .25),
          width: 2,
        ),
      ),
    );
  }
}
