import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../domain/cocina.dart';
import '../domain/config_partida.dart';
import '../domain/estado_partida.dart';
import '../domain/ingrediente.dart';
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
  /// En solo hay un chef: el 0.
  static const _chef = 0;

  @override
  EstadoPartida build() {
    final config = ref.watch(partidaElegidaProvider);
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

  void _encolar(AccionCocina accion) =>
      state = ReglasCocina.encolar(state, _chef, accion);

  void tocarPlancha(int lugar) => _encolar(AccionCocina.plancha(lugar));

  void tocarFreidora(int lugar) => _encolar(AccionCocina.freidora(lugar));

  void tocarBebida(int lugar) => _encolar(AccionCocina.bebida(lugar));

  void tocarIngrediente(Ingrediente ingrediente) =>
      _encolar(AccionCocina.ingrediente(ingrediente));

  void tocarBasura() => _encolar(const AccionCocina.basura());

  void tocarPlato(int plato) =>
      state = ReglasCocina.tocarPlato(state, _chef, plato);

  void tocarCliente(int clienteId) =>
      state = ReglasCocina.tocarCliente(state, _chef, clienteId);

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
