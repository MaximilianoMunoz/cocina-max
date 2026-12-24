import 'dart:math';

import '../../partida/domain/cocina.dart';
import '../../partida/domain/estado_partida.dart';
import '../../partida/domain/ingrediente.dart';
import '../../partida/domain/nivel.dart';
import '../../partida/domain/niveles.dart';
import '../../partida/domain/reglas_partida.dart';
import '../../partida/domain/resultado_partida.dart';
import 'equipo.dart';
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

  /// Chiles de oro ganados (al subir de nivel).
  int chiles,

  /// Menú que se abrió con el nivel nuevo (para avisar), o `null`.
  Menu? menuNuevo,
});

/// Lo que dejó la última partida, para enseñarlo al terminar: lo ganado, el
/// nivel en que quedó el jugador y cómo creció su barra (de 0 a 1).
typedef Ganancia = ({
  Recompensa recompensa,
  int nivel,
  double antes,
  double ahora,
});

/// Reglas del progreso: estrellas, niveles desbloqueados, mejoras,
/// power-ups y nivel del jugador. Funciones puras sobre [PerfilJugador].
abstract final class ReglasProgreso {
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

  /// El primer nivel de cada menú está abierto (si se tiene el menú); cada
  /// uno se abre con al menos una estrella en el anterior del mismo menú.
  /// Sin el menú, solo su primer nivel, una vez, de prueba.
  static bool desbloqueado(PerfilJugador p, Nivel nivel) {
    final mismos = [
      for (final n in CatalogoNiveles.todos)
        if (n.menu == nivel.menu) n,
    ];
    final i = mismos.indexWhere((n) => n.id == nivel.id);
    if (!tieneMenu(p, nivel.menu)) return i == 0 && puedeProbar(p, nivel.menu);
    if (i <= 0) return true;
    return estrellasDe(p, mismos[i - 1]) > 0;
  }

  /// Niveles abiertos de los menús que se tienen (sin contar pruebas).
  static List<Nivel> _jugables(PerfilJugador p) => [
    for (final n in CatalogoNiveles.todos)
      if (tieneMenu(p, n.menu) && desbloqueado(p, n)) n,
  ];

  // ---------------------------------------------------------------------
  // Menús
  // ---------------------------------------------------------------------

  static bool tieneMenu(PerfilJugador p, Menu m) =>
      m == Menu.hamburguesas || p.menus.contains(m.name);

  /// El nivel del jugador ya abrió el menú (se puede comprar).
  static bool menuAbierto(PerfilJugador p, Menu m) {
    final precio = CatalogoMenus.precios[m.name];
    return precio == null || nivelJugador(p) >= precio.nivel;
  }

  /// Todavía tiene su partida de prueba gratis de [m].
  static bool puedeProbar(PerfilJugador p, Menu m) =>
      !tieneMenu(p, m) && !p.pruebas.contains(m.name);

  /// Compra [m] con monedas o chiles; `null` si no se abre todavía, ya se
  /// tiene o no alcanza.
  static PerfilJugador? comprarMenu(
    PerfilJugador p,
    Menu m, {
    required bool conChiles,
  }) {
    final precio = CatalogoMenus.precios[m.name];
    if (precio == null || tieneMenu(p, m) || !menuAbierto(p, m)) return null;
    if (conChiles ? p.chiles < precio.chiles : p.monedas < precio.monedas) {
      return null;
    }
    return p.copyWith(
      monedas: conChiles ? p.monedas : p.monedas - precio.monedas,
      chiles: conChiles ? p.chiles - precio.chiles : p.chiles,
      menus: [...p.menus, m.name],
    );
  }

  /// El nivel que toca jugar: el primero desbloqueado sin 3 estrellas.
  static Nivel nivelSiguiente(PerfilJugador p) {
    final abiertos = _jugables(p);
    return abiertos.lastWhere(
      (n) => estrellasDe(p, n) == 0,
      orElse: () => abiertos.last,
    );
  }

  /// Partida rápida: los ingredientes y clientes del nivel más avanzado
  /// abierto, siempre de 1 minuto y sin estrellas; cuenta el récord de
  /// monedas.
  static Nivel nivelRapida(PerfilJugador p) {
    final jugables = [
      for (final n in _jugables(p))
        if (n.menu == Menu.hamburguesas) n,
    ];
    final base = jugables.isEmpty ? CatalogoNiveles.todos.first : jugables.last;
    return CatalogoNiveles.conReloj(base).copyWith(
      id: idRapida,
      colonia: 'Partida rápida',
      numero: 0,
      esEvento: false,
    );
  }

  // ---------------------------------------------------------------------
  // Equipo
  // ---------------------------------------------------------------------

  /// Chiles de oro que se ganan al subir de nivel.
  static const chilesPorNivel = 2;

  /// La pieza que se tiene de [e] (0, 1 o 2).
  static int piezaDe(PerfilJugador p, Equipo e) =>
      (p.equipo[e] ?? 0).clamp(0, CatalogoEquipo.ultima);

  /// La pieza que sigue (índice), o `null` si ya se tiene la última.
  static int? siguientePieza(PerfilJugador p, Equipo e) {
    final actual = piezaDe(p, e);
    return actual >= CatalogoEquipo.ultima ? null : actual + 1;
  }

  /// La pieza [i] de [e] ya se abrió con el nivel del jugador.
  static bool piezaAbierta(PerfilJugador p, Equipo e, int i) =>
      nivelJugador(p) >= CatalogoEquipo.pieza(e, i).nivel;

