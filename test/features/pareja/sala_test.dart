import 'package:cocina_max/features/jugador/application/perfil_providers.dart';
import 'package:cocina_max/features/jugador/data/fake_perfil_repository.dart';
import 'package:cocina_max/features/pareja/application/sala_providers.dart';
import 'package:cocina_max/features/pareja/data/fake_sala_repository.dart';
import 'package:cocina_max/features/pareja/domain/sala.dart';
import 'package:cocina_max/features/partida/domain/cocina.dart';
import 'package:cocina_max/features/partida/domain/ingrediente.dart';
import 'package:cocina_max/features/partida/domain/niveles.dart';
import 'package:cocina_max/features/sesion/application/sesion_providers.dart';
import 'package:cocina_max/features/sesion/domain/usuario_sesion.dart';
import 'package:cocina_max/shared/application/errores.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

/// Un "teléfono": su propia sesión, pero la misma sala compartida.
Future<ProviderContainer> _telefono(
  String uid,
  FakeSalaRepository salas,
) async {
  final container = ProviderContainer.test(
    overrides: [
      sesionActualProvider.overrideWith(
        (ref) => Stream.value(UsuarioSesion(uid: uid, esInvitado: true)),
      ),
      perfilRepositoryProvider.overrideWithValue(FakePerfilRepository()),
      salaRepositoryProvider.overrideWithValue(salas),
    ],
  );
  container.listen(salaControllerProvider, (_, _) {});
  container.listen(miUidProvider, (_, _) {});
  await container.read(salaControllerProvider.future);
  await container.read(sesionActualProvider.future);
  return container;
}

Future<void> _pasaElTiempo() => Future<void>.delayed(Duration.zero);

void main() {
  final nivelId = CatalogoNiveles.todos.first.id;

  test('crear, unirse, ponerse listos y empezar', () async {
    final salas = FakeSalaRepository();
    final a = await _telefono('A', salas);
    final b = await _telefono('B', salas);

    final codigo = await a
        .read(salaControllerProvider.notifier)
        .crear(ModoPareja.versus);
    expect(codigo, isNotNull);
    expect(salas.sala(codigo!)!.anfitrion, 'A');

    expect(
      await b.read(salaControllerProvider.notifier).unirse(codigo),
      isTrue,
    );
    await a.read(salaControllerProvider.notifier).listo(codigo, listo: true);
    await b.read(salaControllerProvider.notifier).listo(codigo, listo: true);
    expect(salas.sala(codigo)!.todosListos, isTrue);
    expect(salas.sala(codigo)!.jugadores['B']!.numero, 2);

    await a.read(salaControllerProvider.notifier).empezar(codigo);
    expect(salas.sala(codigo)!.estado, EstadoSala.jugando);
  });

  test('unirse a una sala que no existe deja un mensaje claro', () async {
    final b = await _telefono('B', FakeSalaRepository());

    expect(
      await b.read(salaControllerProvider.notifier).unirse('ZZZZZ'),
      isFalse,
    );
    expect(
      b.read(salaControllerProvider).mensajeDeError,
      'Esa sala no existe.',
    );
  });

  test('una tercera persona no entra a una sala llena', () async {
    final salas = FakeSalaRepository();
    final a = await _telefono('A', salas);
    final b = await _telefono('B', salas);
    final c = await _telefono('C', salas);
    final codigo = (await a
        .read(salaControllerProvider.notifier)
        .crear(ModoPareja.coop))!;
    await b.read(salaControllerProvider.notifier).unirse(codigo);

    expect(
      await c.read(salaControllerProvider.notifier).unirse(codigo),
      isFalse,
    );
    expect(
      c.read(salaControllerProvider).mensajeDeError,
      'Esa sala ya está llena.',
    );
  });

  test(
    'en pareja siempre hay reloj, aunque el nivel sea por clientes',
    () async {
      expect(CatalogoNiveles.porId('centro-3').porClientes, isTrue);
      final a = await _telefono('A', FakeSalaRepository());
      final versus = partidaVersusControllerProvider(
        codigo: 'SALA0',
        semilla: 42,
        nivelId: 'centro-3',
      );
      final coop = partidaCoopControllerProvider(
        codigo: 'SALA0',
        semilla: 42,
        nivelId: 'centro-3',
        anfitrion: true,
      );
      a
        ..listen(versus, (_, _) {})
        ..listen(coop, (_, _) {});
      expect(a.read(versus).nivel.porClientes, isFalse);
      expect(a.read(coop).nivel.porClientes, isFalse);
    },
  );

  test('versus: cada quien juega su cocina y publica su marcador', () async {
    final salas = FakeSalaRepository();
    final a = await _telefono('A', salas);
    final codigo = (await a
        .read(salaControllerProvider.notifier)
        .crear(ModoPareja.versus))!;
    final provider = partidaVersusControllerProvider(
      codigo: codigo,
      semilla: 42,
      nivelId: nivelId,
    );
    a.listen(provider, (_, _) {});

    // Sin mejoras ni power-ups: los dos juegan parejo.
    expect(a.read(provider).powerUps.values.every((n) => n == 0), isTrue);
    a.read(provider.notifier).avanzar(const Duration(milliseconds: 600));

    expect(salas.sala(codigo)!.marcadores['A'], isNotNull);
  });

  test('cooperativo: los toques del invitado llegan al chef 2 del anfitrión '
      'y el invitado ve la cocina del anfitrión', () async {
    final salas = FakeSalaRepository();
    final a = await _telefono('A', salas);
    final b = await _telefono('B', salas);
    final codigo = (await a
        .read(salaControllerProvider.notifier)
        .crear(ModoPareja.coop))!;
    await b.read(salaControllerProvider.notifier).unirse(codigo);

    final anfitrion = partidaCoopControllerProvider(
      codigo: codigo,
      semilla: 9,
      nivelId: nivelId,
      anfitrion: true,
    );
    final invitado = partidaCoopControllerProvider(
      codigo: codigo,
      semilla: 9,
      nivelId: nivelId,
      anfitrion: false,
    );
    a.listen(anfitrion, (_, _) {});
    b.listen(invitado, (_, _) {});

    // Pasa la cuenta regresiva en el teléfono del anfitrión.
    a.read(anfitrion.notifier).avanzar(const Duration(milliseconds: 3100));
    await _pasaElTiempo();

    // Cada uno pone una carne: las dos caen en la plancha del anfitrión.
    b
        .read(invitado.notifier)
        .tocar(
          const ToqueCoop.cocina(AccionCocina.ingrediente(Ingrediente.carne)),
        );
    a
        .read(anfitrion.notifier)
        .tocar(
          const ToqueCoop.cocina(AccionCocina.ingrediente(Ingrediente.carne)),
        );
    await _pasaElTiempo();
    expect(a.read(anfitrion).cocina.plancha.whereType<Coccion>(), hasLength(2));

    // El anfitrión publica y el invitado dibuja lo mismo.
    a.read(anfitrion.notifier).avanzar(const Duration(milliseconds: 150));
    await _pasaElTiempo();
    expect(b.read(invitado), a.read(anfitrion));

    // El invitado no simula por su cuenta.
    final antes = b.read(invitado);
    b.read(invitado.notifier).avanzar(const Duration(seconds: 1));
    expect(b.read(invitado), antes);
  });
}
