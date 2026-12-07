import 'dart:async';

import '../../partida/domain/estado_partida.dart';
import '../domain/sala.dart';
import '../domain/sala_repository.dart';

/// Salas en memoria para tests: los dos "teléfonos" comparten esta
/// instancia.
class FakeSalaRepository implements SalaRepository {
  final _salas = <String, Sala>{};
  final _cambios = StreamController<Sala>.broadcast();
  final _partidas = <String, EstadoPartida>{};
  final _cambiosPartida = StreamController<(String, EstadoPartida)>.broadcast();
  final _toques = StreamController<(String, ToqueCoop)>.broadcast();
  var _siguiente = 0;

  Sala? sala(String codigo) => _salas[codigo];

  void _poner(Sala s) {
    _salas[s.codigo] = s;
    _cambios.add(s);
  }

  Sala _de(String codigo) =>
      _salas[codigo] ?? (throw const ErrorDeSala('Esa sala no existe.'));

  @override
  Future<String> crear({
    required JugadorSala anfitrion,
    required ModoPareja modo,
    required String nivelId,
  }) async {
    final codigo = 'SALA${_siguiente++}';
    _poner(
      Sala(
        codigo: codigo,
        anfitrion: anfitrion.uid,
        modo: modo,
        nivelId: nivelId,
        jugadores: {anfitrion.uid: anfitrion.copyWith(numero: 1)},
      ),
    );
    return codigo;
  }

  @override
  Future<void> unirse(String codigo, JugadorSala jugador) async {
    final s = _de(codigo);
    if (s.jugadores.containsKey(jugador.uid)) return;
    if (s.llena) throw const ErrorDeSala('Esa sala ya está llena.');
    if (s.estado != EstadoSala.esperando) {
      throw const ErrorDeSala('Esa partida ya empezó.');
    }
    _poner(
      s.copyWith(
        jugadores: {...s.jugadores, jugador.uid: jugador.copyWith(numero: 2)},
      ),
    );
  }

  @override
  Stream<Sala?> observar(String codigo) async* {
    yield _salas[codigo];
    yield* _cambios.stream.where((s) => s.codigo == codigo);
  }

  @override
  Future<void> ponerListo(
    String codigo,
    String uid, {
    required bool listo,
  }) async {
    final s = _de(codigo);
    final j = s.jugadores[uid];
    if (j == null) return;
    _poner(
      s.copyWith(
        jugadores: {
          ...s.jugadores,
          uid: j.copyWith(listo: listo),
        },
      ),
    );
  }

  @override
  Future<void> configurar(
    String codigo, {
    required ModoPareja modo,
    required String nivelId,
  }) async => _poner(_de(codigo).copyWith(modo: modo, nivelId: nivelId));

  @override
  Future<void> empezar(String codigo, {required int semilla}) async => _poner(
    _de(codigo).copyWith(
      semilla: semilla,
      estado: EstadoSala.jugando,
      marcadores: const {},
      emotes: const {},
    ),
  );

  @override
  Future<void> reiniciar(String codigo) async {
    final s = _de(codigo);
    _poner(
      s.copyWith(
        estado: EstadoSala.esperando,
        jugadores: {
          for (final e in s.jugadores.entries)
            e.key: e.value.copyWith(listo: false),
        },
      ),
    );
  }

  @override
  Future<void> salir(String codigo, String uid) async {
    final s = _salas[codigo];
    if (s == null) return;
    _poner(s.copyWith(jugadores: {...s.jugadores}..remove(uid)));
  }

  @override
  Future<void> publicarMarcador(
    String codigo,
    String uid,
    MarcadorVersus marcador,
  ) async {
    final s = _de(codigo);
    _poner(s.copyWith(marcadores: {...s.marcadores, uid: marcador}));
  }

  @override
  Future<void> mandarEmote(String codigo, String uid, Emote emote) async {
    final s = _de(codigo);
    _poner(
      s.copyWith(
        emotes: {
          ...s.emotes,
          uid: EmoteEnviado(
            emote: emote,
            momento: DateTime.now().millisecondsSinceEpoch,
          ),
        },
      ),
    );
  }

  @override
  Future<void> publicarPartida(String codigo, EstadoPartida partida) async {
    _partidas[codigo] = partida;
    _cambiosPartida.add((codigo, partida));
  }

  @override
  Stream<EstadoPartida?> observarPartida(String codigo) async* {
    yield _partidas[codigo];
    yield* _cambiosPartida.stream.where((e) => e.$1 == codigo).map((e) => e.$2);
  }

  @override
  Future<void> mandarToque(String codigo, ToqueCoop toque) async =>
      _toques.add((codigo, toque));

  @override
  Stream<ToqueCoop> recibirToques(String codigo) =>
      _toques.stream.where((e) => e.$1 == codigo).map((e) => e.$2);

  @override
  Stream<bool> conectado() => Stream.value(true);

  @override
  Future<void> marcarConectado(String codigo, String uid) async {}
}
