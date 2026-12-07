import 'package:cocina_max/features/jugador/domain/perfil_jugador.dart';
import 'package:cocina_max/features/jugador/domain/reglas_progreso.dart';
import 'package:cocina_max/features/partida/domain/cocina.dart';
import 'package:cocina_max/features/partida/domain/estado_partida.dart';
import 'package:cocina_max/features/partida/domain/niveles.dart';
import 'package:cocina_max/features/partida/domain/reglas_partida.dart';
import 'package:cocina_max/features/partida/domain/resultado_partida.dart';
import 'package:flutter_test/flutter_test.dart';

final _primero = CatalogoNiveles.todos[0];
final _segundo = CatalogoNiveles.todos[1];

EstadoPartida _terminada({
  required int estrellas,
  int monedas = 120,
  int clientes = 6,
  Map<PowerUp, int> powerUpsQueQuedan = const {},
}) => ReglasPartida.inicial(_primero, semilla: 1).copyWith(
  monedas: monedas,
  clientesAtendidos: clientes,
  powerUps: powerUpsQueQuedan,
  resultado: estrellas > 0
      ? ResultadoPartida.victoria(estrellas: estrellas)
      : const ResultadoPartida.derrota(motivo: MotivoDerrota.metaNoAlcanzada),
);

void main() {
  const nuevo = PerfilJugador(uid: 'a');

  group('niveles', () {
    test('el primero está abierto y el segundo se abre con una estrella', () {
      expect(ReglasProgreso.desbloqueado(nuevo, _primero), isTrue);
      expect(ReglasProgreso.desbloqueado(nuevo, _segundo), isFalse);

      final conEstrella = nuevo.copyWith(estrellas: {_primero.id: 1});
      expect(ReglasProgreso.desbloqueado(conEstrella, _segundo), isTrue);
      expect(ReglasProgreso.nivelSiguiente(conEstrella).id, _segundo.id);
    });

    test('un jugador nuevo empieza por el primer nivel', () {
      expect(ReglasProgreso.nivelSiguiente(nuevo).id, _primero.id);
    });
  });

  group('mejoras', () {
    test('comprar descuenta el precio y sube el nivel', () {
      final p = nuevo.copyWith(monedas: 500);
      final precio = ReglasProgreso.costo(p, Mejora.plancha)!;
      final comprado = ReglasProgreso.comprarMejora(p, Mejora.plancha)!;

      expect(comprado.monedas, 500 - precio);
      expect(ReglasProgreso.nivelDe(comprado, Mejora.plancha), 1);
      expect(ReglasProgreso.costo(comprado, Mejora.plancha), precio * 2);
      expect(
        ReglasProgreso.modificadores(comprado).velocidadPlancha,
        closeTo(1.1, 1e-9),
      );
    });

    test('sin monedas suficientes no se compra', () {
      final pobre = nuevo.copyWith(monedas: 10);
      expect(ReglasProgreso.comprarMejora(pobre, Mejora.plancha), isNull);
      expect(ReglasProgreso.comprarPowerUp(pobre, PowerUp.fuegoRapido), isNull);
    });

    test('el lugar extra de plancha se compra una sola vez', () {
      final rico = nuevo.copyWith(monedas: 5000);
      final conLugar = ReglasProgreso.comprarMejora(rico, Mejora.lugarPlancha)!;
      expect(ReglasProgreso.modificadores(conLugar).lugaresPlancha, 4);
      expect(ReglasProgreso.costo(conLugar, Mejora.lugarPlancha), isNull);
      expect(
        ReglasProgreso.comprarMejora(conLugar, Mejora.lugarPlancha),
        isNull,
      );
    });
  });

  group('resultado de una partida', () {
    test('suma monedas, XP y estrellas, y descuenta los power-ups usados', () {
      final p = nuevo.copyWith(
        monedas: 300,
        powerUps: {PowerUp.congelarPaciencia: 2},
      );
      final (despues, r) = ReglasProgreso.aplicarPartida(
        p,
        // Llevó 1 congelar y no le quedó ninguno: lo usó.
        _terminada(estrellas: 2),
        llevados: {PowerUp.congelarPaciencia: 1},
      );

      expect(despues.monedas, 420);
      expect(despues.estrellas[_primero.id], 2);
      expect(despues.powerUps[PowerUp.congelarPaciencia], 1);
      expect(despues.partidasJugadas, 1);
      expect(r.estrellasNuevas, 2);
      expect(r.xp, 6 * 5 + 2 * 20);
    });

    test('cumplir el reto del nivel paga su premio', () {
      final conReto = _segundo;
      final reto = conReto.reto!;
      EstadoPartida jugada({required bool gano}) =>
          ReglasPartida.inicial(conReto, semilla: 1).copyWith(
            monedas: 120,
            clientesAtendidos: reto.meta,
            resultado: gano
                ? const ResultadoPartida.victoria(estrellas: 1)
                : const ResultadoPartida.derrota(
                    motivo: MotivoDerrota.metaNoAlcanzada,
                  ),
          );

      final (despues, r) = ReglasProgreso.aplicarPartida(
        nuevo,
        jugada(gano: true),
        llevados: const {},
      );
      expect(r.premioReto, reto.premio);
      expect(despues.monedas, nuevo.monedas + 120 + reto.premio);

      final (_, perdio) = ReglasProgreso.aplicarPartida(
        nuevo,
        jugada(gano: false),
        llevados: const {},
      );
      expect(perdio.premioReto, 0);

      final (_, enPareja) = ReglasProgreso.aplicarPartida(
        nuevo,
        jugada(gano: true),
        llevados: const {},
        conEstrellas: false,
      );
      expect(enPareja.premioReto, 0);
    });

    test('repetir con menos estrellas no quita la mejor marca', () {
      final p = nuevo.copyWith(estrellas: {_primero.id: 3});
      final (despues, r) = ReglasProgreso.aplicarPartida(
        p,
        _terminada(estrellas: 1),
        llevados: const {},
      );
      expect(despues.estrellas[_primero.id], 3);
      expect(r.estrellasNuevas, 0);
    });

    test('en pareja cuentan monedas y XP pero no estrellas', () {
      final (despues, r) = ReglasProgreso.aplicarPartida(
        nuevo,
        _terminada(estrellas: 3),
        llevados: const {},
        conEstrellas: false,
      );
      expect(despues.estrellas, isEmpty);
      expect(despues.monedas, nuevo.monedas + 120);
      expect(r.estrellasNuevas, 0);
    });

    test('la partida rápida guarda el récord de monedas', () {
      final rapida = ReglasProgreso.nivelRapida(nuevo);
      final e = ReglasPartida.inicial(rapida, semilla: 1).copyWith(
        monedas: 250,
        resultado: const ResultadoPartida.victoria(estrellas: 1),
      );
      final (despues, r) = ReglasProgreso.aplicarPartida(
        nuevo,
        e,
        llevados: const {},
      );
      expect(r.recordRapida, isTrue);
      expect(despues.recordRapida, 250);
      expect(despues.estrellas, isEmpty);
    });

    test('perder también suma lo que se ganó', () {
      final (despues, r) = ReglasProgreso.aplicarPartida(
        nuevo,
        _terminada(estrellas: 0, monedas: 30, clientes: 2),
        llevados: const {},
      );
      expect(despues.monedas, nuevo.monedas + 30);
      expect(r.xp, 10);
      expect(despues.estrellas, isEmpty);
    });

    test('200 XP suben un nivel de jugador', () {
      final casi = nuevo.copyWith(xp: 190);
      final (despues, r) = ReglasProgreso.aplicarPartida(
        casi,
        _terminada(estrellas: 1),
        llevados: const {},
      );
      expect(ReglasProgreso.nivelJugador(despues), 2);
      expect(r.subioDeNivel, isTrue);
    });
  });
}