  /// Cuántas piezas del equipo se pueden comprar ahorita (el globito rojo
  /// de Inicio y de las pestañas de Equipo).
  static int piezasAlAlcance(PerfilJugador p) =>
      Equipo.values.where((e) => piezaAlAlcance(p, e)).length;

  static bool piezaAlAlcance(PerfilJugador p, Equipo e) =>
      comprarPieza(p, e, conChiles: false) != null ||
      comprarPieza(p, e, conChiles: true) != null;

  /// Cuántos menús nuevos se pueden comprar ahorita.
  static int menusAlAlcance(PerfilJugador p) => Menu.values
      .where(
        (m) =>
            comprarMenu(p, m, conChiles: false) != null ||
            comprarMenu(p, m, conChiles: true) != null,
      )
      .length;

  /// Compra la siguiente pieza de [e] con monedas o con chiles; `null` si
  /// no se ha abierto con el nivel o no alcanza.
  static PerfilJugador? comprarPieza(
    PerfilJugador p,
    Equipo e, {
    required bool conChiles,
  }) {
    final i = siguientePieza(p, e);
    if (i == null || !piezaAbierta(p, e, i)) return null;
    final pieza = CatalogoEquipo.pieza(e, i);
    if (conChiles ? p.chiles < pieza.chiles : p.monedas < pieza.monedas) {
      return null;
    }
    return p.copyWith(
      monedas: conChiles ? p.monedas : p.monedas - pieza.monedas,
      chiles: conChiles ? p.chiles - pieza.chiles : p.chiles,
      equipo: {...p.equipo, e: i},
    );
  }

  /// Pasa las mejoras de antes (niveles 0 a 5) al equipo nuevo: los
  /// niveles 2 y 3 son la segunda pieza y el 4 y 5 la tercera. Si había
  /// comprado el lugar extra de la plancha sin tener la de lujo, se le
  /// regresan sus monedas. Sin mejoras de antes, no cambia nada.
  static PerfilJugador migrar(PerfilJugador p) {
    if (p.mejoras.isEmpty) return p;
    int pieza(Mejora m) {
      final n = p.mejoras[m] ?? 0;
      return n >= 4 ? 2 : (n >= 2 ? 1 : 0);
    }

    final equipo = {
      Equipo.plancha: pieza(Mejora.plancha),
      Equipo.freidora: pieza(Mejora.freidora),
      Equipo.aguas: pieza(Mejora.bebidas),
      Equipo.toldo: pieza(Mejora.toldo),
      Equipo.letrero: pieza(Mejora.letrero),
    };
    for (final MapEntry(:key, :value) in p.equipo.entries) {
      equipo[key] = max(equipo[key] ?? 0, value);
    }
    final devolver =
        (p.mejoras[Mejora.lugarPlancha] ?? 0) > 0 &&
            equipo[Equipo.plancha]! < CatalogoEquipo.ultima
        ? 600
        : 0;
    return p.copyWith(
      equipo: equipo,
      mejoras: const {},
      monedas: p.monedas + devolver,
    );
  }

  static PerfilJugador? comprarPowerUp(PerfilJugador p, PowerUp powerUp) {
    if (p.monedas < precioPowerUp) return null;
    return p.copyWith(
      monedas: p.monedas - precioPowerUp,
      powerUps: {...p.powerUps, powerUp: (p.powerUps[powerUp] ?? 0) + 1},
    );
  }

  /// Cómo cambia la partida el equipo que se tiene: cada pieza de la
  /// plancha, la freidora o las aguas es 25 % más rápida; la plancha de
  /// lujo trae el 4.º lugar; el toldo da 15 % de paciencia por pieza y el
  /// letrero 20 % de propina.
  static Modificadores modificadores(PerfilJugador p) {
    final plancha = piezaDe(p, Equipo.plancha);
    return Modificadores(
      lugaresPlancha: plancha >= CatalogoEquipo.ultima ? 4 : 3,
      velocidadPlancha: 1 + .25 * plancha,
      velocidadFreidora: 1 + .25 * piezaDe(p, Equipo.freidora),
      velocidadBebidas: 1 + .25 * piezaDe(p, Equipo.aguas),
      paciencia: 1 + .15 * piezaDe(p, Equipo.toldo),
      propina: 1 + .2 * piezaDe(p, Equipo.letrero),
      piezaPlancha: plancha + 1,
      piezaFreidora: piezaDe(p, Equipo.freidora) + 1,
      piezaAguas: piezaDe(p, Equipo.aguas) + 1,
    );
  }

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

    final niveles = max(
      0,
      nivelJugador(p.copyWith(xp: p.xp + xp)) - nivelJugador(p),
    );
    final chiles = niveles * chilesPorNivel;
    // Jugar un menú que no se tiene gasta su prueba gratis.
    final prueba = !tieneMenu(p, e.nivel.menu) && conEstrellas;
    final actualizado = p.copyWith(
      pruebas: prueba ? [...p.pruebas, e.nivel.menu.name] : p.pruebas,
      chiles: p.chiles + chiles,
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
        chiles: chiles,
        menuNuevo: _menuQueSeAbre(p, actualizado),
      ),
    );
  }

  static Menu? _menuQueSeAbre(PerfilJugador antes, PerfilJugador ahora) {
    for (final m in Menu.values) {
      if (tieneMenu(ahora, m)) continue;
      if (!menuAbierto(antes, m) && menuAbierto(ahora, m)) return m;
    }
    return null;
  }
}
