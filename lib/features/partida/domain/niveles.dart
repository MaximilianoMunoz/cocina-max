import 'cliente_en_fila.dart';
import 'ingrediente.dart';
import 'nivel.dart';

/// Una colonia del mapa de aventura.
typedef Colonia = ({String id, String nombre, List<Nivel> niveles});

/// Catálogo del MVP: 2 colonias de 6 niveles (el sexto es el evento).
/// Cada nivel agrega algo nuevo: ingrediente, estación o cliente.
abstract final class CatalogoNiveles {
  static final List<Colonia> colonias = [
    (id: 'centro', nombre: 'El Centro', niveles: _centro),
    (id: 'mercado', nombre: 'El Mercado', niveles: _mercado),
  ];

  /// Colonias que se ven en el mapa pero todavía no existen.
  static const proximamente = ['La Feria', 'El Estadio', 'La Playa'];

  static const maxIngredientesHamburguesa = 4;
  static const maxBebidas = 2;
  static const maxPostres = 1;

  static List<Nivel> get todos => [for (final c in colonias) ...c.niveles];

  static Nivel porId(String id) =>
      todos.firstWhere((n) => n.id == id, orElse: () => todos.first);

  /// El siguiente nivel en orden, o `null` si es el último.
  static Nivel? siguiente(Nivel nivel) {
    final lista = todos;
    final i = lista.indexWhere((n) => n.id == nivel.id);
    return i >= 0 && i + 1 < lista.length ? lista[i + 1] : null;
  }

  static const _base = [
    Ingrediente.panArriba,
    Ingrediente.panAbajo,
    Ingrediente.carne,
  ];

  static final _centro = <Nivel>[
    _nivel(
      'centro',
      'El Centro',
      1,
      ingredientes: [..._base, Ingrediente.lechuga, Ingrediente.jitomate],
      clientes: [
        TipoCliente.estudiante,
        TipoCliente.senora,
        TipoCliente.abuelito,
      ],
      lugares: 3,
      paciencia: 45,
      entre: 7,
      maxRelleno: 1,
      maxExtras: 0,
    ),
    _nivel(
      'centro',
      'El Centro',
      2,
      ingredientes: [
        ..._base,
        Ingrediente.lechuga,
        Ingrediente.jitomate,
        Ingrediente.queso,
      ],
      clientes: [
        TipoCliente.estudiante,
        TipoCliente.senora,
        TipoCliente.abuelito,
        TipoCliente.oficinista,
      ],
      lugares: 3,
      paciencia: 40,
      entre: 6.5,
      maxRelleno: 2,
      maxExtras: 0,
      reto: const Reto(tipo: TipoReto.clientes, meta: 8),
    ),
    _nivel(
      'centro',
      'El Centro',
      3,
      ingredientes: [
        ..._base,
        Ingrediente.lechuga,
        Ingrediente.jitomate,
        Ingrediente.queso,
        Ingrediente.papas,
      ],
      clientes: [
        TipoCliente.estudiante,
        TipoCliente.senora,
        TipoCliente.abuelito,
        TipoCliente.oficinista,
      ],
      lugares: 4,
      paciencia: 38,
      entre: 6,
      maxRelleno: 2,
      maxExtras: 1,
      reto: const Reto(tipo: TipoReto.sinQuemar),
    ),
    _nivel(
      'centro',
      'El Centro',
      4,
      ingredientes: [
        ..._base,
        Ingrediente.lechuga,
        Ingrediente.jitomate,
        Ingrediente.queso,
        Ingrediente.catsup,
        Ingrediente.papas,
        Ingrediente.jamaica,
      ],
      clientes: [
        TipoCliente.estudiante,
        TipoCliente.senora,
        TipoCliente.oficinista,
        TipoCliente.abuelito,
        TipoCliente.luchador,
      ],
      lugares: 4,
      paciencia: 35,
      entre: 5.5,
      maxRelleno: 3,
      maxExtras: 1,
      reto: const Reto(tipo: TipoReto.combo, meta: 3),
    ),
    _nivel(
      'centro',
      'El Centro',
      5,
      ingredientes: [
        ..._base,
        Ingrediente.lechuga,
        Ingrediente.jitomate,
        Ingrediente.queso,
        Ingrediente.catsup,
        Ingrediente.papas,
        Ingrediente.jamaica,
        Ingrediente.horchata,
        Ingrediente.churros,
      ],
      clientes: [
        TipoCliente.estudiante,
        TipoCliente.senora,
        TipoCliente.oficinista,
        TipoCliente.abuelito,
        TipoCliente.luchador,
        TipoCliente.nina,
      ],
      lugares: 4,
      paciencia: 33,
      entre: 5,
      maxRelleno: 3,
      maxExtras: 1,
      reto: const Reto(tipo: TipoReto.sinPerder),
    ),
    _nivel(
      'centro',
      'El Centro',
      6,
      ingredientes: [
        ..._base,
        Ingrediente.lechuga,
        Ingrediente.jitomate,
        Ingrediente.queso,
        Ingrediente.catsup,
        Ingrediente.papas,
        Ingrediente.jamaica,
        Ingrediente.horchata,
        Ingrediente.churros,
      ],
      clientes: [
        TipoCliente.estudiante,
        TipoCliente.senora,
        TipoCliente.oficinista,
        TipoCliente.abuelito,
        TipoCliente.luchador,
        TipoCliente.nina,
      ],
      lugares: 4,
      paciencia: 32,
      entre: 4.2,
      maxRelleno: 3,
      maxExtras: 1,
      evento: true,
      reto: const Reto(tipo: TipoReto.clientes, meta: 14, premio: 80),
    ),
  ];

