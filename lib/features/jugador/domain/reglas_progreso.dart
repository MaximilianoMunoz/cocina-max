import 'dart:math';

import '../../partida/domain/cocina.dart';
import '../../partida/domain/estado_partida.dart';
import '../../partida/domain/nivel.dart';
import '../../partida/domain/niveles.dart';
import '../../partida/domain/reglas_partida.dart';
import '../../partida/domain/resultado_partida.dart';
import 'perfil_jugador.dart';

/// Lo que ganó el jugador en una partida, para mostrarlo en el resultado.
typedef Recompensa = ({
  int monedas,
  int xp,
  int estrellasNuevas,
  bool subioDeNivel,
  bool recordRapida,

  /// Monedas de más por cumplir el reto del nivel (0 si no).
  int premioReto,
});

/// Reglas del progreso: estrellas, niveles desbloqueados, mejoras,
/// power-ups y nivel del jugador. Funciones puras sobre [PerfilJugador].
abstract final class ReglasProgreso {
  static const nivelMaximoMejora = 5;
  static const precioPowerUp = 150;
  static const xpPorNivel = 200;

  /// Id del nivel especial de partida rápida.
  static const idRapida = 'rapida';

  static int nivelJugador(PerfilJugador p) => 1 + p.xp ~/ xpPorNivel;

  /// Avance dentro del nivel del jugador (0 a 1).
  static double avanceNivel(PerfilJugador p) =>
      (p.xp % xpPorNivel) / xpPorNivel;

  static int estrellasTotales(PerfilJugador p) =>
      p.estrellas.values.fold(0, (a, b) => a + b);

  static int estrellasDe(PerfilJugador p, Nivel nivel) =>
      p.estrellas[nivel.id] ?? 0;

  /// El primer nivel está abierto; cada uno se abre con al menos una
  /// estrella en el anterior.
  static bool desbloqueado(PerfilJugador p, Nivel nivel) {
    final todos = CatalogoNiveles.todos;
    final i = todos.indexWhere((n) => n.id == nivel.id);
    if (i <= 0) return true;
    return estrellasDe(p, todos[i - 1]) > 0;
  }

  /// El nivel que toca jugar: el primero desbloqueado sin 3 estrellas.
  static Nivel nivelSiguiente(PerfilJugador p) {
    final abiertos = CatalogoNiveles.todos
        .where((n) => desbloqueado(p, n))
        .toList();
    return abiertos.lastWhere(
      (n) => estrellasDe(p, n) == 0,
      orElse: () => abiertos.last,
    );
  }

  /// Partida rápida: los ingredientes y clientes del nivel más avanzado
  /// abierto, sin estrellas; cuenta el récord de monedas.
  static Nivel nivelRapida(PerfilJugador p) {
    final base = CatalogoNiveles.todos.lastWhere((n) => desbloqueado(p, n));
    return base.copyWith(
      id: idRapida,
      colonia: 'Partida rápida',
      numero: 0,
      esEvento: false,
    );
  }

  // ---------------------------------------------------------------------
  // Mejoras
  // ---------------------------------------------------------------------

  static int nivelDe(PerfilJugador p, Mejora m) => p.mejoras[m] ?? 0;

  static int maximo(Mejora m) =>
      m == Mejora.lugarPlancha ? 1 : nivelMaximoMejora;

  /// Precio del siguiente nivel de la mejora, o `null` si ya está al máximo.
  static int? costo(PerfilJugador p, Mejora m) {
    final n = nivelDe(p, m);
    if (n >= maximo(m)) return null;
    final base = switch (m) {
      Mejora.plancha => 150,
      Mejora.freidora => 120,
      Mejora.bebidas => 100,
      Mejora.lugarPlancha => 600,
      Mejora.toldo => 200,
      Mejora.letrero => 250,
    };
    return base * (n + 1);
  }

