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
    final pedido = _pedido(nivel, tipo, azar);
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

  static Pedido _pedido(Nivel nivel, TipoCliente tipo, Random azar) {
    final menu = nivel.menu;
    final rellenos = nivel.ingredientes
        .where((i) => i.esRelleno && !menu.base.contains(i))
        .toList();
    final extrasPosibles = nivel.ingredientes.where((i) => i.esExtra).toList();

    final List<Ingrediente> relleno;
    if (menu != Menu.hamburguesas) {
      // Hot dog: la salchicha y lo que lleve. Tacos: tortillas, carne al
      // pastor y lo que lleven. Sin repetir.
      final cuantos = rellenos.isEmpty
          ? 0
          : azar.nextInt(nivel.maxRellenoExtra + 1);
      final opciones = [...rellenos];
      relleno = [
        ...menu == Menu.tacos
            ? const [Ingrediente.tortilla, Ingrediente.carnePastor]
            : const [Ingrediente.salchicha],
        for (var i = 0; i < cuantos && opciones.isNotEmpty; i++)
          opciones.removeAt(azar.nextInt(opciones.length)),
      ];
    } else if (tipo == TipoCliente.luchador) {
      // Siempre doble carne.
      final conQueso = rellenos.contains(Ingrediente.queso);
      relleno = [
        if (conQueso) Ingrediente.queso,
        Ingrediente.carne,
        if (conQueso) Ingrediente.queso,
        Ingrediente.carne,
      ];
    } else {
      final cuantos = rellenos.isEmpty
          ? 0
          : azar.nextInt(nivel.maxRellenoExtra + 1);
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
      // La niña siempre pide postre.
      final postres = extrasPosibles.where((i) => i.esPostre).toList();
      if (tipo == TipoCliente.nina &&
          postres.isNotEmpty &&
          !extras.any((i) => i.esPostre)) {
        extras.add(postres[azar.nextInt(postres.length)]);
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
