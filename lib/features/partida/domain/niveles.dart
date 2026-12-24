import 'cliente_en_fila.dart';
import 'ingrediente.dart';
import 'nivel.dart';

/// Una colonia del mapa de aventura.
typedef Colonia = ({String id, String nombre, List<Nivel> niveles});

/// Catálogo del MVP: 4 colonias de 6 niveles (el sexto es el evento).
/// Cada nivel agrega algo nuevo: ingrediente, estación o cliente. Dos de
/// cada colonia son por clientes ([porClientes]); los demás, de 1 minuto.
abstract final class CatalogoNiveles {
  static final List<Colonia> colonias = [
    (id: 'centro', nombre: 'El Centro', niveles: _centro),
    (id: 'mercado', nombre: 'El Mercado', niveles: _mercado),
    (id: 'estadio', nombre: 'El Estadio', niveles: _estadio),
    (id: 'feria', nombre: 'La Feria', niveles: _feria),
  ];

  /// Colonias que se ven en el mapa pero todavía no existen.
  static const proximamente = ['La Playa'];

  /// La primera colonia de cada menú (ahí se abre al comprarlo).
  static Colonia coloniaDe(Menu menu) =>
      colonias.firstWhere((c) => c.niveles.first.menu == menu);

  /// Lo que se le pone encima a cada platillo (verduras, queso y salsas):
  /// a lo más 3 por nivel (pedido del usuario, 2026-12-08).
  static const maxIngredientes = 3;
  static const maxBebidas = 2;

  /// Papas o aros, nunca los dos en el mismo nivel.
  static const maxFritos = 1;

  static List<Nivel> get todos => [for (final c in colonias) ...c.niveles];

  static Nivel porId(String id) =>
      todos.firstWhere((n) => n.id == id, orElse: () => todos.first);

  /// El siguiente nivel en orden, o `null` si es el último.
  static Nivel? siguiente(Nivel nivel) {
    final lista = todos;
    final i = lista.indexWhere((n) => n.id == nivel.id);
    return i >= 0 && i + 1 < lista.length ? lista[i + 1] : null;
  }

