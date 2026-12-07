import 'usuario_sesion.dart';

/// Contrato de la sesión. La implementación real usa Firebase Auth
/// (`FirebaseSesionRepository`); los tests usan `FakeSesionRepository`.
abstract interface class SesionRepository {
  /// Emite la sesión actual y cada cambio (`null` = sin sesión).
  Stream<UsuarioSesion?> get cambios;

  /// Crea una sesión de invitado (anónima). Lanza [ErrorDeSesion].
  Future<UsuarioSesion> entrarComoInvitado();

  Future<void> salir();
}

/// Falla de sesión con el mensaje ya redactado para la persona.
class ErrorDeSesion implements Exception {
  const ErrorDeSesion(this.mensaje);

  final String mensaje;

  @override
  String toString() => mensaje;
}
