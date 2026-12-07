import 'package:cocina_max/features/partida/domain/cliente_en_fila.dart';
import 'package:cocina_max/features/partida/domain/estado_partida.dart';
import 'package:cocina_max/features/partida/domain/generador_clientes.dart';
import 'package:cocina_max/features/partida/domain/ingrediente.dart';
import 'package:cocina_max/features/partida/domain/nivel.dart';
import 'package:cocina_max/features/partida/domain/pedido.dart';
import 'package:cocina_max/features/partida/domain/reglas_partida.dart';
import 'package:cocina_max/features/partida/domain/resultado_partida.dart';
import 'package:flutter_test/flutter_test.dart';

const _nivel = Nivel(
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
  final inicio = ReglasPartida.inicial(_nivel, semilla: 42);

  test('arranca con 90 s, sin monedas ni clientes', () {
    expect(inicio.segundosRestantes, 90);
    expect(inicio.monedas, 0);
    expect(inicio.clientes, isEmpty);
    expect(inicio.resultado, const ResultadoPartida.enCurso());
  });

  test('el primer cliente llega al medio segundo y el segundo 5 s después', () {
    expect(_correr(inicio, .5).clientes, hasLength(1));
    expect(_correr(inicio, 5).clientes, hasLength(1));
    expect(_correr(inicio, 5.5).clientes, hasLength(2));
  });

  test('la paciencia baja con el tiempo y cambia el ánimo', () {
    final estado = _correr(inicio, 6);
    final cliente = estado.clientes.first;
    expect(cliente.pacienciaRestante, closeTo(4.5, 1e-9));
    expect(cliente.animo, AnimoCliente.impaciente);
  });

  test('si se acaba la paciencia el cliente se va y suma un strike', () {
    final estado = _correr(inicio, 11);
    expect(estado.strikes, 1);
    expect(estado.clientes.map((c) => c.id), isNot(contains(0)));
  });

  test('con 3 clientes enojados se pierde la partida', () {
    final estado = _correr(inicio, 30);
    expect(
      estado.resultado,
      const ResultadoPartida.derrota(motivo: MotivoDerrota.clientesEnojados),
    );
  });

  test('el pedido correcto paga precio + propina y libera el lugar', () {
    final estado = _correr(inicio, 1);
    final cliente = estado.clientes.single;
    final pago = ReglasPartida.cobro(cliente, combo: 1);

    final despues = ReglasPartida.entregar(
      estado,
      clienteId: cliente.id,
      plato: _platoDe(cliente),
    );

    expect(despues.monedas, pago.precio + pago.propina);
    expect(pago.bonoCombo, 0);
    expect(despues.clientes, isEmpty);
    expect(despues.clientesAtendidos, 1);
    expect(despues.combo, 1);
  });

  test('un plato equivocado no paga y rompe el combo', () {
    final estado = _correr(inicio, 1).copyWith(combo: 2);
    final cliente = estado.clientes.single;

    final despues = ReglasPartida.entregar(
      estado,
      clienteId: cliente.id,
      plato: const Plato(capas: [Ingrediente.panArriba, Ingrediente.panAbajo]),
    );

    expect(despues.monedas, 0);
    expect(despues.combo, 0);
    expect(despues.clientes, hasLength(1));
  });

  test('dos entregas seguidas suben el combo y dan bono', () {
    final estado = _correr(inicio, 6);
    final [primero, segundo] = estado.clientes;

    final uno = ReglasPartida.entregar(
      estado,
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
    expect(pago.bonoCombo, (segundo.pedido.precio * .25).round());
    expect(
      dos.monedas - uno.monedas,
      pago.precio + pago.propina + pago.bonoCombo,
    );
  });

  test('tirar comida quemada cuesta monedas sin bajar de cero', () {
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

  test('una partida terminada ya no cambia', () {
    final fin = ReglasPartida.avanzar(
      inicio.copyWith(segundosRestantes: .1, monedas: 200),
      .5,
    );
    expect(ReglasPartida.avanzar(fin, 5), fin);
  });

  test('la misma semilla genera los mismos clientes (versus)', () {
    final a = GeneradorClientes.crear(nivelElCentro4, semilla: 7, numero: 3);
    final b = GeneradorClientes.crear(nivelElCentro4, semilla: 7, numero: 3);
    expect(a, b);
  });

  test('todos los pedidos son hamburguesas válidas con carne', () {
    for (var n = 0; n < 200; n++) {
      final c = GeneradorClientes.crear(nivelElCentro4, semilla: 1, numero: n);
      expect(c.pedido.capas.first, Ingrediente.panArriba);
      expect(c.pedido.capas.last, Ingrediente.panAbajo);
      expect(c.pedido.capas, contains(Ingrediente.carne));
      if (c.tipo == TipoCliente.luchador) {
        expect(
          c.pedido.capas.where((i) => i == Ingrediente.carne),
          hasLength(2),
        );
      }
      if (c.tipo == TipoCliente.nina) {
        expect(c.pedido.extras.any((i) => i.esPostre), isTrue);
      }
    }
  });

  test('el estado se puede mandar como JSON y regresar igual', () {
    final estado = _correr(inicio, 6);
    expect(EstadoPartida.fromJson(estado.toJson()), estado);
  });
}
