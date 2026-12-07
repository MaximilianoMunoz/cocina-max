import 'package:cocina_max/features/partida/application/partida_controller.dart';
import 'package:cocina_max/features/partida/domain/cliente_en_fila.dart';
import 'package:cocina_max/features/partida/domain/ingrediente.dart';
import 'package:cocina_max/features/partida/domain/nivel.dart';
import 'package:cocina_max/features/partida/domain/pedido.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

const _nivel = Nivel(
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

ProviderContainer _entorno() {
  final container = ProviderContainer.test(
    overrides: [
      nivelActualProvider.overrideWithValue(_nivel),
      semillaPartidaProvider.overrideWithValue(7),
    ],
  );
  // El controller es autoDispose: en la app lo mantiene viva la pantalla.
  container.listen(partidaControllerProvider, (_, _) {});
  return container;
}

void main() {
  test('avanzar mueve el reloj y hace llegar clientes', () {
    final container = _entorno();
    container
        .read(partidaControllerProvider.notifier)
        .avanzar(const Duration(seconds: 1));

    final estado = container.read(partidaControllerProvider);
    expect(estado.segundosRestantes, 89);
    expect(estado.clientes, hasLength(1));
  });

  test('entregar el pedido correcto suma monedas', () {
    final container = _entorno();
    final partida = container.read(partidaControllerProvider.notifier);
    partida.avanzar(const Duration(seconds: 1));
    final cliente = container.read(partidaControllerProvider).clientes.single;

    partida.entregar(
      clienteId: cliente.id,
      plato: Plato(capas: cliente.pedido.capas, extras: cliente.pedido.extras),
    );

    expect(container.read(partidaControllerProvider).monedas, greaterThan(0));
  });

  test('reiniciar empieza otra partida desde cero', () {
    final container = _entorno();
    final partida = container.read(partidaControllerProvider.notifier);
    partida.avanzar(const Duration(seconds: 10));
    expect(container.read(partidaControllerProvider).segundosRestantes, 80);

    partida.reiniciar();

    final estado = container.read(partidaControllerProvider);
    expect(estado.segundosRestantes, 90);
    expect(estado.clientes, isEmpty);
  });
}
