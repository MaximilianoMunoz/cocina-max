import 'package:cocina_max/features/partida/domain/cliente_en_fila.dart';
import 'package:cocina_max/features/partida/domain/cocina.dart';
import 'package:cocina_max/features/partida/domain/estado_partida.dart';
import 'package:cocina_max/features/partida/domain/generador_clientes.dart';
import 'package:cocina_max/features/partida/domain/ingrediente.dart';
import 'package:cocina_max/features/partida/domain/niveles.dart';
import 'package:cocina_max/features/partida/domain/pedido.dart';
import 'package:cocina_max/features/partida/domain/reglas_cocina.dart';
import 'package:cocina_max/features/partida/domain/reglas_partida.dart';
import 'package:flutter_test/flutter_test.dart';

EstadoPartida _partida(String nivelId, Pedido pedido) =>
    ReglasPartida.inicial(
      CatalogoNiveles.porId(nivelId),
      semilla: 1,
      conCuentaRegresiva: false,
    ).copyWith(
      siguienteClienteEn: 999,
      clientes: [
        ClienteEnFila(
          id: 1,
          lugar: 0,
          tipo: TipoCliente.estudiante,
          pedido: pedido,
          pacienciaTotal: 500,
          pacienciaRestante: 500,
        ),
      ],
    );

EstadoPartida _correr(EstadoPartida e, double segundos) {
  var estado = e;
  for (var t = 0.0; t < segundos - 1e-9; t += .05) {
    estado = ReglasPartida.avanzar(estado, .05);
  }
  return estado;
}

void main() {
  test('cada colonia nueva trae su menú', () {
    for (final n in CatalogoNiveles.todos) {
      final colonia = n.id.split('-').first;
      final menu = switch (colonia) {
        'estadio' => Menu.hotDogs,
        'feria' => Menu.tacos,
        _ => Menu.hamburguesas,
      };
      expect(n.menu, menu, reason: n.id);
      expect(n.ingredientes, contains(menu.enPlancha), reason: n.id);
    }
  });

  test('los pedidos de hot dog y tacos llevan su base y sin pan', () {
    for (final id in ['estadio-1', 'estadio-6', 'feria-1', 'feria-6']) {
      final nivel = CatalogoNiveles.porId(id);
      for (var i = 0; i < 30; i++) {
        final pedido = GeneradorClientes.crear(
          nivel,
          semilla: 4,
          numero: i,
          lugar: 0,
        ).pedido;
        expect(pedido.menu, nivel.menu);
        expect(pedido.capas, isNot(contains(Ingrediente.panArriba)));
        expect(pedido.relleno, containsAll(nivel.menu.base), reason: id);
        for (final capa in pedido.capas) {
          expect(nivel.ingredientes, contains(capa), reason: '$id $capa');
        }
      }
    }
  });

  test('hot dog: la salchicha se asa en la plancha y pasa al plato', () {
    const pedido = Pedido(
      capas: [Ingrediente.salchicha, Ingrediente.mostaza],
      menu: Menu.hotDogs,
    );
    var e = _partida('estadio-1', pedido);
    e = ReglasCocina.tocar(
      e,
      const AccionCocina.ingrediente(Ingrediente.salchicha),
    );
    expect(e.cocina.plancha.first?.ingrediente, Ingrediente.salchicha);
    e = _correr(e, 4.2);
    e = ReglasCocina.tocar(e, const AccionCocina.plancha(0));
    expect(e.cocina.platos.first.relleno, [Ingrediente.salchicha]);
    e = ReglasCocina.tocar(
      e,
      const AccionCocina.ingrediente(Ingrediente.mostaza),
    );
    e = ReglasCocina.tocar(e, const AccionCocina.plato(0));
    expect(e.clientes, isEmpty, reason: 'pagó y se fue');
    expect(e.monedas, greaterThan(0));
  });

  test(
    'tacos: la tortilla se calienta y el trompo corta y se vuelve a dorar',
    () {
      const pedido = Pedido(
        capas: [
          Ingrediente.tortilla,
          Ingrediente.carnePastor,
          Ingrediente.pina,
        ],
        menu: Menu.tacos,
      );
      var e = _partida('feria-1', pedido);
      // El trompo empieza dorado.
      expect(ReglasCocina.trompoListo(e.cocina), 1);
      e = ReglasCocina.tocar(
        e,
        const AccionCocina.ingrediente(Ingrediente.tortilla),
      );
      e = _correr(e, 2.7);
      e = ReglasCocina.tocar(e, const AccionCocina.plancha(0));
      expect(e.cocina.platos.first.relleno, [Ingrediente.tortilla]);

      e = ReglasCocina.tocar(
        e,
        const AccionCocina.ingrediente(Ingrediente.carnePastor),
      );
      expect(e.cocina.platos.first.relleno, contains(Ingrediente.carnePastor));
      // Recién cortado no se puede volver a cortar.
      expect(ReglasCocina.trompoListo(e.cocina), lessThan(1));
      final sinDorar = ReglasCocina.tocar(
        e.copyWith(eventos: const []),
        const AccionCocina.ingrediente(Ingrediente.carnePastor),
      );
      expect(
        sinDorar.eventos.map((v) => v.tipo),
        contains(TipoEvento.trompoCrudo),
      );
      e = _correr(e, ReglasCocina.segundosTrompo + .1);
      expect(ReglasCocina.trompoListo(e.cocina), 1);

      e = ReglasCocina.tocar(
        e,
        const AccionCocina.ingrediente(Ingrediente.pina),
      );
      e = ReglasCocina.tocar(e, const AccionCocina.plato(0));
      expect(e.clientes, isEmpty, reason: 'pagó y se fue');
    },
  );
}
