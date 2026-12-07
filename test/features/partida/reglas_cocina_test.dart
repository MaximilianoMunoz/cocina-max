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
    Ingrediente.papas,
    Ingrediente.jamaica,
  ],
  clientes: [TipoCliente.estudiante],
);

const _pedido = Pedido(
  capas: [
    Ingrediente.panArriba,
    Ingrediente.lechuga,
    Ingrediente.carne,
    Ingrediente.panAbajo,
  ],
);

/// Partida ya corriendo, con un solo cliente conocido y sin que lleguen más.
EstadoPartida _partida() =>
    ReglasPartida.inicial(
      _nivel,
      semilla: 1,
      conCuentaRegresiva: false,
    ).copyWith(
      siguienteClienteEn: 999,
      clientes: const [
        ClienteEnFila(
          id: 7,
          lugar: 0,
          tipo: TipoCliente.estudiante,
          pedido: _pedido,
          pacienciaTotal: 500,
          pacienciaRestante: 500,
        ),
      ],
    );

/// Avanza en pasos cortos para que el chef camine con suavidad.
EstadoPartida _correr(EstadoPartida e, double segundos) {
  var estado = e;
  for (var t = 0.0; t < segundos - 1e-9; t += .05) {
    estado = ReglasPartida.avanzar(estado, .05);
  }
  return estado;
}

EstadoPartida _toque(
  EstadoPartida e,
  AccionCocina accion, {
  double espera = 1,
}) => _correr(ReglasCocina.encolar(e, 0, accion), espera);