  /// Compra el siguiente nivel; `null` si no alcanza o ya está al máximo.
  static PerfilJugador? comprarMejora(PerfilJugador p, Mejora m) {
    final precio = costo(p, m);
    if (precio == null || p.monedas < precio) return null;
    return p.copyWith(
      monedas: p.monedas - precio,
      mejoras: {...p.mejoras, m: nivelDe(p, m) + 1},
    );
  }

  static PerfilJugador? comprarPowerUp(PerfilJugador p, PowerUp powerUp) {
    if (p.monedas < precioPowerUp) return null;
    return p.copyWith(
      monedas: p.monedas - precioPowerUp,
      powerUps: {...p.powerUps, powerUp: (p.powerUps[powerUp] ?? 0) + 1},
    );
  }

  /// Cómo cambian la partida las mejoras compradas: 10 % por nivel en las
  /// estaciones, 6 % de paciencia y 8 % de propina por nivel.
  static Modificadores modificadores(PerfilJugador p) => Modificadores(
    lugaresPlancha: 3 + nivelDe(p, Mejora.lugarPlancha),
    velocidadPlancha: 1 + .1 * nivelDe(p, Mejora.plancha),
    velocidadFreidora: 1 + .1 * nivelDe(p, Mejora.freidora),
    velocidadBebidas: 1 + .1 * nivelDe(p, Mejora.bebidas),
    paciencia: 1 + .06 * nivelDe(p, Mejora.toldo),
    propina: 1 + .08 * nivelDe(p, Mejora.letrero),
  );

  // ---------------------------------------------------------------------
  // Resultado de una partida
  // ---------------------------------------------------------------------

  /// Guarda en el perfil lo que dejó una partida terminada: las monedas
  /// ganadas, la mejor marca de estrellas, la experiencia y los power-ups
  /// que se gastaron ([llevados] = los que se trajeron a la partida).
  static (PerfilJugador, Recompensa) aplicarPartida(
    PerfilJugador p,
    EstadoPartida e, {
    required Map<PowerUp, int> llevados,
    bool conEstrellas = true,
  }) {
    final estrellas = switch (e.resultado) {
      PartidaGanada(:final estrellas) => estrellas,
      _ => 0,
    };
    final esRapida = e.nivel.id == idRapida;
    final cuentaEstrellas = conEstrellas && !esRapida;
    final antes = cuentaEstrellas ? estrellasDe(p, e.nivel) : 0;
    final nuevas = cuentaEstrellas ? max(0, estrellas - antes) : 0;
    final xp = e.clientesAtendidos * 5 + estrellas * 20;
    final record = esRapida && e.monedas > p.recordRapida;
    // El reto solo cuenta en aventura (no en pareja ni en la rápida).
    final premioReto = cuentaEstrellas && ReglasPartida.retoCumplido(e)
        ? e.nivel.reto!.premio
        : 0;

    final powerUps = {...p.powerUps};
    for (final entrada in llevados.entries) {
      final usados = entrada.value - (e.powerUps[entrada.key] ?? 0);
      if (usados > 0) {
        powerUps[entrada.key] = max(0, (powerUps[entrada.key] ?? 0) - usados);
      }
    }

    final actualizado = p.copyWith(
      monedas: p.monedas + e.monedas + premioReto,
      xp: p.xp + xp,
      estrellas: !cuentaEstrellas || estrellas <= antes
          ? p.estrellas
          : {...p.estrellas, e.nivel.id: estrellas},
      powerUps: powerUps,
      partidasJugadas: p.partidasJugadas + 1,
      recordRapida: record ? e.monedas : p.recordRapida,
    );
    return (
      actualizado,
      (
        monedas: e.monedas,
        xp: xp,
        estrellasNuevas: nuevas,
        subioDeNivel: nivelJugador(actualizado) > nivelJugador(p),
        recordRapida: record,
        premioReto: premioReto,
      ),
    );
  }
}
