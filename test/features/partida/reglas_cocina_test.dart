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
    Ingrediente.churros,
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

    expect(ReglasCocina.estado(carneEn(2)), EstadoCoccion.cocinando);
    expect(ReglasCocina.punto(carneEn(2)), closeTo(.4, .02));
    expect(ReglasCocina.estado(carneEn(6)), EstadoCoccion.listo);
    expect(ReglasCocina.estado(carneEn(10)), EstadoCoccion.quemandose);
    expect(ReglasCocina.margenQuemado(carneEn(10.5)), closeTo(.5, .02));
    expect(ReglasCocina.estado(carneEn(13)), EstadoCoccion.quemado);
    expect(ReglasCocina.punto(carneEn(13)), 2);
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

  test('si ningún plato le sirve, la carne se queda en la plancha', () {
    // Nadie quiere carne: el único cliente ya tiene su hamburguesa.
    final servido = _cliente(
      1,
      _pedido([Ingrediente.carne], extras: [Ingrediente.papas]),
    ).copyWith(hamburguesaServida: true);
    var e = _correr(_toque(_partida([servido]), _carneCruda), 6);
    e = _toque(e, const AccionCocina.plancha(0));
    expect(e.cocina.plancha.first, isNotNull);
    expect(e.eventos.last.tipo, TipoEvento.sinPlato);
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

  test('lo que nadie pidió no se pone en ningún plato', () {
    final e = _toque(
      _partida(),
      const AccionCocina.ingrediente(Ingrediente.jitomate),
    );
    expect(e.cocina.platos.every((p) => p.vacio), isTrue);
    expect(e.eventos.last.tipo, TipoEvento.nadieLoPidio);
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

    test('las papas listas se le entregan y se palomean', () {
      var e = _toque(_partida([conPapas]), const AccionCocina.freidora(0));
      e = _correr(e, 5);
      e = _toque(e, const AccionCocina.freidora(0));
      expect(e.cocina.freidora.first, isNull);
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
      e = _toque(e, const AccionCocina.freidora(0));
      expect(e.clientes, isEmpty);
      expect(e.clientesAtendidos, 1);
      expect(e.monedas, greaterThanOrEqualTo(conPapas.pedido.precio));
    });

    test('lo que nadie pidió se queda donde está', () {
      var e = _toque(_partida(), const AccionCocina.bebida(0));
      e = _correr(e, 3.5);
      e = _toque(e, const AccionCocina.bebida(0));
      expect(e.cocina.bebidas.first, isNotNull);
      expect(e.eventos.last.tipo, TipoEvento.nadieLoPidio);
    });

    test('el postre se entrega con un toque', () {
      final nina = _cliente(
        3,
        _pedido([Ingrediente.carne], extras: [Ingrediente.churros]),
      );
      final e = _toque(
        _partida([nina]),
        const AccionCocina.ingrediente(Ingrediente.churros),
      );
      expect(e.clientes.single.extrasServidos, [Ingrediente.churros]);
    });

    test('va primero al que tiene menos paciencia', () {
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
      var e = _toque(
        _partida([calmado, apurado]),
        const AccionCocina.bebida(0),
      );
      e = _toque(_correr(e, 3.5), const AccionCocina.bebida(0));
      final servido = e.clientes.firstWhere((c) => c.id == 9);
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
}
