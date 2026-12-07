import 'package:flutter/foundation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../app/firebase/firebase_providers.dart';
import '../../../shared/application/errores.dart';
import '../../../shared/application/metricas_providers.dart';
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

/// Le dice a Analytics y Crashlytics quién juega. La app lo observa desde
/// la raíz.
@Riverpod(keepAlive: true)
void metricasSegunSesion(Ref ref) {
  final uid = ref.watch(sesionActualProvider).value?.uid;
  ref.read(metricasProvider).usuario(uid);
}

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

  /// `true` si se hizo (no se canceló ni falló).
  Future<bool> _operar(
    Future<void> Function(SesionRepository) operacion,
  ) async {
    final link = ref.keepAlive();
    var hecho = false;
    state = const AsyncLoading();
    state = await AsyncValue.guard(() async {
      try {
        await operacion(ref.read(sesionRepositoryProvider));
        hecho = true;
      } on SesionCancelada {
        return;
      } on ErrorDeSesion catch (e) {
        throw ErrorDeOperacion(e.mensaje);
      }
    });
    link.close();
    return hecho;
  }

  Future<void> entrarConGoogle() async {
    if (await _operar((r) => r.entrarConGoogle())) {
      ref.read(metricasProvider).entro('google');
    }
  }

  Future<void> entrarConApple() async {
    if (await _operar((r) => r.entrarConApple())) {
      ref.read(metricasProvider).entro('apple');
    }
  }

  Future<void> salir() => _operar((r) => r.salir());

  /// Borra el perfil (el avance) y la cuenta.
  Future<void> borrarCuenta() => _operar(
    (r) => r.borrarCuenta(
      antesDeBorrar: (uid) => ref.read(perfilRepositoryProvider).borrar(uid),
    ),
  );
}
