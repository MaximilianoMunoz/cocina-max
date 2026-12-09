import 'dart:math';

import 'cliente_en_fila.dart';
import 'ingrediente.dart';
import 'nivel.dart';
import 'pedido.dart';

/// Crea clientes y pedidos de forma determinista: la misma semilla y el
/// mismo número de cliente dan siempre el mismo resultado, en cualquier
/// teléfono (así el versus reparte la misma fila a los dos jugadores).
abstract final class GeneradorClientes {
  static ClienteEnFila crear(
    Nivel nivel, {
    required int semilla,
    required int numero,
    required int lugar,
    double factorPaciencia = 1,
  }) {
    final azar = Random(semilla * 7919 + numero);
    final tipo = nivel.clientes[azar.nextInt(nivel.clientes.length)];
    final pedido = _pedido(
      nivel,
      tipo,
      azar,
      sencillo: numero < clientesSencillos,
    );
    final paciencia =
        nivel.pacienciaBaseSegundos * tipo.paciencia * factorPaciencia;
    return ClienteEnFila(
      id: numero,
      lugar: lugar,
      tipo: tipo,
      pedido: pedido,
      pacienciaTotal: paciencia,
      pacienciaRestante: paciencia,
    );
  }

  /// Los primeros clientes de cada partida piden poco (a lo más una cosa
  /// encima y nada aparte), para arrancar sin agobio.
  static const clientesSencillos = 2;

  static Pedido _pedido(
    Nivel nivel,
    TipoCliente tipo,
    Random azar, {
    required bool sencillo,
  }) {
    final menu = nivel.menu;
    final maxRelleno = sencillo
        ? min(1, nivel.maxRellenoExtra)
        : nivel.maxRellenoExtra;
    final rellenos = nivel.ingredientes
        .where((i) => i.esRelleno && !menu.base.contains(i))
        .toList();
    final extrasPosibles = nivel.ingredientes.where((i) => i.esExtra).toList();

    final List<Ingrediente> relleno;
    if (menu != Menu.hamburguesas) {
      // Hot dog: la salchicha y lo que lleve. Tacos: tortillas, carne al
      // pastor y lo que lleven. Sin repetir.
      final cuantos = rellenos.isEmpty ? 0 : azar.nextInt(maxRelleno + 1);
      final opciones = [...rellenos];
      relleno = [
        ...menu == Menu.tacos
            ? const [Ingrediente.tortilla, Ingrediente.carnePastor]
            : const [Ingrediente.salchicha],
        for (var i = 0; i < cuantos && opciones.isNotEmpty; i++)
          opciones.removeAt(azar.nextInt(opciones.length)),
      ];
    } else if (tipo == TipoCliente.luchador) {
      // Siempre doble carne (si es de los primeros, sin queso).
      final conQueso = !sencillo && rellenos.contains(Ingrediente.queso);
      relleno = [
        if (conQueso) Ingrediente.queso,
        Ingrediente.carne,
        if (conQueso) Ingrediente.queso,
        Ingrediente.carne,
      ];
    } else {
      final cuantos = rellenos.isEmpty ? 0 : azar.nextInt(maxRelleno + 1);
      relleno = [
        for (var i = 0; i < cuantos; i++)
          rellenos[azar.nextInt(rellenos.length)],
        Ingrediente.carne,
      ];
    }

    final extras = <Ingrediente>[];
    if (extrasPosibles.isNotEmpty) {
      final cuantos = azar.nextInt(nivel.maxExtras + 1);
      for (var i = 0; i < cuantos; i++) {
        extras.add(extrasPosibles[azar.nextInt(extrasPosibles.length)]);
      }
      if (sencillo) extras.clear();
      // La niña nunca se va sin su agua (aunque sea de las primeras).
      final bebidas = extrasPosibles
          .where((i) => i.estacion == Estacion.bebidas)
          .toList();
      if (tipo == TipoCliente.nina &&
          bebidas.isNotEmpty &&
          !extras.any(bebidas.contains)) {
        extras.add(bebidas[azar.nextInt(bebidas.length)]);
      }
    }

    return Pedido(
      capas: menu == Menu.hamburguesas
          ? [Ingrediente.panArriba, ...relleno, Ingrediente.panAbajo]
          : relleno,
      extras: extras,
      menu: menu,
    );
  }
}
