import 'package:cocina_max/features/partida/application/partida_controller.dart';
import 'package:cocina_max/features/partida/domain/cliente_en_fila.dart';
import 'package:cocina_max/features/partida/domain/cocina.dart';
import 'package:cocina_max/features/partida/domain/config_partida.dart';
import 'package:cocina_max/features/partida/domain/ingrediente.dart';
import 'package:cocina_max/features/partida/domain/nivel.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

const _nivel = Nivel(
  id: 'prueba-1',
  colonia: 'Prueba',
  numero: 1,
  metas: [50, 100, 150],
  ingredientes: [
    Ingrediente.panArriba,
    Ingrediente.panAbajo,
    Ingrediente.carne,
  ],
  clientes: [TipoCliente.abuelito],
);

ProviderContainer _entorno({Map<PowerUp, int> powerUps = const {}}) {
  final container = ProviderContainer.test(
    overrides: [semillaPartidaProvider.overrideWithValue(7)],
  );
  container
      .read(partidaElegidaProvider.notifier)
      .elegir(ConfigPartida(nivel: _nivel, powerUps: powerUps));
  // El controller es autoDispose: en la app lo mantiene viva la pantalla.
  container.listen(partidaControllerProvider, (_, _) {});
  return container;
}

void main() {
  test('primero corre la cuenta regresiva y luego el reloj', () {
    final container = _entorno();
    final partida = container.read(partidaControllerProvider.notifier);
    partida.avanzar(const Duration(seconds: 3));
    expect(container.read(partidaControllerProvider).segundosRestantes, 60);
    partida.avanzar(const Duration(seconds: 1));

    final estado = container.read(partidaControllerProvider);
    expect(estado.segundosRestantes, 59);
    expect(estado.clientes, hasLength(1));
  });

  test('los toques se cumplen en el momento', () {
    final container = _entorno();
    final partida = container.read(partidaControllerProvider.notifier);
    partida.avanzar(const Duration(seconds: 3));
    partida.tocar(const AccionCocina.ingrediente(Ingrediente.carne));
    partida.tocar(const AccionCocina.plancha(1));

    final plancha = container.read(partidaControllerProvider).cocina.plancha;
    expect(plancha.whereType<Coccion>(), hasLength(2));
  });

  test('usa los power-ups que se eligieron en la pre-partida', () {
    final container = _entorno(powerUps: {PowerUp.fuegoRapido: 1});
    final partida = container.read(partidaControllerProvider.notifier);
    partida.avanzar(const Duration(seconds: 3));
    partida.usarPowerUp(PowerUp.fuegoRapido);

    final estado = container.read(partidaControllerProvider);
    expect(estado.powerUps[PowerUp.fuegoRapido], 0);
    expect(estado.fuegoRapidoRestante, greaterThan(0));
  });

  test('reiniciar empieza otra partida desde cero', () {
    final container = _entorno();
    final partida = container.read(partidaControllerProvider.notifier);
    partida.avanzar(const Duration(seconds: 13));
    expect(container.read(partidaControllerProvider).segundosRestantes, 50);

    partida.reiniciar();

    final estado = container.read(partidaControllerProvider);
    expect(estado.segundosRestantes, 60);
    expect(estado.segundosCuenta, 3);
    expect(estado.clientes, isEmpty);
  });
}
