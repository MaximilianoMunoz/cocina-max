import 'dart:async';
import 'dart:math';

import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../app/firebase/firebase_providers.dart';
import '../../../shared/application/errores.dart';
import '../../jugador/application/perfil_providers.dart';
import '../../partida/domain/cocina.dart';
import '../../partida/domain/estado_partida.dart';
import '../../partida/domain/niveles.dart';
import '../../partida/domain/reglas_cocina.dart';
import '../../partida/domain/reglas_partida.dart';
import '../../sesion/application/sesion_providers.dart';
import '../data/rtdb_sala_repository.dart';
import '../domain/sala.dart';
import '../domain/sala_repository.dart';

part 'sala_providers.g.dart';

@Riverpod(keepAlive: true)
SalaRepository salaRepository(Ref ref) =>
    RtdbSalaRepository(db: ref.watch(firebaseDatabaseProvider));

@riverpod
Stream<Sala?> sala(Ref ref, String codigo) =>
    ref.watch(salaRepositoryProvider).observar(codigo);

/// `true` mientras este teléfono está conectado al servidor de salas.
@riverpod
Stream<bool> conexion(Ref ref) => ref.watch(salaRepositoryProvider).conectado();

/// Mi uid (o `null` sin sesión).
@riverpod
String? miUid(Ref ref) => ref.watch(sesionActualProvider).value?.uid;

/// Crear, unirse, listo, configurar, empezar y salir de una sala. El
/// mensaje de error ya redactado queda en `state.mensajeDeError`.
@riverpod
class SalaController extends _$SalaController {
  @override
  Future<void> build() async {}

  Future<T?> _ejecutar<T>(Future<T> Function() accion) async {
    final link = ref.keepAlive();
    state = const AsyncLoading();
    T? resultado;
    state = await AsyncValue.guard(() async {
      try {
        resultado = await accion();
      } on ErrorDeSala catch (e) {
        throw ErrorDeOperacion(e.mensaje);
      }
    });
    link.close();
    return resultado;
  }

  Future<JugadorSala> _yo() async {
    final sub = ref.listen(perfilProvider, (_, _) {});
    try {
      final perfil = await ref.read(perfilProvider.future);
      return JugadorSala(
        uid: perfil.uid,
        nombre: perfil.nombre,
        apariencia: perfil.apariencia,
        numero: 1,
      );
    } finally {
      sub.close();
    }
  }

  SalaRepository get _repo => ref.read(salaRepositoryProvider);

  /// Regresa el código de la sala nueva.
  Future<String?> crear(ModoPareja modo) => _ejecutar(() async {
    final yo = await _yo();
    final nivel = ref.read(nivelElegidoProvider);
    return _repo.crear(
      anfitrion: yo,
      modo: modo,
      nivelId: nivel.id == 'rapida' ? CatalogoNiveles.todos.first.id : nivel.id,
    );
  });

  Future<bool> unirse(String codigo) async =>
      await _ejecutar(() async {
        await _repo.unirse(codigo.toUpperCase(), await _yo());
        return true;
      }) ??
      false;

  Future<void> listo(String codigo, {required bool listo}) => _ejecutar(
    () async =>
        _repo.ponerListo(codigo, ref.read(miUidProvider) ?? '', listo: listo),
  );

  Future<void> configurar(
    String codigo, {
    required ModoPareja modo,
    required String nivelId,
  }) => _ejecutar(
    () async => _repo.configurar(codigo, modo: modo, nivelId: nivelId),
  );

  /// Solo el anfitrión: misma semilla para los dos teléfonos.
  Future<void> empezar(String codigo) => _ejecutar(
    () async => _repo.empezar(codigo, semilla: Random().nextInt(0x7fffffff)),
  );

  Future<void> revancha(String codigo) =>
      _ejecutar(() async => _repo.reiniciar(codigo));

  Future<void> salir(String codigo) =>
      _ejecutar(() async => _repo.salir(codigo, ref.read(miUidProvider) ?? ''));

  Future<void> emote(String codigo, Emote emote) => _ejecutar(
    () async => _repo.mandarEmote(codigo, ref.read(miUidProvider) ?? '', emote),
  );
}

/// Versus: cada teléfono juega su propia cocina con la misma semilla (la
/// misma fila de clientes) y publica su marcador para el rival.
@riverpod
class PartidaVersusController extends _$PartidaVersusController {
  double _desdePublicacion = 0;

  @override
  EstadoPartida build({
    required String codigo,
    required int semilla,
    required String nivelId,
  }) {
    // Sin mejoras ni power-ups: los dos juegan parejo.
    return ReglasPartida.inicial(
      CatalogoNiveles.porId(nivelId),
      semilla: semilla,
    );
  }

