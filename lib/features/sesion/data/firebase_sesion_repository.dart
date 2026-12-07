import 'dart:convert';
import 'dart:math';

import 'package:crypto/crypto.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:sign_in_with_apple/sign_in_with_apple.dart';

import '../domain/sesion_repository.dart';
import '../domain/usuario_sesion.dart';

/// IDs de OAuth de Google de `cocina-max-222cc`. Se crearon al activar el
/// proveedor (`firebase.json` → `auth.providers.googleSignIn`, desplegado
/// con `firebase deploy --only auth`, igual que en Squeezade). El de iOS es
/// el `CLIENT_ID` de GoogleService-Info.plist; el "web" va como
/// `serverClientId` en las dos plataformas para que el idToken tenga la
/// audiencia que espera Firebase. En Android, Google valida además la
/// huella SHA-1 de la firma (debug, llave de subida y la de Play App
/// Signing ya están registradas en Firebase).
const _googleIos =
    '1072036745897-n1hgk7nqah4ce9nclh72k434rlj31mb6.apps.googleusercontent.com';
const _googleWeb =
    '1072036745897-ldm7rsnsmcarvur1eh05f2c50ru7bc34.apps.googleusercontent.com';

/// Sesión con Firebase Auth: invitado (anónimo), Google y Apple. Adaptado
/// del repositorio de Squeezade. Ninguna pantalla habla con
/// `firebase_auth`, `google_sign_in` ni `sign_in_with_apple`: aquí se
/// traducen sus errores a [ErrorDeSesion] / [SesionCancelada].
class FirebaseSesionRepository implements SesionRepository {
  FirebaseSesionRepository({required this._auth, required this.esIOS});

  final FirebaseAuth _auth;

  /// Apple solo se ofrece en iPhone y iPad.
  final bool esIOS;

  bool _googleListo = false;

  /// `userChanges` (no `authStateChanges`) para enterarse también cuando un
  /// invitado vincula su cuenta: el uid no cambia, pero sí sus proveedores.
  @override
  Stream<UsuarioSesion?> get cambios => _auth.userChanges().map(_aSesion);

  @override
  Future<UsuarioSesion> entrarComoInvitado() async {
    try {
      final credencial = await _auth.signInAnonymously();
      return _aSesion(credencial.user)!;
    } on FirebaseAuthException catch (e) {
      throw ErrorDeSesion(_mensaje(e, 'entrar como invitado'));
    }
  }

  @override
  Future<UsuarioSesion> entrarConGoogle() async {
    try {
      return await _entrar(await _credencialGoogle());
    } on FirebaseAuthException catch (e) {
      throw ErrorDeSesion(_mensaje(e, 'entrar con Google'));
    }
  }

  @override
  Future<UsuarioSesion> entrarConApple() async {
    try {
      final apple = await _credencialApple();
      final usuario = await _entrar(apple.credencial);
      // Apple manda el nombre aparte (y solo la primera vez que alguien
      // autoriza la app): sin esto `displayName` se queda vacío.
      final nombre = apple.nombre;
      final actual = _auth.currentUser;
      if (nombre != null &&
          actual != null &&
          (actual.displayName?.isEmpty ?? true)) {
        await actual.updateDisplayName(nombre);
        await actual.reload();
        return _aSesion(_auth.currentUser) ?? usuario;
      }
      return usuario;
    } on FirebaseAuthException catch (e) {
      throw ErrorDeSesion(_mensaje(e, 'entrar con Apple'));
    }
  }

  @override
  Future<void> salir() async {
    if (_googleListo) await GoogleSignIn.instance.signOut();
    await _auth.signOut();
  }

  @override
  Future<void> borrarCuenta({
    required Future<void> Function(String uid) antesDeBorrar,
  }) async {
    final usuario = _auth.currentUser;
    if (usuario == null) return;
    final proveedores = _aSesion(usuario)!.proveedores;
    try {
      String? codigoApple;
      // Firebase solo deja borrar con una sesión reciente: se confirma con
      // la misma cuenta antes de tocar nada.
      if (proveedores.contains(ProveedorSesion.apple)) {
        final apple = await _credencialApple();
        await usuario.reauthenticateWithCredential(apple.credencial);
        codigoApple = apple.codigo;
      } else if (proveedores.contains(ProveedorSesion.google)) {
        await usuario.reauthenticateWithCredential(await _credencialGoogle());
      }
      await antesDeBorrar(usuario.uid);
      // Apple pide revocar el acceso de la app al borrar la cuenta.
      if (codigoApple != null) {
        await _auth.revokeTokenWithAuthorizationCode(codigoApple);
      }
      await usuario.delete();
      if (_googleListo) await GoogleSignIn.instance.signOut();
    } on FirebaseAuthException catch (e) {
      throw ErrorDeSesion(_mensaje(e, 'borrar la cuenta'));
    }
  }

