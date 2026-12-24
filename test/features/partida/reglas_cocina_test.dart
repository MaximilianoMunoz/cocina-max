import 'package:cocina_max/features/partida/domain/cliente_en_fila.dart';
import 'package:cocina_max/features/partida/domain/cocina.dart';
import 'package:cocina_max/features/partida/domain/estado_partida.dart';
import 'package:cocina_max/features/partida/domain/ingrediente.dart';
import 'package:cocina_max/features/partida/domain/nivel.dart';
import 'package:cocina_max/features/partida/domain/pedido.dart';
import 'package:cocina_max/features/partida/domain/reglas_cocina.dart';
import 'package:cocina_max/features/partida/domain/reglas_partida.dart';
import 'package:flutter_test/flutter_test.dart';

const _nivel = Nivel(
  id: 'prueba-1',
  colonia: 'Prueba',
  numero: 1,
  metas: [50, 100, 150],
  lugares: 2,
  ingredientes: [
    Ingrediente.panArriba,
    Ingrediente.panAbajo,
    Ingrediente.carne,
    Ingrediente.lechuga,
    Ingrediente.jitomate,
    Ingrediente.papas,
    Ingrediente.jamaica,
  ],
  clientes: [TipoCliente.estudiante],
);

Pedido _pedido(
  List<Ingrediente> relleno, {
  List<Ingrediente> extras = const [],
}) => Pedido(
  capas: [Ingrediente.panArriba, ...relleno, Ingrediente.panAbajo],
  extras: extras,
);

ClienteEnFila _cliente(
  int id,
  Pedido pedido, {
  int lugar = 0,
  double paciencia = 500,
}) => ClienteEnFila(
  id: id,
  lugar: lugar,
  tipo: TipoCliente.estudiante,
  pedido: pedido,
  pacienciaTotal: 500,
  pacienciaRestante: paciencia,
);

/// Partida ya corriendo, con clientes conocidos y sin que lleguen más.
EstadoPartida _partida([List<ClienteEnFila>? clientes]) =>
    ReglasPartida.inicial(
      _nivel,
      semilla: 1,
      conCuentaRegresiva: false,
    ).copyWith(
      siguienteClienteEn: 999,
      clientes:
          clientes ??
          [
            _cliente(7, _pedido([Ingrediente.lechuga, Ingrediente.carne])),
          ],
    );

EstadoPartida _correr(EstadoPartida e, double segundos) {
  var estado = e;
  for (var t = 0.0; t < segundos - 1e-9; t += .05) {
    estado = ReglasPartida.avanzar(estado, .05);
  }
  return estado;
}

EstadoPartida _toque(EstadoPartida e, AccionCocina accion) =>
    ReglasCocina.tocar(e, accion);

const _carneCruda = AccionCocina.ingrediente(Ingrediente.carne);

