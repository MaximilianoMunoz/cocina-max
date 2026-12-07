import 'dart:convert';
import 'dart:math';

import 'package:firebase_database/firebase_database.dart';

import '../../partida/domain/estado_partida.dart';
import '../domain/sala.dart';
import '../domain/sala_repository.dart';

/// Salas en Firebase Realtime Database, en `salas/{codigo}`.
///
/// La partida del cooperativo y los toques viajan como texto JSON: la base
/// de datos borra los `null` y las listas vacías, y la cocina tiene lugares
/// vacíos (`null`) que deben conservarse.
class RtdbSalaRepository implements SalaRepository {
  RtdbSalaRepository({required this._db, Random? azar})
    : _azar = azar ?? Random.secure();

  final FirebaseDatabase _db;
  final Random _azar;

  DatabaseReference _sala(String codigo) => _db.ref('salas/$codigo');

  static Object? _json(Object? v) => switch (v) {
    Map() => {for (final e in v.entries) e.key.toString(): _json(e.value)},
    List() => [for (final x in v) _json(x)],
    _ => v,
  };

  String _codigoNuevo() => List.generate(
    5,
    (_) => alfabetoCodigo[_azar.nextInt(alfabetoCodigo.length)],
  ).join();

  @override
  Future<String> crear({
    required JugadorSala anfitrion,
    required ModoPareja modo,
    required String nivelId,
  }) async {
    for (var intento = 0; intento < 6; intento++) {
      final codigo = _codigoNuevo();
      final sala = Sala(
        codigo: codigo,
        anfitrion: anfitrion.uid,
        modo: modo,
        nivelId: nivelId,
        jugadores: {anfitrion.uid: anfitrion.copyWith(numero: 1)},
      );
      final resultado = await _sala(codigo).runTransaction(
        (actual) => actual == null
            ? Transaction.success({
                ...sala.toJson(),
                'creada': ServerValue.timestamp,
              })
            : Transaction.abort(),
      );
      if (resultado.committed) {
        await marcarConectado(codigo, anfitrion.uid);
        return codigo;
      }
    }
    throw const ErrorDeSala('No se pudo crear la sala. Inténtalo otra vez.');
  }

  @override
  Future<void> unirse(String codigo, JugadorSala jugador) async {
    final snap = await _sala(codigo).get();
    if (!snap.exists) {
      throw const ErrorDeSala('Esa sala no existe. Revisa el código.');
    }
    final sala = Sala.fromJson(_json(snap.value)! as Map<String, dynamic>);
    final yaEstaba = sala.jugadores.containsKey(jugador.uid);
    if (!yaEstaba && sala.llena) {
      throw const ErrorDeSala('Esa sala ya está llena.');
    }
    if (!yaEstaba && sala.estado != EstadoSala.esperando) {
      throw const ErrorDeSala('Esa partida ya empezó.');
    }
    if (!yaEstaba) {
      await _sala(codigo)
          .child('jugadores/${jugador.uid}')
          .set(jugador.copyWith(numero: 2).toJson());
    }
    await marcarConectado(codigo, jugador.uid);
  }

  @override
  Stream<Sala?> observar(String codigo) => _sala(codigo).onValue.map((e) {
    final valor = e.snapshot.value;
    return valor == null
        ? null
        : Sala.fromJson(_json(valor)! as Map<String, dynamic>);
  });

  @override
  Future<void> ponerListo(String codigo, String uid, {required bool listo}) =>
      _sala(codigo).child('jugadores/$uid/listo').set(listo);

  @override
  Future<void> configurar(
    String codigo, {
    required ModoPareja modo,
    required String nivelId,
  }) => _sala(codigo).update({'modo': modo.name, 'nivelId': nivelId});

  @override
  Future<void> empezar(String codigo, {required int semilla}) => _sala(codigo)
      .update({
        'semilla': semilla,
        'estado': EstadoSala.jugando.name,
        'marcadores': null,
        'emotes': null,
        'partida': null,
        'toques': null,
      });

  @override
  Future<void> reiniciar(String codigo) async {
    final snap = await _sala(codigo).child('jugadores').get();
    final uids = (_json(snap.value) as Map<String, dynamic>?)?.keys ?? [];
    await _sala(codigo).update({
      'estado': EstadoSala.esperando.name,
      for (final uid in uids) 'jugadores/$uid/listo': false,
    });
  }

  @override
  Future<void> salir(String codigo, String uid) async {
    final snap = await _sala(codigo).child('anfitrion').get();
    if (snap.value == uid) {
      await _sala(codigo).remove();
    } else {
      await _sala(codigo).child('jugadores/$uid').remove();
    }
  }

  @override
  Future<void> publicarMarcador(
    String codigo,
    String uid,
    MarcadorVersus marcador,
  ) => _sala(codigo).child('marcadores/$uid').set(marcador.toJson());

  @override
  Future<void> mandarEmote(String codigo, String uid, Emote emote) =>
      _sala(codigo)
          .child('emotes/$uid')
          .set({'emote': emote.name, 'momento': ServerValue.timestamp});

  @override
  Future<void> publicarPartida(String codigo, EstadoPartida partida) =>
      _sala(codigo).child('partida').set(jsonEncode(partida.toJson()));

  @override
  Stream<EstadoPartida?> observarPartida(String codigo) =>
      _sala(codigo).child('partida').onValue.map((e) {
        final valor = e.snapshot.value;
        return valor is String
            ? EstadoPartida.fromJson(jsonDecode(valor) as Map<String, dynamic>)
            : null;
      });

  @override
  Future<void> mandarToque(String codigo, ToqueCoop toque) =>
      _sala(codigo).child('toques').push().set(jsonEncode(toque.toJson()));

  @override
  Stream<ToqueCoop> recibirToques(String codigo) =>
      _sala(codigo)
          .child('toques')
          .onChildAdded
          .where((e) => e.snapshot.value is String)
          .map((e) {
            e.snapshot.ref.remove();
            return ToqueCoop.fromJson(
              jsonDecode(e.snapshot.value! as String) as Map<String, dynamic>,
            );
          });

  @override
  Stream<bool> conectado() =>
      _db.ref('.info/connected').onValue.map((e) => e.snapshot.value == true);

  @override
  Future<void> marcarConectado(String codigo, String uid) async {
    final ref = _sala(codigo).child('jugadores/$uid/conectado');
    await ref.onDisconnect().set(false);
    await ref.set(true);
  }
}
