import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../app/firebase/firebase_providers.dart';
import '../../../shared/application/errores.dart';
import '../data/firebase_sesion_repository.dart';
import '../domain/sesion_repository.dart';
import '../domain/usuario_sesion.dart';

part 'sesion_providers.g.dart';

@Riverpod(keepAlive: true)
SesionRepository sesionRepository(Ref ref) =>
    FirebaseSesionRepository(auth: ref.watch(firebaseAuthProvider));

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
