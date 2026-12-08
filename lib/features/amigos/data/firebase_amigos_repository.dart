import 'dart:math';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_database/firebase_database.dart';

import '../domain/amigos_repository.dart';
import '../domain/perfil_publico.dart';

/// Amigos en Firestore:
/// - `publicos/{uid}`: lo que ven los demás.
/// - `codigos/{codigo}`: `{uid}`, para agregar con código.
/// - `amistades/{a_b}`: `{uids, de, aceptada}` (un documento para los dos).
/// - `likes/{para}/de/{de}`: un me gusta por persona.
/// - `reportes/{id}`: nombres o trucks reportados.
class FirebaseAmigosRepository implements AmigosRepository {
  FirebaseAmigosRepository({required FirebaseFirestore firestore, Random? azar})
    : _db = firestore,
      _azar = azar ?? Random();

  final FirebaseFirestore _db;
  final Random _azar;

  CollectionReference<Map<String, dynamic>> get _publicos =>
      _db.collection('publicos');

  @override
  Future<String> publicar(PerfilPublico perfil) async {
    var codigo = perfil.codigo;
    if (codigo.isEmpty) {
      final actual = await _publicos.doc(perfil.uid).get();
      codigo = (actual.data()?['codigo'] as String?) ?? '';
    }
    if (codigo.isEmpty) codigo = await _nuevoCodigo(perfil);
    await _publicos.doc(perfil.uid).set({
      ...perfil.copyWith(codigo: codigo).toJson(),
      'actualizado': FieldValue.serverTimestamp(),
    });
    return codigo;
  }

  /// Tres letras del nombre y cuatro números, que nadie más tenga.
  Future<String> _nuevoCodigo(PerfilPublico perfil) async {
    final letras = perfil.nombre
        .toUpperCase()
        .replaceAll(RegExp('[^A-Z]'), '')
        .padRight(3, 'X')
        .substring(0, 3);
    for (var intento = 0; intento < 8; intento++) {
      final codigo = '$letras-${1000 + _azar.nextInt(9000)}';
      final ref = _db.collection('codigos').doc(codigo);
      final libre = await _db.runTransaction((t) async {
        final doc = await t.get(ref);
        if (doc.exists) return false;
        t.set(ref, {'uid': perfil.uid});
        return true;
      });
      if (libre) return codigo;
    }
    throw StateError('No se pudo crear un código.');
  }

  @override
  Stream<PerfilPublico?> perfil(String uid) =>
      _publicos.doc(uid).snapshots().map((s) {
        final datos = s.data();
        return datos == null ? null : PerfilPublico.fromJson(datos);
      });

  @override
  Future<String?> buscarCodigo(String codigo) async {
    final limpio = codigo.trim().toUpperCase();
    if (limpio.isEmpty) return null;
    final doc = await _db.collection('codigos').doc(limpio).get();
    return doc.data()?['uid'] as String?;
  }

  @override
  Future<void> pedirAmistad({required String de, required String para}) {
    final uids = [de, para]..sort();
    return _db.collection('amistades').doc(Amistad.idPara(de, para)).set({
      'uids': uids,
      'de': de,
      'aceptada': false,
    });
  }

  @override
  Future<void> aceptar({required String yo, required String otro}) => _db
      .collection('amistades')
      .doc(Amistad.idPara(yo, otro))
      .update({'aceptada': true});

  @override
  Future<void> quitar({required String yo, required String otro}) =>
      _db.collection('amistades').doc(Amistad.idPara(yo, otro)).delete();

  @override
  Stream<List<Amistad>> amistades(String uid) => _db
      .collection('amistades')
      .where('uids', arrayContains: uid)
      .snapshots()
      .map((s) => [for (final d in s.docs) Amistad.fromJson(d.data())]);

  @override
  Future<void> darLike({required String de, required String para}) => _db
      .collection('likes')
      .doc(para)
      .collection('de')
      .doc(de)
      .set({'t': FieldValue.serverTimestamp()});

  @override
  Stream<int> likes(String uid) => _db
      .collection('likes')
      .doc(uid)
      .collection('de')
      .snapshots()
      .map((s) => s.size);

  @override
  Future<void> reportar({
    required String de,
    required String para,
    required String motivo,
  }) => _db.collection('reportes').add({
    'de': de,
    'para': para,
    'motivo': motivo,
    't': FieldValue.serverTimestamp(),
  });
}

/// Presencia e invitaciones en Realtime Database:
/// - `presencia/{uid}`: `{en, j, t}`; al desconectarse queda `en: false`.
/// - `invitaciones/{para}/{de}`: `{nombre, sala, t}`.
class FirebasePresenciaRepository implements PresenciaRepository {
  FirebasePresenciaRepository({required FirebaseDatabase database})
    : _db = database;

  final FirebaseDatabase _db;

  @override
  Future<void> conectar(String uid, {String? jugando}) async {
    final ref = _db.ref('presencia/$uid');
    await ref.onDisconnect().set({'en': false, 't': ServerValue.timestamp});
    await ref.set({'en': true, 'j': jugando, 't': ServerValue.timestamp});
  }

  @override
  Stream<Presencia> observar(String uid) =>
      _db.ref('presencia/$uid').onValue.map((ev) {
        final v = ev.snapshot.value;
        if (v is! Map) return const Presencia();
        return Presencia(
          enLinea: v['en'] == true,
          jugando: v['j'] as String?,
          ultimaVez: (v['t'] as num?)?.toInt() ?? 0,
        );
      });

  @override
  Future<void> invitar({
    required String de,
    required String para,
    required String nombre,
    required String sala,
  }) => _db.ref('invitaciones/$para/$de').set({
    'nombre': nombre,
    'sala': sala,
    't': ServerValue.timestamp,
  });

  @override
  Stream<List<Invitacion>> invitaciones(String uid) =>
      _db.ref('invitaciones/$uid').onValue.map((ev) {
        final v = ev.snapshot.value;
        if (v is! Map) return const [];
        return [
          for (final MapEntry(:key, :value) in v.entries)
            if (value is Map)
              (
                de: key as String,
                nombre: (value['nombre'] as String?) ?? 'Tu amigo',
                sala: (value['sala'] as String?) ?? '',
              ),
        ];
      });

  @override
  Future<void> borrarInvitacion({required String uid, required String de}) =>
      _db.ref('invitaciones/$uid/$de').remove();
}
