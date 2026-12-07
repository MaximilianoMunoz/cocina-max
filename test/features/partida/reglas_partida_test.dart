import 'package:cocina_max/features/partida/domain/cliente_en_fila.dart';
import 'package:cocina_max/features/partida/domain/cocina.dart';
import 'package:cocina_max/features/partida/domain/estado_partida.dart';
import 'package:cocina_max/features/partida/domain/generador_clientes.dart';
import 'package:cocina_max/features/partida/domain/ingrediente.dart';
import 'package:cocina_max/features/partida/domain/nivel.dart';
import 'package:cocina_max/features/partida/domain/niveles.dart';
import 'package:cocina_max/features/partida/domain/pedido.dart';
import 'package:cocina_max/features/partida/domain/reglas_partida.dart';
import 'package:cocina_max/features/partida/domain/resultado_partida.dart';
import 'package:flutter_test/flutter_test.dart';

const _nivel = Nivel(
  id: 'prueba-1',
  colonia: 'Prueba',
  numero: 1,
  metas: [50, 100, 150],
  lugares: 2,
  pacienciaBaseSegundos: 10,
  segundosEntreClientes: 5,
  ingredientes: [
    Ingrediente.panArriba,
    Ingrediente.panAbajo,
    Ingrediente.carne,
    Ingrediente.lechuga,
    Ingrediente.papas,
  ],
  clientes: [TipoCliente.estudiante],
);

/// Avanza en pasos de medio segundo, como lo haría el juego.
EstadoPartida _correr(EstadoPartida e, double segundos) {
  var estado = e;
  for (var t = 0.0; t < segundos - 1e-9; t += .5) {
    estado = ReglasPartida.avanzar(estado, .5);
  }
  return estado;
}

Plato _platoDe(ClienteEnFila cliente) =>
    Plato(capas: cliente.pedido.capas, extras: cliente.pedido.extras);

