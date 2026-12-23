import 'package:cocina_max/features/jugador/application/perfil_providers.dart';
import 'package:cocina_max/features/jugador/data/fake_perfil_repository.dart';
import 'package:cocina_max/features/jugador/domain/apariencia_chef.dart';
import 'package:cocina_max/features/jugador/domain/equipo.dart';
import 'package:cocina_max/features/jugador/domain/perfil_jugador.dart';
import 'package:cocina_max/features/partida/domain/cocina.dart';
import 'package:cocina_max/features/partida/domain/niveles.dart';
import 'package:cocina_max/features/partida/domain/reglas_partida.dart';
import 'package:cocina_max/features/partida/domain/resultado_partida.dart';
import 'package:cocina_max/features/sesion/application/sesion_providers.dart';
import 'package:cocina_max/features/sesion/domain/usuario_sesion.dart';
import 'package:cocina_max/shared/application/errores.dart';
import 'package:cocina_max/shared/application/metricas_providers.dart';
import 'package:cocina_max/shared/metricas/metricas.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

/// Anota lo que se mandaría a Analytics.
class _MetricasAnotadas extends MetricasMudas {
  final eventos = <String>[];

  @override
  void finPartida({
    required String nivel,
    required String modo,
    required bool gano,
    required int estrellas,
    required int monedas,
    required int clientes,
    required int comboMaximo,
    required int strikes,
    required int quemados,
    String? motivo,
    bool? retoCumplido,
  }) => eventos.add('fin $nivel $modo gano=$gano estrellas=$estrellas');

  @override
  void tutorialTerminado() => eventos.add('tutorial');

  @override
  void gasto({
    required String cosa,
    required int monedas,
    String moneda = 'monedas',
  }) => eventos.add('gasto $cosa $monedas $moneda');
}

Future<ProviderContainer> _entorno(
  FakePerfilRepository perfiles, {
  Metricas metricas = const MetricasMudas(),
}) async {
  final container = ProviderContainer.test(
    overrides: [
      metricasProvider.overrideWithValue(metricas),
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
  test('comprar una pieza guarda el perfil con menos monedas', () async {
    final perfiles = FakePerfilRepository();
    // Nivel 3: ya se abrió la plancha de fonda.
    await perfiles.guardar(
      const PerfilJugador(uid: 'a', xp: 400, monedas: 1000),
    );
    final container = await _entorno(perfiles);
    final progreso = container.read(progresoControllerProvider.notifier);

    expect(
      await progreso.comprarPieza(Equipo.plancha, conChiles: false),
      isTrue,
    );
    final guardado = perfiles.perfil('a')!;
    expect(guardado.monedas, 1000 - 900);
    expect(guardado.equipo[Equipo.plancha], 1);
  });

  test('si no se ha abierto o no alcanza, queda el mensaje', () async {
    final container = await _entorno(FakePerfilRepository());
    final progreso = container.read(progresoControllerProvider.notifier);

    expect(
      await progreso.comprarPieza(Equipo.plancha, conChiles: true),
      isFalse,
    );
    expect(
      container.read(progresoControllerProvider).mensajeDeError,
      'Te faltan chiles de oro.',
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
    final ganado = container.read(ultimaRecompensaProvider)!.recompensa;
    expect(ganado.monedas, 95);
    expect(ganado.estrellasNuevas, greaterThan(0));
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

  test('Analytics se entera de compras, partidas y del tutorial', () async {
    final metricas = _MetricasAnotadas();
    final container = await _entorno(
      FakePerfilRepository(),
      metricas: metricas,
    );
    final progreso = container.read(progresoControllerProvider.notifier);
    final tutorial = CatalogoNiveles.todos.first;
    final ganada = ReglasPartida.inicial(tutorial, semilla: 3).copyWith(
      monedas: 95,
      resultado: const ResultadoPartida.victoria(estrellas: 1),
    );

    await progreso.comprarPowerUp(PowerUp.fuegoRapido);
    // Todavía no se abre con el nivel 1: no se gasta nada.
    await progreso.comprarPieza(Equipo.plancha, conChiles: false);
    await progreso.registrarPartida(ganada);
    await Future<void>.delayed(Duration.zero); // llega el perfil guardado
    await progreso.registrarPartida(ganada); // el tutorial cuenta una vez

    expect(metricas.eventos, [
      'gasto powerup_fuegoRapido 150 monedas',
      'fin ${tutorial.id} aventura gano=true estrellas=1',
      'tutorial',
      'fin ${tutorial.id} aventura gano=true estrellas=1',
    ]);
  });
}
