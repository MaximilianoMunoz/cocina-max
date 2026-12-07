import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../domain/estado_partida.dart';
import '../domain/nivel.dart';
import '../domain/pedido.dart';
import '../domain/reglas_partida.dart';

part 'partida_controller.g.dart';

/// Nivel que se va a jugar. Por ahora fijo; el mapa de aventura lo elegirá.
@riverpod
Nivel nivelActual(Ref ref) => nivelElCentro4;

/// Semilla de la partida: decide qué clientes llegan y qué piden. En versus
/// la pondrá la sala para que los dos jugadores reciban la misma fila.
@riverpod
int semillaPartida(Ref ref) =>
    DateTime.now().microsecondsSinceEpoch & 0x7fffffff;

/// Estado de la partida en curso. La pantalla le manda el paso del tiempo
/// (`avanzar`) en cada frame; las reglas viven en `ReglasPartida`.
@riverpod
class PartidaController extends _$PartidaController {
  @override
  EstadoPartida build() => ReglasPartida.inicial(
    ref.watch(nivelActualProvider),
    semilla: ref.watch(semillaPartidaProvider),
  );

  void avanzar(Duration dt) {
    state = ReglasPartida.avanzar(
      state,
      dt.inMicroseconds / Duration.microsecondsPerSecond,
    );
  }

  void entregar({required int clienteId, required Plato plato}) {
    state = ReglasPartida.entregar(state, clienteId: clienteId, plato: plato);
  }

  void desperdiciar() {
    state = ReglasPartida.desperdiciar(state);
  }

  /// Otra partida desde cero, con clientes nuevos.
  void reiniciar() {
    ref.invalidate(semillaPartidaProvider);
    ref.invalidateSelf();
  }
}
