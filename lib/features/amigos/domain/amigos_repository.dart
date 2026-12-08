import 'perfil_publico.dart';

/// Amigos: perfiles públicos, códigos, solicitudes, me gusta, reportes y
/// bloqueos (Firestore).
abstract interface class AmigosRepository {
  /// Publica (o actualiza) lo que los demás ven de [perfil]. Si todavía no
  /// tiene código, se le asigna uno libre y se regresa.
  Future<String> publicar(PerfilPublico perfil);

  Stream<PerfilPublico?> perfil(String uid);

  /// El uid dueño de [codigo], o `null` si no existe.
  Future<String?> buscarCodigo(String codigo);

  Future<void> pedirAmistad({required String de, required String para});

  Future<void> aceptar({required String yo, required String otro});

  /// Rechaza una solicitud o deja de ser amigos.
  Future<void> quitar({required String yo, required String otro});

  /// Mis amistades (aceptadas y pendientes).
  Stream<List<Amistad>> amistades(String uid);

  Future<void> darLike({required String de, required String para});

  Stream<int> likes(String uid);

  Future<void> reportar({
    required String de,
    required String para,
    required String motivo,
  });
}

/// Quién está en línea y las invitaciones a jugar (Realtime Database).
abstract interface class PresenciaRepository {
  /// Marca a [uid] en línea (y qué juega); al desconectarse queda fuera.
  Future<void> conectar(String uid, {String? jugando});

  Stream<Presencia> observar(String uid);

  Future<void> invitar({
    required String de,
    required String para,
    required String nombre,
    required String sala,
  });

  Stream<List<Invitacion>> invitaciones(String uid);

  Future<void> borrarInvitacion({required String uid, required String de});
}
