import 'package:firebase_auth/firebase_auth.dart';

import '../domain/sesion_repository.dart';
import '../domain/usuario_sesion.dart';

class FirebaseSesionRepository implements SesionRepository {
  const FirebaseSesionRepository({required this._auth});

  final FirebaseAuth _auth;

  @override
  Stream<UsuarioSesion?> get cambios => _auth.authStateChanges().map(_aSesion);

  @override
  Future<UsuarioSesion> entrarComoInvitado() async {
    try {
      final credencial = await _auth.signInAnonymously();
      return _aSesion(credencial.user)!;
    } on FirebaseAuthException catch (e) {
      throw ErrorDeSesion(_mensaje(e));
    }
  }

  @override
  Future<void> salir() => _auth.signOut();

  static UsuarioSesion? _aSesion(User? usuario) => usuario == null
      ? null
      : UsuarioSesion(
          uid: usuario.uid,
          esInvitado: usuario.isAnonymous,
          nombre: usuario.displayName,
        );

  static String _mensaje(FirebaseAuthException e) => switch (e.code) {
    'operation-not-allowed' =>
      'El acceso como invitado está apagado en Firebase '
          '(Authentication → Método de acceso → Anónimo).',
    'network-request-failed' =>
      'Sin conexión. Revisa tu internet e inténtalo otra vez.',
    _ => 'No se pudo entrar como invitado (${e.code}).',
  };
}