  void avanzar(Duration dt) {
    final antes = state;
    state = ReglasPartida.avanzar(
      state,
      dt.inMicroseconds / Duration.microsecondsPerSecond,
    );
    _desdePublicacion += dt.inMicroseconds / Duration.microsecondsPerSecond;
    final termino = state.terminada && !antes.terminada;
    if (_desdePublicacion >= .5 || termino) {
      _desdePublicacion = 0;
      _publicar();
    }
  }

  void _publicar() {
    final uid = ref.read(miUidProvider);
    if (uid == null) return;
    ref
        .read(salaRepositoryProvider)
        .publicarMarcador(
          codigo,
          uid,
          MarcadorVersus(
            monedas: state.monedas,
            clientes: state.clientesAtendidos,
            comboMaximo: state.comboMaximo,
            strikes: state.strikes,
            terminado: state.terminada,
          ),
        );
  }

  void tocar(ToqueCoop toque) => state = aplicarToque(state, 0, toque);
}

/// Cooperativo: el anfitrión simula la cocina compartida (dos chefs) y la
/// publica 10 veces por segundo; el invitado la dibuja y le manda sus
/// toques, que el anfitrión aplica con el chef 2.
@riverpod
class PartidaCoopController extends _$PartidaCoopController {
  double _desdePublicacion = 0;

  @override
  EstadoPartida build({
    required String codigo,
    required int semilla,
    required String nivelId,
    required bool anfitrion,
  }) {
    final repo = ref.read(salaRepositoryProvider);
    final inicial = ReglasPartida.inicial(
      CatalogoNiveles.porId(nivelId),
      semilla: semilla,
      jugadores: 2,
    );
    if (anfitrion) {
      final sub = repo
          .recibirToques(codigo)
          .listen((toque) => state = aplicarToque(state, 1, toque));
      ref.onDispose(sub.cancel);
    } else {
      final sub = repo.observarPartida(codigo).listen((partida) {
        if (partida != null && partida.semilla == semilla) state = partida;
      });
      ref.onDispose(sub.cancel);
    }
    return inicial;
  }

  void avanzar(Duration dt) {
    if (!anfitrion) return;
    final antes = state;
    final segundos = dt.inMicroseconds / Duration.microsecondsPerSecond;
    state = ReglasPartida.avanzar(state, segundos);
    _desdePublicacion += segundos;
    final termino = state.terminada && !antes.terminada;
    if (_desdePublicacion >= .1 || termino) {
      _desdePublicacion = 0;
      unawaited(
        ref.read(salaRepositoryProvider).publicarPartida(codigo, state),
      );
    }
  }

  void tocar(ToqueCoop toque) {
    if (anfitrion) {
      state = aplicarToque(state, 0, toque);
    } else {
      unawaited(ref.read(salaRepositoryProvider).mandarToque(codigo, toque));
    }
  }

  /// Si el compa se fue, el anfitrión sigue solo (sin cambiar nada: su chef
  /// sigue igual y el del compa se queda quieto).
  void pausar({required bool pausada}) {
    if (anfitrion) state = ReglasPartida.pausar(state, pausada: pausada);
  }
}

/// Aplica un toque con el chef [chef] (0 = anfitrión o solo, 1 = invitado).
EstadoPartida aplicarToque(EstadoPartida e, int chef, ToqueCoop toque) =>
    switch (toque) {
      ToquePlancha(:final lugar) => ReglasCocina.encolar(
        e,
        chef,
        AccionCocina.plancha(lugar),
      ),
      ToqueFreidora(:final lugar) => ReglasCocina.encolar(
        e,
        chef,
        AccionCocina.freidora(lugar),
      ),
      ToqueBebida(:final lugar) => ReglasCocina.encolar(
        e,
        chef,
        AccionCocina.bebida(lugar),
      ),
      ToqueIngrediente(:final ingrediente) => ReglasCocina.encolar(
        e,
        chef,
        AccionCocina.ingrediente(ingrediente),
      ),
      ToqueBasura() => ReglasCocina.encolar(
        e,
        chef,
        const AccionCocina.basura(),
      ),
      ToquePlato(:final plato) => ReglasCocina.tocarPlato(e, chef, plato),
      ToqueCliente(:final clienteId) => ReglasCocina.tocarCliente(
        e,
        chef,
        clienteId,
      ),
      ToquePowerUp(:final powerUp) => ReglasPartida.usarPowerUp(e, powerUp),
    };
