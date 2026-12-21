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
  metas: [1000, 2000, 3000],
  lugares: 4,
  segundosEntreClientes: 10,
  ingredientes: [
    Ingrediente.panArriba,
    Ingrediente.panAbajo,
    Ingrediente.carne,
    Ingrediente.lechuga,
    Ingrediente.papas,
  ],
  clientes: [TipoCliente.estudiante],
);

const _soloCarne = Pedido(
  capas: [Ingrediente.panArriba, Ingrediente.carne, Ingrediente.panAbajo],
);

ClienteEnFila _cliente(int id, {int lugar = 0, double paciencia = 400}) =>
    ClienteEnFila(
      id: id,
      lugar: lugar,
      tipo: TipoCliente.estudiante,
      pedido: _soloCarne,
      pacienciaTotal: 500,
      pacienciaRestante: paciencia,
    );

EstadoPartida _partida({
  List<ClienteEnFila> clientes = const [],
  Modificadores modificadores = const Modificadores(),
}) => ReglasPartida.inicial(
  _nivel,
  semilla: 1,
  conCuentaRegresiva: false,
  modificadores: modificadores,
).copyWith(siguienteClienteEn: 999, clientes: clientes);

EstadoPartida _correr(EstadoPartida e, double segundos) {
  var estado = e;
  for (var t = 0.0; t < segundos - 1e-9; t += .05) {
    estado = ReglasPartida.avanzar(estado, .05);
  }
  return estado;
}

EstadoPartida _toque(EstadoPartida e, AccionCocina a) =>
    ReglasCocina.tocar(e, a);

const _cruda = AccionCocina.ingrediente(Ingrediente.carne);
const _plancha0 = AccionCocina.plancha(0);

