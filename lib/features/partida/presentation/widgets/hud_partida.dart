import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../app/tema/colores.dart';
import '../../../../shared/presentation/widgets/texto_contorno.dart';
import '../../application/partida_controller.dart';
import '../textos_partida.dart';

/// Barra superior: reloj, monedas contra la meta, strikes y combo.
class HudPartida extends ConsumerWidget {
  const HudPartida({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final partida = partidaControllerProvider;
    final segundos = ref.watch(
      partida.select((e) => e.segundosRestantes.ceil()),
    );
    final monedas = ref.watch(partida.select((e) => e.monedas));
    final meta = ref.watch(partida.select((e) => e.nivel.metas.first));
    final strikes = ref.watch(partida.select((e) => e.strikes));
    final combo = ref.watch(partida.select((e) => e.combo));

    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 4),
      child: Row(
        children: [
          PildoraHud(
            color: segundos <= 15
                ? CocinaColores.rojoJitomate
                : CocinaColores.moradoJamaica,
            child: TextoContorno(formatoReloj(segundos), tamano: 20),
          ),
          const SizedBox(width: 8),
          PildoraHud(child: TextoContorno('\$$monedas / \$$meta', tamano: 20)),
          const SizedBox(width: 8),
          PildoraHud(child: StrikesHud(strikes: strikes)),
          const Spacer(),
          if (combo > 1)
            PildoraHud(
              color: CocinaColores.rosaMexicano,
              child: TextoContorno('Combo x$combo', tamano: 20),
            ),
        ],
      ),
    );
  }
}

class PildoraHud extends StatelessWidget {
  const PildoraHud({
    super.key,
    required this.child,
    this.color = CocinaColores.moradoJamaica,
  });

  final Widget child;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 40,
      padding: const EdgeInsets.symmetric(horizontal: 12),
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: CocinaColores.tintaMole, width: 2.5),
        boxShadow: const [
          BoxShadow(color: CocinaColores.tintaMole, offset: Offset(0, 2)),
        ],
      ),
      child: child,
    );
  }
}

/// Tres caritas: rojas las de clientes que ya se fueron enojados.
class StrikesHud extends StatelessWidget {
  const StrikesHud({super.key, required this.strikes});

  final int strikes;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: 'Clientes perdidos: $strikes de 3',
      child: Row(
        children: [
          for (var i = 0; i < 3; i++)
            Icon(
              Icons.sentiment_very_dissatisfied_rounded,
              size: 24,
              color: i < strikes
                  ? CocinaColores.rojoJitomate
                  : CocinaColores.cremaTortilla.withValues(alpha: .35),
            ),
        ],
      ),
    );
  }
}
