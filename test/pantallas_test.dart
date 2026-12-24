// Monta cada pantalla en un teléfono horizontal chico (iPhone SE), uno
// común (iPhone 14) y un iPad, y falla si algo se desborda o truena.
import 'package:cocina_max/app/tema/tema.dart';
import 'package:cocina_max/features/amigos/application/amigos_providers.dart';
import 'package:cocina_max/features/amigos/data/fake_amigos_repository.dart';
import 'package:cocina_max/features/amigos/domain/perfil_publico.dart';
import 'package:cocina_max/features/amigos/presentation/amigos_screen.dart';
import 'package:cocina_max/features/amigos/presentation/visita_screen.dart';
import 'package:cocina_max/features/aventura/presentation/menus_screen.dart';
import 'package:cocina_max/features/aventura/presentation/mapa_screen.dart';
import 'package:cocina_max/features/aventura/presentation/pre_partida_screen.dart';
import 'package:cocina_max/features/inicio/presentation/inicio_screen.dart';
import 'package:cocina_max/features/jugador/application/perfil_providers.dart';
import 'package:cocina_max/features/jugador/data/fake_perfil_repository.dart';
import 'package:cocina_max/features/jugador/domain/apariencia_chef.dart';
import 'package:cocina_max/features/jugador/domain/perfil_jugador.dart';
import 'package:cocina_max/features/jugador/domain/reglas_progreso.dart';
import 'package:cocina_max/features/jugador/presentation/ajustes_screen.dart';
import 'package:cocina_max/features/jugador/presentation/creador_chef_screen.dart';
import 'package:cocina_max/features/jugador/presentation/equipo_screen.dart';
import 'package:cocina_max/features/pareja/application/sala_providers.dart';
import 'package:cocina_max/features/pareja/data/fake_sala_repository.dart';
import 'package:cocina_max/features/pareja/domain/sala.dart';
import 'package:cocina_max/features/pareja/presentation/pareja_screen.dart';
import 'package:cocina_max/features/pareja/presentation/partida_pareja_screen.dart';
import 'package:cocina_max/features/pareja/presentation/sala_screen.dart';
import 'package:cocina_max/features/partida/application/partida_controller.dart';
import 'package:cocina_max/features/partida/domain/cliente_en_fila.dart';
import 'package:cocina_max/features/partida/domain/cocina.dart';
import 'package:cocina_max/features/partida/domain/config_partida.dart';
import 'package:cocina_max/features/partida/domain/estado_partida.dart';
import 'package:cocina_max/features/partida/domain/ingrediente.dart';
import 'package:cocina_max/features/partida/domain/nivel.dart';
import 'package:cocina_max/features/partida/domain/niveles.dart';
import 'package:cocina_max/features/partida/domain/pedido.dart';
import 'package:cocina_max/features/partida/domain/reglas_partida.dart';
import 'package:cocina_max/features/partida/domain/resultado_partida.dart';
import 'package:cocina_max/features/partida/presentation/escena/escena_partida.dart';
import 'package:cocina_max/features/partida/presentation/escena/geometria.dart';
import 'package:cocina_max/features/partida/presentation/partida_screen.dart';
import 'package:cocina_max/features/partida/presentation/widgets/hud_partida.dart';
import 'package:cocina_max/features/partida/presentation/widgets/resultado_partida_overlay.dart';
import 'package:cocina_max/features/sesion/application/sesion_providers.dart';
import 'package:cocina_max/features/sesion/data/fake_sesion_repository.dart';
import 'package:cocina_max/features/sesion/domain/usuario_sesion.dart';
import 'package:cocina_max/features/sesion/presentation/entrada_screen.dart';
import 'package:cocina_max/features/tienda/presentation/tienda_screen.dart';
import 'package:cocina_max/features/truck/domain/apariencia_truck.dart';
import 'package:cocina_max/features/truck/presentation/mi_truck_screen.dart';
import 'package:cocina_max/shared/application/sonido_providers.dart';
import 'package:cocina_max/shared/presentation/widgets/arranque_animado.dart';
import 'package:cocina_max/shared/presentation/widgets/tamano_minimo.dart';
import 'package:cocina_max/shared/sonido/sonidos.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

