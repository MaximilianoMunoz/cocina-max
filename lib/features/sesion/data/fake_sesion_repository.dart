import 'dart:async';

import '../domain/sesion_repository.dart';
import '../domain/usuario_sesion.dart';

/// Sesión en memoria para tests (y para probar pantallas sin Firebase).
/// Con [fallaCon] cada intento de entrar lanza [ErrorDeSesion] con ese texto.
class FakeSesionRepository implements SesionRepository {
  FakeSesionRepository({this.fallaCon});

  final String? fallaCon;
  final _cambios = StreamController<UsuarioSesion?>.broadcast();
  UsuarioSesion? _actual;

  @override
  Stream<UsuarioSesion?> get cambios async* {
    yield _actual;
    yield* _cambios.stream;
  }

  @override
  Future<UsuarioSesion> entrarComoInvitado() async {
    final falla = fallaCon;
    if (falla != null) throw ErrorDeSesion(falla);
    const usuario = UsuarioSesion(uid: 'invitado-1', esInvitado: true);
    _actual = usuario;
    _cambios.add(usuario);
    return usuario;
  }

  @override
  Future<void> salir() async {
    _actual = null;
    _cambios.add(null);
  }
}