void main() {
  test('la carne se cocina, queda lista y luego se quema', () {
    final puesta = _toque(
      _partida(),
      const AccionCocina.plancha(0),
      espera: .5,
    );
    final carne = puesta.cocina.plancha.first!;
    expect(carne.ingrediente, Ingrediente.carne);

    EstadoCoccion estadoEn(double s) =>
        ReglasCocina.estado(_correr(puesta, s).cocina.plancha.first!);
    expect(estadoEn(2), EstadoCoccion.cocinando);
    expect(estadoEn(6), EstadoCoccion.listo);
    expect(estadoEn(10), EstadoCoccion.quemandose);
    expect(estadoEn(13), EstadoCoccion.quemado);
  });

  test('el chef camina hasta la estación antes de cumplir el toque', () {
    final e = ReglasCocina.encolar(_partida(), 0, const AccionCocina.basura());
    final enCamino = ReglasPartida.avanzar(e, .05);
    expect(enCamino.chefs.first.x, greaterThan(e.chefs.first.x));
    expect(enCamino.chefs.first.cola, hasLength(1));
    final llego = _correr(e, 1);
    expect(llego.chefs.first.x, DisposicionCocina.basura);
    expect(llego.chefs.first.cola, isEmpty);
  });

  test('la fila del chef acepta hasta 4 toques', () {
    var e = _partida();
    for (var i = 0; i < 6; i++) {
      e = ReglasCocina.encolar(e, 0, const AccionCocina.basura());
    }
    expect(e.chefs.first.cola, hasLength(ReglasCocina.maxCola));
  });

  test('los ingredientes van al plato correcto', () {
    var e = _toque(
      _partida(),
      const AccionCocina.ingrediente(Ingrediente.panAbajo),
    );
    expect(e.cocina.platos.first.capas, [Ingrediente.panAbajo]);

    // Sin carne no se puede cerrar con el pan de arriba.
    e = _toque(e, const AccionCocina.ingrediente(Ingrediente.panArriba));
    expect(e.cocina.platos.first.capas, [Ingrediente.panAbajo]);
    expect(e.eventos.last.tipo, TipoEvento.sinPlato);

    e = _toque(e, const AccionCocina.ingrediente(Ingrediente.lechuga));
    expect(e.cocina.platos.first.capas, [
      Ingrediente.lechuga,
      Ingrediente.panAbajo,
    ]);

    // Un segundo pan de abajo empieza el siguiente plato.
    e = _toque(e, const AccionCocina.ingrediente(Ingrediente.panAbajo));
    expect(e.cocina.platos[1].capas, [Ingrediente.panAbajo]);
  });

  test(
    'la carne lista va al plato abierto; sin plato se queda en la plancha',
    () {
      var e = _toque(_partida(), const AccionCocina.plancha(0));
      e = _correr(e, 6);
      e = _toque(e, const AccionCocina.plancha(0));
      expect(e.cocina.plancha.first, isNotNull);
      expect(e.eventos.last.tipo, TipoEvento.sinPlato);

      e = _toque(e, const AccionCocina.ingrediente(Ingrediente.panAbajo));
      e = _toque(e, const AccionCocina.plancha(0));
      expect(e.cocina.plancha.first, isNull);
      expect(e.cocina.platos.first.capas, [
        Ingrediente.carne,
        Ingrediente.panAbajo,
      ]);
    },
  );

  test('tocar la carne quemada la tira y cuesta monedas', () {
    var e = _toque(
      _partida().copyWith(monedas: 20),
      const AccionCocina.plancha(0),
    );
    e = _correr(e, 13);
    e = _toque(e, const AccionCocina.plancha(0));
    expect(e.cocina.plancha.first, isNull);
    expect(e.monedas, 15);
    expect(e.eventos.map((ev) => ev.tipo), contains(TipoEvento.quemado));
  });

  test('un plato terminado se entrega solo al cliente que lo pidió', () {
    var e = _partida().copyWith(
      cocina: _partida().cocina.copyWith(
        platos: const [
          Plato(
            capas: [
              Ingrediente.panArriba,
              Ingrediente.carne,
              Ingrediente.lechuga,
              Ingrediente.panAbajo,
            ],
          ),
          Plato(),
          Plato(),
        ],
      ),
    );
    e = ReglasCocina.tocarPlato(e, 0, 0);
    expect(
      e.chefs.first.cola.single,
      const AccionCocina.entregar(plato: 0, clienteId: 7),
    );
    e = _correr(e, 1);
    expect(e.clientes, isEmpty);
    expect(e.monedas, greaterThan(0));
    expect(e.cocina.platos.first.vacio, isTrue);
  });

  test(
    'un plato que no coincide se selecciona y se puede entregar o tirar',
    () {
      final base = _partida().copyWith(monedas: 20);
      var e = base.copyWith(
        cocina: base.cocina.copyWith(
          platos: const [
            Plato(capas: [Ingrediente.carne, Ingrediente.panAbajo]),
            Plato(),
            Plato(),
          ],
        ),
      );
      e = ReglasCocina.tocarPlato(e, 0, 0);
      expect(e.cocina.platoSeleccionado, 0);
      expect(e.chefs.first.cola, isEmpty);

      final entregado = _correr(ReglasCocina.tocarCliente(e, 0, 7), 1);
      expect(entregado.eventos.last.tipo, TipoEvento.equivocado);
      expect(entregado.clientes, hasLength(1));

      final tirado = _toque(e, const AccionCocina.basura());
      expect(tirado.cocina.platos.first.vacio, isTrue);
      expect(tirado.monedas, 15);
    },
  );

  test('las papas listas van al plato que ya tiene hamburguesa', () {
    var e = _toque(
      _partida(),
      const AccionCocina.ingrediente(Ingrediente.panAbajo),
    );
    e = _toque(e, const AccionCocina.freidora(0));
    e = _correr(e, 5);
    e = _toque(e, const AccionCocina.freidora(0));
    expect(e.cocina.platos.first.extras, [Ingrediente.papas]);
  });

  test('la bebida se llena y se sirve', () {
    var e = _toque(_partida(), const AccionCocina.bebida(0));
    expect(
      ReglasCocina.estado(e.cocina.bebidas.first!),
      isNot(EstadoCoccion.listo),
    );
    e = _correr(e, 3);
    e = _toque(e, const AccionCocina.bebida(0));
    expect(e.cocina.platos.first.extras, [Ingrediente.jamaica]);
    expect(e.cocina.bebidas.first, isNull);
  });

  test('cocción instantánea deja todo listo', () {
    var e = _toque(
      _partida().copyWith(powerUps: {PowerUp.coccionInstantanea: 1}),
      const AccionCocina.plancha(0),
    );
    e = ReglasPartida.usarPowerUp(e, PowerUp.coccionInstantanea);
    expect(ReglasCocina.estado(e.cocina.plancha.first!), EstadoCoccion.listo);
  });

  test('con chef turbo camina al doble', () {
    final e = ReglasCocina.encolar(_partida(), 0, const AccionCocina.basura());
    final normal = ReglasPartida.avanzar(e, .1).chefs.first.x - e.chefs.first.x;
    final turbo =
        ReglasPartida.avanzar(e.copyWith(turboRestante: 5), .1).chefs.first.x -
        e.chefs.first.x;
    expect(turbo, closeTo(normal * 2, 1e-9));
  });
}