/// `flutter test test/pantallas_test.dart --dart-define=CAPTURAS=true
/// --update-goldens` guarda una imagen de cada pantalla en test/capturas/
/// (no se suben al repo) para revisarlas a ojo.
const _capturas = bool.fromEnvironment('CAPTURAS');
var _numeroCaptura = 0;

const _tamanos = {
  'iPhone SE': Size(667, 375),
  'iPhone 14': Size(844, 390),
  'iPad': Size(1180, 820),
};

final _perfil = PerfilJugador(
  uid: 'A',
  nombre: 'Lupita',
  apariencia: AparienciaChef.ejemplos.values.elementAt(1),
  monedas: 1250,
  xp: 340,
  estrellas: {
    CatalogoNiveles.todos[0].id: 3,
    CatalogoNiveles.todos[1].id: 2,
    CatalogoNiveles.todos[2].id: 1,
  },
  mejoras: const {Mejora.plancha: 2, Mejora.toldo: 1},
  powerUps: const {PowerUp.congelarPaciencia: 2, PowerUp.fuegoRapido: 1},
  chefCreado: true,
  chiles: 14,
  truck: const AparienciaTruck(
    nombre: 'Tacos Lupita',
    pintura: 'talavera',
    adornos: {'techo': 'papel'},
  ),
);

/// Lo que deja una partida ganada, para las pantallas de resultado.
const Ganancia _ganancia = (
  recompensa: (
    monedas: 760,
    xp: 75,
    estrellasNuevas: 1,
    subioDeNivel: false,
    recordRapida: false,
    premioReto: 50,
    chiles: 0,
    menuNuevo: null,
  ),
  nivel: 2,
  antes: .5,
  ahora: .88,
);

const _conCuenta = UsuarioSesion(
  uid: 'A',
  esInvitado: false,
  correo: 'lupita@ejemplo.com',
  proveedores: [ProveedorSesion.google],
);

/// Toño (en línea, amigo), Memo (te mandó solicitud) y Lupita misma.
Future<(FakeAmigosRepository, FakePresenciaRepository)> _amigos() async {
  final amigos = FakeAmigosRepository();
  final presencia = FakePresenciaRepository();
  await amigos.publicar(
    PerfilPublico(
      uid: 'B',
      nombre: 'Toño',
      nivel: 8,
      chef: AparienciaChef.ejemplos.values.elementAt(2),
      truck: const AparienciaTruck(
        nombre: 'Hot Dogs El Toño',
        pintura: 'jamaica',
        toldo: 'turquesa',
        mascota: 'hotDog',
        estilo: 'cantina',
        adornos: {'pared': 'calavera'},
      ),
      menus: const ['hamburguesas', 'hotDogs'],
    ),
  );
  await amigos.publicar(
    PerfilPublico(
      uid: 'C',
      nombre: 'Memo',
      nivel: 3,
      chef: AparienciaChef.ejemplos.values.elementAt(3),
    ),
  );
  await amigos.pedirAmistad(de: 'A', para: 'B');
  await amigos.aceptar(yo: 'B', otro: 'A');
  await amigos.pedirAmistad(de: 'C', para: 'A');
  await amigos.darLike(de: 'C', para: 'B');
  await presencia.conectar('B');
  return (amigos, presencia);
}