  static final _mercado = <Nivel>[
    _nivel(
      'mercado',
      'El Mercado',
      1,
      ingredientes: [
        ..._base,
        Ingrediente.lechuga,
        Ingrediente.queso,
        Ingrediente.cebolla,
        Ingrediente.aguacate,
        Ingrediente.papas,
        Ingrediente.aros,
        Ingrediente.jamaica,
        Ingrediente.horchata,
        Ingrediente.churros,
      ],
      clientes: [
        TipoCliente.senora,
        TipoCliente.oficinista,
        TipoCliente.luchador,
        TipoCliente.nina,
        TipoCliente.turista,
      ],
      lugares: 4,
      paciencia: 32,
      entre: 5,
      maxRelleno: 3,
      maxExtras: 1,
      reto: const Reto(tipo: TipoReto.sinQuemar),
    ),
    _nivel(
      'mercado',
      'El Mercado',
      2,
      ingredientes: [
        ..._base,
        Ingrediente.jitomate,
        Ingrediente.queso,
        Ingrediente.jalapeno,
        Ingrediente.chipotle,
        Ingrediente.papas,
        Ingrediente.aros,
        Ingrediente.jamaica,
        Ingrediente.refresco,
        Ingrediente.churros,
      ],
      clientes: [
        TipoCliente.senora,
        TipoCliente.oficinista,
        TipoCliente.luchador,
        TipoCliente.nina,
        TipoCliente.turista,
        TipoCliente.vip,
      ],
      lugares: 4,
      paciencia: 30,
      entre: 4.8,
      maxRelleno: 3,
      maxExtras: 1,
      reto: const Reto(tipo: TipoReto.combo, meta: 3),
    ),
    _nivel(
      'mercado',
      'El Mercado',
      3,
      ingredientes: [
        ..._base,
        Ingrediente.lechuga,
        Ingrediente.aguacate,
        Ingrediente.jalapeno,
        Ingrediente.mostaza,
        Ingrediente.papas,
        Ingrediente.aros,
        Ingrediente.horchata,
        Ingrediente.refresco,
        Ingrediente.helado,
      ],
      clientes: TipoCliente.values,
      lugares: 4,
      paciencia: 30,
      entre: 4.6,
      maxRelleno: 3,
      maxExtras: 1,
      reto: const Reto(tipo: TipoReto.clientes, meta: 12),
    ),
    _nivel(
      'mercado',
      'El Mercado',
      4,
      ingredientes: [
        ..._base,
        Ingrediente.jitomate,
        Ingrediente.queso,
        Ingrediente.cebolla,
        Ingrediente.catsup,
        Ingrediente.papas,
        Ingrediente.aros,
        Ingrediente.jamaica,
        Ingrediente.refresco,
        Ingrediente.helado,
      ],
      clientes: TipoCliente.values,
      lugares: 4,
      paciencia: 28,
      entre: 4.4,
      maxRelleno: 3,
      maxExtras: 2,
      reto: const Reto(tipo: TipoReto.sinPerder, premio: 60),
    ),
    _nivel(
      'mercado',
      'El Mercado',
      5,
      ingredientes: [
        ..._base,
        Ingrediente.lechuga,
        Ingrediente.queso,
        Ingrediente.aguacate,
        Ingrediente.chipotle,
        Ingrediente.papas,
        Ingrediente.aros,
        Ingrediente.horchata,
        Ingrediente.jamaica,
        Ingrediente.churros,
      ],
      clientes: TipoCliente.values,
      lugares: 4,
      paciencia: 27,
      entre: 4.2,
      maxRelleno: 3,
      maxExtras: 2,
      reto: const Reto(tipo: TipoReto.combo, meta: 3, premio: 60),
    ),
    _nivel(
      'mercado',
      'El Mercado',
      6,
      ingredientes: [
        ..._base,
        Ingrediente.jitomate,
        Ingrediente.queso,
        Ingrediente.jalapeno,
        Ingrediente.aguacate,
        Ingrediente.papas,
        Ingrediente.aros,
        Ingrediente.jamaica,
        Ingrediente.refresco,
        Ingrediente.helado,
      ],
      clientes: TipoCliente.values,
      lugares: 4,
      paciencia: 26,
      entre: 3.8,
      maxRelleno: 3,
      maxExtras: 2,
      evento: true,
      reto: const Reto(tipo: TipoReto.clientes, meta: 16, premio: 100),
    ),
  ];

