import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/rutas/rutas.dart';
import '../../../app/tema/colores.dart';
import '../../jugador/application/perfil_providers.dart';
import '../application/partida_controller.dart';
import '../domain/estado_partida.dart';
import 'escena/escena_partida.dart';
import 'escena/geometria.dart';
import 'widgets/capas_partida.dart';
import 'widgets/hud_partida.dart';
import 'widgets/resultado_partida_overlay.dart';

/// La partida en modo solo. Es dueña del reloj: en cada frame le pasa al
/// controller el tiempo transcurrido; el estado del juego vive en
/// `partidaControllerProvider`.
class PartidaScreen extends ConsumerStatefulWidget {
  const PartidaScreen({super.key});

  @override
  ConsumerState<PartidaScreen> createState() => _PartidaScreenState();
}

class _PartidaScreenState extends ConsumerState<PartidaScreen>
    with SingleTickerProviderStateMixin {
  late final Ticker _ticker = createTicker(_alTick);
  late final AppLifecycleListener _ciclo;
  Duration _anterior = Duration.zero;

  @override
  void initState() {
    super.initState();
    _ticker.start();
    // Si la app se va a segundo plano, la partida se pausa sola.
    _ciclo = AppLifecycleListener(onHide: () => _control.pausar(pausada: true));
  }

  PartidaController get _control =>
      ref.read(partidaControllerProvider.notifier);

  void _alTick(Duration transcurrido) {
    final dt = transcurrido - _anterior;
    _anterior = transcurrido;
    if (dt > Duration.zero) _control.avanzar(dt);
  }

  @override
  void dispose() {
    _ciclo.dispose();
    _ticker.dispose();
    super.dispose();
  }

  /// Vibración corta en cada toque (si está activada en Ajustes).
  void Function(T) _conVibracion<T>(void Function(T) accion) => (valor) {
    if (ref.read(vibracionActivaProvider)) HapticFeedback.selectionClick();
    accion(valor);
  };

  @override
  Widget build(BuildContext context) {
    ref.listen(partidaControllerProvider.select((e) => e.terminada), (
      _,
      terminada,
    ) {
      if (terminada) {
        _ticker.stop();
        ref
            .read(progresoControllerProvider.notifier)
            .registrarPartida(ref.read(partidaControllerProvider));
      } else if (!_ticker.isActive) {
        _anterior = Duration.zero;
        _ticker.start();
      }
    });

    final estado = ref.watch(partidaControllerProvider);
    final apariencia = ref.watch(miAparienciaProvider);
    final control = _control;
    final acciones = AccionesPartida(
      plancha: _conVibracion(control.tocarPlancha),
      freidora: _conVibracion(control.tocarFreidora),
      bebida: _conVibracion(control.tocarBebida),
      ingrediente: _conVibracion(control.tocarIngrediente),
      basura: () => _conVibracion<void>((_) => control.tocarBasura())(null),
      plato: _conVibracion(control.tocarPlato),
      cliente: _conVibracion(control.tocarCliente),
      powerUp: _conVibracion(control.usarPowerUp),
    );
    final nombreNivel =
        '${estado.nivel.colonia} · Nivel ${estado.nivel.numero}';

    return Scaffold(
      backgroundColor: CocinaColores.tintaMole,
      body: Stack(
        children: [
          Positioned.fill(
            child: EscenaPartida(
              estado: estado,
              acciones: acciones,
              chefs: [ChefEnEscena(apariencia: apariencia)],
            ),
          ),
          Positioned(
            left: 0,
            right: 0,
            top: 0,
            child: HudPartida(
              estado: estado,
              alPausar: () => control.pausar(pausada: true),
              alUsarPowerUp: acciones.powerUp,
            ),
          ),
          if (estado.enRush) const Positioned.fill(child: BordeRush()),
          if (estado.nivel.numero == 1 && estado.nivel.id == 'centro-1')
            Positioned.fill(child: AyudaTutorial(estado: estado)),
          if (estado.enCuentaRegresiva)
            Positioned.fill(
              child: CuentaRegresiva(
                segundos: estado.segundosCuenta,
                nivel: nombreNivel,
              ),
            ),
          if (estado.pausada)
            Positioned.fill(
              child: PanelPausa(
                nivel: nombreNivel,
                segundos: estado.segundosRestantes.ceil(),
                alSeguir: () => control.pausar(pausada: false),
                alReiniciar: control.reiniciar,
                alSalir: () => const MapaRoute().go(context),
              ),
            ),
          if (estado.terminada)
            Positioned.fill(child: _Resultado(estado: estado)),
        ],
      ),
    );
  }
}

class _Resultado extends ConsumerWidget {
  const _Resultado({required this.estado});

  final EstadoPartida estado;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final recompensa = ref.watch(ultimaRecompensaProvider);
    final siguiente = ref.watch(siguienteNivelProvider);
    return ResultadoPartidaOverlay(
      estado: estado,
      recompensa: recompensa,
      alSalir: () => const MapaRoute().go(context),
      alRepetir: () => const PrePartidaRoute().go(context),
      alSiguiente: siguiente == null
          ? null
          : () {
              ref.read(nivelEnMapaProvider.notifier).elegir(siguiente.id);
              const PrePartidaRoute().go(context);
            },
    );
  }
}
