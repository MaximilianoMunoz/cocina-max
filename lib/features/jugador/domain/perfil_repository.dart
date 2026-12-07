import 'perfil_jugador.dart';

/// Dónde vive el progreso del jugador. Real: Firestore
/// (`FirestorePerfilRepository`); tests: `FakePerfilRepository`.
abstract interface class PerfilRepository {
  /// Emite el perfil y cada cambio; `null` si todavía no existe.
  Stream<PerfilJugador?> observar(String uid);

  Future<void> guardar(PerfilJugador perfil);

  /// Borra el perfil (al borrar la cuenta).
  Future<void> borrar(String uid);
}
