import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/rutas/rutas.dart';
import '../../../app/tema/colores.dart';
import '../../../app/tema/tonos.dart';
import '../../../shared/presentation/arte/svg_iconos.dart';
import '../../../shared/presentation/widgets/boton_caramelo.dart';
import '../../jugador/application/perfil_providers.dart';
import '../../jugador/domain/reglas_progreso.dart';
import '../../tienda/domain/tienda.dart';
import '../application/partida_controller.dart';
import '../domain/estado_partida.dart';
import '../domain/niveles.dart';
import 'escena/escena_partida.dart';
import 'escena/geometria.dart';
import 'textos_partida.dart';
import 'tutorial.dart';
import 'widgets/capas_partida.dart';
import 'widgets/hud_partida.dart';
import 'widgets/resultado_partida_overlay.dart';
import 'widgets/sonido_partida.dart';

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
    // El estilo y los adornos del truck del jugador (solo decoran).
    final truck = ref.watch(perfilProvider.select((p) => p.value?.truck));
    final control = _control;
    final acciones = AccionesPartida(
      tocar: _conVibracion(control.tocar),
      powerUp: _conVibracion(control.usarPowerUp),
    );
    final esTutorial = estado.nivel.id == CatalogoNiveles.todos.first.id;
    final nivel = estado.nivel;
    final nombreNivel = nivel.id == ReglasProgreso.idRapida
        ? nivel.colonia
        : '${nivel.colonia} · Nivel ${nivel.numero}';

    return SonidoDePartida(
      estado: estado,
      child: Scaffold(
        backgroundColor: CocinaColores.tintaMole,
        body: Stack(
          children: [
            Positioned.fill(
              child: EscenaPartida(
                estado: estado,
                acciones: acciones,
                tutorial: esTutorial ? pasoTutorial(estado) : null,
                estiloCocina: truck?.estilo ?? 'talavera',
                adornos: truck?.adornos ?? const {},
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
            if (estado.enCuentaRegresiva)
              Positioned.fill(
                child: CuentaRegresiva(
                  segundos: estado.segundosCuenta,
                  nivel: '$nombreNivel · ${nivel.comoAcaba}',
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
      chefs: [ref.watch(miAparienciaProvider)],
      truck: ref.watch(perfilProvider.select((p) => p.value?.truck)),
      extra: const BotonDuplicar(),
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

/// "Duplica tus monedas" con un anuncio, solo después de ganar (y una vez).
class BotonDuplicar extends ConsumerWidget {
  const BotonDuplicar({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final monedas = ref.watch(monedasParaDuplicarProvider);
    if (monedas == null) return const SizedBox.shrink();
    final ocupado = ref.watch(
      progresoControllerProvider.select((e) => e.isLoading),
    );
    return Padding(
      padding: const EdgeInsets.only(right: 9),
      child: BotonCaramelo(
        texto: 'Duplica',
        etiqueta: 'Duplica tus monedas con un anuncio: \$$monedas más',
        icono: const IconoJuego(Icono.anuncio, tam: 25),
        tonos: Tonos.oro,
        alto: 52,
        ancho: 140,
        radio: 18,
        alPresionar: ocupado
            ? null
            : () => ref
                  .read(progresoControllerProvider.notifier)
                  .premiarAnuncio(PremioAnuncio.duplicar),
      ),
    );
  }
}