  /// Entra con [credencial]. Con una sesión de INVITADO abierta, la
  /// credencial se le vincula: mismo uid, así el avance pasa a la cuenta.
  /// Si esa cuenta ya existía (con su propio avance), se entra a ella y lo
  /// del invitado se queda con el uid anónimo.
  Future<UsuarioSesion> _entrar(AuthCredential credencial) async {
    final actual = _auth.currentUser;
    if (actual != null && actual.isAnonymous) {
      try {
        final vinculado = await actual.linkWithCredential(credencial);
        return _aSesion(vinculado.user)!;
      } on FirebaseAuthException catch (e) {
        const yaExiste = {
          'credential-already-in-use',
          'email-already-in-use',
          'account-exists-with-different-credential',
        };
        if (!yaExiste.contains(e.code)) rethrow;
        final entro = await _auth.signInWithCredential(
          e.credential ?? credencial,
        );
        return _aSesion(entro.user)!;
      }
    }
    return _aSesion((await _auth.signInWithCredential(credencial)).user)!;
  }

  Future<AuthCredential> _credencialGoogle() async {
    try {
      if (!_googleListo) {
        await GoogleSignIn.instance.initialize(
          clientId: esIOS ? _googleIos : null,
          serverClientId: _googleWeb,
        );
        _googleListo = true;
      }
      final cuenta = await GoogleSignIn.instance.authenticate();
      return GoogleAuthProvider.credential(
        idToken: cuenta.authentication.idToken,
      );
    } on GoogleSignInException catch (e) {
      if (e.code == GoogleSignInExceptionCode.canceled) {
        throw const SesionCancelada();
      }
      throw ErrorDeSesion(
        'No se pudo entrar con Google (${e.description ?? e.code.name}).',
      );
    }
  }

  Future<({AuthCredential credencial, String codigo, String? nombre})>
  _credencialApple() async {
    if (!esIOS) {
      throw const ErrorDeSesion('Entrar con Apple solo está en iPhone y iPad.');
    }
    final nonce = _nonce();
    try {
      final apple = await SignInWithApple.getAppleIDCredential(
        scopes: [
          AppleIDAuthorizationScopes.email,
          AppleIDAuthorizationScopes.fullName,
        ],
        nonce: sha256.convert(utf8.encode(nonce)).toString(),
      );
      final nombre = [
        apple.givenName,
        apple.familyName,
      ].where((p) => p != null && p.isNotEmpty).join(' ');
      return (
        credencial: OAuthProvider('apple.com')
            .credential(idToken: apple.identityToken, rawNonce: nonce),
        codigo: apple.authorizationCode,
        nombre: nombre.isEmpty ? null : nombre,
      );
    } on SignInWithAppleAuthorizationException catch (e) {
      if (e.code == AuthorizationErrorCode.canceled) {
        throw const SesionCancelada();
      }
      throw ErrorDeSesion('No se pudo entrar con Apple (${e.code.name}).');
    }
  }

  static String _nonce([int largo = 32]) {
    const letras =
        '0123456789ABCDEFGHIJKLMNOPQRSTUVXYZabcdefghijklmnopqrstuvwxyz-._';
    final azar = Random.secure();
    return List.generate(
      largo,
      (_) => letras[azar.nextInt(letras.length)],
    ).join();
  }

  static UsuarioSesion? _aSesion(User? usuario) => usuario == null
      ? null
      : UsuarioSesion(
          uid: usuario.uid,
          esInvitado: usuario.isAnonymous,
          nombre: usuario.displayName,
          correo: usuario.email,
          proveedores: [
            for (final p in usuario.providerData)
              if (p.providerId == 'google.com')
                ProveedorSesion.google
              else if (p.providerId == 'apple.com')
                ProveedorSesion.apple,
          ],
        );

  static String _mensaje(FirebaseAuthException e, String que) =>
      switch (e.code) {
        'operation-not-allowed' =>
          'Ese método de acceso está apagado en Firebase '
              '(Authentication → Método de acceso).',
        'network-request-failed' =>
          'Sin conexión. Revisa tu internet e inténtalo otra vez.',
        'user-disabled' => 'Esta cuenta está desactivada.',
        'requires-recent-login' =>
          'Por seguridad, vuelve a entrar con tu cuenta e inténtalo otra vez.',
        _ => 'No se pudo $que (${e.code}).',
      };
}