void main() {
  final inicio = ReglasPartida.inicial(
    _nivel,
    semilla: 42,
    conCuentaRegresiva: false,
  );

  test('arranca con 90 s, cuenta regresiva de 3 s y sin clientes', () {
    final e = ReglasPartida.inicial(_nivel, semilla: 1);
    expect(e.segundosRestantes, 90);
    expect(e.segundosCuenta, 3);
    expect(e.clientes, isEmpty);
    expect(e.chefs, hasLength(1));
  });

  test('durante la cuenta regresiva no corre el reloj ni llegan clientes', () {
    final e = _correr(ReglasPartida.inicial(_nivel, semilla: 1), 2);
    expect(e.segundosCuenta, closeTo(1, 1e-9));
    expect(e.segundosRestantes, 90);
    expect(e.clientes, isEmpty);
  });

  test('el primer cliente llega al medio segundo y el segundo 5 s después', () {
    expect(_correr(inicio, .5).clientes, hasLength(1));
    expect(_correr(inicio, 5).clientes, hasLength(1));
    final dos = _correr(inicio, 5.5).clientes;
    expect(dos.map((c) => c.lugar), [0, 1]);
  });

  test('la paciencia baja con el tiempo y cambia el ánimo', () {
    final cliente = _correr(inicio, 6).clientes.first;
    expect(cliente.pacienciaRestante, closeTo(4.5, 1e-9));
    expect(cliente.animo, AnimoCliente.impaciente);
  });

  test('si se acaba la paciencia el cliente se va, suma strike y avisa', () {
    final e = _correr(inicio, 11);
    expect(e.strikes, 1);
    expect(e.clientes.map((c) => c.id), isNot(contains(0)));
    expect(e.eventos.map((ev) => ev.tipo), contains(TipoEvento.seFue));
  });

  test('con 3 clientes enojados se pierde la partida', () {
    expect(
      _correr(inicio, 30).resultado,
      const ResultadoPartida.derrota(motivo: MotivoDerrota.clientesEnojados),
    );
  });

  test('el pedido correcto paga precio + propina y libera el lugar', () {
    final e = _correr(inicio, 1);
    final cliente = e.clientes.single;
    final pago = ReglasPartida.cobro(cliente, combo: 1);

    final despues = ReglasPartida.entregar(
      e,
      clienteId: cliente.id,
      plato: _platoDe(cliente),
    );

    expect(despues.monedas, pago.precio + pago.propina);
    expect(despues.propinas, pago.propina);
    expect(despues.clientes, isEmpty);
    expect(despues.clientesAtendidos, 1);
    expect(despues.eventos.map((ev) => ev.tipo), contains(TipoEvento.cobro));
  });

  test('un plato equivocado no paga, rompe el combo y avisa', () {
    final e = _correr(inicio, 1).copyWith(combo: 2);
    final cliente = e.clientes.single;

    final despues = ReglasPartida.entregar(
      e,
      clienteId: cliente.id,
      plato: const Plato(
        capas: [Ingrediente.panArriba, Ingrediente.queso, Ingrediente.panAbajo],
      ),
    );

    expect(despues.monedas, 0);
    expect(despues.combo, 0);
    expect(despues.clientes, hasLength(1));
    expect(despues.eventos.last.tipo, TipoEvento.equivocado);
  });

  test('el relleno puede ir en cualquier orden, los panes no', () {
    const pedido = Pedido(
      capas: [
        Ingrediente.panArriba,
        Ingrediente.lechuga,
        Ingrediente.carne,
        Ingrediente.panAbajo,
      ],
    );
    expect(
      pedido.loCumple(
        const Plato(
          capas: [
            Ingrediente.panArriba,
            Ingrediente.carne,
            Ingrediente.lechuga,
            Ingrediente.panAbajo,
          ],
        ),
      ),
      isTrue,
    );
    expect(
      pedido.loCumple(
        const Plato(
          capas: [Ingrediente.lechuga, Ingrediente.carne, Ingrediente.panAbajo],
        ),
      ),
      isFalse,
    );
  });

  test('dos entregas seguidas suben el combo y dan bono', () {
    final e = _correr(inicio, 6);
    final [primero, segundo] = e.clientes;

    final uno = ReglasPartida.entregar(
      e,
      clienteId: primero.id,
      plato: _platoDe(primero),
    );
    final dos = ReglasPartida.entregar(
      uno,
      clienteId: segundo.id,
      plato: _platoDe(segundo),
    );

    final pago = ReglasPartida.cobro(segundo, combo: 2);
    expect(dos.combo, 2);
    expect(dos.comboMaximo, 2);
    expect(pago.bonoCombo, (segundo.pedido.precio * .25).round());
    expect(
      dos.monedas - uno.monedas,
      pago.precio + pago.propina + pago.bonoCombo,
    );
  });

  test('tirar algo cuesta monedas sin bajar de cero', () {
    expect(ReglasPartida.desperdiciar(inicio.copyWith(monedas: 12)).monedas, 7);
    expect(ReglasPartida.desperdiciar(inicio.copyWith(monedas: 3)).monedas, 0);
  });

  test('al acabarse el tiempo sin llegar a la meta se pierde', () {
    final casiFin = inicio.copyWith(segundosRestantes: .2, monedas: 40);
    expect(
      ReglasPartida.avanzar(casiFin, .5).resultado,
      const ResultadoPartida.derrota(motivo: MotivoDerrota.metaNoAlcanzada),
    );
  });

  test('al acabarse el tiempo con monedas se gana con sus estrellas', () {
    final casiFin = inicio.copyWith(segundosRestantes: .2, monedas: 120);
    expect(
      ReglasPartida.avanzar(casiFin, .5).resultado,
      const ResultadoPartida.victoria(estrellas: 2),
    );
  });

  test('una partida terminada o en pausa ya no cambia', () {
    final fin = ReglasPartida.avanzar(
      inicio.copyWith(segundosRestantes: .1, monedas: 200),
      .5,
    );
    expect(ReglasPartida.avanzar(fin, 5), fin);
    final pausada = ReglasPartida.pausar(_correr(inicio, 1), pausada: true);
    expect(ReglasPartida.avanzar(pausada, 5), pausada);
  });

  test('congelar paciencia detiene la paciencia 10 s y gasta el power-up', () {
    final e = _correr(
      inicio.copyWith(powerUps: {PowerUp.congelarPaciencia: 1}),
      1,
    );
    final congelado = ReglasPartida.usarPowerUp(e, PowerUp.congelarPaciencia);
    expect(congelado.powerUps[PowerUp.congelarPaciencia], 0);
    final despues = _correr(congelado, 5);
    expect(
      despues.clientes.first.pacienciaRestante,
      e.clientes.first.pacienciaRestante,
    );
    expect(
      ReglasPartida.usarPowerUp(congelado, PowerUp.congelarPaciencia),
      congelado,
    );
  });

  test('con propina doble la propina se duplica', () {
    final cliente = _correr(inicio, 1).clientes.single;
    final normal = ReglasPartida.cobro(cliente, combo: 1);
    final doble = ReglasPartida.cobro(cliente, combo: 1, propinaDoble: true);
    expect(doble.propina, normal.propina * 2);
  });

  test('la misma semilla genera los mismos clientes (versus)', () {
    final nivel = CatalogoNiveles.todos[3];
    final a = GeneradorClientes.crear(nivel, semilla: 7, numero: 3, lugar: 0);
    final b = GeneradorClientes.crear(nivel, semilla: 7, numero: 3, lugar: 0);
    expect(a, b);
  });

  test('todos los pedidos del catálogo son hamburguesas válidas', () {
    for (final nivel in CatalogoNiveles.todos) {
      for (var n = 0; n < 60; n++) {
        final c = GeneradorClientes.crear(
          nivel,
          semilla: 1,
          numero: n,
          lugar: 0,
        );
        expect(c.pedido.capas.first, Ingrediente.panArriba);
        expect(c.pedido.capas.last, Ingrediente.panAbajo);
        expect(c.pedido.capas, contains(Ingrediente.carne));
        for (final i in [...c.pedido.capas, ...c.pedido.extras]) {
          expect(nivel.ingredientes, contains(i), reason: nivel.id);
        }
        if (c.tipo == TipoCliente.nina && nivel.postres.isNotEmpty) {
          expect(c.pedido.extras.any((i) => i.esPostre), isTrue);
        }
      }
    }
  });

  test('el catálogo tiene ids únicos y metas crecientes', () {
    final niveles = CatalogoNiveles.todos;
    expect(niveles.map((n) => n.id).toSet(), hasLength(niveles.length));
    for (final n in niveles) {
      expect(n.metas[0] < n.metas[1] && n.metas[1] < n.metas[2], isTrue);
    }
  });

  test('el estado se puede mandar como JSON y regresar igual', () {
    final e = _correr(inicio.copyWith(powerUps: {PowerUp.chefTurbo: 2}), 6);
    expect(EstadoPartida.fromJson(e.toJson()), e);
  });
}
