/// Lo que se mejora de la cocina y del truck. Cada uno tiene tres piezas:
/// la primera se tiene desde el inicio; las otras se abren al subir de
/// nivel y luego se compran (con monedas o chiles de oro).
enum Equipo {
  plancha('Plancha'),
  freidora('Freidora'),
  aguas('Aguas frescas'),
  toldo('Toldo'),
  letrero('Letrero');

  const Equipo(this.nombre);

  final String nombre;
}

/// Una pieza de equipo: su nombre, lo que hace, el nivel de jugador que la
/// abre y lo que cuesta.
class PiezaEquipo {
  const PiezaEquipo({
    required this.nombre,
    required this.efecto,
    this.nivel = 1,
    this.monedas = 0,
    this.chiles = 0,
  });

  final String nombre;
  final String efecto;

  /// Nivel de jugador con el que se abre (se puede comprar).
  final int nivel;
  final int monedas;
  final int chiles;
}

abstract final class CatalogoEquipo {
  /// Índice de la última pieza (0, 1 y 2).
  static const ultima = 2;

  static const piezas = <Equipo, List<PiezaEquipo>>{
    Equipo.plancha: [
      PiezaEquipo(nombre: 'Comal de banqueta', efecto: 'Velocidad normal'),
      PiezaEquipo(
        nombre: 'Plancha de fonda',
        efecto: '25 % más rápida',
        nivel: 3,
        monedas: 900,
        chiles: 18,
      ),
      PiezaEquipo(
        nombre: 'Plancha de lujo',
        efecto: '50 % más rápida y 4.º lugar',
        nivel: 6,
        monedas: 2000,
        chiles: 40,
      ),
    ],
    Equipo.freidora: [
      PiezaEquipo(nombre: 'Cazo de cobre', efecto: 'Velocidad normal'),
      PiezaEquipo(
        nombre: 'Freidora de acero',
        efecto: '25 % más rápida',
        nivel: 4,
        monedas: 700,
        chiles: 14,
      ),
      PiezaEquipo(
        nombre: 'Freidora doble',
        efecto: '50 % más rápida',
        nivel: 9,
        monedas: 1800,
        chiles: 36,
      ),
    ],
    Equipo.aguas: [
      PiezaEquipo(nombre: 'Jarras de barro', efecto: 'Velocidad normal'),
      PiezaEquipo(
        nombre: 'Vitroleros',
        efecto: 'Se sirven 25 % más rápido',
        nivel: 2,
        monedas: 500,
        chiles: 10,
      ),
      PiezaEquipo(
        nombre: 'Despachador con hielo',
        efecto: 'Se sirven 50 % más rápido',
        nivel: 8,
        monedas: 1500,
        chiles: 30,
      ),
    ],
    Equipo.toldo: [
      PiezaEquipo(nombre: 'Lona sencilla', efecto: 'Paciencia normal'),
      PiezaEquipo(
        nombre: 'Toldo de rayas',
        efecto: 'Clientes 15 % más pacientes',
        nivel: 5,
        monedas: 800,
        chiles: 16,
      ),
      PiezaEquipo(
        nombre: 'Toldo con ventilador',
        efecto: 'Clientes 30 % más pacientes',
        nivel: 10,
        monedas: 1800,
        chiles: 36,
      ),
    ],
    Equipo.letrero: [
      PiezaEquipo(nombre: 'Cartulina', efecto: 'Propina normal'),
      PiezaEquipo(
        nombre: 'Letrero pintado',
        efecto: '20 % más propina',
        nivel: 7,
        monedas: 900,
        chiles: 18,
      ),
      PiezaEquipo(
        nombre: 'Letrero de neón',
        efecto: '40 % más propina',
        nivel: 11,
        monedas: 2200,
        chiles: 44,
      ),
    ],
  };

  static PiezaEquipo pieza(Equipo e, int i) => piezas[e]![i.clamp(0, ultima)];
}

/// Lo que cuesta y cuándo se abre cada menú nuevo (la hamburguesa se
/// tiene desde el inicio).
typedef PrecioMenu = ({int nivel, int monedas, int chiles});

abstract final class CatalogoMenus {
  static const precios = <String, PrecioMenu>{
    'hotDogs': (nivel: 5, monedas: 2500, chiles: 50),
    'tacos': (nivel: 10, monedas: 5000, chiles: 100),
  };
}
