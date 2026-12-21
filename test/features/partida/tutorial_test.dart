import 'package:cocina_max/features/partida/domain/cocina.dart';
import 'package:cocina_max/features/partida/domain/estado_partida.dart';
import 'package:cocina_max/features/partida/domain/niveles.dart';
import 'package:cocina_max/features/partida/domain/reglas_cocina.dart';
import 'package:cocina_max/features/partida/domain/reglas_partida.dart';
import 'package:cocina_max/features/partida/presentation/tutorial.dart';
import 'package:flutter_test/flutter_test.dart';

/// Juega el primer nivel tocando solo lo que señala la mano, un toque cada
/// [ritmo] segundos.
({EstadoPartida fin, int fiestas}) _seguirLaMano(int semilla, double ritmo) {
  var e = ReglasPartida.inicial(CatalogoNiveles.todos.first, semilla: semilla);
  var espera = 0.0;
  var fiestas = 0;
  while (!e.terminada) {
    final paso = pasoTutorial(e);
    expect(paso.texto, isNotEmpty);
    espera -= .1;
    if (paso.senalar case final accion? when espera <= 0) {
      if (accion is AccionPinata) fiestas++;
      e = ReglasCocina.tocar(e, accion);
      espera = ritmo;
    }
    e = ReglasPartida.avanzar(e, .1);
  }
  return (fin: e, fiestas: fiestas);
}

void main() {
  test('siguiendo solo la mano se gana el primer nivel', () {
    for (var semilla = 1; semilla <= 20; semilla++) {
      // Alguien que lee cada consejo antes de tocar.
      final (:fin, :fiestas) = _seguirLaMano(semilla, 1.8);
      expect(
        ReglasPartida.estrellasPara(fin.monedas, fin.nivel.metas),
        greaterThanOrEqualTo(1),
        reason: 'semilla $semilla: ganó \$${fin.monedas}',
      );
      expect(fin.quemados, 0, reason: 'semilla $semilla');
    }
  });

  test('a buen paso el tutorial también enseña la piñata', () {
    final partidas = [for (var s = 1; s <= 10; s++) _seguirLaMano(s, 1)];
    expect(partidas.every((p) => p.fiestas >= 1), isTrue);
  });

  test('siempre hay un consejo, aunque no haya nada que tocar', () {
    final inicio = ReglasPartida.inicial(
      CatalogoNiveles.todos.first,
      semilla: 1,
    );
    expect(pasoTutorial(inicio).senalar, isNull);
    expect(pasoTutorial(inicio).texto, isNotEmpty);
    final sinClientes = inicio.copyWith(segundosCuenta: 0);
    expect(pasoTutorial(sinClientes).texto, isNotEmpty);
  });
}
