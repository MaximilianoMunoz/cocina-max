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

/// Le da todo lo que pidió: la hamburguesa y cada extra.
EstadoPartida _servirTodo(EstadoPartida e, ClienteEnFila cliente) {
  var estado = ReglasPartida.servirHamburguesa(e, cliente.id);
  for (final x in cliente.pedido.extras) {
    estado = ReglasPartida.servirExtra(estado, cliente.id, x);
  }
  return estado;
}

void main() {
  final inicio = ReglasPartida.inicial(
    _nivel,
    semilla: 42,
    conCuentaRegresiva: false,
  );

  test('arranca con 1 minuto, cuenta regresiva de 3 s y sin clientes', () {
    final e = ReglasPartida.inicial(_nivel, semilla: 1);
    expect(e.segundosRestantes, 60);
    expect(e.segundosCuenta, 3);
    expect(e.clientes, isEmpty);
    expect(e.cocina.plancha, hasLength(3));
    expect(e.cocina.platos.every((p) => p.vacio), isTrue);
  });

  test('durante la cuenta regresiva no corre el reloj ni llegan clientes', () {
    final e = _correr(ReglasPartida.inicial(_nivel, semilla: 1), 2);
    expect(e.segundosCuenta, closeTo(1, 1e-9));
    expect(e.segundosRestantes, 60);
    expect(e.clientes, isEmpty);
  });

  test('el segundo cliente llega poco después del primero, no tres juntos', () {
    expect(_correr(inicio, .5).clientes, hasLength(1));
    expect(_correr(inicio, 3).clientes, hasLength(1));
    final dos = _correr(inicio, 3.5);
    expect(dos.clientes.map((c) => c.lugar), [0, 1]);
    // El tercero ya llega al ritmo del nivel.
    expect(dos.siguienteClienteEn, _nivel.segundosEntreClientes);
  });

  test('con la fila llena, el siguiente llega un respiro después de que '
      'alguien se va', () {
    final llena = inicio.copyWith(
      clientes: [
        for (var i = 0; i < _nivel.lugares; i++)
          GeneradorClientes.crear(_nivel, semilla: 1, numero: i, lugar: i),
      ],
      clientesCreados: _nivel.lugares,
    );
    var e = _correr(llena, 6);
    expect(e.clientes, hasLength(_nivel.lugares));
    // Uno paga y se va: el siguiente espera el respiro completo.
    e = _servirTodo(e, e.clientes.first);
    expect(e.clientes, hasLength(_nivel.lugares - 1));
    expect(
      _correr(e, ReglasPartida.respiroTrasSalida - .5).clientes,
      hasLength(_nivel.lugares - 1),
    );
    expect(
      _correr(e, ReglasPartida.respiroTrasSalida).clientes,
      hasLength(_nivel.lugares),
    );
  });

  test('si atiendes rápido, el siguiente llega pronto y la fila crece '
      'conforme atiendes', () {
    // Cuatro lugares y un ritmo de nivel muy lento: sin la regla, el truck
    // se quedaría vacío.
    final lento = ReglasPartida.inicial(
      _nivel.copyWith(lugares: 4, segundosEntreClientes: 10),
      semilla: 42,
      conCuentaRegresiva: false,
    );
    var e = _correr(lento, .5);
    expect(ReglasPartida.filaMinima(e), 1);
    e = _servirTodo(e, e.clientes.single);
    // Ya atendió a uno: procura haber dos.
    expect(ReglasPartida.filaMinima(e), 2);
    expect(e.siguienteClienteEn, ReglasPartida.respiroTrasSalida);
    e = _correr(e, ReglasPartida.respiroTrasSalida);
    expect(e.clientes, hasLength(1));
    // Todavía abajo del mínimo: el que sigue también llega pronto.
    expect(e.siguienteClienteEn, ReglasPartida.respiroTrasSalida);
    e = _correr(e, ReglasPartida.respiroTrasSalida);
    expect(e.clientes, hasLength(2));
    // Ya en el mínimo: el siguiente, al ritmo del nivel.
    expect(e.siguienteClienteEn, 10);
    // Atendiendo a más, nunca procura llenar todos los lugares.
    expect(ReglasPartida.filaMinima(e.copyWith(clientesAtendidos: 20)), 3);
  });

  test('cada cosa que recibe un cliente que pidió varias le da paciencia', () {
    final llegado = _correr(inicio, .5);
    final cliente = llegado.clientes.single.copyWith(
      pedido: const Pedido(
        capas: [Ingrediente.panArriba, Ingrediente.carne, Ingrediente.panAbajo],
        extras: [Ingrediente.papas],
      ),
      pacienciaRestante: 4,
      pacienciaTotal: 10,
    );
    var e = llegado.copyWith(clientes: [cliente]);
    e = ReglasPartida.servirExtra(e, cliente.id, Ingrediente.papas);
    expect(
      e.clientes.single.pacienciaRestante,
      closeTo(4 + 10 * ReglasPartida.alivioPorEntrega, 1e-9),
    );
    // Nunca más de la que traía al llegar.
    final casiLleno = llegado.copyWith(
      clientes: [cliente.copyWith(pacienciaRestante: 9.9)],
    );
    expect(
      ReglasPartida.servirExtra(
        casiLleno,
        cliente.id,
        Ingrediente.papas,
      ).clientes.single.pacienciaRestante,
      10,
    );
  });

  test('cada nivel trae a lo más 3 ingredientes, 2 aguas y un solo frito', () {
    for (final n in CatalogoNiveles.todos) {
      expect(
        n.verdurasYSalsas.length,
        lessThanOrEqualTo(CatalogoNiveles.maxIngredientes),
        reason: n.id,
      );
      expect(n.bebidas.length, lessThanOrEqualTo(CatalogoNiveles.maxBebidas));
      expect(
        n.freidora.length,
        lessThanOrEqualTo(CatalogoNiveles.maxFritos),
        reason: n.id,
      );
      expect(n.maxRellenoExtra, lessThanOrEqualTo(3), reason: n.id);
    }
    // Los aros llegan en otra colonia, en lugar de las papas.
    expect(
      CatalogoNiveles.todos.where((n) => n.freidora.contains(Ingrediente.aros)),
      isNotEmpty,
    );
  });

  test('los dos primeros clientes de la partida piden poco', () {
    for (final nivel in CatalogoNiveles.todos) {
      for (var semilla = 0; semilla < 20; semilla++) {
        for (var numero = 0; numero < 2; numero++) {
          final c = GeneradorClientes.crear(
            nivel,
            semilla: semilla,
            numero: numero,
            lugar: 0,
          );
          final encima = c.pedido.relleno.where(
            (i) => !nivel.menu.base.contains(i),
          );
          expect(encima.length, lessThanOrEqualTo(1), reason: nivel.id);
          // Nada aparte, salvo el agua de la niña.
          expect(
            c.pedido.extras.length,
            c.tipo == TipoCliente.nina && nivel.bebidas.isNotEmpty ? 1 : 0,
            reason: nivel.id,
          );
        }
      }
    }
  });

  test(
    'en el catálogo los clientes llegan al ritmo de diseño y esperan 25 % más',
    () {
      expect(CatalogoNiveles.ritmo, 1);
      expect(CatalogoNiveles.paciencia, 1.25);
      expect(
        CatalogoNiveles.todos.first.segundosEntreClientes,
        closeTo(7 * CatalogoNiveles.ritmo, 1e-9),
      );
    },
  );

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

    final despues = _servirTodo(e, cliente);

    expect(despues.monedas, pago.precio + pago.propina);
    expect(despues.propinas, pago.propina);
    expect(despues.clientes, isEmpty);
    expect(despues.clientesAtendidos, 1);
    expect(despues.eventos.map((ev) => ev.tipo), contains(TipoEvento.cobro));
  });

  test('con la hamburguesa sola todavía no paga si pidió extras', () {
    final e = _correr(inicio, 1);
    final cliente = e.clientes.single.copyWith(
      pedido: const Pedido(
        capas: [Ingrediente.panArriba, Ingrediente.carne, Ingrediente.panAbajo],
        extras: [Ingrediente.papas],
      ),
    );
    final conExtra = e.copyWith(clientes: [cliente]);

    final medio = ReglasPartida.servirHamburguesa(conExtra, cliente.id);
    expect(medio.monedas, 0);
    expect(medio.clientes.single.hamburguesaServida, isTrue);
    expect(medio.clientes.single.extrasPendientes, [Ingrediente.papas]);

    final todo = ReglasPartida.servirExtra(
      medio,
      cliente.id,
      Ingrediente.papas,
    );
    expect(todo.clientes, isEmpty);
    expect(todo.monedas, greaterThanOrEqualTo(cliente.pedido.precio));
  });

  test('el relleno puede ir en cualquier orden', () {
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
        const Plato(relleno: [Ingrediente.carne, Ingrediente.lechuga]),
      ),
      isTrue,
    );
    expect(pedido.loCumple(const Plato(relleno: [Ingrediente.carne])), isFalse);
    expect(pedido.admite(const [Ingrediente.carne]), isTrue);
    expect(
      pedido.admite(const [Ingrediente.carne, Ingrediente.carne]),
      isFalse,
    );
    expect(pedido.loCumple(const Plato()), isFalse);
  });

  test('dos entregas seguidas suben el combo y dan bono', () {
    final e = _correr(inicio, 6);
    final [primero, segundo] = e.clientes;

    final uno = _servirTodo(e, primero);
    final dos = _servirTodo(uno, segundo);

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

  test('todos los pedidos del catálogo son platillos válidos de su menú', () {
    for (final nivel in CatalogoNiveles.todos) {
      for (var n = 0; n < 60; n++) {
        final c = GeneradorClientes.crear(
          nivel,
          semilla: 1,
          numero: n,
          lugar: 0,
        );
        expect(c.pedido.menu, nivel.menu);
        switch (nivel.menu) {
          case Menu.hamburguesas:
            expect(c.pedido.capas.first, Ingrediente.panArriba);
            expect(c.pedido.capas.last, Ingrediente.panAbajo);
            expect(c.pedido.capas, contains(Ingrediente.carne));
          case Menu.hotDogs:
            expect(c.pedido.relleno.first, Ingrediente.salchicha);
          case Menu.tacos:
            expect(c.pedido.relleno.take(2), [
              Ingrediente.tortilla,
              Ingrediente.carnePastor,
            ]);
        }
        // Lo de encima no se repite en hot dogs ni tacos.
        if (nivel.menu != Menu.hamburguesas) {
          expect(c.pedido.relleno.toSet(), hasLength(c.pedido.relleno.length));
        }
        for (final i in [...c.pedido.capas, ...c.pedido.extras]) {
          expect(nivel.ingredientes, contains(i), reason: nivel.id);
        }
        if (c.tipo == TipoCliente.nina && nivel.bebidas.isNotEmpty) {
          expect(c.pedido.extras.any(nivel.bebidas.contains), isTrue);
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

  test('las metas salen de lo que gana un jugador normal', () {
    for (final colonia in CatalogoNiveles.colonias) {
      final gana = CatalogoNiveles.ganaNormal[colonia.id]!;
      expect(gana, hasLength(colonia.niveles.length));
      for (final (i, n) in colonia.niveles.indexed) {
        // Tres estrellas piden jugar bien, no ser perfecto.
        final conReloj = CatalogoNiveles.conReloj(n).metas;
        expect(conReloj.last / gana[i], inInclusiveRange(.6, .82));
        // Para ganar basta con la tercera parte, a lo más.
        expect(conReloj.first / gana[i], lessThan(.33));
      }
    }
    // Por clientes todos atienden a los mismos: las metas van más arriba.
    for (final MapEntry(:key, :value) in CatalogoNiveles.porClientes.entries) {
      final metas = CatalogoNiveles.porId(key).metas;
      expect(metas.first / value.gana, inInclusiveRange(.43, .52));
      expect(metas.last / value.gana, inInclusiveRange(.87, .94));
    }
    // El primer nivel enseña a jugar: ganarlo es casi seguro.
    expect(CatalogoNiveles.todos.first.metas.first, 120);
  });

  group('niveles por clientes', () {
    final tres = ReglasPartida.inicial(
      _nivel.copyWith(clientesTotales: 3, metas: [30, 60, 500]),
      semilla: 42,
      conCuentaRegresiva: false,
    );

    /// Atiende a cada quien en cuanto llega, hasta que se acabe.
    EstadoPartida atenderTodo(EstadoPartida inicio) {
      var e = inicio;
      for (var i = 0; i < 400 && !e.terminada; i++) {
        e = ReglasPartida.avanzar(e, .5);
        if (e.clientes.firstOrNull case final c?) e = _servirTodo(e, c);
      }
      return e;
    }

    test('no hay reloj: pasan más de 60 s y sigue', () {
      // Nadie se enoja, para ver solo el tiempo.
      var e = tres.copyWith(congelarRestante: 500);
      e = _correr(e, 120);
      expect(e.terminada, isFalse);
      expect(e.segundosRestantes, 60);
    });

    test('llegan solo los que dice el nivel y acaba al irse el último', () {
      final e = atenderTodo(tres);
      expect(e.clientesCreados, 3);
      expect(e.clientesAtendidos, 3);
      expect(e.clientes, isEmpty);
      expect(e.resultado, isA<PartidaGanada>());
    });

    test('después del último espera un poco antes de cerrar', () {
      var e = _correr(tres.copyWith(clientesCreados: 2), .5);
      expect(e.llegaronTodos, isTrue);
      e = _servirTodo(e, e.clientes.single);
      expect(e.siguienteClienteEn, ReglasPartida.segundosDeCierre);
      e = ReglasPartida.avanzar(e, ReglasPartida.segundosDeCierre - .1);
      expect(e.terminada, isFalse);
      expect(ReglasPartida.avanzar(e, .2).terminada, isTrue);
    });

    test('con gente en la fila no se acaba, aunque ya no venga nadie', () {
      var e = tres.copyWith(clientesCreados: 2, congelarRestante: 500);
      e = _correr(e, 60);
      expect(e.clientes, hasLength(1));
      expect(e.terminada, isFalse);
    });

    test('el que se va enojado también cuenta, y con 3 se pierde', () {
      // Nadie atiende: se van los tres.
      final e = _correr(tres, 60);
      expect(e.strikes, 3);
      expect(
        e.resultado,
        const ResultadoPartida.derrota(motivo: MotivoDerrota.clientesEnojados),
      );
      expect(
        tres.copyWith(clientesAtendidos: 1, strikes: 1).clientesQueSeFueron,
        2,
      );
      // El último se va enojado, pero no fueron tres: se cuenta lo ganado.
      final acaba = _correr(
        _correr(tres.copyWith(clientesCreados: 2, monedas: 70), 1),
        30,
      );
      expect(acaba.strikes, 1);
      expect(acaba.resultado, const ResultadoPartida.victoria(estrellas: 2));
    });

    test('si no juntaste para la primera estrella, se pierde', () {
      final e = atenderTodo(
        tres.copyWith(nivel: tres.nivel.copyWith(metas: [900, 950, 990])),
      );
      expect(
        e.resultado,
        const ResultadoPartida.derrota(motivo: MotivoDerrota.metaNoAlcanzada),
      );
    });

    test('la música se apura con los últimos 3', () {
      final doce = tres.copyWith(nivel: _nivel.copyWith(clientesTotales: 12));
      expect(doce.enRush, isFalse);
      expect(doce.copyWith(clientesAtendidos: 8).enRush, isFalse);
      expect(doce.copyWith(clientesAtendidos: 8, strikes: 1).enRush, isTrue);
      expect(inicio.enRush, isFalse);
      expect(inicio.copyWith(segundosRestantes: 15).enRush, isTrue);
    });

    test('son dos por colonia: ni el primero ni el de la fiesta', () {
      for (final colonia in CatalogoNiveles.colonias) {
        final fila = colonia.niveles.where((n) => n.porClientes);
        expect(fila, hasLength(2), reason: colonia.nombre);
        for (final n in fila) {
          expect(n.numero, isNot(1));
          expect(n.esEvento, isFalse);
          expect(n.clientesTotales, inInclusiveRange(8, 12));
          // "Atiende a 5 clientes" no tendría chiste donde solo vienen 8.
          expect(n.reto!.tipo, isNot(TipoReto.clientes), reason: n.id);
        }
      }
    });

    test('con reloj es el mismo nivel, pero con sus metas de 1 minuto', () {
      final nivel = CatalogoNiveles.porId('centro-3');
      final conReloj = CatalogoNiveles.conReloj(nivel);
      expect(nivel.porClientes, isTrue);
      expect(conReloj.porClientes, isFalse);
      expect(conReloj.id, nivel.id);
      expect(conReloj.ingredientes, nivel.ingredientes);
      expect(conReloj.metas, isNot(nivel.metas));
      // Al que ya era de reloj no le cambia nada.
      final primero = CatalogoNiveles.todos.first;
      expect(CatalogoNiveles.conReloj(primero), primero);
    });
  });

  test('fuego rápido se guarda con su nombre de antes (chefTurbo)', () {
    final e = inicio.copyWith(powerUps: {PowerUp.fuegoRapido: 1});
    expect(e.toJson()['powerUps'], {'chefTurbo': 1});
    expect(
      EstadoPartida.fromJson({
        ...e.toJson(),
        'powerUps': {'chefTurbo': 3},
      }).powerUps,
      {PowerUp.fuegoRapido: 3},
    );
  });

  test('el estado se puede mandar como JSON y regresar igual', () {
    final e = _correr(inicio.copyWith(powerUps: {PowerUp.fuegoRapido: 2}), 6);
    expect(EstadoPartida.fromJson(e.toJson()), e);
  });

  group('estrellas a media partida', () {
    test('al pasar una meta avisa con su estrella', () {
      final e = _correr(inicio, 1).copyWith(monedas: 45);
      final despues = _servirTodo(e, e.clientes.single);
      final estrellas = despues.eventos.where(
        (ev) => ev.tipo == TipoEvento.estrella,
      );
      expect(estrellas.map((ev) => ev.valor), [1]);
    });

    test('una estrella que ya tenías no vuelve a salir', () {
      final e = _correr(inicio, 1).copyWith(monedas: 150);
      final despues = _servirTodo(e, e.clientes.single);
      expect(
        despues.eventos.map((ev) => ev.tipo),
        isNot(contains(TipoEvento.estrella)),
      );
    });
  });

  group('retos', () {
    EstadoPartida conReto(Reto reto) => ReglasPartida.inicial(
      _nivel.copyWith(reto: reto),
      semilla: 1,
      conCuentaRegresiva: false,
    );
    const ganada = ResultadoPartida.victoria(estrellas: 1);
    const perdida = ResultadoPartida.derrota(
      motivo: MotivoDerrota.metaNoAlcanzada,
    );

    test('un nivel sin reto no tiene avance', () {
      expect(ReglasPartida.avanceReto(inicio), isNull);
      expect(
        ReglasPartida.retoCumplido(inicio.copyWith(resultado: ganada)),
        isFalse,
      );
    });

    test('atender clientes: cuenta y se cumple al llegar a la meta', () {
      final e = conReto(const Reto(tipo: TipoReto.clientes, meta: 3));
      final va = ReglasPartida.avanceReto(e.copyWith(clientesAtendidos: 2))!;
      expect((va.va, va.meta, va.cumplido, va.perdido), (2, 3, false, false));
      final ya = ReglasPartida.avanceReto(e.copyWith(clientesAtendidos: 5))!;
      expect((ya.va, ya.cumplido), (3, true));
      final noLlego = ReglasPartida.avanceReto(
        e.copyWith(clientesAtendidos: 2, resultado: ganada),
      )!;
      expect(noLlego.perdido, isTrue);
    });

    test('sin quemar: se pierde con la primera carne quemada', () {
      final e = conReto(const Reto(tipo: TipoReto.sinQuemar));
      expect(ReglasPartida.avanceReto(e)!.perdido, isFalse);
      expect(ReglasPartida.avanceReto(e)!.cumplido, isFalse);
      expect(
        ReglasPartida.avanceReto(e.copyWith(quemados: 1))!.perdido,
        isTrue,
      );
      expect(ReglasPartida.retoCumplido(e.copyWith(resultado: ganada)), isTrue);
    });

    test('sin perder: un cliente enojado lo tira', () {
      final e = conReto(const Reto(tipo: TipoReto.sinPerder));
      expect(ReglasPartida.avanceReto(e.copyWith(strikes: 1))!.perdido, isTrue);
    });

    test('combo: se cumple al alcanzar el combo pedido', () {
      final e = conReto(const Reto(tipo: TipoReto.combo, meta: 3));
      expect(
        ReglasPartida.avanceReto(e.copyWith(comboMaximo: 2))!.cumplido,
        isFalse,
      );
      expect(
        ReglasPartida.avanceReto(e.copyWith(comboMaximo: 3))!.cumplido,
        isTrue,
      );
    });

    test('solo cuenta si además se gana el nivel', () {
      final e = conReto(const Reto(tipo: TipoReto.clientes, meta: 2))
          .copyWith(clientesAtendidos: 4);
      expect(ReglasPartida.retoCumplido(e.copyWith(resultado: ganada)), isTrue);
      expect(
        ReglasPartida.retoCumplido(e.copyWith(resultado: perdida)),
        isFalse,
      );
    });

    test('todos los niveles del catálogo, menos el tutorial, traen reto', () {
      final niveles = CatalogoNiveles.todos;
      expect(niveles.first.reto, isNull);
      for (final n in niveles.skip(1)) {
        expect(n.reto, isNotNull, reason: n.id);
      }
    });
  });
}