void main() {
  group('en su punto', () {
    test('sacarla en el primer segundo da propina y marca el plato', () {
      var e = _correr(_toque(_partida(), _cruda), 3.7);
      expect(ReglasCocina.enSuPunto(e.cocina.plancha.first!), isTrue);
      e = _toque(e, _plancha0);
      expect(e.monedas, ReglasPartida.propinaEnSuPunto);
      expect(e.enSuPunto, 1);
      expect(e.cocina.platos.first.enSuPunto, isTrue);
      expect(e.eventos.map((ev) => ev.tipo), contains(TipoEvento.enSuPunto));
    });

    test('si se te pasa, vale lo normal: no hay castigo', () {
      var e = _correr(_toque(_partida(), _cruda), 5);
      expect(ReglasCocina.enSuPunto(e.cocina.plancha.first!), isFalse);
      e = _toque(e, _plancha0);
      expect(e.monedas, 0);
      expect(e.cocina.platos.first.relleno, [Ingrediente.carne]);
      expect(e.cocina.platos.first.enSuPunto, isFalse);
    });

    test('con mejor plancha se dora antes, pero dura lo mismo en su punto', () {
      final e = _toque(
        _partida(modificadores: const Modificadores(velocidadPlancha: 1.5)),
        _cruda,
      );
      double cuanto(bool Function(Coccion) es) {
        var estado = e;
        var suma = 0.0;
        for (var t = 0.0; t < 12; t += .05) {
          estado = ReglasPartida.avanzar(estado, .05);
          if (es(estado.cocina.plancha.first!)) suma += .05;
        }
        return suma;
      }

      expect(cuanto(ReglasCocina.enSuPunto), closeTo(1, .11));
      // Y tampoco se quema antes de tiempo: 4 s desde que queda lista.
      expect(
        cuanto((c) => ReglasCocina.estado(c) == EstadoCoccion.listo),
        closeTo(4, .11),
      );
    });

    test('las papas no tienen ese segundo', () {
      expect(
        ReglasCocina.enSuPunto(
          const Coccion(ingrediente: Ingrediente.papas, segundos: 3.1),
        ),
        isFalse,
      );
    });
  });

  group('la piñata', () {
    EstadoPartida conPlato({required bool enSuPunto, int picos = 0}) {
      final e = _partida(clientes: [_cliente(1), _cliente(2, lugar: 1)]);
      return e.copyWith(
        picos: picos,
        cocina: e.cocina.copyWith(
          platos: [
            Plato(relleno: const [Ingrediente.carne], enSuPunto: enSuPunto),
            const Plato(),
          ],
        ),
      );
    }

    test('cada plato prende un pico, y dos si iba en su punto', () {
      const plato = AccionCocina.plato(0);
      expect(_toque(conPlato(enSuPunto: false), plato).picos, 1);
      final e = _toque(conPlato(enSuPunto: true), plato);
      expect(e.picos, 2);
      final picos = e.eventos.firstWhere((ev) => ev.tipo == TipoEvento.picos);
      expect(picos.donde, const Ubicacion.cliente(0));
      expect(picos.hacia, const Ubicacion.pinata());
      expect(picos.valor, 2);
    });

    test('se llena en siete y avisa; no se pasa', () {
      final e = _toque(
        conPlato(enSuPunto: true, picos: 6),
        const AccionCocina.plato(0),
      );
      expect(e.picos, 7);
      expect(e.eventos.map((ev) => ev.tipo), contains(TipoEvento.pinataLlena));
    });

    test('a medias no se rompe', () {
      final e = conPlato(enSuPunto: false, picos: 6);
      expect(_toque(e, const AccionCocina.pinata()), e);
    });
  });

  group('la Hora de fiesta', () {
    EstadoPartida fiesta(EstadoPartida e) =>
        _toque(e.copyWith(picos: 7), const AccionCocina.pinata());

    test('empieza al pegarle, dura 6 s y vacía la piñata', () {
      final e = fiesta(_partida());
      expect(e.enFiesta, isTrue);
      expect(e.picos, 0);
      expect(_correr(e, 5.9).enFiesta, isTrue);
      expect(_correr(e, 6.1).enFiesta, isFalse);
    });

    test('todo queda al instante, en su punto, y nada se quema', () {
      final e = _correr(_toque(fiesta(_partida()), _cruda), .3);
      final carne = e.cocina.plancha.first!;
      expect(ReglasCocina.enSuPunto(carne), isTrue);
      expect(
        ReglasCocina.enSuPunto(_correr(e, 5).cocina.plancha.first!),
        isTrue,
      );
    });

    test('salva lo que se estaba quemando', () {
      final e = _correr(_toque(_partida(), _cruda), 8.5);
      expect(
        ReglasCocina.estado(e.cocina.plancha.first!),
        EstadoCoccion.quemandose,
      );
      expect(ReglasCocina.enSuPunto(fiesta(e).cocina.plancha.first!), isTrue);
    });

    test('las monedas valen doble y no se prenden picos', () {
      final e = _partida(clientes: [_cliente(1)]);
      final normal = ReglasPartida.servirHamburguesa(e, 1);
      final doble = ReglasPartida.servirHamburguesa(fiesta(e), 1);
      expect(doble.monedas, normal.monedas * 2);
      expect(doble.picos, 0);
      expect(doble.enFiesta, isTrue);
    });

    test('nadie pierde la paciencia y la fila se llena', () {
      final e = fiesta(
        _partida(clientes: [_cliente(1, paciencia: 3)])
            .copyWith(clientesCreados: 5),
      );
      final despues = _correr(e, 4);
      expect(despues.strikes, 0);
      expect(
        despues.clientes.firstWhere((c) => c.id == 1).pacienciaRestante,
        3,
      );
      expect(despues.clientes, hasLength(_nivel.lugares));
    });

    test('viaja en el JSON del cooperativo', () {
      final e = fiesta(_partida());
      final copia = EstadoPartida.fromJson(e.toJson());
      expect(copia.fiestaRestante, e.fiestaRestante);
      expect(
        AccionCocina.fromJson(const AccionCocina.pinata().toJson()),
        const AccionCocina.pinata(),
      );
    });
  });
}
