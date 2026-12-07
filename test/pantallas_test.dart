// Monta cada pantalla en un teléfono horizontal chico (iPhone SE), uno
// común (iPhone 14) y un iPad, y falla si algo se desborda o truena.
import 'package:cocina_max/app/tema/tema.dart';
import 'package:cocina_max/features/aventura/presentation/mapa_screen.dart';
import 'package:cocina_max/features/aventura/presentation/pre_partida_screen.dart';
import 'package:cocina_max/features/inicio/presentation/inicio_screen.dart';
import 'package:cocina_max/features/jugador/application/perfil_providers.dart';
import 'package:cocina_max/features/jugador/data/fake_perfil_repository.dart';
import 'package:cocina_max/features/jugador/domain/apariencia_chef.dart';
import 'package:cocina_max/features/jugador/domain/perfil_jugador.dart';
import 'package:cocina_max/features/jugador/presentation/ajustes_screen.dart';
import 'package:cocina_max/features/jugador/presentation/creador_chef_screen.dart';
import 'package:cocina_max/features/jugador/presentation/mejoras_screen.dart';
import 'package:cocina_max/features/pareja/application/sala_providers.dart';
import 'package:cocina_max/features/pareja/data/fake_sala_repository.dart';
import 'package:cocina_max/features/pareja/domain/sala.dart';
import 'package:cocina_max/features/pareja/presentation/pareja_screen.dart';
import 'package:cocina_max/features/pareja/presentation/partida_pareja_screen.dart';
import 'package:cocina_max/features/pareja/presentation/sala_screen.dart';
import 'package:cocina_max/features/partida/domain/cocina.dart';
import 'package:cocina_max/features/partida/domain/niveles.dart';
import 'package:cocina_max/features/partida/domain/reglas_partida.dart';
import 'package:cocina_max/features/partida/domain/resultado_partida.dart';
import 'package:cocina_max/features/partida/presentation/partida_screen.dart';
import 'package:cocina_max/features/partida/presentation/widgets/resultado_partida_overlay.dart';
import 'package:cocina_max/features/sesion/application/sesion_providers.dart';
import 'package:cocina_max/features/sesion/data/fake_sesion_repository.dart';
import 'package:cocina_max/features/sesion/domain/usuario_sesion.dart';
import 'package:cocina_max/features/sesion/presentation/entrada_screen.dart';
import 'package:cocina_max/shared/presentation/widgets/tamano_minimo.dart';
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
  powerUps: const {PowerUp.congelarPaciencia: 2, PowerUp.chefTurbo: 1},
  chefCreado: true,
);

Future<FakeSalaRepository> _salaCon({
  required ModoPareja modo,
  bool empezada = false,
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
  Duration espera = const Duration(milliseconds: 600),
}) async {
  tester.view.physicalSize = tam * 3;
  tester.view.devicePixelRatio = 3;
  addTearDown(tester.view.reset);

  final perfiles = FakePerfilRepository();
  await perfiles.guardar(_perfil);
  await tester.pumpWidget(
    ProviderScope(
      overrides: [
        sesionRepositoryProvider.overrideWithValue(FakeSesionRepository()),
        sesionActualProvider.overrideWith(
          (ref) =>
              Stream.value(const UsuarioSesion(uid: 'A', esInvitado: true)),
        ),
        perfilRepositoryProvider.overrideWithValue(perfiles),
        salaRepositoryProvider.overrideWithValue(salas ?? FakeSalaRepository()),
      ],
      child: MaterialApp(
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
      testWidgets('entrada', (t) => _montar(t, const EntradaScreen(), tam));
      testWidgets('inicio', (t) => _montar(t, const InicioScreen(), tam));
      testWidgets('mapa', (t) => _montar(t, const MapaScreen(), tam));
      testWidgets(
        'pre-partida',
        (t) => _montar(t, const PrePartidaScreen(), tam),
      );
      testWidgets('mejoras', (t) => _montar(t, const MejorasScreen(), tam));
      testWidgets(
        'creador de chef',
        (t) => _montar(t, const CreadorChefScreen(), tam),
      );
      testWidgets('ajustes', (t) => _montar(t, const AjustesScreen(), tam));
      testWidgets('en pareja', (t) => _montar(t, const ParejaScreen(), tam));

      testWidgets('sala de espera', (t) async {
        final salas = await _salaCon(modo: ModoPareja.coop);
        await _montar(t, const SalaScreen(codigo: 'SALA0'), tam, salas: salas);
      });

      testWidgets('partida: cuenta regresiva y juego', (t) async {
        await _montar(
          t,
          const PartidaScreen(),
          tam,
          espera: const Duration(seconds: 12),
        );
      });

      testWidgets('partida: victoria y derrota', (t) async {
        final base = ReglasPartida.inicial(
          CatalogoNiveles.todos.first,
          semilla: 1,
        ).copyWith(monedas: 140, clientesAtendidos: 7, comboMaximo: 3);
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
                estado: base.copyWith(resultado: resultado),
                alRepetir: () {},
                alSalir: () {},
                alSiguiente: () {},
                recompensa: '+\$140 monedas para mejoras · +75 XP',
              ),
            ),
            tam,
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
