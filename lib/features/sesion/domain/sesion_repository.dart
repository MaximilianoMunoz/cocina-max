import 'usuario_sesion.dart';

/// Contrato de la sesión. La implementación real usa Firebase Auth
/// (`FirebaseSesionRepository`); los tests usan `FakeSesionRepository`.
abstract interface class SesionRepository {
  /// Emite la sesión actual y cada cambio (`null` = sin sesión).
  Stream<UsuarioSesion?> get cambios;

  /// Crea una sesión de invitado (anónima). Lanza [ErrorDeSesion].
  Future<UsuarioSesion> entrarComoInvitado();

  /// Entra con Google. Si hay una sesión de invitado, la cuenta se le
  /// VINCULA (mismo uid: no se pierde el avance). Si esa cuenta ya tenía
  /// avance propio, se entra a ella (lo del invitado se queda atrás).
  /// Lanza [SesionCancelada] si la persona cierra la hoja de Google y
  /// [ErrorDeSesion] si falla.
  Future<UsuarioSesion> entrarConGoogle();

  /// Igual que [entrarConGoogle], con Apple (solo iOS).
  Future<UsuarioSesion> entrarConApple();

  Future<void> salir();

  /// Borra la cuenta. Si hace falta, primero pide confirmar con la misma
  /// cuenta (Google o Apple); [antesDeBorrar] corre ya confirmado, justo
  /// antes de borrar al usuario (ahí se borran sus datos). Lanza
  /// [SesionCancelada] o [ErrorDeSesion].
  Future<void> borrarCuenta({
    required Future<void> Function(String uid) antesDeBorrar,
  });
}

/// Falla de sesión con el mensaje ya redactado para la persona.
class ErrorDeSesion implements Exception {
  const ErrorDeSesion(this.mensaje);

  final String mensaje;

  @override
  String toString() => mensaje;
}

/// La persona cerró la hoja de Google o de Apple a propósito: no es un
/// error que haya que explicarle.
class SesionCancelada implements Exception {
  const SesionCancelada();
}