/// Una partida de [nivelId] (hot dogs o tacos) con clientes ya formados,
/// cosas en la plancha y platos a medias.
EstadoPartida _menuEnAccion(String nivelId) {
  var e = ReglasPartida.inicial(
    CatalogoNiveles.porId(nivelId),
    semilla: 5,
    conCuentaRegresiva: false,
  );
  for (var t = 0.0; t < 9; t += .1) {
    e = ReglasPartida.avanzar(e, .1);
  }
  final menu = e.nivel.menu;
  final base = menu.enPlancha;
  final toppings = [
    for (final i in e.nivel.ingredientes)
      if (i.esRelleno && !menu.base.contains(i)) i,
  ];
  final lugares = e.cocina.plancha.length;
  return e.copyWith(
    eventos: const [],
    cocina: e.cocina.copyWith(
      plancha: [
        for (var i = 0; i < lugares; i++)
          i == 0
              ? Coccion(ingrediente: base, segundos: 1)
              : i == 1
              ? Coccion(ingrediente: base, segundos: 5)
              : null,
      ],
      platos: [
        Plato(relleno: [...menu.base, toppings.first]),
        Plato(relleno: [base]),
        const Plato(),
        Plato(relleno: [...menu.base]),
      ],
    ),
  );
}

/// Una cocina a media partida con todo abierto: carne en cada punto,
/// platos a medias y listos, aros, aguas y clientes con partes ya
/// entregadas. Por omisión con plancha de fonda, freidora doble y
/// vitroleros.
EstadoPartida _cocinaEnAccion({
  Modificadores modificadores = const Modificadores(
    piezaPlancha: 2,
    piezaFreidora: 3,
    piezaAguas: 2,
  ),
}) {
  final base = ReglasPartida.inicial(
    CatalogoNiveles.porId('mercado-3'),
    semilla: 3,
    conCuentaRegresiva: false,
    modificadores: modificadores,
  );
  Pedido pedido(
    List<Ingrediente> relleno, [
    List<Ingrediente> extras = const [],
  ]) => Pedido(
    capas: [Ingrediente.panArriba, ...relleno, Ingrediente.panAbajo],
    extras: extras,
  );
  ClienteEnFila cliente(
    int id,
    TipoCliente tipo,
    Pedido p,
    double paciencia, {
    bool hamburguesa = false,
    List<Ingrediente> extras = const [],
  }) => ClienteEnFila(
    id: id,
    lugar: id,
    tipo: tipo,
    pedido: p,
    pacienciaTotal: 30,
    pacienciaRestante: 30 * paciencia,
    hamburguesaServida: hamburguesa,
    extrasServidos: extras,
  );
  const carne = Ingrediente.carne;
  return base.copyWith(
    segundosRestantes: 52,
    monedas: 86,
    combo: 3,
    picos: 5,
    clientes: [
      cliente(
        0,
        TipoCliente.oficinista,
        pedido([carne, Ingrediente.lechuga, Ingrediente.aguacate]),
        .9,
      ),
      cliente(
        1,
        TipoCliente.luchador,
        pedido([carne, carne], [Ingrediente.aros]),
        .55,
        hamburguesa: true,
      ),
      cliente(
        2,
        TipoCliente.nina,
        pedido(
          [carne, Ingrediente.mostaza],
          [Ingrediente.aros, Ingrediente.horchata],
        ),
        .3,
        extras: [Ingrediente.aros],
      ),
      cliente(
        3,
        TipoCliente.vip,
        pedido([carne, Ingrediente.aguacate, Ingrediente.mostaza]),
        .1,
      ),
    ],
    cocina: base.cocina.copyWith(
      plancha: const [
        Coccion(ingrediente: carne, segundos: 2),
        // Justo en su punto.
        Coccion(ingrediente: carne, segundos: 4),
        Coccion(ingrediente: carne, segundos: 8.5),
      ],
      freidora: const [Coccion(ingrediente: Ingrediente.aros, segundos: 5)],
      bebidas: const [
        Coccion(ingrediente: Ingrediente.horchata, segundos: 1.5),
        null,
      ],
      platos: const [
        Plato(relleno: [carne, Ingrediente.lechuga, Ingrediente.aguacate]),
        // Lo más alto que puede ir: doble y con las tres cosas.
        Plato(
          relleno: [
            carne,
            carne,
            Ingrediente.lechuga,
            Ingrediente.aguacate,
            Ingrediente.mostaza,
          ],
        ),
        Plato(),
        Plato(relleno: [carne, Ingrediente.mostaza]),
      ],
      platoSeleccionado: 2,
      escurridor: const [Ingrediente.aros],
      charola: const [Ingrediente.refresco],
    ),
  );
}