  /// Los clientes llegan a este ritmo del `entre` de cada nivel (0.66 = 34 %
  /// más seguido). Las metas se siguen calculando con el `entre` original:
  /// más clientes, mismas metas, partida más rápida.
  static const ritmo = .66;

  /// Los clientes esperan 25 % más que la paciencia de diseño de cada
  /// nivel.
  static const paciencia = 1.25;

  /// Metas al 40 / 60 / 80 % de lo que daría atender a todos los clientes
  /// con una propina media.
  static Nivel _nivel(
    String colonia,
    String nombre,
    int numero, {
    required List<Ingrediente> ingredientes,
    required List<TipoCliente> clientes,
    required int lugares,
    required double paciencia,
    required double entre,
    required int maxRelleno,
    required int maxExtras,
    bool evento = false,
    Reto? reto,
  }) {
    final clientesEsperados = 90 / entre;
    final precioMedio = 20 + 4 * (1 + maxRelleno / 2) + 6 * (maxExtras / 2) + 6;
    final potencial = clientesEsperados * precioMedio;
    int meta(double f) => ((potencial * f) / 10).round() * 10;
    return Nivel(
      id: '$colonia-$numero',
      colonia: nombre,
      numero: numero,
      metas: [meta(.4), meta(.6), meta(.8)],
      ingredientes: ingredientes,
      clientes: clientes,
      lugares: lugares,
      pacienciaBaseSegundos: paciencia * CatalogoNiveles.paciencia,
      segundosEntreClientes: entre * ritmo,
      maxRellenoExtra: maxRelleno,
      maxExtras: maxExtras,
      esEvento: evento,
      reto: reto,
    );
  }
}
