import 'package:cocina_max/features/jugador/application/perfil_providers.dart';
import 'package:cocina_max/features/jugador/data/fake_perfil_repository.dart';
import 'package:cocina_max/features/jugador/domain/apariencia_chef.dart';
import 'package:cocina_max/features/jugador/domain/perfil_jugador.dart';
import 'package:cocina_max/features/partida/domain/niveles.dart';
import 'package:cocina_max/features/partida/domain/reglas_partida.dart';
import 'package:cocina_max/features/partida/domain/resultado_partida.dart';
import 'package:cocina_max/features/sesion/application/sesion_providers.dart';
import 'package:cocina_max/features/sesion/domain/usuario_sesion.dart';
import 'package:cocina_max/shared/application/errores.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

Future<ProviderContainer> _entorno(FakePerfilRepository perfiles) async {
  final container = ProviderContainer.test(
    overrides: [
      sesionActualProvider.overrideWith(
        (ref) => Stream.value(const UsuarioSesion(uid: 'a', esInvitado: true)),
      ),
      perfilRepositoryProvider.overrideWithValue(perfiles),
    ],
  );
  container.listen(progresoControllerProvider, (_, _) {});
  await container.read(progresoControllerProvider.future);
  return container;
}

void main() {
  test('comprar una mejora guarda el perfil con menos monedas', () async {
    final perfiles = FakePerfilRepository();
    final container = await _entorno(perfiles);
    final progreso = container.read(progresoControllerProvider.notifier);

    expect(await progreso.comprarMejora(Mejora.plancha), isTrue);
    final guardado = perfiles.perfil('a')!;
    expect(guardado.monedas, 300 - 150);
    expect(guardado.mejoras[Mejora.plancha], 1);
  });

  test('si no alcanza, el mensaje queda listo para la pantalla', () async {
    final container = await _entorno(FakePerfilRepository());
    final progreso = container.read(progresoControllerProvider.notifier);

    expect(await progreso.comprarMejora(Mejora.lugarPlancha), isFalse);
    expect(
      container.read(progresoControllerProvider).mensajeDeError,
      'Te faltan monedas para esta mejora.',
    );
  });

  test('registrar una partida suma monedas y deja la recompensa', () async {
    final perfiles = FakePerfilRepository();
    final container = await _entorno(perfiles);
    final partida =
        ReglasPartida.inicial(CatalogoNiveles.todos.first, semilla: 3).copyWith(
          monedas: 95,
          clientesAtendidos: 4,
          resultado: const ResultadoPartida.victoria(estrellas: 1),
        );

    await container
        .read(progresoControllerProvider.notifier)
        .registrarPartida(partida);

    final guardado = perfiles.perfil('a')!;
    expect(guardado.monedas, 300 + 95);
    expect(guardado.estrellas[CatalogoNiveles.todos.first.id], 1);
    expect(container.read(ultimaRecompensaProvider), contains('+\$95'));
    expect(container.read(ultimaRecompensaProvider), contains('estrella'));
  });

  test(
    'guardar el chef sin nombre usa "Max" y marca el chef como creado',
    () async {
      final perfiles = FakePerfilRepository();
      final container = await _entorno(perfiles);

      await container
          .read(progresoControllerProvider.notifier)
          .guardarChef(
            apariencia: AparienciaChef.ejemplos.values.last,
            nombre: '   ',
          );

      final guardado = perfiles.perfil('a')!;
      expect(guardado.nombre, 'Max');
      expect(guardado.chefCreado, isTrue);
      expect(guardado.apariencia, AparienciaChef.ejemplos.values.last);
    },
  );
}
