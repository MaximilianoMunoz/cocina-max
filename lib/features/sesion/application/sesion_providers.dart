import 'package:flutter/foundation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../app/firebase/firebase_providers.dart';
import '../../../shared/application/errores.dart';
import '../../jugador/application/perfil_providers.dart';
import '../data/firebase_sesion_repository.dart';
import '../domain/sesion_repository.dart';
import '../domain/usuario_sesion.dart';

part 'sesion_providers.g.dart';

@Riverpod(keepAlive: true)
SesionRepository sesionRepository(Ref ref) => FirebaseSesionRepository(
  auth: ref.watch(firebaseAuthProvider),
  esIOS: ref.watch(appleDisponibleProvider),
);

/// Entrar con Apple solo se ofrece en iPhone y iPad.
@Riverpod(keepAlive: true)
bool appleDisponible(Ref ref) => defaultTargetPlatform == TargetPlatform.iOS;

/// Sesión actual (`null` = todavía no entra).
@riverpod
Stream<UsuarioSesion?> sesionActual(Ref ref) =>
    ref.watch(sesionRepositoryProvider).cambios;

/// "Jugar como invitado". El mensaje de error ya redactado queda en
/// `state.mensajeDeError`.
@riverpod
class EntrarComoInvitado extends _$EntrarComoInvitado {
  @override
  Future<void> build() async {}

  Future<void> entrar() async {
    final link = ref.keepAlive();
    state = const AsyncLoading();
    state = await AsyncValue.guard(() async {
      try {
        await ref.read(sesionRepositoryProvider).entrarComoInvitado();
      } on ErrorDeSesion catch (e) {
        throw ErrorDeOperacion(e.mensaje);
      }
    });
    link.close();
  }
}

/// La cuenta: entrar (o vincular, si se juega como invitado) con Google o
/// Apple, cerrar sesión y borrar la cuenta. Cerrar la hoja de Google o de
/// Apple no es error: el estado vuelve a quedar en datos.
@riverpod
class CuentaController extends _$CuentaController {
  @override
  Future<void> build() async {}

  Future<void> _operar(
    Future<void> Function(SesionRepository) operacion,
  ) async {
    final link = ref.keepAlive();
    state = const AsyncLoading();
    state = await AsyncValue.guard(() async {
      try {
        await operacion(ref.read(sesionRepositoryProvider));
      } on SesionCancelada {
        return;
      } on ErrorDeSesion catch (e) {
        throw ErrorDeOperacion(e.mensaje);
      }
    });
    link.close();
  }

  Future<void> entrarConGoogle() => _operar((r) => r.entrarConGoogle());

  Future<void> entrarConApple() => _operar((r) => r.entrarConApple());

  Future<void> salir() => _operar((r) => r.salir());

  /// Borra el perfil (el avance) y la cuenta.
  Future<void> borrarCuenta() => _operar(
    (r) => r.borrarCuenta(
      antesDeBorrar: (uid) => ref.read(perfilRepositoryProvider).borrar(uid),
    ),
  );
}