Future<FakeSalaRepository> _salaCon({
  required ModoPareja modo,
  bool empezada = false,
  bool conCompa = true,
}) async {
  final salas = FakeSalaRepository();
  final codigo = await salas.crear(
    anfitrion: JugadorSala(
      uid: 'A',
      nombre: 'Lupita',
      apariencia: _perfil.apariencia,
      numero: 1,
    ),
    modo: modo,
    nivelId: CatalogoNiveles.todos.first.id,
  );
  if (!conCompa) return salas;
  await salas.unirse(
    codigo,
    JugadorSala(
      uid: 'B',
      nombre: 'Toño',
      apariencia: AparienciaChef.ejemplos.values.elementAt(2),
      numero: 2,
    ),
  );
  await salas.ponerListo(codigo, 'B', listo: true);
  if (empezada) await salas.empezar(codigo, semilla: 77);
  return salas;
}

Future<void> _montar(
  WidgetTester tester,
  Widget pantalla,
  Size tam, {
  FakeSalaRepository? salas,
  (FakeAmigosRepository, FakePresenciaRepository)? amigos,
  Duration espera = const Duration(milliseconds: 600),
  UsuarioSesion sesion = const UsuarioSesion(uid: 'A', esInvitado: true),

  /// Lo que se toca antes de revisar la pantalla.
  String? tocar,

  /// El nivel que se escogió en el mapa.
  Nivel? nivel,
  PerfilJugador? perfil,
}) async {
  tester.view.physicalSize = tam * 3;
  tester.view.devicePixelRatio = 3;
  addTearDown(tester.view.reset);

  final perfiles = FakePerfilRepository();
  await perfiles.guardar(perfil ?? _perfil);
  await tester.pumpWidget(
    ProviderScope(
      overrides: [
        sesionRepositoryProvider.overrideWithValue(FakeSesionRepository()),
        sesionActualProvider.overrideWith((ref) => Stream.value(sesion)),
        // Como en iPhone: también el botón de Apple.
        appleDisponibleProvider.overrideWithValue(true),
        sonidosProvider.overrideWithValue(const SonidosMudos()),
        perfilRepositoryProvider.overrideWithValue(perfiles),
        salaRepositoryProvider.overrideWithValue(salas ?? FakeSalaRepository()),
        amigosRepositoryProvider.overrideWithValue(
          amigos?.$1 ?? FakeAmigosRepository(),
        ),
        presenciaRepositoryProvider.overrideWithValue(
          amigos?.$2 ?? FakePresenciaRepository(),
        ),
        if (nivel != null) ...[
          nivelElegidoProvider.overrideWithValue(nivel),
          partidaElegidaProvider.overrideWithBuild(
            (ref, _) => ConfigPartida(nivel: nivel),
          ),
        ],
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: temaCocinaMax(),
        // Igual que en la app: en pantallas bajas todo se encoge parejo.
        builder: (context, child) => TamanoMinimo(child: child!),
        home: pantalla,
      ),
    ),
  );
  // Varios frames: la sesión y el perfil llegan por streams.
  for (
    var t = Duration.zero;
    t < espera;
    t += const Duration(milliseconds: 100)
  ) {
    await tester.pump(const Duration(milliseconds: 100));
  }
  if (tocar != null) {
    await tester.tap(find.text(tocar));
    await tester.pump(const Duration(milliseconds: 100));
    await tester.pump(const Duration(milliseconds: 400));
  }
  if (_capturas) {
    // El arte SVG se decodifica fuera del reloj falso de la prueba.
    await tester.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 400)),
    );
    await tester.pump(const Duration(milliseconds: 16));
    final nombre =
        '${tam.width.toInt()}x${tam.height.toInt()} '
                '${tester.testDescription} ${_numeroCaptura++}'
            .toLowerCase()
            .replaceAll(RegExp('[^a-z0-9]+'), '_');
    await expectLater(
      find.byType(MaterialApp),
      matchesGoldenFile('capturas/$nombre.png'),
    );
  }
  // Un desborde o una excepción hace fallar la prueba con su ubicación.
}

