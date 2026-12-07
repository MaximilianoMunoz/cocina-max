import 'dart:async';

import '../domain/perfil_jugador.dart';
import '../domain/perfil_repository.dart';

/// Perfiles en memoria para tests.
class FakePerfilRepository implements PerfilRepository {
  final _perfiles = <String, PerfilJugador>{};
  final _cambios = StreamController<PerfilJugador>.broadcast();

  PerfilJugador? perfil(String uid) => _perfiles[uid];

  @override
  Stream<PerfilJugador?> observar(String uid) async* {
    yield _perfiles[uid];
    yield* _cambios.stream.where((p) => p.uid == uid);
  }

  @override
  Future<void> guardar(PerfilJugador perfil) async {
    _perfiles[perfil.uid] = perfil;
    _cambios.add(perfil);
  }

  @override
  Future<void> borrar(String uid) async => _perfiles.remove(uid);
}
