import 'package:cocina_max/features/partida/domain/cocina.dart';
import 'package:cocina_max/features/partida/domain/estado_partida.dart';
import 'package:cocina_max/features/partida/domain/ingrediente.dart';
import 'package:cocina_max/features/partida/domain/niveles.dart';
import 'package:cocina_max/features/partida/domain/reglas_cocina.dart';
import 'package:cocina_max/features/partida/domain/reglas_partida.dart';
import 'package:cocina_max/features/partida/presentation/escena/escena_partida.dart';
import 'package:cocina_max/features/partida/presentation/escena/estaciones.dart';
import 'package:cocina_max/features/partida/presentation/escena/geometria.dart';
import 'package:cocina_max/features/partida/presentation/escena/zona_calle.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

Widget _escena(EstadoPartida estado) => MaterialApp(
  home: Scaffold(
    body: SizedBox(
      width: 844,
      height: 390,
      child: EscenaPartida(
        estado: estado,
        acciones: AccionesPartida(tocar: (_) {}, powerUp: (_) {}),
      ),
    ),
  ),
);

void main() {
  testWidgets('la carne vuela a la parrilla y aparece hasta que llega', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(844, 390);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    final antes = ReglasPartida.inicial(
      CatalogoNiveles.todos.first,
      semilla: 1,
      conCuentaRegresiva: false,
    ).copyWith(siguienteClienteEn: 999);
    final despues = ReglasCocina.tocar(
      antes,
      const AccionCocina.ingrediente(Ingrediente.carne),
    );
    expect(despues.cocina.plancha.first, isNotNull);

    await tester.pumpWidget(_escena(antes));
    await tester.pumpWidget(_escena(despues));
    await tester.pump(const Duration(milliseconds: 16));
    // Va en el aire: la parrilla todavía no la dibuja.
    expect(find.byType(EnLaPlancha), findsNothing);

    await tester.pump(const Duration(milliseconds: 400));
    expect(find.byType(EnLaPlancha), findsOneWidget);
  });

  testWidgets('el cliente que paga se va caminando contento', (tester) async {
    tester.view.physicalSize = const Size(844, 390);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    final base = ReglasPartida.inicial(
      CatalogoNiveles.todos.first,
      semilla: 1,
      conCuentaRegresiva: false,
    ).copyWith(siguienteClienteEn: 999);
    final conCliente = ReglasPartida.avanzar(
      base.copyWith(siguienteClienteEn: .01),
      .02,
    ).copyWith(siguienteClienteEn: 999);
    final cliente = conCliente.clientes.single;
    final pagado = ReglasPartida.servirHamburguesa(conCliente, cliente.id);
    expect(pagado.clientes, isEmpty);

    await tester.pumpWidget(_escena(conCliente));
    await tester.pump(const Duration(seconds: 1));
    expect(find.byType(ClienteEnBanqueta), findsOneWidget);

    await tester.pumpWidget(_escena(pagado));
    await tester.pump(const Duration(milliseconds: 100));
    expect(find.byType(ClienteEnBanqueta), findsNothing);
    expect(find.byType(ClienteSaliendo), findsOneWidget);

    // Se va mordiendo su comida (1.35 s).
    await tester.pump(const Duration(milliseconds: 1400));
    expect(find.byType(ClienteSaliendo), findsNothing);
  });
}
