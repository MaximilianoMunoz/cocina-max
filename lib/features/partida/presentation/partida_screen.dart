import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/tema/colores.dart';
import '../application/partida_controller.dart';
import 'widgets/cocina_pendiente.dart';
import 'widgets/fila_clientes.dart';
import 'widgets/hud_partida.dart';
import 'widgets/resultado_partida_overlay.dart';

/// La partida. Es dueña del reloj: en cada frame le pasa al controller el
/// tiempo transcurrido; el estado del juego vive en `partidaControllerProvider`.
class PartidaScreen extends ConsumerStatefulWidget {
  const PartidaScreen({super.key});

  @override
  ConsumerState<PartidaScreen> createState() => _PartidaScreenState();
}

class _PartidaScreenState extends ConsumerState<PartidaScreen>
    with SingleTickerProviderStateMixin {
  late final Ticker _ticker = createTicker(_alTick);
  Duration _anterior = Duration.zero;

  @override
  void initState() {
    super.initState();
    _ticker.start();
  }

  void _alTick(Duration transcurrido) {
    final dt = transcurrido - _anterior;
    _anterior = transcurrido;
    if (dt > Duration.zero) {
      ref.read(partidaControllerProvider.notifier).avanzar(dt);
    }
  }

  @override
  void dispose() {
    _ticker.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // El reloj se detiene al terminar y vuelve a correr al reiniciar.
    ref.listen(partidaControllerProvider.select((e) => e.terminada), (
      _,
      terminada,
    ) {
      if (terminada) {
        _ticker.stop();
      } else if (!_ticker.isActive) {
        _anterior = Duration.zero;
        _ticker.start();
      }
    });

    return const Scaffold(
      backgroundColor: CocinaColores.moradoJamaica,
      body: Stack(
        children: [
          SafeArea(
            child: Column(
              children: [
                HudPartida(),
                Expanded(flex: 5, child: FilaClientes()),
                Expanded(flex: 4, child: CocinaPendiente()),
              ],
            ),
          ),
          ResultadoPartidaOverlay(),
        ],
      ),
    );
  }
}
