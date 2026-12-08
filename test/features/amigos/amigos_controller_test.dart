import 'package:cocina_max/features/amigos/application/amigos_providers.dart';
import 'package:cocina_max/features/amigos/data/fake_amigos_repository.dart';
import 'package:cocina_max/features/amigos/domain/perfil_publico.dart';
import 'package:cocina_max/features/jugador/application/perfil_providers.dart';
import 'package:cocina_max/features/jugador/data/fake_perfil_repository.dart';
import 'package:cocina_max/features/jugador/domain/perfil_jugador.dart';
import 'package:cocina_max/features/pareja/application/sala_providers.dart';
import 'package:cocina_max/features/pareja/data/fake_sala_repository.dart';
import 'package:cocina_max/features/sesion/application/sesion_providers.dart';
import 'package:cocina_max/features/sesion/domain/usuario_sesion.dart';
import 'package:cocina_max/shared/application/errores.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

Future<
  ({
    ProviderContainer container,
    FakeAmigosRepository amigos,
    FakePresenciaRepository presencia,
  })
>
_entorno({bool invitado = false}) async {
  final amigos = FakeAmigosRepository();
  final presencia = FakePresenciaRepository();
  final perfiles = FakePerfilRepository();
  await perfiles.guardar(const PerfilJugador(uid: 'A', nombre: 'Lupita'));
  // Toño ya está en el juego con su código.
  await amigos.publicar(const PerfilPublico(uid: 'B', nombre: 'Toño'));
  final container = ProviderContainer.test(
    overrides: [
      sesionActualProvider.overrideWith(
        (ref) => Stream.value(UsuarioSesion(uid: 'A', esInvitado: invitado)),
      ),
      perfilRepositoryProvider.overrideWithValue(perfiles),
      salaRepositoryProvider.overrideWithValue(FakeSalaRepository()),
      amigosRepositoryProvider.overrideWithValue(amigos),
      presenciaRepositoryProvider.overrideWithValue(presencia),
    ],
  );
  // Los autoDispose tienen que estar observados antes de pedirles algo.
  container.listen(sesionActualProvider, (_, _) {});
  container.listen(perfilProvider, (_, _) {});
  container.listen(amigosControllerProvider, (_, _) {});
  container.listen(misAmistadesProvider, (_, _) {});
  await container.read(sesionActualProvider.future);
  await container.read(perfilProvider.future);
  return (container: container, amigos: amigos, presencia: presencia);
}

String _codigoDe(FakeAmigosRepository amigos, String uid) =>
    amigos.codigos.entries.firstWhere((e) => e.value == uid).key;

void main() {
  test('invitado: no publica ni tiene código', () async {
    final e = await _entorno(invitado: true);
    expect(e.container.read(puedeTenerAmigosProvider), isFalse);
    expect(await e.container.read(miCodigoProvider.future), isNull);
    expect(e.amigos.publicos.containsKey('A'), isFalse);
  });

  test('con cuenta: publica su perfil, saca código y queda en línea', () async {
    final e = await _entorno();
    final codigo = await e.container.read(miCodigoProvider.future);
    expect(codigo, isNotNull);
    expect(e.amigos.publicos['A']!.nombre, 'Lupita');
    expect(e.presencia.presencia['A']!.enLinea, isTrue);
  });

  test('agregar con código manda la solicitud', () async {
    final e = await _entorno();
    final control = e.container.read(amigosControllerProvider.notifier);
    expect(await control.agregar(_codigoDe(e.amigos, 'B')), isTrue);
    final amistades = await e.container.read(misAmistadesProvider.future);
    expect(amistades.single.de, 'A');
    expect(amistades.single.aceptada, isFalse);
  });

  test('si él ya te la había mandado, quedan como amigos', () async {
    final e = await _entorno();
    await e.amigos.pedirAmistad(de: 'B', para: 'A');
    await Future<void>.delayed(Duration.zero);
    final control = e.container.read(amigosControllerProvider.notifier);
    expect(await control.agregar(_codigoDe(e.amigos, 'B')), isTrue);
    await Future<void>.delayed(Duration.zero);
    final amistades = e.container.read(misAmistadesProvider).value!;
    expect(amistades.single.aceptada, isTrue);
  });

  test('código que no existe o el propio: mensaje', () async {
    final e = await _entorno();
    final control = e.container.read(amigosControllerProvider.notifier);
    expect(await control.agregar('NOP-0000'), isFalse);
    expect(
      e.container.read(amigosControllerProvider).mensajeDeError,
      'No encontramos ese código.',
    );
    final mio = await e.container.read(miCodigoProvider.future);
    expect(await control.agregar(mio!), isFalse);
    expect(
      e.container.read(amigosControllerProvider).mensajeDeError,
      'Ese es tu propio código.',
    );
  });

  test('invitar crea una sala y le llega la invitación', () async {
    final e = await _entorno();
    final control = e.container.read(amigosControllerProvider.notifier);
    final sala = await control.invitar('B');
    expect(sala, isNotNull);
    final invitaciones = await e.presencia.invitaciones('B').first;
    expect(invitaciones.single.sala, sala);
    expect(invitaciones.single.nombre, 'Lupita');
  });
}