void main() {
  for (final MapEntry(key: nombre, value: tam) in _tamanos.entries) {
    group(nombre, () {
      testWidgets('arranque', (t) async {
        await _montar(
          t,
          const ArranqueAnimado(child: SizedBox.expand()),
          tam,
          // A media animación: el logo completo, antes de desvanecerse.
          espera: const Duration(milliseconds: 1400),
        );
      });
      testWidgets('entrada', (t) => _montar(t, const EntradaScreen(), tam));
      testWidgets('inicio', (t) => _montar(t, const InicioScreen(), tam));
      testWidgets('mapa', (t) => _montar(t, const MapaScreen(), tam));
      testWidgets(
        'mapa: ya en la fiesta de El Centro',
        (t) => _montar(
          t,
          const MapaScreen(),
          tam,
          perfil: _perfil.copyWith(
            estrellas: {for (final n in CatalogoNiveles.todos.take(5)) n.id: 2},
          ),
        ),
      );
      testWidgets(
        'pre-partida',
        (t) => _montar(t, const PrePartidaScreen(), tam),
      );
      testWidgets('pre-partida por clientes', (t) async {
        final nivel = CatalogoNiveles.porId('centro-3');
        await _montar(t, const PrePartidaScreen(), tam, nivel: nivel);
        expect(find.text('12 clientes'), findsOne);
        // La primera vez, el cliente explica que no hay reloj.
        expect(find.text('¡Hoy venimos 12!'), findsOne);
      });
      testWidgets('mejoras', (t) => _montar(t, const EquipoScreen(), tam));
      testWidgets(
        'creador de chef',
        (t) => _montar(t, const CreadorChefScreen(), tam),
      );
      for (final parte in ['Pelo', 'Gorro', 'Mandil', 'Extras']) {
        testWidgets(
          'creador de chef: $parte',
          (t) => _montar(t, const CreadorChefScreen(), tam, tocar: parte),
        );
      }
      testWidgets('ajustes', (t) => _montar(t, const AjustesScreen(), tam));
      testWidgets(
        'ajustes: borrar la cuenta',
        (t) =>
            _montar(t, const AjustesScreen(), tam, tocar: 'Borrar mi cuenta'),
      );
      testWidgets(
        'ajustes con cuenta',
        (t) => _montar(
          t,
          const AjustesScreen(),
          tam,
          sesion: const UsuarioSesion(
            uid: 'A',
            esInvitado: false,
            correo: 'lupita@ejemplo.com',
            proveedores: [ProveedorSesion.google],
          ),
        ),
      );
      testWidgets('en pareja', (t) => _montar(t, const ParejaScreen(), tam));
      testWidgets('menús', (t) => _montar(t, const MenusScreen(), tam));
      testWidgets('mi truck', (t) => _montar(t, const MiTruckScreen(), tam));
      testWidgets(
        'mi truck por dentro',
        (t) => _montar(t, const MiTruckScreen(porDentro: true), tam),
      );
      testWidgets('tienda', (t) => _montar(t, const TiendaScreen(), tam));
      testWidgets(
        'amigos sin cuenta',
        (t) => _montar(t, const AmigosScreen(), tam),
      );
      testWidgets('amigos', (t) async {
        final amigos = await _amigos();
        await _montar(
          t,
          const AmigosScreen(),
          tam,
          sesion: _conCuenta,
          amigos: amigos,
        );
      });
      testWidgets('visita al truck de un amigo', (t) async {
        final amigos = await _amigos();
        await _montar(
          t,
          const VisitaScreen(uid: 'B'),
          tam,
          sesion: _conCuenta,
          amigos: amigos,
        );
      });
      testWidgets('visita por dentro', (t) async {
        final amigos = await _amigos();
        await _montar(
          t,
          const VisitaScreen(uid: 'B', adentro: true),
          tam,
          sesion: _conCuenta,
          amigos: amigos,
        );
      });
      testWidgets('visita: reportar', (t) async {
        final amigos = await _amigos();
        await _montar(
          t,
          const VisitaScreen(uid: 'B'),
          tam,
          sesion: _conCuenta,
          amigos: amigos,
          tocar: 'Reportar',
        );
      });
      testWidgets('inicio con invitación', (t) async {
        final amigos = await _amigos();
        await amigos.$2.invitar(
          de: 'B',
          para: 'A',
          nombre: 'Toño',
          sala: 'SALA0',
        );
        await _montar(
          t,
          const InicioScreen(),
          tam,
          sesion: _conCuenta,
          amigos: amigos,
        );
      });

      testWidgets('sala de espera', (t) async {
        final salas = await _salaCon(modo: ModoPareja.coop);
        await _montar(t, const SalaScreen(codigo: 'SALA0'), tam, salas: salas);
      });

      testWidgets('sala de espera: escoger nivel', (t) async {
        final salas = await _salaCon(modo: ModoPareja.versus, conCompa: false);
        await _montar(
          t,
          const SalaScreen(codigo: 'SALA0'),
          tam,
          salas: salas,
          tocar: 'El Centro · 1',
        );
      });

      testWidgets('versus: cómo quedó', (t) async {
        final base = ReglasPartida.inicial(
          CatalogoNiveles.todos.first,
          semilla: 1,
        ).copyWith(clientesAtendidos: 7, monedas: 420);
        final salas = await _salaCon(modo: ModoPareja.versus);
        final sala = salas.sala('SALA0')!;
        for (final (suyas, esperando) in [
          (310, false),
          (560, false),
          (0, true),
        ]) {
          await _montar(
            t,
            Scaffold(
              body: ResultadoVersus(
                estado: base,
                yo: sala.jugador('A'),
                rival: sala.jugador('B'),
                monedasRival: suyas,
                clientesRival: suyas ~/ 60,
                esperando: esperando,
                puedeRevancha: true,
                alRevancha: () {},
                alSalir: () {},
              ),
            ),
            tam,
          );
        }
      });

      testWidgets('avisos de la partida en pareja', (t) async {
        await _montar(t, const Scaffold(body: AvisoReconectando()), tam);
        await _montar(
          t,
          Scaffold(
            body: AvisoCompaSalio(
              titulo: 'Tu compa se salió',
              detalle: 'Puedes terminar el turno solo o salir.',
              alSeguir: () {},
              alSalir: () {},
            ),
          ),
          tam,
        );
      });

      testWidgets('partida: cuenta regresiva y juego', (t) async {
        await _montar(
          t,
          const PartidaScreen(),
          tam,
          espera: const Duration(seconds: 12),
        );
      });

      testWidgets('partida por clientes: cuenta regresiva', (t) async {
        await _montar(
          t,
          const PartidaScreen(),
          tam,
          nivel: CatalogoNiveles.porId('centro-3'),
        );
        expect(find.text('El Centro · Nivel 3 · 12 clientes'), findsOne);
        expect(find.text('0/12'), findsOne);
      });

      testWidgets('partida por clientes: ya casi', (t) async {
        final accion = _cocinaEnAccion();
        final estado = accion.copyWith(
          nivel: accion.nivel.copyWith(
            clientesTotales: 12,
            reto: const Reto(tipo: TipoReto.sinQuemar),
          ),
          clientesAtendidos: 9,
          strikes: 1,
          monedas: 486,
          powerUps: {PowerUp.congelarPaciencia: 1, PowerUp.fuegoRapido: 1},
        );
        await _montar(
          t,
          Scaffold(
            body: Stack(
              children: [
                Positioned.fill(
                  child: EscenaPartida(
                    estado: estado,
                    acciones: AccionesPartida(tocar: (_) {}, powerUp: (_) {}),
                  ),
                ),
                Positioned(
                  left: 0,
                  right: 0,
                  top: 0,
                  child: HudPartida(
                    estado: estado,
                    alPausar: () {},
                    alUsarPowerUp: (_) {},
                  ),
                ),
              ],
            ),
          ),
          tam,
        );
        expect(find.text('10/12'), findsOne);
      });

      testWidgets('barra de arriba: lo más lleno que puede ir', (t) async {
        final accion = _cocinaEnAccion();
        for (final total in [null, 12]) {
          await _montar(
            t,
            Scaffold(
              body: Align(
                alignment: Alignment.topCenter,
                child: HudPartida(
                  estado: accion.copyWith(
                    nivel: accion.nivel.copyWith(
                      clientesTotales: total,
                      reto: const Reto(tipo: TipoReto.sinQuemar),
                    ),
                    clientesAtendidos: 10,
                    quemados: 1,
                    monedas: 1486,
                    powerUps: {
                      PowerUp.congelarPaciencia: 1,
                      PowerUp.fuegoRapido: 1,
                    },
                  ),
                  alPausar: () {},
                  alUsarPowerUp: (_) {},
                ),
              ),
            ),
            tam,
          );
        }
      });

      testWidgets('partida por clientes: victoria', (t) async {
        await _montar(
          t,
          Scaffold(
            body: ResultadoPartidaOverlay(
              estado:
                  ReglasPartida.inicial(
                    CatalogoNiveles.porId('centro-3'),
                    semilla: 1,
                  ).copyWith(
                    clientesAtendidos: 11,
                    strikes: 1,
                    comboMaximo: 3,
                    monedas: 640,
                    resultado: const ResultadoPartida.victoria(estrellas: 2),
                  ),
              alRepetir: () {},
              alSalir: () {},
              alSiguiente: () {},
              recompensa: _ganancia,
              chefs: [_perfil.apariencia],
            ),
          ),
          tam,
          espera: const Duration(seconds: 3),
        );
        expect(find.text('11 de 12 clientes felices'), findsOne);
      });

      testWidgets('partida: cocina en acción', (t) async {
        final estado = _cocinaEnAccion();
        await _montar(
          t,
          Scaffold(
            body: Stack(
              children: [
                Positioned.fill(
                  child: EscenaPartida(
                    estado: estado,
                    acciones: AccionesPartida(tocar: (_) {}, powerUp: (_) {}),
                  ),
                ),
                Positioned(
                  left: 0,
                  right: 0,
                  top: 0,
                  child: HudPartida(
                    estado: estado,
                    alPausar: () {},
                    alUsarPowerUp: (_) {},
                  ),
                ),
              ],
            ),
          ),
          tam,
          // Que ya hayan llegado los clientes (caminan 750 ms).
          espera: const Duration(milliseconds: 1000),
        );
      });

      testWidgets('partida: Hora de fiesta', (t) async {
        final llena = _cocinaEnAccion().copyWith(picos: 7);
        final estado = ReglasPartida.avanzar(
          ReglasPartida.romperPinata(llena),
          .5,
        );
        expect(estado.enFiesta, isTrue);
        await _montar(
          t,
          Scaffold(
            body: Stack(
              children: [
                Positioned.fill(
                  child: EscenaPartida(
                    estado: estado,
                    acciones: AccionesPartida(tocar: (_) {}, powerUp: (_) {}),
                  ),
                ),
                Positioned(
                  left: 0,
                  right: 0,
                  top: 0,
                  child: HudPartida(
                    estado: estado,
                    alPausar: () {},
                    alUsarPowerUp: (_) {},
                  ),
                ),
              ],
            ),
          ),
          tam,
          espera: const Duration(milliseconds: 1000),
        );
      });

      testWidgets('partida: cocina con el equipo de inicio', (t) async {
        final estado = _cocinaEnAccion(modificadores: const Modificadores());
        await _montar(
          t,
          Scaffold(
            body: Stack(
              children: [
                Positioned.fill(
                  child: EscenaPartida(
                    estado: estado,
                    acciones: AccionesPartida(tocar: (_) {}, powerUp: (_) {}),
                  ),
                ),
                Positioned(
                  left: 0,
                  right: 0,
                  top: 0,
                  child: HudPartida(
                    estado: estado,
                    alPausar: () {},
                    alUsarPowerUp: (_) {},
                  ),
                ),
              ],
            ),
          ),
          tam,
          // Que ya hayan llegado los clientes (caminan 750 ms).
          espera: const Duration(milliseconds: 1000),
        );
      });

      for (final (nombreMenu, nivelId) in [
        ('hot dogs', 'estadio-4'),
        ('tacos', 'feria-4'),
      ]) {
        testWidgets('partida: $nombreMenu', (t) async {
          final estado = _menuEnAccion(nivelId);
          await _montar(
            t,
            Scaffold(
              body: Stack(
                children: [
                  Positioned.fill(
                    child: EscenaPartida(
                      estado: estado,
                      acciones: AccionesPartida(tocar: (_) {}, powerUp: (_) {}),
                    ),
                  ),
                  Positioned(
                    left: 0,
                    right: 0,
                    top: 0,
                    child: HudPartida(
                      estado: estado,
                      alPausar: () {},
                      alUsarPowerUp: (_) {},
                    ),
                  ),
                ],
              ),
            ),
            tam,
            espera: const Duration(milliseconds: 1000),
          );
        });
      }

      testWidgets('partida: victoria y derrota', (t) async {
        final base = ReglasPartida.inicial(
          CatalogoNiveles.todos.first,
          semilla: 1,
        ).copyWith(clientesAtendidos: 7, comboMaximo: 3);
        for (final resultado in [
          const ResultadoPartida.victoria(estrellas: 3),
          const ResultadoPartida.derrota(
            motivo: MotivoDerrota.clientesEnojados,
          ),
          const ResultadoPartida.derrota(motivo: MotivoDerrota.metaNoAlcanzada),
        ]) {
          await _montar(
            t,
            Scaffold(
              body: ResultadoPartidaOverlay(
                estado: base.copyWith(
                  monedas: resultado is PartidaGanada ? 760 : 90,
                  resultado: resultado,
                ),
                alRepetir: () {},
                alSalir: () {},
                alSiguiente: () {},
                recompensa: _ganancia,
                chefs: [_perfil.apariencia],
              ),
            ),
            tam,
            // Que ya hayan caído las estrellas y subido las monedas.
            espera: const Duration(seconds: 3),
          );
        }
      });

      testWidgets('partida en pareja: versus', (t) async {
        final salas = await _salaCon(modo: ModoPareja.versus, empezada: true);
        await _montar(
          t,
          const PartidaParejaScreen(codigo: 'SALA0'),
          tam,
          salas: salas,
          espera: const Duration(seconds: 6),
        );
      });

      testWidgets('partida en pareja: cooperativo', (t) async {
        final salas = await _salaCon(modo: ModoPareja.coop, empezada: true);
        await _montar(
          t,
          const PartidaParejaScreen(codigo: 'SALA0'),
          tam,
          salas: salas,
          espera: const Duration(seconds: 6),
        );
      });
    });
  }
}
