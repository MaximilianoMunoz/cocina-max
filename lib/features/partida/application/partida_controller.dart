import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../shared/application/metricas_providers.dart';
import '../../jugador/domain/reglas_progreso.dart';

import '../domain/cocina.dart';
import '../domain/config_partida.dart';
import '../domain/estado_partida.dart';
import '../domain/niveles.dart';
import '../domain/reglas_cocina.dart';
import '../domain/reglas_partida.dart';

part 'partida_controller.g.dart';

/// La partida que se va a jugar. La pre-partida la fija con [elegir];
/// sobrevive entre pantallas para que "Repetir" use la misma.
@Riverpod(keepAlive: true)
class PartidaElegida extends _$PartidaElegida {
  @override
  ConfigPartida build() => ConfigPartida(nivel: CatalogoNiveles.todos.first);

  void elegir(ConfigPartida config) => state = config;
}

/// Semilla de la partida: decide qué clientes llegan y qué piden. En versus
/// la pone la sala para que los dos jugadores reciban la misma fila.
@riverpod
int semillaPartida(Ref ref) =>
    DateTime.now().microsecondsSinceEpoch & 0x7fffffff;

/// Estado de la partida en curso (modo solo). La pantalla le manda el paso
/// del tiempo (`avanzar`) en cada frame y los toques del jugador; todas las
/// reglas viven en `ReglasPartida` y `ReglasCocina`.
@riverpod
class PartidaController extends _$PartidaController {
  @override
  EstadoPartida build() {
    final config = ref.watch(partidaElegidaProvider);
    ref
        .read(metricasProvider)
        .inicioPartida(
          nivel: config.nivel.id,
          modo: config.nivel.id == ReglasProgreso.idRapida
              ? 'rapida'
              : 'aventura',
        );
    return ReglasPartida.inicial(
      config.nivel,
      semilla: ref.watch(semillaPartidaProvider),
      modificadores: config.modificadores,
      powerUps: config.powerUps,
    );
  }

  void avanzar(Duration dt) {
    state = ReglasPartida.avanzar(
      state,
      dt.inMicroseconds / Duration.microsecondsPerSecond,
    );
  }

  /// Un toque en la cocina: se cumple en el momento.
  void tocar(AccionCocina accion) => state = ReglasCocina.tocar(state, accion);

  void usarPowerUp(PowerUp powerUp) =>
      state = ReglasPartida.usarPowerUp(state, powerUp);

  void pausar({required bool pausada}) =>
      state = ReglasPartida.pausar(state, pausada: pausada);

  /// Otra partida desde cero, con clientes nuevos.
  void reiniciar() {
    ref.invalidate(semillaPartidaProvider);
    ref.invalidateSelf();
  }
}
