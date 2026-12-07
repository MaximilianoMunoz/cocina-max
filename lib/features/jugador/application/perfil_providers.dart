import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../app/firebase/firebase_providers.dart';
import '../../../shared/application/errores.dart';
import '../../partida/application/partida_controller.dart';
import '../../partida/domain/cocina.dart';
import '../../partida/domain/estado_partida.dart';
import '../../partida/domain/nivel.dart';
import '../../partida/domain/niveles.dart';
import '../../sesion/application/sesion_providers.dart';
import '../data/firestore_perfil_repository.dart';
import '../domain/apariencia_chef.dart';
import '../domain/perfil_jugador.dart';
import '../domain/perfil_repository.dart';
import '../domain/reglas_progreso.dart';

part 'perfil_providers.g.dart';

@Riverpod(keepAlive: true)
PerfilRepository perfilRepository(Ref ref) =>
    FirestorePerfilRepository(firestore: ref.watch(firebaseFirestoreProvider));

/// Perfil del jugador con sesión. Si todavía no existe en Firestore, emite
/// uno nuevo con los valores iniciales (se guarda en la primera compra o
/// partida).
@riverpod
Stream<PerfilJugador> perfil(Ref ref) {
  final usuario = ref.watch(sesionActualProvider).value;
  if (usuario == null) return const Stream.empty();
  return ref
      .watch(perfilRepositoryProvider)
      .observar(usuario.uid)
      .map((p) => p ?? PerfilJugador(uid: usuario.uid));
}

@riverpod
AparienciaChef miApariencia(Ref ref) =>
    ref.watch(perfilProvider).value?.apariencia ?? const AparienciaChef();

@riverpod
bool vibracionActiva(Ref ref) =>
    ref.watch(perfilProvider).value?.ajustes.vibracion ?? true;

/// El nivel que se eligió en el mapa (`null` = el que toca jugar).
@Riverpod(keepAlive: true)
class NivelEnMapa extends _$NivelEnMapa {
  @override
  String? build() => null;

  void elegir(String id) => state = id;
}

/// El nivel que va a abrir la pre-partida.
@riverpod
Nivel nivelElegido(Ref ref) {
  final id = ref.watch(nivelEnMapaProvider);
  final perfil = ref.watch(perfilProvider).value;
  if (id == ReglasProgreso.idRapida && perfil != null) {
    return ReglasProgreso.nivelRapida(perfil);
  }
  if (id != null) return CatalogoNiveles.porId(id);
  return perfil == null
      ? CatalogoNiveles.todos.first
      : ReglasProgreso.nivelSiguiente(perfil);
}

/// El nivel que sigue al que se acaba de jugar, si ya quedó abierto.
@riverpod
Nivel? siguienteNivel(Ref ref) {
  final actual = ref.watch(partidaElegidaProvider).nivel;
  final perfil = ref.watch(perfilProvider).value;
  if (actual.id == ReglasProgreso.idRapida || perfil == null) return null;
  final siguiente = CatalogoNiveles.siguiente(actual);
  if (siguiente == null) return null;
  return ReglasProgreso.desbloqueado(perfil, siguiente) ? siguiente : null;
}

/// Lo que se ganó en la última partida, ya redactado.
@Riverpod(keepAlive: true)
class UltimaRecompensa extends _$UltimaRecompensa {
  @override
  String? build() => null;

  void poner(String? texto) => state = texto;
}

/// Todo lo que cambia el perfil: resultado de partidas, compras, chef y
/// ajustes. El mensaje de error ya redactado queda en `state.mensajeDeError`.
@Riverpod(keepAlive: true)
class ProgresoController extends _$ProgresoController {
  @override
  Future<void> build() async {}

  Future<PerfilJugador> _perfilActual() async {
    // perfilProvider es autoDispose: se escucha mientras se lee.
    final sub = ref.listen(perfilProvider, (_, _) {});
    try {
      return await ref.read(perfilProvider.future);
    } finally {
      sub.close();
    }
  }

  Future<bool> _guardar(
    Future<PerfilJugador?> Function(PerfilJugador actual) cambio, {
    String? siNoAlcanza,
  }) async {
    state = const AsyncLoading();
    var ok = false;
    state = await AsyncValue.guard(() async {
      final actual = await _perfilActual();
      final nuevo = await cambio(actual);
      if (nuevo == null) {
        throw ErrorDeOperacion(siNoAlcanza ?? 'No se pudo guardar.');
      }
      await ref.read(perfilRepositoryProvider).guardar(nuevo);
      ok = true;
    });
    return ok;
  }

  /// Guarda lo que dejó una partida terminada.
  /// En pareja ([conEstrellas] = false) cuenta monedas y XP, no estrellas.
  Future<void> registrarPartida(
    EstadoPartida partida, {
    bool conEstrellas = true,
  }) async {
    ref.read(ultimaRecompensaProvider.notifier).poner(null);
    final llevados = conEstrellas
        ? ref.read(partidaElegidaProvider).powerUps
        : const <PowerUp, int>{};
    await _guardar((actual) async {
      final (nuevo, r) = ReglasProgreso.aplicarPartida(
        actual,
        partida,
        llevados: llevados,
        conEstrellas: conEstrellas,
      );
      final partes = [
        '+\$${r.monedas} monedas para mejoras',
        '+${r.xp} XP',
        if (r.estrellasNuevas > 0)
          '¡${r.estrellasNuevas} estrella${r.estrellasNuevas == 1 ? '' : 's'} nueva${r.estrellasNuevas == 1 ? '' : 's'}!',
        if (r.recordRapida) '¡Nuevo récord!',
        if (r.subioDeNivel)
          '¡Subiste a nivel ${ReglasProgreso.nivelJugador(nuevo)}!',
      ];
      ref.read(ultimaRecompensaProvider.notifier).poner(partes.join(' · '));
      return nuevo;
    });
  }

  Future<bool> comprarMejora(Mejora mejora) => _guardar(
    (actual) async => ReglasProgreso.comprarMejora(actual, mejora),
    siNoAlcanza: 'Te faltan monedas para esta mejora.',
  );

  Future<bool> comprarPowerUp(PowerUp powerUp) => _guardar(
    (actual) async => ReglasProgreso.comprarPowerUp(actual, powerUp),
    siNoAlcanza: 'Te faltan monedas: cuesta \$${ReglasProgreso.precioPowerUp}.',
  );

  Future<bool> guardarChef({
    required AparienciaChef apariencia,
    required String nombre,
  }) => _guardar(
    (actual) async => actual.copyWith(
      apariencia: apariencia,
      nombre: nombre.trim().isEmpty ? 'Max' : nombre.trim(),
      chefCreado: true,
    ),
  );

  Future<bool> cambiarVibracion({required bool activa}) => _guardar(
    (actual) async =>
        actual.copyWith(ajustes: actual.ajustes.copyWith(vibracion: activa)),
  );
}
