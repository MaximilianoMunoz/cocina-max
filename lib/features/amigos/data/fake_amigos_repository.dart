import 'dart:async';

import '../domain/amigos_repository.dart';
import '../domain/perfil_publico.dart';

/// Amigos en memoria, para pruebas.
class FakeAmigosRepository implements AmigosRepository {
  final publicos = <String, PerfilPublico>{};
  final codigos = <String, String>{};
  final _amistades = <String, Amistad>{};
  final _likes = <String, Set<String>>{};
  final reportes = <String>[];
  final _cambios = StreamController<void>.broadcast();

  @override
  Future<String> publicar(PerfilPublico perfil) async {
    var codigo = perfil.codigo.isNotEmpty
        ? perfil.codigo
        : (publicos[perfil.uid]?.codigo ?? '');
    if (codigo.isEmpty) {
      codigo = 'MAX-${1000 + codigos.length}';
      codigos[codigo] = perfil.uid;
    }
    publicos[perfil.uid] = perfil.copyWith(codigo: codigo);
    _cambios.add(null);
    return codigo;
  }

  Stream<T> _vigilar<T>(T Function() leer) async* {
    yield leer();
    yield* _cambios.stream.map((_) => leer());
  }

  @override
  Stream<PerfilPublico?> perfil(String uid) => _vigilar(() => publicos[uid]);

  @override
  Future<String?> buscarCodigo(String codigo) async =>
      codigos[codigo.trim().toUpperCase()];

  @override
  Future<void> pedirAmistad({required String de, required String para}) async {
    _amistades[Amistad.idPara(de, para)] = Amistad(
      uids: [de, para]..sort(),
      de: de,
    );
    _cambios.add(null);
  }

  @override
  Future<void> aceptar({required String yo, required String otro}) async {
    final id = Amistad.idPara(yo, otro);
    final a = _amistades[id];
    if (a != null) _amistades[id] = a.copyWith(aceptada: true);
    _cambios.add(null);
  }

  @override
  Future<void> quitar({required String yo, required String otro}) async {
    _amistades.remove(Amistad.idPara(yo, otro));
    _cambios.add(null);
  }

  @override
  Stream<List<Amistad>> amistades(String uid) => _vigilar(
    () => [
      for (final a in _amistades.values)
        if (a.uids.contains(uid)) a,
    ],
  );

  @override
  Future<void> darLike({required String de, required String para}) async {
    (_likes[para] ??= {}).add(de);
    _cambios.add(null);
  }

  @override
  Stream<int> likes(String uid) => _vigilar(() => _likes[uid]?.length ?? 0);

  @override
  Future<void> reportar({
    required String de,
    required String para,
    required String motivo,
  }) async => reportes.add('$de→$para: $motivo');
}

/// Presencia en memoria, para pruebas.
class FakePresenciaRepository implements PresenciaRepository {
  final presencia = <String, Presencia>{};
  final _invitaciones = <String, List<Invitacion>>{};
  final _cambios = StreamController<void>.broadcast();

  Stream<T> _vigilar<T>(T Function() leer) async* {
    yield leer();
    yield* _cambios.stream.map((_) => leer());
  }

  @override
  Future<void> conectar(String uid, {String? jugando}) async {
    presencia[uid] = Presencia(enLinea: true, jugando: jugando);
    _cambios.add(null);
  }

  @override
  Stream<Presencia> observar(String uid) =>
      _vigilar(() => presencia[uid] ?? const Presencia());

  @override
  Future<void> invitar({
    required String de,
    required String para,
    required String nombre,
    required String sala,
  }) async {
    (_invitaciones[para] ??= []).add((de: de, nombre: nombre, sala: sala));
    _cambios.add(null);
  }

  @override
  Stream<List<Invitacion>> invitaciones(String uid) =>
      _vigilar(() => [...?_invitaciones[uid]]);

  @override
  Future<void> borrarInvitacion({
    required String uid,
    required String de,
  }) async {
    _invitaciones[uid]?.removeWhere((i) => i.de == de);
    _cambios.add(null);
  }
}
