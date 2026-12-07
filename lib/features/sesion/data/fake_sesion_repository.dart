import 'dart:async';

import '../domain/sesion_repository.dart';
import '../domain/usuario_sesion.dart';

/// Sesión en memoria para tests (y para probar pantallas sin Firebase).
/// Con [fallaCon] cada intento de entrar lanza [ErrorDeSesion] con ese
/// texto; con [cancela] la persona "cierra" la hoja de Google o Apple.
class FakeSesionRepository implements SesionRepository {
  FakeSesionRepository({this.fallaCon, this.cancela = false, this.inicial});

  final String? fallaCon;
  final bool cancela;

  /// Sesión con la que arranca (por ejemplo, ya con Google).
  final UsuarioSesion? inicial;

  final _cambios = StreamController<UsuarioSesion?>.broadcast();
  late UsuarioSesion? _actual = inicial;

  UsuarioSesion? get actual => _actual;

  /// Cuentas que "ya existían" en el servidor: entrar con ellas cambia de
  /// uid en vez de vincular.
  final cuentasExistentes = <ProveedorSesion, UsuarioSesion>{};

  @override
  Stream<UsuarioSesion?> get cambios async* {
    yield _actual;
    yield* _cambios.stream;
  }

  void _poner(UsuarioSesion? usuario) {
    _actual = usuario;
    _cambios.add(usuario);
  }

  @override
  Future<UsuarioSesion> entrarComoInvitado() async {
    final falla = fallaCon;
    if (falla != null) throw ErrorDeSesion(falla);
    const usuario = UsuarioSesion(uid: 'invitado-1', esInvitado: true);
    _poner(usuario);
    return usuario;
  }

  Future<UsuarioSesion> _entrar(ProveedorSesion proveedor) async {
    if (cancela) throw const SesionCancelada();
    final falla = fallaCon;
    if (falla != null) throw ErrorDeSesion(falla);
    final existente = cuentasExistentes[proveedor];
    final actual = _actual;
    final usuario =
        existente ??
        (actual != null
            ? actual.copyWith(
                esInvitado: false,
                proveedores: {...actual.proveedores, proveedor}.toList(),
              )
            : UsuarioSesion(
                uid: '${proveedor.name}-1',
                esInvitado: false,
                proveedores: [proveedor],
              ));
    _poner(usuario);
    return usuario;
  }

  @override
  Future<UsuarioSesion> entrarConGoogle() => _entrar(ProveedorSesion.google);

  @override
  Future<UsuarioSesion> entrarConApple() => _entrar(ProveedorSesion.apple);

  @override
  Future<void> salir() async => _poner(null);

  @override
  Future<void> borrarCuenta({
    required Future<void> Function(String uid) antesDeBorrar,
  }) async {
    final actual = _actual;
    if (actual == null) return;
    if (cancela) throw const SesionCancelada();
    await antesDeBorrar(actual.uid);
    _poner(null);
  }
}