  /// [nivel] jugado con reloj, con sus metas de 1 minuto: así van siempre
  /// la Partida rápida y En pareja, aunque en el mapa sea por clientes.
  static Nivel conReloj(Nivel nivel) {
    if (!nivel.porClientes) return nivel;
    final colonia = colonias.firstWhere((c) => c.nombre == nivel.colonia).id;
    return nivel.copyWith(
      clientesTotales: null,
      metas: _metas(
        colonia,
        nivel.numero,
        ganaNormal[colonia]![nivel.numero - 1],
      ),
    );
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
      reto: const Reto(tipo: TipoReto.clientes, meta: 5),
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
        Ingrediente.jitomate,
        Ingrediente.queso,
        Ingrediente.catsup,
        Ingrediente.papas,
        Ingrediente.jamaica,
        Ingrediente.horchata,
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
        Ingrediente.queso,
        Ingrediente.catsup,
        Ingrediente.papas,
        Ingrediente.jamaica,
        Ingrediente.horchata,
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
      reto: const Reto(tipo: TipoReto.clientes, meta: 9, premio: 80),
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
        Ingrediente.aguacate,
        Ingrediente.aros,
        Ingrediente.jamaica,
        Ingrediente.horchata,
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
        Ingrediente.jalapeno,
        Ingrediente.chipotle,
        Ingrediente.papas,
        Ingrediente.jamaica,
        Ingrediente.refresco,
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
        Ingrediente.mostaza,
        Ingrediente.aros,
        Ingrediente.horchata,
        Ingrediente.refresco,
      ],
      clientes: TipoCliente.values,
      lugares: 4,
      paciencia: 30,
      entre: 4.6,
      maxRelleno: 3,
      maxExtras: 1,
      reto: const Reto(tipo: TipoReto.clientes, meta: 8),
    ),
    _nivel(
      'mercado',
      'El Mercado',
      4,
      ingredientes: [
        ..._base,
        Ingrediente.queso,
        Ingrediente.cebolla,
        Ingrediente.catsup,
        Ingrediente.papas,
        Ingrediente.jamaica,
        Ingrediente.refresco,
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
        Ingrediente.queso,
        Ingrediente.aguacate,
        Ingrediente.chipotle,
        Ingrediente.aros,
        Ingrediente.horchata,
        Ingrediente.jamaica,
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
        Ingrediente.queso,
        Ingrediente.jalapeno,
        Ingrediente.aguacate,
        Ingrediente.papas,
        Ingrediente.jamaica,
        Ingrediente.refresco,
      ],
      clientes: TipoCliente.values,
      lugares: 4,
      paciencia: 26,
      entre: 3.8,
      maxRelleno: 3,
      maxExtras: 2,
      evento: true,
      reto: const Reto(tipo: TipoReto.clientes, meta: 11, premio: 100),
    ),
  ];

  static const _baseHotDog = [Ingrediente.panHotDog, Ingrediente.salchicha];
  static const _baseTacos = [Ingrediente.tortilla, Ingrediente.carnePastor];

  /// El Estadio: hot dogs (salchicha en la plancha, pan y lo que lleve).
  static final _estadio = <Nivel>[
    for (final (
          n,
          extra,
          clientes,
          lugares,
          paciencia,
          entre,
          relleno,
          extras,
          reto,
        )
        in <
          (
            int,
            List<Ingrediente>,
            List<TipoCliente>,
            int,
            double,
            double,
            int,
            int,
            Reto?,
          )
        >[
          (
            1,
            [Ingrediente.cebolla, Ingrediente.mostaza, Ingrediente.horchata],
            [
              TipoCliente.estudiante,
              TipoCliente.oficinista,
              TipoCliente.senora,
            ],
            3,
            40,
            6,
            1,
            1,
            const Reto(tipo: TipoReto.clientes, meta: 4),
          ),
          (
            2,
            [
              Ingrediente.cebolla,
              Ingrediente.jitomate,
              Ingrediente.mostaza,
              Ingrediente.papas,
              Ingrediente.horchata,
            ],
            [
              TipoCliente.estudiante,
              TipoCliente.oficinista,
              TipoCliente.turista,
            ],
            3,
            38,
            5.5,
            2,
            1,
            const Reto(tipo: TipoReto.clientes, meta: 6),
          ),
          (
            3,
            [
              Ingrediente.cebolla,
              Ingrediente.jalapeno,
              Ingrediente.mostaza,
              Ingrediente.papas,
              Ingrediente.jamaica,
            ],
            [
              TipoCliente.estudiante,
              TipoCliente.luchador,
              TipoCliente.turista,
              TipoCliente.abuelito,
            ],
            4,
            36,
            5.5,
            2,
            1,
            const Reto(tipo: TipoReto.sinQuemar),
          ),
          (
            4,
            [
              Ingrediente.jitomate,
              Ingrediente.catsup,
              Ingrediente.mayonesa,
              Ingrediente.papas,
              Ingrediente.jamaica,
              Ingrediente.refresco,
            ],
            [
              TipoCliente.oficinista,
              TipoCliente.luchador,
              TipoCliente.nina,
              TipoCliente.turista,
            ],
            4,
            34,
            5,
            3,
            1,
            const Reto(tipo: TipoReto.combo, meta: 3),
          ),
          (
            5,
            [
              Ingrediente.jalapeno,
              Ingrediente.mostaza,
              Ingrediente.mayonesa,
              Ingrediente.aros,
              Ingrediente.jamaica,
              Ingrediente.refresco,
            ],
            [
              TipoCliente.oficinista,
              TipoCliente.luchador,
              TipoCliente.nina,
              TipoCliente.vip,
            ],
            4,
            32,
            5,
            3,
            2,
            const Reto(tipo: TipoReto.sinPerder, premio: 60),
          ),
          (
            6,
            [
              Ingrediente.cebolla,
              Ingrediente.catsup,
              Ingrediente.mayonesa,
              Ingrediente.papas,
              Ingrediente.horchata,
              Ingrediente.refresco,
            ],
            [
              TipoCliente.oficinista,
              TipoCliente.luchador,
              TipoCliente.nina,
              TipoCliente.turista,
              TipoCliente.vip,
            ],
            4,
            30,
            4.5,
            3,
            2,
            const Reto(tipo: TipoReto.clientes, meta: 11, premio: 100),
          ),
        ])
      _nivel(
        'estadio',
        'El Estadio',
        n,
        ingredientes: [..._baseHotDog, ...extra],
        clientes: clientes,
        lugares: lugares,
        paciencia: paciencia,
        entre: entre,
        maxRelleno: relleno,
        maxExtras: extras,
        evento: n == 6,
        reto: reto,
        menu: Menu.hotDogs,
      ),
  ];

  /// La Feria: tacos al pastor (tortillas al comal, el trompo y lo que
  /// lleven encima).
  static final _feria = <Nivel>[
    for (final (
          n,
          extra,
          clientes,
          lugares,
          paciencia,
          entre,
          relleno,
          extras,
          reto,
        )
        in <
          (
            int,
            List<Ingrediente>,
            List<TipoCliente>,
            int,
            double,
            double,
            int,
            int,
            Reto?,
          )
        >[
          (
            1,
            [Ingrediente.pina, Ingrediente.cilantro, Ingrediente.horchata],
            [TipoCliente.estudiante, TipoCliente.senora, TipoCliente.abuelito],
            3,
            42,
            6.5,
            1,
            1,
            const Reto(tipo: TipoReto.clientes, meta: 4),
          ),
          (
            2,
            [
              Ingrediente.pina,
              Ingrediente.cilantro,
              Ingrediente.cebolla,
              Ingrediente.horchata,
              Ingrediente.jamaica,
            ],
            [TipoCliente.estudiante, TipoCliente.senora, TipoCliente.turista],
            3,
            40,
            6,
            2,
            1,
            const Reto(tipo: TipoReto.clientes, meta: 5),
          ),
          (
            3,
            [
              Ingrediente.pina,
              Ingrediente.cilantro,
              Ingrediente.salsaVerde,
              Ingrediente.jamaica,
            ],
            [
              TipoCliente.estudiante,
              TipoCliente.luchador,
              TipoCliente.nina,
              TipoCliente.abuelito,
            ],
            4,
            38,
            5.5,
            2,
            1,
            const Reto(tipo: TipoReto.sinQuemar),
          ),
          (
            4,
            [
              Ingrediente.cilantro,
              Ingrediente.salsaVerde,
              Ingrediente.salsaRoja,
              Ingrediente.horchata,
              Ingrediente.jamaica,
            ],
            [
              TipoCliente.oficinista,
              TipoCliente.luchador,
              TipoCliente.nina,
              TipoCliente.turista,
            ],
            4,
            36,
            5.5,
            3,
            1,
            const Reto(tipo: TipoReto.combo, meta: 3),
          ),
          (
            5,
            [
              Ingrediente.pina,
              Ingrediente.cebolla,
              Ingrediente.salsaRoja,
              Ingrediente.horchata,
              Ingrediente.refresco,
            ],
            [
              TipoCliente.oficinista,
              TipoCliente.luchador,
              TipoCliente.nina,
              TipoCliente.vip,
            ],
            4,
            34,
            5,
            3,
            2,
            const Reto(tipo: TipoReto.sinPerder, premio: 60),
          ),
          (
            6,
            [
              Ingrediente.pina,
              Ingrediente.cilantro,
              Ingrediente.salsaVerde,
              Ingrediente.horchata,
              Ingrediente.jamaica,
            ],
            [
              TipoCliente.oficinista,
              TipoCliente.luchador,
              TipoCliente.nina,
              TipoCliente.turista,
              TipoCliente.vip,
            ],
            4,
            32,
            4.5,
            3,
            2,
            const Reto(tipo: TipoReto.clientes, meta: 11, premio: 100),
          ),
        ])
      _nivel(
        'feria',
        'La Feria',
        n,
        ingredientes: [..._baseTacos, ...extra],
        clientes: clientes,
        lugares: lugares,
        paciencia: paciencia,
        entre: entre,
        maxRelleno: relleno,
        maxExtras: extras,
        evento: n == 6,
        reto: reto,
        menu: Menu.tacos,
      ),
  ];

  /// Los clientes llegan a este ritmo del `entre` de cada nivel (1 = justo
  /// el de diseño). Fue 0.66 y luego 0.8; el usuario pidió más calma el
  /// 2026-12-08 y el 2026-12-15. Si cambia, hay que revisar [ganaNormal].
  static const ritmo = 1.0;

  /// Los clientes esperan 25 % más que la paciencia de diseño de cada
  /// nivel.
  static const paciencia = 1.25;

  /// Cuánto dura cada partida (pedido del usuario, 2026-12-08: de 90 s a
  /// 1 min). Las metas y los retos de clientes ya están a esta medida.
  static const duracion = 60;

  /// Lo que gana en cada nivel un jugador normal (la mediana de "normal" en
  /// `dart run tool/balance/simular.dart`, con piñata). De aquí salen las
  /// metas: si cambian los tiempos, los precios, la fiesta o a quién le toca
  /// cada plato, hay que correrlo otra vez (con 200 partidas) y actualizar
  /// esta tabla.
  static const ganaNormal = {
    'centro': [1110, 1020, 760, 680, 690, 680],
    'mercado': [670, 720, 730, 620, 620, 620],
    'estadio': [1060, 890, 820, 720, 660, 660],
    'feria': [840, 760, 680, 620, 590, 590],
  };

  /// Los niveles por clientes (pedido del usuario, 2026-12-24): sin reloj,
  /// se acaban cuando se va el último. Cuántos vienen y lo que gana ahí un
  /// jugador normal, que sale del mismo simulador que [ganaNormal]. Nunca
  /// son el primero de una colonia ni el de la fiesta, y su reto no puede
  /// ser el de atender clientes.
  static const porClientes = {
    'centro-3': (clientes: 12, gana: 770),
    'centro-5': (clientes: 10, gana: 670),
    'mercado-2': (clientes: 10, gana: 650),
    'mercado-4': (clientes: 8, gana: 520),
    'estadio-3': (clientes: 12, gana: 760),
    'estadio-5': (clientes: 8, gana: 520),
    'feria-3': (clientes: 10, gana: 710),
    'feria-5': (clientes: 8, gana: 540),
  };

  /// Las metas son una parte de lo que gana un jugador normal que sube poco a poco: en el
  /// primer nivel de El Centro bastan 20 / 42 / 65 %; en el último de cada
  /// colonia siguiente hay que llegar a 30 / 55 / 80 %. La primera estrella
  /// (la que hace falta para ganar) la alcanza alguien que va empezando; la
  /// tercera pide jugar bien (2026-12-21: con la llegada de clientes que se
  /// adapta y la piñata, las de antes salían solas).
  ///
  /// Por clientes van más arriba (de 45 / 70 / 89 a 50 / 74 / 92 %): como
  /// todos atienden a los mismos, alguien tranquilo gana casi lo de uno
  /// rápido. Así cada estrella cuesta más o menos lo mismo que con reloj.
  static List<int> _metas(
    String colonia,
    int numero,
    int gana, {
    bool porClientes = false,
  }) {
    final exigencia = (colonia == 'centro' ? 0 : .5) + (numero - 1) / 10;
    int meta(double facil, double dificil) =>
        (gana * (facil + (dificil - facil) * exigencia) / 10).round() * 10;
    if (porClientes) return [meta(.45, .5), meta(.7, .74), meta(.89, .92)];
    return [
      // El primer nivel enseña a jugar: ganarlo es casi seguro.
      if (colonia == 'centro' && numero == 1) 120 else meta(.2, .3),
      meta(.42, .55),
      meta(.65, .8),
    ];
  }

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
    Menu menu = Menu.hamburguesas,
  }) {
    final id = '$colonia-$numero';
    final fila = porClientes[id];
    return Nivel(
      id: id,
      colonia: nombre,
      numero: numero,
      metas: _metas(
        colonia,
        numero,
        fila?.gana ?? ganaNormal[colonia]![numero - 1],
        porClientes: fila != null,
      ),
      duracionSegundos: duracion,
      clientesTotales: fila?.clientes,
      ingredientes: ingredientes,
      clientes: clientes,
      lugares: lugares,
      pacienciaBaseSegundos: paciencia * CatalogoNiveles.paciencia,
      segundosEntreClientes: entre * ritmo,
      maxRellenoExtra: maxRelleno,
      maxExtras: maxExtras,
      esEvento: evento,
      reto: reto,
      menu: menu,
    );
  }
}