void main() {
  test('la carne cruda brinca a la plancha con un toque', () {
    final e = _toque(_partida(), _carneCruda);
    expect(e.cocina.plancha.first?.ingrediente, Ingrediente.carne);
    // La pantalla la hace volar de la charola a la parrilla.
    expect(e.eventos.last.tipo, TipoEvento.movimiento);
    expect(e.eventos.last.donde, const Ubicacion.fuente(Ingrediente.carne));
    expect(e.eventos.last.hacia, const Ubicacion.plancha(0));
    final otra = _toque(e, _carneCruda);
    expect(otra.cocina.plancha.whereType<Coccion>(), hasLength(2));
  });

  test('con la plancha llena avisa y no pone más', () {
    var e = _partida();
    for (var i = 0; i < 4; i++) {
      e = _toque(e, _carneCruda);
    }
    expect(e.cocina.plancha.whereType<Coccion>(), hasLength(3));
    expect(e.eventos.last.tipo, TipoEvento.planchaLlena);
  });

  test('la carne se dora poco a poco, queda lista y luego se quema', () {
    final puesta = _toque(_partida(), _carneCruda);
    Coccion carneEn(double s) => _correr(puesta, s).cocina.plancha.first!;

    expect(ReglasCocina.estado(carneEn(1.4)), EstadoCoccion.cocinando);
    expect(ReglasCocina.punto(carneEn(1.4)), closeTo(.4, .02));
    expect(ReglasCocina.estado(carneEn(3.6)), EstadoCoccion.listo);
    expect(ReglasCocina.estado(carneEn(7.4)), EstadoCoccion.listo);
    expect(ReglasCocina.estado(carneEn(8.5)), EstadoCoccion.quemandose);
    expect(ReglasCocina.margenQuemado(carneEn(9)), closeTo(.5, .02));
    expect(ReglasCocina.estado(carneEn(11)), EstadoCoccion.quemado);
    expect(ReglasCocina.punto(carneEn(11)), 2);
  });

  test('la carne dorada pasa al plato con otro toque', () {
    var e = _correr(_toque(_partida(), _carneCruda), 6);
    e = _toque(e, const AccionCocina.plancha(0));
    expect(e.cocina.plancha.first, isNull);
    expect(e.cocina.platos.first.relleno, [Ingrediente.carne]);
  });

  test('la carne todavía cruda no se mueve', () {
    var e = _correr(_toque(_partida(), _carneCruda), 2);
    e = _toque(e, const AccionCocina.plancha(0));
    expect(e.cocina.plancha.first, isNotNull);
    expect(e.cocina.platos.every((p) => p.vacio), isTrue);
  });

  test('sin clientes, la carne dorada igual pasa a un plato', () {
    var e = _correr(_toque(_partida(const []), _carneCruda), 6);
    e = _toque(e, const AccionCocina.plancha(0));
    expect(e.cocina.plancha.first, isNull);
    expect(e.cocina.platos.first.relleno, [Ingrediente.carne]);

    // Y se le puede seguir poniendo de todo.
    e = _toque(e, const AccionCocina.ingrediente(Ingrediente.jitomate));
    e = _toque(e, const AccionCocina.ingrediente(Ingrediente.lechuga));
    expect(e.cocina.platos.first.relleno, [
      Ingrediente.carne,
      Ingrediente.jitomate,
      Ingrediente.lechuga,
    ]);
  });

  test('si todos los platos ya son pedidos de alguien, no se ponen encima', () {
    final soloCarne = _pedido([Ingrediente.carne]);
    final base = _partida([
      _cliente(1, soloCarne),
      _cliente(2, soloCarne, lugar: 1),
      _cliente(3, soloCarne, lugar: 1),
    ]);
    var e = base.copyWith(
      cocina: base.cocina.copyWith(
        platos: const [
          Plato(relleno: [Ingrediente.carne]),
          Plato(relleno: [Ingrediente.carne]),
          Plato(relleno: [Ingrediente.carne]),
        ],
      ),
    );
    e = _correr(_toque(e, _carneCruda), 6);
    e = _toque(e, const AccionCocina.plancha(0));
    expect(e.cocina.plancha.first, isNotNull);
    expect(e.eventos.last.tipo, TipoEvento.sinPlato);
  });

  test('lo que se toca después de elegir un plato cae en ese plato', () {
    var e = _toque(_partida(const []), const AccionCocina.plato(2));
    expect(e.cocina.platoSeleccionado, 2);
    e = _toque(e, const AccionCocina.ingrediente(Ingrediente.lechuga));
    e = _toque(e, const AccionCocina.ingrediente(Ingrediente.jitomate));
    expect(e.cocina.platos[2].relleno, [
      Ingrediente.lechuga,
      Ingrediente.jitomate,
    ]);
    // Otro toque al plato lo suelta.
    e = _toque(e, const AccionCocina.plato(2));
    expect(e.cocina.platoSeleccionado, isNull);
  });

  test('las verduras van al plato al que le faltan', () {
    final e = _partida([
      _cliente(1, _pedido([Ingrediente.lechuga, Ingrediente.carne])),
      _cliente(2, _pedido([Ingrediente.jitomate, Ingrediente.carne]), lugar: 1),
    ]);
    var k = e.copyWith(
      cocina: e.cocina.copyWith(
        platos: const [
          Plato(relleno: [Ingrediente.carne, Ingrediente.lechuga]),
          Plato(relleno: [Ingrediente.carne]),
          Plato(),
        ],
      ),
    );
    k = _toque(k, const AccionCocina.ingrediente(Ingrediente.jitomate));
    expect(k.cocina.platos[1].relleno, [
      Ingrediente.carne,
      Ingrediente.jitomate,
    ]);
    // El plato 0 ya era la hamburguesa de alguien: no se toca.
    expect(k.cocina.platos[0].relleno, hasLength(2));
  });

  test('se cierra primero la hamburguesa del que lleva más esperando', () {
    // El 1 llegó primero y quiere carne y jitomate; el 2 también lo quiere
    // pero con lechuga. El jitomate va al plato que cierra la del 1, aunque
    // el otro esté más avanzado.
    final e = _partida([
      _cliente(1, _pedido([Ingrediente.jitomate, Ingrediente.carne])),
      _cliente(
        2,
        _pedido([Ingrediente.lechuga, Ingrediente.jitomate, Ingrediente.carne]),
        lugar: 1,
        paciencia: 20,
      ),
    ]);
    var k = e.copyWith(
      cocina: e.cocina.copyWith(
        platos: const [
          Plato(relleno: [Ingrediente.carne, Ingrediente.lechuga]),
          Plato(relleno: [Ingrediente.carne]),
          Plato(),
          Plato(),
        ],
      ),
    );
    k = _toque(k, const AccionCocina.ingrediente(Ingrediente.jitomate));
    expect(k.cocina.platos[1].relleno, [
      Ingrediente.carne,
      Ingrediente.jitomate,
    ]);
    // Y al tocar ese plato se lo llevan al 1 (que paga y se va).
    k = _toque(k, const AccionCocina.plato(1));
    expect(k.clientes.map((c) => c.id), [2]);
  });

  test('una hamburguesa que dos esperan va al que llegó primero', () {
    final pedido = _pedido([Ingrediente.carne]);
    final e = _partida([
      _cliente(5, pedido, lugar: 1, paciencia: 10),
      _cliente(4, pedido),
    ]);
    var k = e.copyWith(
      cocina: e.cocina.copyWith(
        platos: const [
          Plato(relleno: [Ingrediente.carne]),
          Plato(),
          Plato(),
          Plato(),
        ],
      ),
    );
    k = _toque(k, const AccionCocina.plato(0));
    // El 4 paga y se va; el 5 sigue esperando la suya.
    expect(k.clientes.map((c) => c.id), [5]);
  });

  test('se sigue armando la del que llegó primero aunque el plato ya sea '
      'el pedido de uno que llegó después', () {
    // El 1 quiere carne, lechuga y jitomate; el 2, que llegó después, solo
    // carne y lechuga. El plato 0 ya sería la del 2, pero el jitomate va
    // ahí para cerrar la del 1 (no a un plato vacío).
    final e = _partida([
      _cliente(
        1,
        _pedido([Ingrediente.jitomate, Ingrediente.lechuga, Ingrediente.carne]),
      ),
      _cliente(2, _pedido([Ingrediente.lechuga, Ingrediente.carne]), lugar: 1),
    ]);
    var k = e.copyWith(
      cocina: e.cocina.copyWith(
        platos: const [
          Plato(relleno: [Ingrediente.carne, Ingrediente.lechuga]),
          Plato(),
          Plato(),
          Plato(),
        ],
      ),
    );
    k = _toque(k, const AccionCocina.ingrediente(Ingrediente.jitomate));
    expect(k.cocina.platos[0].relleno, [
      Ingrediente.carne,
      Ingrediente.lechuga,
      Ingrediente.jitomate,
    ]);
    expect(k.cocina.platos.skip(1).every((p) => p.vacio), isTrue);
    k = _toque(k, const AccionCocina.plato(0));
    expect(k.clientes.map((c) => c.id), [2]);
  });

  test('la segunda carne de una doble va al plato del que llegó primero', () {
    final e = _partida([
      _cliente(1, _pedido([Ingrediente.carne, Ingrediente.carne])),
      _cliente(2, _pedido([Ingrediente.carne]), lugar: 1),
    ]);
    var k = e.copyWith(
      cocina: e.cocina.copyWith(
        platos: const [
          Plato(relleno: [Ingrediente.carne]),
          Plato(),
          Plato(),
          Plato(),
        ],
      ),
    );
    k = _correr(_toque(k, _carneCruda), 6);
    k = _toque(k, const AccionCocina.plancha(0));
    expect(k.cocina.platos[0].relleno, [Ingrediente.carne, Ingrediente.carne]);
    k = _toque(k, const AccionCocina.plato(0));
    expect(k.clientes.map((c) => c.id), [2]);
  });

  test('no se echa a perder la hamburguesa lista del que llegó primero', () {
    final e = _partida([
      _cliente(1, _pedido([Ingrediente.carne])),
      _cliente(2, _pedido([Ingrediente.lechuga, Ingrediente.carne]), lugar: 1),
    ]);
    var k = e.copyWith(
      cocina: e.cocina.copyWith(
        platos: const [
          Plato(relleno: [Ingrediente.carne]),
          Plato(),
          Plato(),
          Plato(),
        ],
      ),
    );
    k = _toque(k, const AccionCocina.ingrediente(Ingrediente.lechuga));
    expect(k.cocina.platos[0].relleno, [Ingrediente.carne]);
    expect(k.cocina.platos[1].relleno, [Ingrediente.lechuga]);
  });

  group('cada plato es del que lleva más tiempo esperando', () {
    const carne = Ingrediente.carne;
    const lechuga = Ingrediente.lechuga;
    const jitomate = Ingrediente.jitomate;

    EstadoPartida con(List<List<Ingrediente>> pedidos, List<Plato> platos) {
      final e = _partida([
        for (final (i, p) in pedidos.indexed)
          _cliente(i + 1, _pedido(p), lugar: i),
      ]);
      return e.copyWith(
        cocina: e.cocina.copyWith(
          platos: [
            ...platos,
            for (var i = platos.length; i < ReglasCocina.platos; i++)
              const Plato(),
          ],
        ),
      );
    }

    test('tocar el del primero, a medias, no se lo da a otro al que ya le '
        'serviría', () {
      // El 1 quiere carne, lechuga y jitomate; el 2, que llegó después, solo
      // carne y lechuga: el plato es del 1 y le falta el jitomate.
      var e = con(
        [
          [carne, lechuga, jitomate],
          [carne, lechuga],
        ],
        const [
          Plato(relleno: [carne, lechuga]),
        ],
      );
      expect(ReglasCocina.clienteParaPlato(e, 0), isNull);
      e = _toque(e, const AccionCocina.plato(0));
      expect(e.clientes.map((c) => c.id), [1, 2]);
      expect(e.cocina.platos[0].relleno, [carne, lechuga]);
      expect(e.eventos.last.tipo, TipoEvento.leFalta);
      expect(e.eventos.last.cosa, jitomate);
      // Quedó elegido: el jitomate va ahí y otro toque se lo da al 1. Otra
      // carne no, porque el 1 no la pidió.
      expect(ReglasCocina.platoPara(e, carne), 1);
      e = _toque(e, const AccionCocina.ingrediente(jitomate));
      e = _toque(e, const AccionCocina.plato(0));
      expect(e.clientes.map((c) => c.id), [2]);
    });

    test('con otro plato igual, ese sí es del segundo', () {
      final e = con(
        [
          [carne, lechuga, jitomate],
          [carne, lechuga],
        ],
        const [
          Plato(relleno: [carne, lechuga]),
          Plato(relleno: [carne, lechuga]),
        ],
      );
      expect(ReglasCocina.clienteParaPlato(e, 0), isNull);
      expect(ReglasCocina.clienteParaPlato(e, 1), 2);
    });

    test('si el primero tiene otro igual de avanzado, el listo del segundo sí '
        'se entrega', () {
      final e = con(
        [
          [carne, lechuga, jitomate],
          [carne, lechuga],
        ],
        const [
          Plato(relleno: [carne, lechuga]),
          Plato(relleno: [carne, jitomate]),
        ],
      );
      expect(ReglasCocina.clienteParaPlato(e, 0), 2);
      expect(ReglasCocina.platoPara(e, lechuga), 1);
    });

    test('de dos platos iguales y listos, cualquiera se entrega', () {
      final e = con(
        [
          [carne, lechuga],
        ],
        const [
          Plato(relleno: [carne, lechuga]),
          Plato(relleno: [carne, lechuga]),
        ],
      );
      for (final i in [0, 1]) {
        expect(ReglasCocina.clienteParaPlato(e, i), 1);
        expect(_toque(e, AccionCocina.plato(i)).clientes, isEmpty);
      }
      // Y a ninguno se le pone algo encima.
      expect(ReglasCocina.platoPara(e, jitomate), 2);
    });

    test('lo que solo pidió el segundo no se pone en el plato del primero', () {
      // Una sola carne servida: es del 1. La lechuga del 2 empieza otro
      // plato, y la siguiente carne va con ella.
      var e = con(
        [
          [carne, jitomate],
          [carne, lechuga],
        ],
        const [
          Plato(relleno: [carne]),
        ],
      );
      e = _toque(e, const AccionCocina.ingrediente(lechuga));
      expect(e.cocina.platos[0].relleno, [carne]);
      expect(e.cocina.platos[1].relleno, [lechuga]);
      expect(ReglasCocina.platoPara(e, carne), 1);
      expect(ReglasCocina.platoPara(e, jitomate), 0);
    });

    test('lo que nadie pidió no echa a perder el del primero', () {
      final e = con(
        [
          [carne, jitomate],
        ],
        const [
          Plato(relleno: [carne]),
        ],
      );
      expect(ReglasCocina.platoPara(e, lechuga), 1);
    });

    test('la carne de más nunca se queda en la lumbre: si no hay otro lugar, '
        'va con el que llegó al último', () {
      final e = con(
        [
          [carne, jitomate],
          [carne, lechuga],
          [carne, jitomate],
          [carne, lechuga],
        ],
        const [
          Plato(relleno: [carne]),
          Plato(relleno: [carne]),
          Plato(relleno: [carne]),
          Plato(relleno: [carne]),
        ],
      );
      expect(ReglasCocina.platoPara(e, carne), 3);
    });

    test('tocar a un cliente sí se lo da a él: eso lo decide el jugador', () {
      var e = con(
        [
          [carne, lechuga, jitomate],
          [carne, lechuga],
        ],
        const [
          Plato(relleno: [carne, lechuga]),
        ],
      );
      e = _toque(e, const AccionCocina.cliente(2));
      expect(e.clientes.map((c) => c.id), [1]);
    });
  });

  test('lo que nadie pidió va al plato sin dueño que ya tiene carne', () {
    final base = _partida(const []);
    final e = _toque(
      base.copyWith(
        cocina: base.cocina.copyWith(
          platos: const [
            Plato(),
            Plato(relleno: [Ingrediente.carne]),
            Plato(),
          ],
        ),
      ),
      const AccionCocina.ingrediente(Ingrediente.jitomate),
    );
    expect(e.cocina.platos[1].relleno, [
      Ingrediente.carne,
      Ingrediente.jitomate,
    ]);
  });

  test('tocar el plato listo se lo entrega al cliente, que paga', () {
    final base = _partida();
    var e = base.copyWith(
      cocina: base.cocina.copyWith(
        platos: const [
          Plato(relleno: [Ingrediente.carne, Ingrediente.lechuga]),
          Plato(),
          Plato(),
        ],
      ),
    );
    expect(ReglasCocina.clienteParaPlato(e, 0), 7);
    e = _toque(e, const AccionCocina.plato(0));
    expect(e.clientes, isEmpty);
    expect(e.monedas, greaterThan(0));
    expect(e.cocina.platos.first.vacio, isTrue);
  });

  test('tocar al cliente también le entrega su plato', () {
    final base = _partida();
    final e = _toque(
      base.copyWith(
        cocina: base.cocina.copyWith(
          platos: const [
            Plato(),
            Plato(relleno: [Ingrediente.lechuga, Ingrediente.carne]),
            Plato(),
          ],
        ),
      ),
      const AccionCocina.cliente(7),
    );
    expect(e.clientes, isEmpty);
  });

  test('un plato a medias se selecciona y se puede tirar', () {
    final base = _partida().copyWith(monedas: 20);
    var e = base.copyWith(
      cocina: base.cocina.copyWith(
        platos: const [
          Plato(relleno: [Ingrediente.carne]),
          Plato(),
          Plato(),
        ],
      ),
    );
    e = _toque(e, const AccionCocina.plato(0));
    expect(e.cocina.platoSeleccionado, 0);
    expect(e.clientes, hasLength(1));

    final tirado = _toque(e, const AccionCocina.basura());
    expect(tirado.cocina.platos.first.vacio, isTrue);
    expect(tirado.cocina.platoSeleccionado, isNull);
    expect(tirado.monedas, 15);

    final sinPlato = _toque(base, const AccionCocina.basura());
    expect(sinPlato.eventos.last.tipo, TipoEvento.eligePlato);
    expect(sinPlato.monedas, 20);
  });

  test('tocar la carne quemada la tira y cuesta monedas', () {
    var e = _toque(_partida().copyWith(monedas: 20), _carneCruda);
    e = _correr(e, 13);
    e = _toque(e, const AccionCocina.plancha(0));
    expect(e.cocina.plancha.first, isNull);
    expect(e.monedas, 15);
    expect(e.eventos.map((ev) => ev.tipo), contains(TipoEvento.quemado));
  });

  group('extras directo al cliente', () {
    final conPapas = _cliente(
      7,
      _pedido([Ingrediente.carne], extras: [Ingrediente.papas]),
    );

    test('las papas listas pasan solas al escurridor y de ahí al cliente', () {
      var e = _toque(_partida([conPapas]), const AccionCocina.freidora(0));
      e = _correr(e, 5);
      expect(e.cocina.freidora.first, isNull);
      expect(e.cocina.escurridor, [Ingrediente.papas]);
      e = _toque(e, const AccionCocina.escurridor(0));
      expect(e.cocina.escurridor, isEmpty);
      expect(e.clientes.single.extrasServidos, [Ingrediente.papas]);
      expect(e.clientes.single.completo, isFalse);
    });

    test('paga hasta que tiene la hamburguesa y lo demás', () {
      final base = _partida([conPapas]);
      var e = base.copyWith(
        cocina: base.cocina.copyWith(
          platos: const [
            Plato(relleno: [Ingrediente.carne]),
            Plato(),
            Plato(),
          ],
        ),
      );
      e = _toque(e, const AccionCocina.plato(0));
      expect(e.clientes.single.hamburguesaServida, isTrue);
      expect(e.monedas, 0);

      e = _correr(_toque(e, const AccionCocina.freidora(0)), 5);
      e = _toque(e, const AccionCocina.escurridor(0));
      expect(e.clientes, isEmpty);
      expect(e.clientesAtendidos, 1);
      expect(e.monedas, greaterThanOrEqualTo(conPapas.pedido.precio));
    });

    test('lo frito listo vuela solo al escurridor y ahí ya no se quema', () {
      var e = _toque(_partida(), const AccionCocina.freidora(0));
      e = _correr(e, 3.5);
      expect(e.cocina.freidora.first, isNull);
      expect(e.cocina.escurridor, [Ingrediente.papas]);
      final vuelo = e.eventos.lastWhere(
        (ev) => ev.tipo == TipoEvento.movimiento,
      );
      expect(vuelo.donde, const Ubicacion.freidora(0));
      expect(vuelo.hacia, const Ubicacion.escurridor(0));
      // Pasa el tiempo y ahí sigue, igual.
      expect(_correr(e, 20).cocina.escurridor, [Ingrediente.papas]);
    });

    test('con el escurridor lleno lo frito se queda en el aceite', () {
      final base = _partida();
      var e = base.copyWith(
        cocina: base.cocina.copyWith(
          escurridor: List.filled(
            ReglasCocina.lugaresEscurridor,
            Ingrediente.papas,
          ),
        ),
      );
      e = _correr(_toque(e, const AccionCocina.freidora(0)), 5);
      expect(e.cocina.freidora.first, isNotNull);
      expect(
        ReglasCocina.estado(_correr(e, 8).cocina.freidora.first!),
        EstadoCoccion.quemado,
      );
    });

    test('las aguas se sirven solas a la charola y empiezan otro vaso', () {
      var e = _partida();
      expect(e.cocina.bebidas.single?.ingrediente, Ingrediente.jamaica);
      e = _correr(e, 3.5);
      expect(e.cocina.charola, [Ingrediente.jamaica]);
      expect(e.cocina.bebidas.single, isNotNull);
      expect(
        ReglasCocina.estado(e.cocina.bebidas.single!),
        isNot(EstadoCoccion.listo),
      );
      // Se llena la charola y el siguiente vaso espera lleno en su lugar.
      e = _correr(e, 10);
      expect(e.cocina.charola, hasLength(ReglasCocina.lugaresCharola));
      expect(
        ReglasCocina.estado(e.cocina.bebidas.single!),
        EstadoCoccion.listo,
      );
    });

    test('de la charola se le entrega al cliente que lo pidió', () {
      final base = _partida([conPapas]);
      var e = base.copyWith(
        cocina: base.cocina.copyWith(
          charola: const [Ingrediente.jamaica],
          escurridor: const [Ingrediente.papas],
        ),
      );
      // Nadie pidió agua: se queda.
      e = _toque(e, const AccionCocina.charola(0));
      expect(e.cocina.charola, [Ingrediente.jamaica]);
      expect(e.eventos.last.tipo, TipoEvento.nadieLoPidio);

      e = _toque(e, const AccionCocina.escurridor(0));
      expect(e.cocina.escurridor, isEmpty);
      expect(e.clientes.single.extrasServidos, [Ingrediente.papas]);
      expect(e.eventos.last.hacia, const Ubicacion.cliente(0));
    });

    test('con la charola llena avisa y no se mueve', () {
      final base = _partida();
      var e = base.copyWith(
        cocina: base.cocina.copyWith(
          charola: List.filled(ReglasCocina.lugaresCharola, Ingrediente.papas),
        ),
      );
      e = _correr(e, 3.5);
      e = _toque(e, const AccionCocina.bebida(0));
      expect(e.cocina.bebidas.first, isNotNull);
      expect(e.eventos.last.tipo, TipoEvento.charolaLlena);
    });

    test('va primero al que lleva más tiempo esperando', () {
      final apurado = _cliente(
        9,
        _pedido([Ingrediente.carne], extras: [Ingrediente.jamaica]),
        lugar: 1,
        paciencia: 50,
      );
      final calmado = _cliente(
        8,
        _pedido([Ingrediente.carne], extras: [Ingrediente.jamaica]),
        paciencia: 400,
      );
      var e = _correr(_partida([calmado, apurado]), 3.5);
      expect(e.cocina.charola, [Ingrediente.jamaica]);
      e = _toque(e, const AccionCocina.charola(0));
      // El 8 llegó antes, aunque el 9 tenga menos paciencia.
      final servido = e.clientes.firstWhere((c) => c.id == 8);
      expect(servido.extrasServidos, [Ingrediente.jamaica]);
    });
  });

  test('cocción instantánea deja todo listo', () {
    var e = _toque(
      _partida().copyWith(powerUps: {PowerUp.coccionInstantanea: 1}),
      _carneCruda,
    );
    e = ReglasPartida.usarPowerUp(e, PowerUp.coccionInstantanea);
    expect(ReglasCocina.estado(e.cocina.plancha.first!), EstadoCoccion.listo);
  });

  test('con fuego rápido todo se cocina al doble', () {
    final e = _toque(_partida(), _carneCruda);
    final normal = ReglasPartida.avanzar(e, 1).cocina.plancha.first!.segundos;
    final rapido = ReglasPartida.avanzar(
      e.copyWith(fuegoRapidoRestante: 5),
      1,
    ).cocina.plancha.first!.segundos;
    expect(rapido, closeTo(normal * 2, 1e-9));
  });

  test('en la cuenta regresiva o en pausa no se puede tocar', () {
    final cuenta = ReglasPartida.inicial(_nivel, semilla: 1);
    expect(_toque(cuenta, _carneCruda), cuenta);
    final pausa = ReglasPartida.pausar(_partida(), pausada: true);
    expect(_toque(pausa, _carneCruda), pausa);
  });

  test('cada carne quemada se cuenta una sola vez', () {
    var e = _toque(_partida(), _carneCruda);
    e = _correr(e, 13);
    expect(e.quemados, 1);
    e = _correr(e, 10);
    expect(e.quemados, 1);
  });
}
