import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../app/firebase/firebase_providers.dart';
import '../../../shared/application/errores.dart';
import '../../jugador/application/perfil_providers.dart';
import '../../jugador/domain/reglas_progreso.dart';
import '../../pareja/application/sala_providers.dart';
import '../../pareja/domain/sala.dart';
import '../../sesion/application/sesion_providers.dart';
import '../data/firebase_amigos_repository.dart';
import '../domain/amigos_repository.dart';
import '../domain/perfil_publico.dart';

part 'amigos_providers.g.dart';

@Riverpod(keepAlive: true)
AmigosRepository amigosRepository(Ref ref) =>
    FirebaseAmigosRepository(firestore: ref.watch(firebaseFirestoreProvider));

@Riverpod(keepAlive: true)
PresenciaRepository presenciaRepository(Ref ref) =>
    FirebasePresenciaRepository(database: ref.watch(firebaseDatabaseProvider));

/// Tener amigos pide haber entrado con Google o Apple.
@riverpod
bool puedeTenerAmigos(Ref ref) {
  final sesion = ref.watch(sesionActualProvider).value;
  return sesion != null && !sesion.esInvitado;
}

/// Publica lo que los amigos ven (nombre, nivel, chef, truck y menús) cada
/// vez que cambia el perfil, y lo marca en línea. Regresa su código para
/// que lo agreguen. La app lo observa desde la raíz.
@Riverpod(keepAlive: true)
Future<String?> miCodigo(Ref ref) async {
  if (!ref.watch(puedeTenerAmigosProvider)) return null;
  final perfil = ref.watch(perfilProvider).value;
  if (perfil == null) return null;
  final publico = PerfilPublico(
    uid: perfil.uid,
    nombre: perfil.nombre,
    nivel: ReglasProgreso.nivelJugador(perfil),
    chef: perfil.apariencia,
    truck: perfil.truck,
    menus: perfil.menus,
  );
  try {
    await ref.read(presenciaRepositoryProvider).conectar(perfil.uid);
    return await ref.read(amigosRepositoryProvider).publicar(publico);
  } on Object {
    return null;
  }
}

/// Mis amistades (aceptadas y solicitudes).
@riverpod
Stream<List<Amistad>> misAmistades(Ref ref) {
  final uid = ref.watch(miUidProvider);
  if (uid == null || !ref.watch(puedeTenerAmigosProvider)) {
    return Stream.value(const []);
  }
  return ref.watch(amigosRepositoryProvider).amistades(uid);
}

/// Cuántas solicitudes de amistad me falta contestar.
@riverpod
int solicitudesPorContestar(Ref ref) {
  final uid = ref.watch(miUidProvider);
  final amistades = ref.watch(misAmistadesProvider).value ?? const [];
  return amistades.where((a) => !a.aceptada && a.de != uid).length;
}

@riverpod
Stream<PerfilPublico?> perfilPublico(Ref ref, String uid) =>
    ref.watch(amigosRepositoryProvider).perfil(uid);

@riverpod
Stream<Presencia> presenciaDe(Ref ref, String uid) =>
    ref.watch(presenciaRepositoryProvider).observar(uid);

@riverpod
Stream<int> likesDe(Ref ref, String uid) =>
    ref.watch(amigosRepositoryProvider).likes(uid);

/// Invitaciones a jugar que me llegaron.
@riverpod
Stream<List<Invitacion>> misInvitaciones(Ref ref) {
  final uid = ref.watch(miUidProvider);
  if (uid == null || !ref.watch(puedeTenerAmigosProvider)) {
    return Stream.value(const []);
  }
  return ref.watch(presenciaRepositoryProvider).invitaciones(uid);
}

/// Agregar, aceptar, quitar, me gusta, reportar e invitar a jugar. El
/// mensaje de error ya redactado queda en `state.mensajeDeError`.
@riverpod
class AmigosController extends _$AmigosController {
  @override
  Future<void> build() async {}

  Future<T?> _hacer<T>(Future<T> Function(String yo) accion) async {
    final link = ref.keepAlive();
    state = const AsyncLoading();
    T? resultado;
    state = await AsyncValue.guard(() async {
      final yo = ref.read(miUidProvider);
      if (yo == null) throw const ErrorDeOperacion('Entra con tu cuenta.');
      try {
        resultado = await accion(yo);
      } on ErrorDeOperacion {
        rethrow;
      } on Object {
        throw const ErrorDeOperacion('No se pudo. Revisa tu conexión.');
      }
    });
    link.close();
    return resultado;
  }

  AmigosRepository get _repo => ref.read(amigosRepositoryProvider);

  /// Manda solicitud al dueño de [codigo].
  Future<bool> agregar(String codigo) async =>
      await _hacer((yo) async {
        final otro = await _repo.buscarCodigo(codigo);
        if (otro == null) {
          throw const ErrorDeOperacion('No encontramos ese código.');
        }
        if (otro == yo) {
          throw const ErrorDeOperacion('Ese es tu propio código.');
        }
        final ya = ref
            .read(misAmistadesProvider)
            .value
            ?.where((a) => a.otro(yo) == otro)
            .firstOrNull;
        if (ya != null) {
          if (ya.aceptada) throw const ErrorDeOperacion('Ya son amigos.');
          if (ya.de == yo) {
            throw const ErrorDeOperacion('Ya le mandaste tu solicitud.');
          }
          // Él ya te la había mandado: quedan como amigos.
          await _repo.aceptar(yo: yo, otro: otro);
          return true;
        }
        await _repo.pedirAmistad(de: yo, para: otro);
        return true;
      }) ??
      false;

  Future<void> aceptar(String otro) =>
      _hacer((yo) => _repo.aceptar(yo: yo, otro: otro));

  Future<void> quitar(String otro) =>
      _hacer((yo) => _repo.quitar(yo: yo, otro: otro));

  Future<void> darLike(String otro) =>
      _hacer((yo) => _repo.darLike(de: yo, para: otro));

  Future<void> reportar(String otro, String motivo) =>
      _hacer((yo) => _repo.reportar(de: yo, para: otro, motivo: motivo));

  /// Crea una sala cooperativa y le manda la invitación; regresa el
  /// código de la sala.
  Future<String?> invitar(String otro) => _hacer((yo) async {
    final codigo = await ref
        .read(salaControllerProvider.notifier)
        .crear(ModoPareja.coop);
    if (codigo == null) {
      throw const ErrorDeOperacion('No se pudo crear la sala.');
    }
    final perfil = ref.read(perfilProvider).value;
    await ref
        .read(presenciaRepositoryProvider)
        .invitar(
          de: yo,
          para: otro,
          nombre: perfil?.nombre ?? 'Tu amigo',
          sala: codigo,
        );
    return codigo;
  });

  /// Acepta una invitación: entra a la sala y la borra.
  Future<bool> unirse(Invitacion invitacion) async =>
      await _hacer((yo) async {
        await ref
            .read(presenciaRepositoryProvider)
            .borrarInvitacion(uid: yo, de: invitacion.de);
        return ref
            .read(salaControllerProvider.notifier)
            .unirse(invitacion.sala);
      }) ??
      false;

  Future<void> ignorar(Invitacion invitacion) => _hacer(
    (yo) => ref
        .read(presenciaRepositoryProvider)
        .borrarInvitacion(uid: yo, de: invitacion.de),
  );
}
