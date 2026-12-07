import 'package:cloud_firestore/cloud_firestore.dart';

import '../domain/perfil_jugador.dart';
import '../domain/perfil_repository.dart';

/// Perfiles en `perfiles/{uid}`. Firestore guarda una copia local, así que
/// el progreso también se guarda sin internet y se sube al volver.
class FirestorePerfilRepository implements PerfilRepository {
  const FirestorePerfilRepository({required this._firestore});

  final FirebaseFirestore _firestore;

  DocumentReference<Map<String, dynamic>> _doc(String uid) =>
      _firestore.collection('perfiles').doc(uid);

  @override
  Stream<PerfilJugador?> observar(String uid) =>
      _doc(uid).snapshots().map((snap) {
        final datos = snap.data();
        return datos == null
            ? null
            : PerfilJugador.fromJson({...datos, 'uid': uid});
      });

  @override
  Future<void> guardar(PerfilJugador perfil) => _doc(perfil.uid)
      .set({...perfil.toJson(), 'actualizado': FieldValue.serverTimestamp()});

  @override
  Future<void> borrar(String uid) => _doc(uid).delete();
}
